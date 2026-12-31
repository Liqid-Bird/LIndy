import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart' show ymd;
import '../fun/subject_colors.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../untis.dart';
import '../i18n.dart';

/// Lehrer finden: alle Lehrer der Schule (sofern WebUntis sie Schuelern zeigt), voller Name und
/// wo er gerade ist. Liefert einen Lehrer zurueck, wenn man seinen ganzen Plan ansehen will.
Future<UntisTarget?> openTeacherFinder(BuildContext context) =>
    showGlassSheet<UntisTarget>(context, const _Finder(), title: 'Lehrer finden');

/// Ein Lehrer in der Liste (ohne id: nur aus dem eigenen Plan bekannt)
class _T {
  final UntisTarget? target;
  final String name, long;
  const _T(this.target, this.name, this.long);
}

class _Finder extends StatefulWidget {
  const _Finder();
  @override
  State<_Finder> createState() => _FinderState();
}

class _FinderState extends State<_Finder> {
  final _q = TextEditingController();
  List<_T>? _all;
  bool _onlyOwn = false;
  _T? _open;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final st = SettingsScope.of(context);
    try {
      final l = await Untis.instance.elements(st, 2);
      if (!mounted) return;
      setState(() => _all = [for (final t in l) _T(t, t.name, t.long)]);
    } catch (_) {
      // Schule zeigt keine Lehrerliste: wenigstens die eigenen Lehrer aus dem Stundenplan
      final n = DateTime.now();
      final mon = DateTime(n.year, n.month, n.day - (n.weekday - 1));
      final w = {...await Untis.cachedWeek(mon), ...await Untis.cachedWeek(mon.add(const Duration(days: 7)))};
      final seen = <String, _T>{};
      for (final l in w.values.expand((x) => x)) {
        for (final t in l.te) {
          if (t.name.isNotEmpty) seen.putIfAbsent(t.name, () => _T(null, t.name, t.long));
        }
      }
      if (!mounted) return;
      setState(() {
        _onlyOwn = true;
        _all = seen.values.toList()..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final o = _open;
    if (o != null) return _Detail(t: o, onBack: () => setState(() => _open = null));
    final on = Theme.of(context).colorScheme.onSurface;
    final q = _q.text.trim().toLowerCase();
    final all = _all;
    final hits = all == null
        ? const <_T>[]
        : q.isEmpty
        ? all
        : all.where((t) => t.name.toLowerCase().contains(q) || t.long.toLowerCase().contains(q)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        GlassField(
          controller: _q,
          hint: 'Kürzel oder Name …',
          icon: AppIcons.search,
          autocorrect: false,
          onChanged: (_) => setState(() {}),
        ),
        if (_onlyOwn) ...[
          const SizedBox(height: 10),
          Text(
            'Deine Schule zeigt Schülern keine Lehrerliste – hier sind deine eigenen Lehrer.',
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
        ],
        const SizedBox(height: 10),
        if (all == null)
          const Padding(
            padding: EdgeInsets.all(18),
            child: Center(child: GlassSpinner()),
          )
        else if (hits.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Niemand gefunden.',
              textAlign: TextAlign.center,
              style: TextStyle(color: on.withValues(alpha: 0.7)),
            ),
          )
        else
          for (final (k, t) in hits.take(60).indexed) ...[
            if (k > 0) const Hairline(indent: 52),
            Pressable(
              scale: 0.985,
              onTap: () {
                Haptic.select();
                setState(() => _open = t);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: ShapeDecoration(
                        color: accent.withValues(alpha: 0.15),
                        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(13)),
                      ),
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Text(
                            t.name,
                            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: accent),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        t.long.isNotEmpty ? t.long : t.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                    ),
                    Icon(AppIcons.chevRight, size: 18, color: on.withValues(alpha: 0.4)),
                  ],
                ),
              ),
            ),
          ],
      ],
    );
  }
}

