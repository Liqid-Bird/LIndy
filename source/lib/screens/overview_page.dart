import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../background.dart';
import '../editor/page_layout.dart';
import '../native.dart';
import '../settings.dart';
import '../untis.dart';
import '../weekplan.dart';
import '../ui/ui.dart';
import 'entry_sheets.dart';
import 'pickers.dart';
import '../i18n.dart';

int _dayIdx(String s) {
  if (s.length < 2) return 99;
  final i = const ['mo', 'di', 'mi', 'do', 'fr', 'sa', 'so'].indexOf(s.substring(0, 2).toLowerCase());
  return i < 0 ? 99 : i;
}

int _byHour(String a, String b) => (int.tryParse(a) ?? 0).compareTo(int.tryParse(b) ?? 0);

int _cmp(Offer a, Offer b) {
  if (a.special != b.special) return a.special ? -1 : 1;
  if (a.special) {
    final c = (a.start ?? '').compareTo(b.start ?? '');
    return c != 0 ? c : a.hour.compareTo(b.hour);
  }
  final d = a.dayIndex.compareTo(b.dayIndex);
  if (d != 0) return d;
  final h = a.hour.compareTo(b.hour);
  return h != 0 ? h : a.teacher.toLowerCase().compareTo(b.teacher.toLowerCase());
}

class OverviewPage extends StatefulWidget {
  final IndyApi api;
  final ValueNotifier<int> changed; // wird nach jedem neuen Eintrag hochgezaehlt
  const OverviewPage({super.key, required this.api, required this.changed});
  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  List<Offer> _all = [];
  bool _loading = true;
  String? _err, _fT, _fD, _fH, _fR;
  // Belegung je Datum ('2026-11-24' -> {'KUERZEL|Stunde': Anzahl}); fehlt ein Datum = unbekannt.
  final Map<String, Map<String, int>> _occ = {};
  // LUntis: 'Datum|Stunde' -> (frei?, Fach)
  final Map<String, (bool, String?)> _untis = {};

  @override
  void initState() {
    super.initState();
    widget.changed.addListener(_onChanged);
    _load();
  }

