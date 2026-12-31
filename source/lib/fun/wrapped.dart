import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../profile/achievements.dart';
import '../settings.dart';
import '../ui/ui.dart';
import 'grades.dart';
import 'insights.dart';
import 'share_util.dart';
import '../i18n.dart';

/// Alles, was der Rueckblick zeigt, einmal ausgerechnet.
class WrappedData {
  final int hours, signed, due, streak, curStreak, teacherCount, done, total;
  final String season;
  final List<(String, int)> teachers; // Name, Stunden (Top 3)
  final List<(String, int)> subjects; // Fach, Stunden (Top 3)
  final List<(String, int)> months; // "Nov", Stunden
  final int bestMonth; // Index in months, -1 = keiner
  final int bestWeekday; // 0..6, -1 = keiner
  final DateTime? first;
  final String? firstTeacher;
  final DateTime? recordDay;
  final int recordHours;
  final List<Achievement> topAch;
  final (String, String, String) persona; // Emoji, Name, Text
  final String? name;

  WrappedData._({
    required this.hours,
    required this.signed,
    required this.due,
    required this.streak,
    required this.curStreak,
    required this.teacherCount,
    required this.done,
    required this.total,
    required this.season,
    required this.teachers,
    required this.subjects,
    required this.months,
    required this.bestMonth,
    required this.bestWeekday,
    required this.first,
    required this.firstTeacher,
    required this.recordDay,
    required this.recordHours,
    required this.topAch,
    required this.persona,
    required this.name,
  });

  double get quote => due == 0 ? 0 : signed / due;

