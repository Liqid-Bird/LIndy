import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../editor/page_layout.dart';
import 'entry_sheets.dart';
import '../i18n.dart';

class CalendarPage extends StatefulWidget {
  final IndyApi api;
  final Listenable changed; // meldet neue Eintraege von anderen Tabs
  const CalendarPage({super.key, required this.api, required this.changed});
  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  int _dir = 1;
  bool _wave = true; // Einblend-Welle nur beim ersten Aufbau
  Map<String, DayStatus> _st = {};
  bool _loading = true, _check = false;
  String? _err, _flash;
  int _gen = 0; // verwirft veraltete Antworten beim schnellen Blaettern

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

  void _onChanged() {
    if (mounted) _load(silent: true);
  }

  Future<void> _load({bool silent = false}) async {
    final gen = ++_gen;
    final month = _month;
    if (!silent) {
      setState(() {
        _loading = true;
        _err = null;
      });
    }
    try {
      final last = DateTime(month.year, month.month + 1, 0);
      final r = await widget.api.dayStatus(ymd(month), ymd(last));
      if (!mounted || gen != _gen) return;
      setState(() {
        _st = r;
        _err = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted || gen != _gen) return;
      setState(() {
        _err = errorText(e);
        _loading = false;
      });
    }
  }

  void _go(DateTime target) {
    if (target == _month) return;
    Haptic.select();
    setState(() {
      _dir = target.isAfter(_month) ? 1 : -1;
      _wave = false;
      _month = target;
      _st = {};
    });
    _load();
  }

  void _shift(int d) => _go(DateTime(_month.year, _month.month + d));

  void _today() {
    final n = DateTime.now();
    _go(DateTime(n.year, n.month));
  }

  Future<void> _open(DateTime d) async {
    final msg = await showGlassSheet<String>(context, DaySheet(api: widget.api, date: d));
    if (!mounted) return;
    _load(silent: true);
    if (msg == null) return;
    // Bestaetigung: Haken, kurzes Aufleuchten des Tages und ein Glas-Hinweis
    setState(() {
      _flash = ymd(d);
      _check = true;
    });
    showToast(context, msg);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (mounted) setState(() => _check = false);
    });
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) setState(() => _flash = null);
    });
  }

  void _legend() => showGlassSheet(context, const LegendList(), title: 'Legende');

  Widget _slide(Widget child, Animation<double> anim) {
    final incoming = child.key == ValueKey<DateTime>(_month);
    final dx = (incoming ? 1 : -1) * _dir * 0.2;
    return GlassFade(
      opacity: anim,
      child: SlideTransition(
        position: Tween<Offset>(begin: Offset(dx, 0), end: Offset.zero).animate(anim),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final land = MediaQuery.orientationOf(context) == Orientation.landscape;
    final on = Theme.of(context).colorScheme.onSurface;
    final now = DateTime.now();
    final isCurrent = _month.year == now.year && _month.month == now.month;
    final lead = DateTime(_month.year, _month.month, 1).weekday - 1;
    final days = DateTime(_month.year, _month.month + 1, 0).day;
    final rows = ((lead + days) / 7).ceil();
    final today = ymd(now);
    final present = _st.values.toSet().toList()..sort((a, b) => a.index.compareTo(b.index));
    final err = _err;
    final lay = pageLayoutOf(context, 'calendar');
    final weekend = lay.opt('weekend');
    final cols = weekend ? 7 : 5;
    final cellH = (land ? 40.0 : 50.0) * lay.sizeOf('grid');

    Widget grid() {
      final inner = SizedBox(
        width: double.infinity,
        child: Column(
          children: [
            if (lay.opt('weekdays')) ...[
              Row(
                children: [
                  for (var i = 0; i < cols; i++)
                    Expanded(
                      child: Center(
                        child: Text(
                          const ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'][i],
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: on.withValues(alpha: i >= 5 ? 0.45 : 0.78),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
            ],
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 340),
              transitionBuilder: (c, a) => _slide(c, a),
              layoutBuilder: (cur, prev) =>
                  Stack(alignment: Alignment.topCenter, children: [...prev, if (cur != null) cur]),
              child: Column(
                key: ValueKey<DateTime>(_month),
                children: [
                  for (var r = 0; r < rows; r++)
                    Row(
                      children: [
                        for (var c = 0; c < cols; c++) _cell(r, c, r * 7 + c - lead + 1, days, today, cellH, on, lay),
                      ],
                    ),
                ],
              ),
            ),
            const SizedBox(height: 4),
          ],
        ),
      );
      return GestureDetector(
        // Wischen = Monat wechseln
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v < -300) {
            _shift(1);
          } else if (v > 300) {
            _shift(-1);
          }
        },
        child: lay.opt('gridGlass')
            ? GlassPanel(radius: 36, padding: const EdgeInsets.fromLTRB(10, 16, 10, 10), child: inner)
            : Padding(padding: const EdgeInsets.fromLTRB(4, 6, 4, 4), child: inner),
      );
    }

    Widget section(String id) => switch (id) {
      'month' => scaleText(
        context,
        lay.sizeOf('month'),
        Row(
          children: [
            GlassIconButton(icon: AppIcons.chevLeft, onTap: () => _shift(-1)),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 340),
                transitionBuilder: (c, a) => _slide(c, a),
                child: Column(
                  key: ValueKey<DateTime>(_month),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      monthNames[_month.month - 1],
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.6),
                    ),
                    Text(
                      'Indy · ${_month.year}',
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: accent),
                    ),
                  ],
                ),
              ),
            ),
            GlassIconButton(icon: AppIcons.chevRight, onTap: () => _shift(1)),
          ],
        ),
      ),
      'chips' => scaleText(
        context,
        lay.sizeOf('chips'),
        AnimatedSize(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isCurrent) ...[
                GlassChip(label: 'Heute', icon: AppIcons.calendar, onTap: _today),
                const SizedBox(width: 10),
              ],
              GlassChip(label: 'Legende', icon: AppIcons.help, onTap: _legend),
            ],
          ),
        ),
      ),
      'grid' => scaleText(context, lay.sizeOf('grid'), grid()),
      _ => scaleText(
        context,
        lay.sizeOf('legend'),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: present.isEmpty
              ? const SizedBox(width: double.infinity)
              : Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 16,
                  runSpacing: 8,
                  children: [
                    for (final s in present)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 11,
                            height: 11,
                            decoration: ShapeDecoration(
                              color: statusColor(s),
                              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
                            ),
                          ),
                          const SizedBox(width: 7),
                          Text(
                            statusLabel(s),
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: on.withValues(alpha: 0.78),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
        ),
      ),
    };

    return Stack(
      children: [
        SingleChildScrollView(
          physics: skinPhysics(),
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 120),
          child: Constrained(
            maxWidth: 640,
            child: Column(
              children: [
                for (final id in lay.order)
                  if (lay.visible(id)) ...[section(id), SizedBox(height: id == 'month' ? 12 : 14)],
                if (_loading) const Padding(padding: EdgeInsets.only(top: 18), child: GlassSpinner()),
                if (err != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 14),
                    child: FrostCard(
                      radius: 22,
                      child: Column(
                        children: [
                          Text(err, textAlign: TextAlign.center),
                          const SizedBox(height: 12),
                          GlassChip(label: 'Nochmal versuchen', icon: AppIcons.refresh, onTap: _load),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Center(
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: _check ? 1 : 0,
              duration: const Duration(milliseconds: 250),
              child: AnimatedScale(
                scale: _check ? 1 : 0.5,
                duration: const Duration(milliseconds: 520),
                curve: Curves.elasticOut,
                child: Icon(AppIcons.checkCircle, size: 96, color: accent),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _cell(int r, int c, int day, int days, String today, double h, Color on, PageLayout lay) {
    final wave = lay.opt('wave');
    final outline = lay.opt('outline');
    // Zell-Schatten nur mit Animationen (im Performance-Modus sparen sie viel Zeichenarbeit)
    final shadows = lay.opt('cellShadow') && SettingsScope.of(context).fx;
    if (day < 1 || day > days) return Expanded(child: SizedBox(height: h + 6));
    final date = DateTime(_month.year, _month.month, day);
    final key = ymd(date);
    final st = _st[key];
    final color = st == null ? null : statusColor(st);
    final isToday = key == today;
    final cell = TapPulse(
      onTap: st == null ? null : () => _open(date),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
        height: h,
        margin: const EdgeInsets.all(3),
        decoration: ShapeDecoration(
          gradient: color == null || outline
              ? null
              : LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color.lerp(color, Colors.white, 0.22)!, color],
                ),
          color: color != null && outline
              ? color.withValues(alpha: 0.12)
              : (color == null && isToday ? accent.withValues(alpha: 0.2) : null),
          shadows: _flash == key
              ? [BoxShadow(color: accent.withValues(alpha: 0.9), blurRadius: 20, spreadRadius: 3)]
              : (isToday && lay.opt('todayGlow')
                    ? [BoxShadow(color: accent.withValues(alpha: 0.75), blurRadius: 18, spreadRadius: 1)]
                    : (color == null || !shadows || outline
                          ? null
                          : [
                              BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 6, offset: const Offset(0, 2)),
                            ])),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(h * (lay.opt('roundCells') ? 0.5 : 0.36)),
            side: isToday
                ? BorderSide(color: on.withValues(alpha: 0.9), width: 2)
                : (color == null
                      ? BorderSide.none
                      : BorderSide(
                          color: outline ? color : Colors.white.withValues(alpha: 0.35),
                          width: outline ? 2.4 : 1,
                        )),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          '$day',
          style: TextStyle(
            fontSize: 16,
            fontWeight: color == null && !lay.opt('boldNumbers') ? FontWeight.w500 : FontWeight.w800,
            color: color == null
                ? on.withValues(alpha: 0.85)
                : (outline ? Color.lerp(color, on, 0.15) : onAccent(color)),
          ),
        ),
      ),
    );
    // Welle: Tage erscheinen diagonal nacheinander (nur beim ersten Aufbau)
    return Expanded(
      child: _wave && wave ? StaggerIn(delayMs: (r + c) * 45, child: cell) : cell,
    );
  }
}