  @override
  void dispose() {
    widget.changed.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => _loadOcc(force: true);

  /// Belegung fuer alle naechsten Termine laden (parallel, Fehler = unbekannt).
  Future<void> _loadOcc({bool force = false}) async {
    final dates = <String>{
      for (final o in _all)
        if (o.nextDate != null) ymd(o.nextDate!),
    };
    if (dates.isEmpty) return;
    await Future.wait(
      dates.map((d) async {
        try {
          final m = await widget.api.occupancy(d, force: force);
          if (mounted) _occ[d] = m;
        } catch (_) {}
      }),
    );
    if (mounted) setState(() {});
  }

  /// WebUntis-Stundenplan fuer die naechsten Termine (nur wenn LUntis eingerichtet ist).
  Future<void> _loadUntis() async {
    final st = SettingsScope.of(context);
    if (!Untis.configured(st)) {
      if (_untis.isNotEmpty) setState(_untis.clear);
      return;
    }
    try {
      for (final o in _all) {
        final d = o.nextDate;
        if (d == null) continue;
        final r = await Untis.instance.check(st, d, o.hour);
        if (r != null) _untis['${ymd(d)}|${o.hour}'] = r;
      }
    } catch (_) {
      // LUntis ist nur Zusatzinfo, Fehler zeigt die LUntis-Seite
    }
    if (mounted) setState(() {});
  }

  Future<void> _weekRun() async {
    final ok = await runWeekPlan(context, widget.api, SettingsScope.of(context));
    if (ok && mounted) {
      showToast(context, 'Stamm-Stunden eingetragen.');
      widget.changed.value++;
    }
  }

  Future<void> _toggleWatch(Offer o, DateTime d) async {
    final on = await BgSync.toggleWatch(
      Watch(ymd(d), o.teacher, o.hour, o.slimit, '${o.teacher}, ${weekdayNames[d.weekday - 1]} ${o.hour}. Std.'),
    );
    if (!mounted) return;
    showToast(context, on ? 'Ich melde mich, sobald ein Platz frei wird 🔔' : 'Wecker aus');
    setState(() {});
  }

  Future<void> _load({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _loading = true;
        _err = null;
      });
    }
    try {
      final l = [...await widget.api.offers(force: true)]..sort(_cmp);
      if (!mounted) return;
      setState(() {
        _all = l;
        _err = null;
        _loading = false;
      });
      _loadOcc(force: true);
      _loadUntis();
    } catch (e) {
      if (!mounted) return;
      if (silent && _all.isNotEmpty) {
        // Beim Aktualisieren die alte Liste behalten und nur melden.
        showToast(context, errorText(e), error: true);
        setState(() => _loading = false);
      } else {
        setState(() {
          _err = errorText(e);
          _loading = false;
        });
      }
    }
  }

  List<Offer> get _shown => _all
      .where(
        (o) =>
            (_fT == null || o.teacher == _fT) &&
            (_fD == null || o.day == _fD) &&
            (_fH == null || '${o.hour}' == _fH) &&
            (_fR == null || o.room == _fR),
      )
      .toList();

  List<String> _opts(String Function(Offer) f, [int Function(String, String)? cmp]) =>
      _all.map(f).where((s) => s.isNotEmpty).toSet().toList()
        ..sort(cmp ?? ((a, b) => a.toLowerCase().compareTo(b.toLowerCase())));

  bool get _anyFilter => _fT != null || _fD != null || _fH != null || _fR != null;

  Future<void> _pickFilter(String title, String? cur, List<String> opts, void Function(String?) set) async {
    final v = await pickFromList<String>(context, title, [
      const PickItem<String>('', 'Alle'),
      for (final o in opts) PickItem<String>(o, o),
    ], selected: cur ?? '');
    if (v == null || !mounted) return;
    setState(() => set(v.isEmpty ? null : v));
  }

  Future<void> _quick(Offer o) async {
    final ok = await showQuickEntry(context, widget.api, o);
    if (ok && mounted) {
      showToast(context, 'Eintrag gespeichert.');
      widget.changed.value++;
    }
  }

  /// Flache Liste aus Ueberschriften (String) und Angeboten (Offer).
  List<Object> _rows(List<Offer> shown, {bool headers = true}) {
    final out = <Object>[];
    String? last;
    for (final o in shown) {
      final h = o.special ? 'Special IndY' : o.dayLong;
      if (headers && h != last) {
        out.add(h);
        last = h;
      }
      out.add(o);
    }
    return out;
  }

  Widget _chips() {
    Widget f(String label, String? v, VoidCallback onTap) =>
        GlassChip(label: v ?? label, selected: v != null, icon: AppIcons.chevDown, onTap: onTap);
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: skinPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        children: [
          f('Kürzel', _fT, () => _pickFilter('Kürzel', _fT, _opts((o) => o.teacher), (v) => _fT = v)),
          const SizedBox(width: 8),
          f(
            'Tag',
            _fD,
            () => _pickFilter(
              'Tag',
              _fD,
              _opts((o) => o.day, (a, b) => _dayIdx(a).compareTo(_dayIdx(b))),
              (v) => _fD = v,
            ),
          ),
          const SizedBox(width: 8),
          f(
            'Stunde',
            _fH == null ? null : '$_fH. Std.',
            () => _pickFilter('Stunde', _fH, _opts((o) => '${o.hour}', _byHour), (v) => _fH = v),
          ),
          const SizedBox(width: 8),
          f('Raum', _fR, () => _pickFilter('Raum', _fR, _opts((o) => o.room), (v) => _fR = v)),
          if (_anyFilter) ...[
            const SizedBox(width: 8),
            GlassChip(
              label: 'Zurücksetzen',
              icon: AppIcons.close,
              color: const Color(0xFFFF453A),
              selected: true,
              onTap: () => setState(() => _fT = _fD = _fH = _fR = null),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final shown = _shown;
    final lay = pageLayoutOf(context, 'overview');
    final ordered = lay.opt('specialFirst')
        ? shown
        : [...shown.where((o) => !o.special), ...shown.where((o) => o.special)];
    final rows = _rows(ordered, headers: lay.opt('dayHeaders'));
    final err = _err;
    final cardScale = lay.sizeOf('list');

    Widget center(Widget c) => SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(child: c),
      ),
    );

    final Widget body;
    if (_loading && _all.isEmpty) {
      body = center(const GlassSpinner(radius: 15));
    } else if (err != null && _all.isEmpty) {
      body = center(
        Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.warn, size: 36, color: on.withValues(alpha: 0.5)),
              const SizedBox(height: 10),
              Text(err, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              GlassChip(label: 'Nochmal versuchen', icon: AppIcons.refresh, onTap: _load),
            ],
          ),
        ),
      );
    } else if (rows.isEmpty) {
      body = center(
        Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(AppIcons.search, size: 34, color: on.withValues(alpha: 0.45)),
              const SizedBox(height: 10),
              Text('Keine Treffer', style: TextStyle(fontSize: 16, color: on.withValues(alpha: 0.7))),
            ],
          ),
        ),
      );
    } else {
      body = SliverPadding(
        padding: const EdgeInsets.fromLTRB(14, 4, 14, 4),
        sliver: SliverList.builder(
          itemCount: rows.length,
          itemBuilder: (_, i) {
            final r = rows[i];
            if (r is String) {
              return Constrained(
                maxWidth: 760,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
                  child: Text(
                    r.toUpperCase(),
                    textScaler: TextScaler.linear(MediaQuery.textScalerOf(context).scale(100) / 100 * cardScale),
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, letterSpacing: 1.4, color: accent),
                  ),
                ),
              );
            }
            final o = r as Offer;
            return Constrained(
              maxWidth: 760,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Appear(index: i, child: _card(o, on, lay)),
              ),
            );
          },
        ),
      );
    }

    // Bereiche in der Reihenfolge aus dem Layout-Editor
    Widget section(String id) => switch (id) {
      'header' => SliverToBoxAdapter(
        child: Constrained(
          maxWidth: 760,
          child: scaleText(
            context,
            lay.sizeOf('header'),
            ScreenHeader(
              title: 'Stundenliste',
              subtitle: _all.isEmpty
                  ? null
                  : (_anyFilter ? '${shown.length} von ${_all.length} Angeboten' : '${_all.length} Angebote'),
              trailing: loadPlan(SettingsScope.of(context)).isEmpty
                  ? null
                  : GlassChip(label: 'Woche eintragen', icon: AppIcons.week, selected: true, onTap: _weekRun),
            ),
          ),
        ),
      ),
      'filters' => SliverToBoxAdapter(
        child: Constrained(maxWidth: 760, child: scaleText(context, lay.sizeOf('filters'), _chips())),
      ),
      _ => body,
    };

    return CustomScrollView(
      physics: skinPhysics(always: true),
      slivers: [
        glassRefresh(() => _load(silent: true)),
        for (final id in lay.order)
          if (lay.visible(id)) section(id),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  /// Belegung fuer den naechsten Termin dieses Angebots.
  Widget _occupancy(Offer o, Color fg) {
    final d = o.nextDate;
    if (d == null) return OccupancyBar(count: null, limit: o.slimit, textColor: fg);
    final m = _occ[ymd(d)];
    final label = '${weekdayNames[d.weekday - 1].substring(0, 2)} ${d.day}.${d.month}.';
    final count = m == null ? null : (m[o.occKey] ?? 0);
    final bar = OccupancyBar(count: count, limit: o.slimit, label: label, textColor: fg);
    final full = !o.special && o.slimit > 0 && count != null && count >= o.slimit;
    final watched = BgSync.watching('${ymd(d)}|${o.teacher}|${o.hour}');
    if ((!full && !watched) || LindyNative.ios) return bar; // iPhone: kein Hintergrund-Wecker
    // Volle Stunde: Glocke = Platz-frei-Wecker
    return Row(
      children: [
        Expanded(child: bar),
        const SizedBox(width: 6),
        Pressable(
          scale: 0.85,
          onTap: () => _toggleWatch(o, d),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(
              watched ? AppIcons.bell : AppIcons.bellOff,
              size: 22,
              color: watched ? const Color(0xFFFF9F0A) : fg.withValues(alpha: 0.7),
            ),
          ),
        ),
      ],
    );
  }

  /// LUntis-Hinweis: passt das Angebot in den Stundenplan?
  Widget? _untisChip(Offer o) {
    final d = o.nextDate;
    if (d == null) return null;
    final r = _untis['${ymd(d)}|${o.hour}'];
    if (r == null) return null;
    if (r.$1) {
      return StateChip(label: r.$2 == 'IndY' ? 'IndY laut Stundenplan' : 'Freistunde', color: const Color(0xFF30D158));
    }
    return StateChip(label: 'Kollision: ${r.$2}', color: const Color(0xFFFF9F0A));
  }

  Widget _card(Offer o, Color on, PageLayout lay) {
    final sc = lay.sizeOf('list');
    final showRoom = lay.opt('room');
    final compact = lay.opt('compact');
    final badge = (compact ? 38.0 : 46.0) * sc;
    final fg = o.special ? onAccent(accent) : on;
    final dates = o.special && o.start != null
        ? (o.start == o.end ? dmy(o.start!) : '${dmy(o.start!)} bis ${dmy(o.end ?? '')}')
        : null;
    return Pressable(
      scale: 0.975,
      onTap: () => _quick(o),
      child: FrostCard(
        radius: 26 * sc,
        padding: EdgeInsets.all((compact ? 10 : 14) * sc),
        tint: o.special ? accent : null,
        child: scaleText(
          context,
          sc,
          DefaultTextStyle.merge(
            style: TextStyle(color: fg),
            child: Row(
              children: [
                Container(
                  width: badge,
                  height: badge,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    gradient: o.special
                        ? null
                        : LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color.lerp(accent, Colors.white, 0.2)!, accent],
                          ),
                    color: o.special ? fg.withValues(alpha: 0.16) : null,
                    shadows: lay.opt('badgeGlow') && !o.special
                        ? [BoxShadow(color: accent.withValues(alpha: 0.65), blurRadius: 16, spreadRadius: 1)]
                        : null,
                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(badge * 0.35)),
                  ),
                  child: Text(
                    '${o.hour}',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: o.special ? fg : onAccent(accent),
                    ),
                  ),
                ),
                SizedBox(width: 13 * sc),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lay.opt('fullName') && o.fullname.isNotEmpty ? '${o.teacher} · ${o.fullname}' : o.teacher,
                        style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, letterSpacing: -0.2),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        '${o.special ? '${o.dayLong} · ' : ''}${o.hour}. Stunde${o.room.isEmpty || !showRoom ? '' : ' · ${o.room}'}',
                        style: TextStyle(fontSize: 13.5, color: fg.withValues(alpha: 0.78)),
                      ),
                      if (showRoom && o.area.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(o.area, style: const TextStyle(fontSize: 13.5)),
                        ),
                      if (dates != null)
                        Text(dates, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 12.5)),
                      if (lay.opt('occ')) Padding(padding: const EdgeInsets.only(top: 7), child: _occupancy(o, fg)),
                      if (_untisChip(o) case final chip?) Padding(padding: const EdgeInsets.only(top: 6), child: chip),
                      if (o.consult && lay.opt('consult'))
                        const Padding(
                          padding: EdgeInsets.only(top: 6),
                          child: StateChip(label: 'Sprechstunde', color: Color(0xFFFF453A)),
                        ),
                    ],
                  ),
                ),
                if (lay.opt('plus')) ...[
                  const SizedBox(width: 8),
                  Icon(AppIcons.plusCircle, size: 31 * sc, color: o.special ? fg : accent),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