  factory WrappedData.from(Map<String, dynamic>? s, Map<String, String> names, List<Achievement> ach, String? name) {
    final st = s ?? const <String, dynamic>{};
    int i(String k) => (st[k] as num?)?.toInt() ?? 0;
    String nm(String t) => names[t]?.isNotEmpty == true ? names[t]! : t;
    List<(String, int)> top(Object? m, String Function(String) label, int n) {
      final map = (m as Map?)?.cast<String, dynamic>() ?? const <String, dynamic>{};
      final l = [for (final e in map.entries) (label(e.key), (e.value as num?)?.toInt() ?? 0)]
        ..sort((a, b) => b.$2.compareTo(a.$2));
      return l.take(n).toList();
    }

    final teachers = top(st['teachers'], nm, 3);
    final subjects = top(st['subjects'], (x) => x, 3);
    final bm = ((st['byMonth'] as Map?)?.cast<String, dynamic>() ?? const <String, dynamic>{}).entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final months = [
      for (final e in bm)
        (
          monthNames[(int.tryParse(e.key.length >= 7 ? e.key.substring(5, 7) : '') ?? 1).clamp(1, 12) - 1].substring(
            0,
            3,
          ),
          (e.value as num?)?.toInt() ?? 0,
        ),
    ];
    var best = -1;
    for (var k = 0; k < months.length; k++) {
      if (best < 0 || months[k].$2 > months[best].$2) best = k;
    }
    final wd = (st['weekday'] as List?) ?? const [];
    var bw = -1, bwv = 0;
    for (var k = 0; k < wd.length && k < 7; k++) {
      final v = (wd[k] as num?)?.toInt() ?? 0;
      if (v > bwv) {
        bwv = v;
        bw = k;
      }
    }
    final log = [...logOf(s)]..sort((a, b) => a.d.compareTo(b.d) != 0 ? a.d.compareTo(b.d) : a.h.compareTo(b.h));
    final perDay = <String, int>{};
    for (final e in log) {
      perDay[e.d] = (perDay[e.d] ?? 0) + 1;
    }
    String? recD;
    var recH = 0;
    perDay.forEach((d, h) {
      if (h > recH) {
        recH = h;
        recD = d;
      }
    });
    final firstE = log.isEmpty ? null : log.first;
    final hours = i('hours');
    final unlocked = ach.where((a) => a.unlocked).toList()..sort((a, b) => b.tier.compareTo(a.tier));

    // Persoenlichkeit
    final tc = ((st['teachers'] as Map?) ?? const {}).length;
    final topT = teachers.isEmpty ? null : teachers.first;
    final topS = subjects.isEmpty ? null : subjects.first;
    final due = i('due'), signed = i('signed'), streak = i('streak');
    final (String, String, String) persona;
    if (hours == 0) {
      persona = ('🌱', 'Neuling', 'Dein IndY-Jahr fängt gerade erst an.');
    } else if (topT != null && topT.$2 >= 8 && topT.$2 / hours >= 0.5) {
      persona = ('🤝', 'Treue Seele', 'Über die Hälfte deiner Stunden bei ${topT.$1}. Das ist echte Treue.');
    } else if (tc >= 10) {
      persona = ('🧭', 'Weltenbummler', 'Bei $tc verschiedenen Lehrern. Du kennst wirklich jeden.');
    } else if (topS != null && topS.$2 >= 8 && topS.$2 / hours >= 0.5) {
      persona = ('🎯', 'Fach-Profi', '${topS.$1} ist ganz klar dein Ding.');
    } else if (streak >= 10) {
      persona = ('🤖', 'Maschine', '$streak IndY-Tage am Stück. Pausen sind was für andere.');
    } else if (due >= 20 && signed / due >= 0.95) {
      persona = ('📜', 'Ordnungs-Profi', 'Fast alles abgezeichnet. Dein KV liebt dich.');
    } else if (bw == 0) {
      persona = ('☕', 'Montagsmensch', 'Am liebsten am Montag. Respekt, ehrlich.');
    } else if (bw == 4) {
      persona = ('🐝', 'Freitags-Biene', 'Am meisten am Freitag. Das Wochenende kann warten.');
    } else {
      persona = ('🎨', 'Allrounder', 'Ein bisschen von allem, genau richtig.');
    }

    return WrappedData._(
      hours: hours,
      signed: signed,
      due: due,
      streak: streak,
      curStreak: i('curStreak'),
      teacherCount: tc,
      done: unlocked.length,
      total: ach.length,
      season: seasonLabel(),
      teachers: teachers,
      subjects: subjects,
      months: months,
      bestMonth: best,
      bestWeekday: bw,
      first: firstE?.date,
      firstTeacher: firstE == null || firstE.t.isEmpty ? null : nm(firstE.t.first),
      recordDay: recD == null ? null : DateTime.tryParse(recD!),
      recordHours: recH,
      topAch: unlocked.take(3).toList(),
      persona: persona,
      name: name,
    );
  }
}

/// IndY Wrapped: Rueckblick im Story-Stil, zum Durchtippen und Teilen.
class WrappedPage extends StatefulWidget {
  final WrappedData data;

  /// Zeugnis-Rueckblick aus dem Noten-Rechner statt IndY-Wrapped
  final bool grades;
  const WrappedPage({super.key, required this.data, this.grades = false});
  @override
  State<WrappedPage> createState() => _WrappedPageState();
}

class _Slide {
  final Color c1, c2;
  final Widget Function(BuildContext) build;
  final int seconds;
  const _Slide(this.c1, this.c2, this.build, {this.seconds = 7});
}

