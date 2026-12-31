import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../fun/insights.dart';
import '../ui/ui.dart';
import 'profile_model.dart';
import '../i18n.dart';

/// Eine Kennzahl, die als Statistik-Element ins Profil kann.
class StatMetric {
  final String id, name;
  final IconData icon;
  final bool text; // Wert ist ein Wort (z. B. Lieblingslehrer)
  final bool chart; // Diagramm
  final bool progress; // hat von sich aus einen Fortschritt (0..1)
  const StatMetric(this.id, this.name, this.icon, {this.text = false, this.chart = false, this.progress = false});
}

const statMetrics = [
  StatMetric('hours', 'IndY-Stunden', AppIcons.clock),
  StatMetric('quote', 'Abgezeichnet in %', AppIcons.checkCircle, progress: true),
  StatMetric('signed', 'Abgezeichnete Stunden', AppIcons.checkCircle),
  StatMetric('open', 'Noch nicht abgezeichnet', AppIcons.warn),
  StatMetric('week', 'Stunden diese Woche', AppIcons.calendar),
  StatMetric('month', 'Stunden diesen Monat', AppIcons.calendar),
  StatMetric('days', 'Aktive IndY-Tage', AppIcons.calendar),
  StatMetric('streak', 'Längste Serie', AppIcons.bolt),
  StatMetric('curStreak', 'Aktuelle Serie', AppIcons.bolt),
  StatMetric('teachers', 'Verschiedene Lehrer', AppIcons.user),
  StatMetric('favTeacher', 'Lieblingslehrer', AppIcons.star, text: true),
  StatMetric('favSubject', 'Lieblingsfach', AppIcons.star, text: true),
  StatMetric('specials', 'Special IndYs', AppIcons.sparkle),
  StatMetric('events', 'Schulveranstaltungen', AppIcons.sparkle),
  StatMetric('absences', 'Eingetragene Abwesenheiten', AppIcons.absent),
  StatMetric('missing', 'Fehlstunden', AppIcons.absent),
  StatMetric('goal', 'Ziel-Fortschritt (Stunden)', AppIcons.star, progress: true),
  StatMetric('forecast', 'Prognose: Ziel erreicht am', AppIcons.target, text: true),
  StatMetric('byMonth', 'Stunden pro Monat', AppIcons.sliders, chart: true),
  StatMetric('byWeekday', 'Stunden pro Wochentag', AppIcons.sliders, chart: true),
  StatMetric('custom', 'Eigener Wert (frei)', AppIcons.edit, text: true),
];

const statStyleNames = {'tile': 'Kachel', 'big': 'Große Zahl', 'ring': 'Ring', 'bar': 'Balken', 'chart': 'Diagramm'};

StatMetric metricById(Object? id) => statMetrics.firstWhere((m) => m.id == '$id', orElse: () => statMetrics.first);

List<String> stylesFor(StatMetric m) {
  if (m.chart) return const ['chart'];
  if (m.text) return const ['tile', 'big'];
  return const ['tile', 'big', 'ring', 'bar'];
}

String defaultStyle(StatMetric m) => m.chart ? 'chart' : (m.progress ? 'ring' : 'tile');

/// Daten fuer die Statistik-Elemente (aus dem Profil).
class StatData {
  final Map<String, dynamic>? stats;
  final int? missing;
  final Map<String, String> names;
  const StatData({this.stats, this.missing, this.names = const {}});
}

int _i(Map<String, dynamic>? s, String k) => (s?[k] as num?)?.toInt() ?? 0;

MapEntry<String, dynamic>? _top(Object? m) {
  final map = (m as Map?)?.cast<String, dynamic>();
  if (map == null || map.isEmpty) return null;
  return map.entries.reduce((a, b) => ((a.value as num?) ?? 0) >= ((b.value as num?) ?? 0) ? a : b);
}