/// Wo ist der Lehrer gerade? Jetzt/naechste Stunde und der heutige Tag.
class _Detail extends StatefulWidget {
  final _T t;
  final VoidCallback onBack;
  const _Detail({required this.t, required this.onBack});
  @override
  State<_Detail> createState() => _DetailState();
}

class _DetailState extends State<_Detail> {
  List<UntisLesson>? _today;
  String? _err;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final st = SettingsScope.of(context);
    final n = DateTime.now();
    final mon = DateTime(n.year, n.month, n.day - (n.weekday - 1));
    try {
      final tg = widget.t.target;
      final Map<String, List<UntisLesson>> w;
      if (tg != null) {
        w = await Untis.instance.week(st, mon, target: tg);
      } else {
        // nur eigener Plan bekannt: die Stunden mit diesem Lehrer
        final own = await Untis.cachedWeek(mon);
        w = {
          for (final e in own.entries) e.key: e.value.where((l) => l.te.any((t) => t.name == widget.t.name)).toList(),
        };
      }
      final today = [...(w[ymd(n)] ?? const <UntisLesson>[])]..sort((a, b) => a.start.compareTo(b.start));
      if (mounted) setState(() => _today = today.where((l) => !l.cancelled).toList());
    } catch (e) {
      if (mounted) setState(() => _err = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final t = widget.t;
    final today = _today;
    final n = DateTime.now();
    final now = n.hour * 100 + n.minute;
    final cur = today?.where((l) => l.start <= now && now < l.end).firstOrNull;
    final next = today?.where((l) => l.start > now).firstOrNull;
    String place(UntisLesson l) => [
      l.ro.map((e) => e.name).join(', '),
      l.su.map((e) => e.name).join(', '),
      l.kl.map((e) => e.name).join(', '),
    ].where((x) => x.isNotEmpty).join(' · ');

    final (String headline, String sub, Color c) = today == null
        ? ('…', '', accent)
        : cur != null
        ? (
            'Jetzt in ${cur.ro.map((e) => e.name).join(', ').isEmpty ? '?' : cur.ro.map((e) => e.name).join(', ')}',
            '${place(cur)} · bis ${fmtTime(cur.end)}',
            subjectColor(cur.su.isEmpty ? '' : cur.su.first.name),
          )
        : next != null
        ? ('Gerade frei', 'Nächste Stunde ${fmtTime(next.start)}: ${place(next)}', const Color(0xFF30C55A))
        : ('Heute kein Unterricht mehr', today.isEmpty ? 'Heute steht nichts im Plan.' : '', on.withValues(alpha: 0.6));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            GlassIconButton(icon: AppIcons.chevLeft, size: 38, onTap: widget.onBack),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    t.long.isNotEmpty ? t.long : t.name,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3),
                  ),
                  Text('Kürzel ${t.name}', style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7))),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: ShapeDecoration(
            color: c.withValues(alpha: 0.14),
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: c.withValues(alpha: 0.4)),
            ),
          ),
          child: Row(
            children: [
              Icon(cur != null ? AppIcons.school : AppIcons.clock, size: 26, color: c),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(headline, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    if (sub.isNotEmpty)
                      Text(sub, style: TextStyle(fontSize: 14, height: 1.3, color: on.withValues(alpha: 0.8))),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (_err != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Text(_err!, style: TextStyle(color: on.withValues(alpha: 0.75))),
          ),
        if (today != null && today.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            'Heute',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: on.withValues(alpha: 0.65)),
          ),
          const SizedBox(height: 6),
          for (final l in today)
            Opacity(
              opacity: l.end <= now ? 0.45 : 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: Row(
                  children: [
                    SizedBox(
                      width: 52,
                      child: Text(
                        fmtTime(l.start),
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    ),
                    SubjectStripe(l.su.isEmpty ? '' : l.su.first.name, height: 26),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        place(l),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
        if (t.target != null) ...[
          const SizedBox(height: 16),
          GlassButton(
            label: 'Ganzen Plan ansehen',
            icon: AppIcons.calendar,
            filled: false,
            onPressed: () => Navigator.pop(context, t.target),
          ),
        ],
      ],
    );
  }
}