class _WrappedPageState extends State<WrappedPage> with TickerProviderStateMixin {
  late final List<_Slide> _slides = _buildSlides();
  late final AnimationController _prog = AnimationController(vsync: this)..addStatusListener(_onStatus);
  late final AnimationController _bg = AnimationController(vsync: this, duration: const Duration(seconds: 14));
  final _cardKey = GlobalKey();
  int _i = 0;
  bool _sharing = false;

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Bewegter Hintergrund nur, wenn Animationen an sind (nicht im Performance-Modus)
    final fx = SettingsScope.of(context).fx;
    if (fx && !_bg.isAnimating) {
      _bg.repeat();
    } else if (!fx) {
      _bg.stop();
    }
  }

  void _start() {
    _prog.duration = Duration(seconds: _slides[_i].seconds);
    _prog.forward(from: 0);
  }

  void _onStatus(AnimationStatus s) {
    if (s == AnimationStatus.completed && _i < _slides.length - 1) _go(1);
  }

  void _go(int d) {
    final n = (_i + d).clamp(0, _slides.length - 1);
    if (n == _i) {
      if (d < 0) _start();
      return;
    }
    Haptic.select();
    setState(() => _i = n);
    _start();
  }

  @override
  void dispose() {
    _prog.dispose();
    _bg.dispose();
    super.dispose();
  }

  Future<void> _share() async {
    if (_sharing) return;
    setState(() => _sharing = true);
    _prog.stop();
    try {
      await shareWidgetImage(
        _cardKey,
        'indy_wrapped.png',
        text: 'Mein IndY Wrapped ${widget.data.season} 🎉',
        pixelRatio: 3.6,
      );
    } catch (e) {
      if (mounted) showToast(context, 'Teilen ging nicht: $e', error: true);
    }
    if (mounted) setState(() => _sharing = false);
  }

  // ---------------- Bausteine ----------------

  static const _white = Colors.white;
  TextStyle _t(double size, {FontWeight w = FontWeight.w800, double a = 1}) => TextStyle(
    fontSize: size,
    fontWeight: w,
    color: _white.withValues(alpha: a),
    height: 1.1,
    letterSpacing: -0.5,
  );

  Widget _in(int order, Widget child) => _Pop(key: ValueKey('$_i-$order'), delay: order * 260, child: child);

  Widget _center(List<Widget> children) => Center(
    child: SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [for (var k = 0; k < children.length; k++) _in(k, children[k])],
      ),
    ),
  );

  Widget _big(int v, {String suffix = ''}) => FittedBox(
    fit: BoxFit.scaleDown,
    alignment: Alignment.centerLeft,
    child: CountUp(
      value: v,
      suffix: suffix,
      style: _t(120, w: FontWeight.w900),
    ),
  );

  Widget _rankRow(int rank, String label, int value) => Padding(
    padding: const EdgeInsets.only(top: 10),
    child: Row(
      children: [
        SizedBox(width: 40, child: Text('#$rank', style: _t(22, a: 0.7))),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _t(22, w: FontWeight.w700),
          ),
        ),
        Text('$value h', style: _t(22, a: 0.85)),
      ],
    ),
  );

  // ---------------- Folien ----------------

  /// Zeugnis-Rueckblick: Schnitt, bestes Fach, Einser, Verbesserung
  List<_Slide> _gradeSlides() {
    final subs = Grades.subjects.value.where((s) => s.grades.isNotEmpty).toList();
    final n = DateTime.now();
    final term = n.month >= 2 && n.month <= 8 ? 'Sommersemester ${n.year}' : 'Wintersemester';
    if (subs.isEmpty) {
      return [
        _Slide(
          const Color(0xFF30C55A),
          const Color(0xFF0A84FF),
          (c) => _center([
            const Text('📒', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 20),
            Text('Noch kein Rückblick', style: _t(40)),
            const SizedBox(height: 12),
            Text('Trag im Noten-Rechner ein paar Noten ein.', style: _t(20, w: FontWeight.w600, a: 0.85)),
          ]),
        ),
      ];
    }
    final ranked = [...subs]..sort((a, b) => Grades.avg(a)!.compareTo(Grades.avg(b)!));
    final avg = Grades.overall(subs)!;
    final all = [for (final s in subs) ...s.grades];
    final ones = all.where((g) => g.v <= 1).length;
    final sas = all.where((g) => g.kind == 0).length;
    // groesste Verbesserung: Schnitt jetzt gegen Schnitt ohne die letzte Note
    GradeSubject? up;
    var upBy = 0.0;
    for (final s in subs.where((s) => s.grades.length >= 2)) {
      final before = Grades.avg(GradeSubject(s.name, grades: s.grades.sublist(0, s.grades.length - 1)))!;
      final d = before - Grades.avg(s)!;
      if (d > upBy) {
        upBy = d;
        up = s;
      }
    }
    final great = avg <= 1.5 && subs.every((s) => Grades.avg(s)! < 2.5);
    Widget gradeRow(int rank, GradeSubject s) => Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          SizedBox(width: 40, child: Text('#$rank', style: _t(22, a: 0.7))),
          Expanded(
            child: Text(
              s.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _t(22, w: FontWeight.w700),
            ),
          ),
          Text('Ø ${Grades.avgLabel(Grades.avg(s)!)}', style: _t(22, a: 0.85)),
        ],
      ),
    );
    return [
      _Slide(
        const Color(0xFF30C55A),
        const Color(0xFF0A84FF),
        (c) => _center([
          const Text('📜', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 20),
          Text('Dein Zeugnis-\nRückblick', style: _t(44)),
          Text(term, style: _t(28, a: 0.6)),
        ]),
      ),
      _Slide(
        const Color(0xFF0A84FF),
        const Color(0xFF5E5CE6),
        (c) => _center([
          Text('Dein Gesamtschnitt', style: _t(26, w: FontWeight.w700, a: 0.85)),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text('Ø ${Grades.avgLabel(avg)}', style: _t(110, w: FontWeight.w900)),
          ),
          Text(
            'über ${subs.length} ${subs.length == 1 ? 'Fach' : 'Fächer'} und ${all.length} Noten',
            style: _t(22, w: FontWeight.w600, a: 0.85),
          ),
        ]),
      ),
      _Slide(
        const Color(0xFFFF9F0A),
        const Color(0xFFFF375F),
        (c) => _center([
          Text('Dein stärkstes Fach', style: _t(26, w: FontWeight.w700, a: 0.85)),
          const SizedBox(height: 8),
          Text(ranked.first.name, style: _t(48)),
          Text('Ø ${Grades.avgLabel(Grades.avg(ranked.first)!)}', style: _t(34, a: 0.8)),
          const SizedBox(height: 22),
          for (final (k, s) in ranked.take(3).indexed) gradeRow(k + 1, s),
        ]),
      ),
      _Slide(
        const Color(0xFF34C759),
        const Color(0xFF00C3D0),
        (c) => _center([
          const Text('🥇', style: TextStyle(fontSize: 80)),
          _big(ones),
          Text(ones == 1 ? 'Einser' : 'Einser', style: _t(34)),
          const SizedBox(height: 10),
          Text(
            'und $sas ${sas == 1 ? 'Schularbeit' : 'Schularbeiten'} geschrieben',
            style: _t(22, w: FontWeight.w600, a: 0.85),
          ),
        ]),
      ),
      if (up != null)
        _Slide(
          const Color(0xFFCB30E0),
          const Color(0xFF6155F5),
          (c) => _center([
            const Text('📈', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 16),
            Text('Am meisten verbessert', style: _t(26, w: FontWeight.w700, a: 0.85)),
            Text(up!.name, style: _t(46)),
            Text(
              'um ${upBy.toStringAsFixed(2).replaceAll('.', ',')} Noten mit der letzten Note',
              style: _t(22, w: FontWeight.w600, a: 0.85),
            ),
          ]),
        ),
      _Slide(
        const Color(0xFF5E5CE6),
        const Color(0xFFFF375F),
        (c) => _center([
          Text(great ? '🏆' : '🎉', style: const TextStyle(fontSize: 80)),
          const SizedBox(height: 20),
          Text(great ? 'Ausgezeichneter Erfolg in Reichweite!' : 'Geschafft!', style: _t(42)),
          const SizedBox(height: 12),
          Text(
            great
                ? 'Schnitt 1,5 oder besser und kein Fach schlechter als 2.'
                : 'Genieß die freie Zeit – du hast sie dir verdient.',
            style: _t(20, w: FontWeight.w600, a: 0.85),
          ),
        ]),
      ),
    ];
  }

  List<_Slide> _buildSlides() {
    if (widget.grades) return _gradeSlides();
    final d = widget.data;
    if (d.hours == 0) {
      return [
        _Slide(
          const Color(0xFF5E5CE6),
          const Color(0xFFFF375F),
          (c) => _center([
            const Text('🌱', style: TextStyle(fontSize: 80)),
            const SizedBox(height: 20),
            Text('Noch kein Rückblick', style: _t(40)),
            const SizedBox(height: 12),
            Text(
              'Trag ein paar IndY-Stunden ein, dann gibt es hier dein Wrapped.',
              style: _t(20, w: FontWeight.w600, a: 0.85),
            ),
          ]),
        ),
      ];
    }
    final out = <_Slide>[
      _Slide(
        const Color(0xFF5E5CE6),
        const Color(0xFFFF375F),
        (c) => _center([
          const Text('🎬', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 20),
          Text(d.name == null ? 'Dein IndY-Jahr' : '${d.name},\ndein IndY-Jahr', style: _t(44)),
          Text(d.season, style: _t(44, a: 0.6)),
          const SizedBox(height: 18),
          Text(
            'Tippe rechts für weiter, links für zurück. Gedrückt halten pausiert.',
            style: _t(17, w: FontWeight.w600, a: 0.8),
          ),
        ]),
        seconds: 5,
      ),
      _Slide(const Color(0xFF0A84FF), const Color(0xFF40C8E0), (c) {
        final min = d.hours * 50;
        final movies = (min / 120).floor();
        return _center([
          Text('Du warst', style: _t(32, a: 0.85)),
          _big(d.hours),
          Text('Stunden im IndY', style: _t(32)),
          const SizedBox(height: 22),
          Text('Das sind $min Minuten. Genug für $movies Filme 🍿', style: _t(20, w: FontWeight.w600, a: 0.85)),
        ]);
      }),
      if (d.first != null)
        _Slide(
          const Color(0xFF30D158),
          const Color(0xFF0F766E),
          (c) => _center([
            const Text('🗓️', style: TextStyle(fontSize: 70)),
            const SizedBox(height: 16),
            Text('Alles begann am', style: _t(26, a: 0.85)),
            Text(fmtDate(d.first!), style: _t(38)),
            if (d.firstTeacher != null) Text('bei ${d.firstTeacher}', style: _t(26, a: 0.85)),
            if (d.recordDay != null && d.recordHours > 1) ...[
              const SizedBox(height: 34),
              Text('Dein Rekord-Tag', style: _t(22, a: 0.75)),
              Text('${d.recordHours} Stunden am ${fmtDate(d.recordDay!)}', style: _t(26)),
            ],
          ]),
        ),
      if (d.teachers.isNotEmpty)
        _Slide(
          const Color(0xFFFF9F0A),
          const Color(0xFFFF453A),
          (c) => _center([
            Text('Deine Nr. 1', style: _t(28, a: 0.85)),
            const SizedBox(height: 6),
            Text(d.teachers.first.$1, style: _t(46)),
            const SizedBox(height: 8),
            Text('${d.teachers.first.$2} Stunden zusammen verbracht', style: _t(22, w: FontWeight.w700, a: 0.9)),
            const SizedBox(height: 26),
            for (var k = 1; k < d.teachers.length; k++) _rankRow(k + 1, d.teachers[k].$1, d.teachers[k].$2),
            const SizedBox(height: 18),
            Text('Insgesamt bei ${d.teacherCount} Lehrern', style: _t(18, w: FontWeight.w600, a: 0.75)),
          ]),
        ),
      if (d.subjects.isNotEmpty)
        _Slide(
          const Color(0xFF3634A3),
          const Color(0xFF0A84FF),
          (c) => _center([
            Text('Dein Fach', style: _t(28, a: 0.85)),
            const SizedBox(height: 6),
            Text(d.subjects.first.$1, style: _t(64, w: FontWeight.w900)),
            Text('${d.subjects.first.$2} Stunden', style: _t(24, w: FontWeight.w700, a: 0.9)),
            const SizedBox(height: 22),
            for (var k = 1; k < d.subjects.length; k++) _rankRow(k + 1, d.subjects[k].$1, d.subjects[k].$2),
          ]),
        ),
      _Slide(
        const Color(0xFFFF453A),
        const Color(0xFFFF9F0A),
        (c) => _center([
          const Text('🔥', style: TextStyle(fontSize: 80)),
          const SizedBox(height: 10),
          _big(d.streak),
          Text('IndY-Tage am Stück', style: _t(32)),
          const SizedBox(height: 14),
          Text(
            d.curStreak > 0 ? 'Gerade läuft eine Serie von ${d.curStreak} Tagen.' : 'Zeit für eine neue Serie!',
            style: _t(20, w: FontWeight.w600, a: 0.85),
          ),
        ]),
      ),
      if (d.months.isNotEmpty)
        _Slide(
          const Color(0xFF0F766E),
          const Color(0xFF30D158),
          (c) => _center([
            Text('Dein stärkster Monat', style: _t(26, a: 0.85)),
            Text(
              d.bestMonth < 0 ? '-' : '${d.months[d.bestMonth].$1}: ${d.months[d.bestMonth].$2} Stunden',
              style: _t(38),
            ),
            const SizedBox(height: 24),
            _MonthBars(months: d.months, best: d.bestMonth),
            if (d.bestWeekday >= 0) ...[
              const SizedBox(height: 26),
              Text('Und dein IndY-Tag ist der', style: _t(22, a: 0.85)),
              Text(weekdayNames[d.bestWeekday], style: _t(40)),
            ],
          ]),
        ),
      _Slide(
        const Color(0xFFB8860B),
        const Color(0xFFFFC83D),
        (c) => _center([
          const Text('🖋️', style: TextStyle(fontSize: 70)),
          const SizedBox(height: 10),
          _big((d.quote * 100).round(), suffix: ' %'),
          Text('abgezeichnet', style: _t(32)),
          const SizedBox(height: 14),
          Text(
            '${d.signed} von ${d.due} Stunden haben schon eine Unterschrift.',
            style: _t(20, w: FontWeight.w600, a: 0.85),
          ),
        ]),
      ),
      if (d.total > 0)
        _Slide(
          const Color(0xFFFF2D55),
          const Color(0xFFAF52DE),
          (c) => _center([
            _big(d.done),
            Text('Erfolge freigeschaltet', style: _t(32)),
            Text('von ${d.total}', style: _t(22, a: 0.7)),
            const SizedBox(height: 24),
            if (d.topAch.isNotEmpty)
              Wrap(
                spacing: 6,
                children: [
                  for (final a in d.topAch)
                    DefaultTextStyle.merge(
                      style: const TextStyle(color: Colors.white),
                      child: Theme(
                        data: Theme.of(c)
                            .copyWith(colorScheme: Theme.of(c).colorScheme.copyWith(onSurface: Colors.white)),
                        child: AchievementBadge(a: a),
                      ),
                    ),
                ],
              ),
          ]),
        ),
      _Slide(
        const Color(0xFF40C8E0),
        const Color(0xFF5E5CE6),
        (c) => _center([
          Text('Dein IndY-Typ', style: _t(28, a: 0.85)),
          const SizedBox(height: 18),
          Text(d.persona.$1, style: const TextStyle(fontSize: 96)),
          const SizedBox(height: 8),
          Text(d.persona.$2, style: _t(50, w: FontWeight.w900)),
          const SizedBox(height: 10),
          Text(d.persona.$3, style: _t(21, w: FontWeight.w600, a: 0.9)),
        ]),
      ),
      _Slide(
        const Color(0xFF111122),
        const Color(0xFF3A1C71),
        (c) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _in(
                0,
                RepaintBoundary(
                  key: _cardKey,
                  child: _ShareCard(data: d),
                ),
              ),
              const SizedBox(height: 22),
              _in(
                1,
                SizedBox(
                  width: 300,
                  child: GlassButton(
                    label: 'Als Bild teilen',
                    icon: AppIcons.share,
                    loading: _sharing,
                    onPressed: _share,
                  ),
                ),
              ),
            ],
          ),
        ),
        seconds: 30,
      ),
    ];
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final fx = SettingsScope.of(context).fx;
    final s = _slides[_i];
    final pad = MediaQuery.paddingOf(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapUp: (e) => _go(e.localPosition.dx < MediaQuery.sizeOf(context).width / 3 ? -1 : 1),
        onLongPressStart: (_) => _prog.stop(),
        onLongPressEnd: (_) => _prog.forward(),
        onVerticalDragEnd: (e) {
          if ((e.primaryVelocity ?? 0) > 600) Navigator.pop(context);
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedBuilder(
              animation: _bg,
              builder: (_, __) {
                final a = fx ? _bg.value * 2 * math.pi : 0.0;
                return TweenAnimationBuilder<Color?>(
                  tween: ColorTween(end: s.c1),
                  duration: const Duration(milliseconds: 600),
                  builder: (_, c1, __) => TweenAnimationBuilder<Color?>(
                    tween: ColorTween(end: s.c2),
                    duration: const Duration(milliseconds: 600),
                    builder: (_, c2, __) => DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment(math.cos(a), math.sin(a)),
                          end: Alignment(-math.cos(a), -math.sin(a)),
                          colors: [c1 ?? s.c1, c2 ?? s.c2],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
            // dezente Lichtpunkte
            if (fx) IgnorePointer(child: CustomPaint(painter: _Sparkles(_bg))),
            Padding(
              padding: EdgeInsets.only(top: pad.top + 40, bottom: pad.bottom + 20),
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: fx ? 380 : 0),
                child: KeyedSubtree(key: ValueKey(_i), child: s.build(context)),
              ),
            ),
            // Fortschritt oben
            Positioned(
              left: 12,
              right: 12,
              top: pad.top + 10,
              child: AnimatedBuilder(
                animation: _prog,
                builder: (_, __) => Row(
                  children: [
                    for (var k = 0; k < _slides.length; k++)
                      Expanded(
                        child: Container(
                          height: 4,
                          margin: const EdgeInsets.symmetric(horizontal: 2),
                          decoration: ShapeDecoration(
                            color: Colors.white.withValues(alpha: 0.3),
                            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(2)),
                          ),
                          alignment: Alignment.centerLeft,
                          child: FractionallySizedBox(
                            widthFactor: k < _i ? 1 : (k == _i ? _prog.value : 0),
                            child: Container(
                              decoration: ShapeDecoration(
                                color: Colors.white,
                                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(2)),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Positioned(
              right: 10,
              top: pad.top + 20,
              child: IconButton(
                icon: const Icon(AppIcons.close, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Einblenden mit Verzoegerung (spielt bei jeder Folie neu ab).
class _Pop extends StatefulWidget {
  final int delay;
  final Widget child;
  const _Pop({super.key, required this.delay, required this.child});
  @override
  State<_Pop> createState() => _PopState();
}

class _PopState extends State<_Pop> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 520));
  late final CurvedAnimation _a = CurvedAnimation(parent: _c, curve: Curves.easeOutBack);

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _a.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _a,
    builder: (_, child) => Opacity(
      opacity: _c.value,
      child: Transform.translate(offset: Offset(0, 26 * (1 - _a.value)), child: child),
    ),
    child: widget.child,
  );
}

class _MonthBars extends StatelessWidget {
  final List<(String, int)> months;
  final int best;
  const _MonthBars({required this.months, required this.best});
  @override
  Widget build(BuildContext context) {
    final maxV = months.fold<int>(1, (m, e) => math.max(m, e.$2));
    return SizedBox(
      height: 150,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var k = 0; k < months.length; k++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 3),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: months[k].$2 / maxV),
                      duration: Duration(milliseconds: 700 + k * 90),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => Container(
                        height: 4 + 110 * v,
                        decoration: ShapeDecoration(
                          color: Colors.white.withValues(alpha: k == best ? 1 : 0.45),
                          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(6)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      months[k].$1,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Sparkles extends CustomPainter {
  final Animation<double> t;
  _Sparkles(this.t) : super(repaint: t);
  @override
  void paint(Canvas canvas, Size size) {
    final r = math.Random(7);
    final p = Paint();
    for (var k = 0; k < 26; k++) {
      final x = r.nextDouble() * size.width;
      final y0 = r.nextDouble() * size.height;
      final sp = 0.3 + r.nextDouble();
      final y = (y0 - t.value * size.height * sp) % size.height;
      final a = 0.15 + 0.35 * (0.5 + 0.5 * math.sin(t.value * 2 * math.pi * 3 + k));
      p.color = Colors.white.withValues(alpha: a);
      canvas.drawCircle(Offset(x, y), 1.2 + r.nextDouble() * 2.2, p);
    }
  }

  @override
  bool shouldRepaint(_Sparkles old) => false;
}

/// Die Karte zum Teilen (9:16, wird als Bild gespeichert).
class _ShareCard extends StatelessWidget {
  final WrappedData data;
  const _ShareCard({required this.data});

  @override
  Widget build(BuildContext context) {
    final d = data;
    TextStyle t(double s, {FontWeight w = FontWeight.w800, double a = 1}) => TextStyle(
      fontSize: s,
      fontWeight: w,
      color: Colors.white.withValues(alpha: a),
      height: 1.1,
    );
    Widget row(String label, String value) => Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label.toUpperCase(), style: t(10, w: FontWeight.w700, a: 0.65).copyWith(letterSpacing: 1.2)),
          Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: t(19)),
        ],
      ),
    );
    return Container(
      width: 300,
      height: 533,
      padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFF375F), Color(0xFF5E5CE6), Color(0xFF0A84FF)],
        ),
        shadows: const [BoxShadow(color: Color(0x66000000), blurRadius: 30, offset: Offset(0, 10))],
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(28)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('IndY Wrapped', style: t(15, a: 0.85)),
          Text(d.season, style: t(28)),
          const Spacer(),
          Text('${d.hours}', style: t(84, w: FontWeight.w900)),
          Text('Stunden im IndY', style: t(18, a: 0.9)),
          const SizedBox(height: 6),
          if (d.teachers.isNotEmpty) row('Nr. 1 Lehrer', '${d.teachers.first.$1} · ${d.teachers.first.$2} h'),
          if (d.subjects.isNotEmpty) row('Lieblingsfach', d.subjects.first.$1),
          row('Längste Serie', '${d.streak} Tage'),
          row('Erfolge', '${d.done} von ${d.total}'),
          const Spacer(),
          Row(
            children: [
              Text(d.persona.$1, style: const TextStyle(fontSize: 34)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Mein IndY-Typ', style: t(10, w: FontWeight.w700, a: 0.65)),
                    Text(d.persona.$2, style: t(20)),
                  ],
                ),
              ),
              Text('LIndy', style: t(13, a: 0.7)),
            ],
          ),
        ],
      ),
    );
  }
}

/// Karte fuers Profil (natuerliche Groesse 352 x 84), oeffnet den Rueckblick.
class WrappedCard extends StatelessWidget {
  final VoidCallback? onTap;
  final String season;
  const WrappedCard({super.key, required this.onTap, required this.season});
  @override
  Widget build(BuildContext context) => Pressable(
    onTap: onTap,
    child: Container(
      width: 352,
      height: 84,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: ShapeDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFFF375F), Color(0xFF5E5CE6), Color(0xFF0A84FF)]),
        shadows: [BoxShadow(color: const Color(0xFF5E5CE6).withValues(alpha: 0.4), blurRadius: 16)],
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(24)),
      ),
      child: Row(
        children: [
          const Text('🎬', style: TextStyle(fontSize: 30)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'IndY Wrapped',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Colors.white),
                ),
                Text(
                  'Dein Rückblick $season',
                  style: TextStyle(fontSize: 13, color: Colors.white.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
          const Icon(AppIcons.chevRight, size: 18, color: Colors.white),
        ],
      ),
    ),
  );
}