/// Wert, Zusatzzeile und Fortschritt (0..1) einer Kennzahl.
({String value, String? sub, double? progress}) statValue(StatMetric m, Map<String, dynamic> p, StatData d) {
  final s = d.stats;
  final goalP = (p['goal'] as num?)?.toDouble();
  ({String value, String? sub, double? progress}) n(int v, double defGoal) {
    final g = goalP ?? defGoal;
    return (
      value: '$v',
      sub: goalP != null ? 'Ziel: ${g.round()}' : null,
      progress: g <= 0 ? null : (v / g).clamp(0.0, 1.0),
    );
  }

  if (m.id == 'custom') {
    return (value: '${p['value'] ?? '–'}', sub: null, progress: goalP == null ? null : 0.0);
  }
  if (m.id == 'missing') {
    final v = d.missing;
    if (v == null) return (value: '–', sub: null, progress: null);
    return n(v, 20);
  }
  if (s == null) return (value: '–', sub: null, progress: null);
  final hours = _i(s, 'hours'), signed = _i(s, 'signed');
  final due = (s['due'] as num?)?.toInt() ?? hours;
  switch (m.id) {
    case 'hours':
      return n(hours, 100);
    case 'quote':
      final q = due == 0 ? 0.0 : (signed / due).clamp(0.0, 1.0);
      return (value: '${(q * 100).round()} %', sub: '$signed von $due', progress: q);
    case 'signed':
      return n(signed, hours.toDouble());
    case 'open':
      return n(math.max(0, due - signed), due.toDouble());
    case 'week':
      return n(_i(s, 'week'), 10);
    case 'month':
      return n(_i(s, 'month'), 40);
    case 'days':
      return n(_i(s, 'days'), 60);
    case 'streak':
      return n(_i(s, 'streak'), 20);
    case 'curStreak':
      return n(_i(s, 'curStreak'), 20);
    case 'teachers':
      return n(((s['teachers'] as Map?)?.length ?? 0), 20);
    case 'specials':
      return n(_i(s, 'specials'), hours.toDouble());
    case 'events':
      return n(_i(s, 'events'), hours.toDouble());
    case 'absences':
      return n(_i(s, 'absences'), 20);
    case 'favTeacher':
      final t = _top(s['teachers']);
      if (t == null) return (value: '–', sub: null, progress: null);
      final name = d.names[t.key];
      return (value: t.key, sub: '${name != null ? '$name · ' : ''}${t.value} Std.', progress: null);
    case 'favSubject':
      final t = _top(s['subjects']);
      if (t == null) return (value: '–', sub: null, progress: null);
      return (value: t.key, sub: '${t.value} Std.', progress: null);
    case 'forecast':
      final g = (goalP ?? 100).round();
      if (hours >= g) return (value: 'Geschafft! 🎉', sub: 'Ziel $g Stunden', progress: null);
      final log = logOf(s);
      final d = forecastDate(log, hours, g);
      final rate = weeklyRate(log);
      if (d == null) return (value: '–', sub: 'Ziel $g · noch kein Tempo', progress: null);
      return (
        value: '${d.day}.${d.month}.${d.year % 100}',
        sub: '${rate.toStringAsFixed(1).replaceAll('.', ',')} h/Woche · Ziel $g',
        progress: null,
      );
    case 'goal':
      final g = goalP ?? 100;
      return (
        value: '$hours / ${g.round()}',
        sub: '${(hours / math.max(1, g) * 100).round()} % geschafft',
        progress: (hours / math.max(1, g)).clamp(0.0, 1.0),
      );
  }
  return (value: '–', sub: null, progress: null);
}

const _monthShort = ['Jan', 'Feb', 'Mär', 'Apr', 'Mai', 'Jun', 'Jul', 'Aug', 'Sep', 'Okt', 'Nov', 'Dez'];

/// Ein Statistik-Element in seiner natuerlichen Groesse (siehe statNatural).
class StatView extends StatelessWidget {
  final PItem item;
  final StatData data;
  const StatView({super.key, required this.item, required this.data});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final m = metricById(item.p['m']);
    final style = '${item.p['style'] ?? defaultStyle(m)}';
    final label = ('${item.p['label'] ?? ''}').trim().isEmpty ? m.name : '${item.p['label']}';
    final color = item.p['color'] is num ? Color((item.p['color'] as num).toInt()) : accent;
    final bg = item.p['bg'] != false;
    final v = statValue(m, item.p, data);
    final nat = statNatural(style);

    Widget box(Widget child, {EdgeInsets pad = const EdgeInsets.all(14)}) => Container(
      width: nat.w,
      height: nat.h,
      padding: pad,
      decoration: bg
          ? ShapeDecoration(
              color: on.withValues(alpha: 0.07),
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(color: on.withValues(alpha: 0.14)),
              ),
            )
          : null,
      child: child,
    );
    final small = TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7), fontWeight: FontWeight.w600);

    switch (style) {
      case 'big':
        return box(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  child: Text(
                    v.value,
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -2,
                      color: color,
                      shadows: [Shadow(color: color.withValues(alpha: 0.5), blurRadius: 18)],
                    ),
                  ),
                ),
              ),
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: small),
            ],
          ),
          pad: const EdgeInsets.fromLTRB(12, 6, 12, 10),
        );
      case 'ring':
        return box(
          Column(
            children: [
              RingProgress(
                value: v.progress ?? 0,
                size: 104,
                stroke: 11,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: FittedBox(
                    child: Text(v.value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(label, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis, style: small),
            ],
          ),
          pad: const EdgeInsets.fromLTRB(8, 10, 8, 6),
        );
      case 'bar':
        final pr = v.progress ?? 0;
        return box(
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Icon(m.icon, size: 18, color: color),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: small),
                  ),
                  Text(v.value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 12,
                decoration: ShapeDecoration(
                  color: on.withValues(alpha: 0.12),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(6)),
                ),
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: pr <= 0 ? 0.001 : pr,
                  child: Container(
                    decoration: ShapeDecoration(
                      gradient: LinearGradient(colors: [Color.lerp(color, Colors.white, 0.35)!, color]),
                      shadows: [BoxShadow(color: color.withValues(alpha: 0.5), blurRadius: 8)],
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      case 'chart':
        return box(_chart(m, on, color, label, small));
      default: // Kachel
        return box(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: ShapeDecoration(
                      color: color.withValues(alpha: 0.22),
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(9)),
                    ),
                    child: Icon(m.icon, size: 15, color: color),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: small),
                  ),
                ],
              ),
              const Spacer(),
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(
                  v.value,
                  style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.8),
                ),
              ),
              if (v.sub != null)
                Text(v.sub!, maxLines: 1, overflow: TextOverflow.ellipsis, style: small.copyWith(fontSize: 11.5)),
            ],
          ),
        );
    }
  }

  Widget _chart(StatMetric m, Color on, Color color, String label, TextStyle small) {
    final s = data.stats;
    final bars = <(String, int)>[];
    if (m.id == 'byMonth') {
      final map = (s?['byMonth'] as Map?)?.cast<String, dynamic>() ?? const {};
      final keys = map.keys.toList()..sort();
      for (final k in keys.length > 8 ? keys.sublist(keys.length - 8) : keys) {
        final mi = int.tryParse(k.length >= 7 ? k.substring(5, 7) : '') ?? 1;
        bars.add((_monthShort[(mi - 1).clamp(0, 11)], (map[k] as num?)?.toInt() ?? 0));
      }
    } else {
      final list = (s?['weekday'] as List?) ?? const [];
      const names = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
      for (var i = 0; i < 7; i++) {
        final v = i < list.length ? (list[i] as num?)?.toInt() ?? 0 : 0;
        if (i >= 5 && v == 0) continue;
        bars.add((names[i], v));
      }
    }
    final maxV = bars.isEmpty ? 1 : math.max(1, bars.map((b) => b.$2).reduce(math.max));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: small),
        const SizedBox(height: 8),
        Expanded(
          child: bars.isEmpty
              ? Center(child: Text(s == null ? 'wird berechnet …' : 'Noch keine Daten', style: small))
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (final b in bars)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text('${b.$2}', style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 2),
                              Flexible(
                                child: FractionallySizedBox(
                                  heightFactor: math.max(0.04, b.$2 / maxV),
                                  child: Container(
                                    decoration: ShapeDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [Color.lerp(color, Colors.white, 0.35)!, color],
                                      ),
                                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(6)),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(b.$1, style: TextStyle(fontSize: 10.5, color: on.withValues(alpha: 0.7))),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
