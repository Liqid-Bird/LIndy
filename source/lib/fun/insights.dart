import 'dart:math' as math;

import 'package:flutter/foundation.dart';

import '../api/indy_api.dart';

/// Eine gezaehlte IndY-Stunde aus dem Statistik-Protokoll (computeStats v4).
class LogEntry {
  final String d; // yyyy-mm-dd
  final int h; // Stunde
  final List<String> t; // Lehrer-IDs
  final String? s; // Fach
  final int g; // 1 abgezeichnet, 0 offen, 2 heute, 3 Lehrer abwesend
  final String k; // n normal, s special, e Schulveranstaltung
  final String? a; // Taetigkeit (ab Statistik v6)
  final DateTime date;
  LogEntry(this.d, this.h, this.t, this.s, this.g, this.k, [this.a]) : date = DateTime.tryParse(d) ?? DateTime(2000);
  bool get signed => g == 1;
}

Object? _logKey;
List<LogEntry> _logVal = [];

/// Protokoll aus der Statistik (fuer dieselbe Statistik nur einmal ausgelesen).
List<LogEntry> logOf(Map<String, dynamic>? stats) {
  if (stats != null && identical(stats, _logKey)) return _logVal;
  final out = _readLog(stats);
  if (stats != null) {
    _logKey = stats;
    _logVal = out;
  }
  return out;
}

List<LogEntry> _readLog(Map<String, dynamic>? stats) {
  final raw = stats?['log'];
  if (raw is! List) return <LogEntry>[];
  final out = <LogEntry>[];
  for (final e in raw) {
    if (e is! Map) continue;
    out.add(
      LogEntry(
        '${e['d'] ?? ''}',
        (e['h'] as num?)?.toInt() ?? 0,
        [for (final t in (e['t'] as List? ?? const [])) '$t'],
        e['s'] as String?,
        (e['g'] as num?)?.toInt() ?? 0,
        '${e['k'] ?? 'n'}',
        e['a'] as String?,
      ),
    );
  }
  return out;
}

DateTime mondayOf(DateTime d) => DateTime(d.year, d.month, d.day - (d.weekday - 1));

/// ISO-Kalenderwoche als Schluessel, z. B. "2026-W48".
String weekKey(DateTime d) {
  // in UTC rechnen, damit die Sommerzeit keine Tage verschluckt
  final u = DateTime.utc(d.year, d.month, d.day);
  final thursday = u.add(Duration(days: 4 - u.weekday));
  final jan4 = DateTime.utc(thursday.year, 1, 4);
  final week1 = jan4.subtract(Duration(days: jan4.weekday - 1));
  final week = 1 + thursday.difference(week1).inDays ~/ 7;
  return '${thursday.year}-W${week.toString().padLeft(2, '0')}';
}

/// Beginn des Schuljahres (1. September), in dem [d] liegt.
DateTime schoolYearStart(DateTime d) => DateTime(d.month >= 9 ? d.year : d.year - 1, 9, 1);

/// Letzter Schultag in Niederoesterreich (Ostregion): Die Sommerferien beginnen am Samstag
/// zwischen 28. Juni und 4. Juli, der letzte Schultag ist der Freitag davor
/// (z. B. 27.6.2025, 3.7.2026, 2.7.2027).
DateTime lastSchoolDayNoe(int year) {
  var d = DateTime(year, 6, 28);
  while (d.weekday != DateTime.saturday) {
    d = DateTime(d.year, d.month, d.day + 1);
  }
  return DateTime(d.year, d.month, d.day - 1);
}

/// IndY Wrapped gibt es nur zum Schulschluss: ab dem letzten Schultag bis Ende August.
bool wrappedAvailable([DateTime? now]) {
  final n = now ?? DateTime.now();
  final day = DateTime(n.year, n.month, n.day);
  return n.month <= 8 && !day.isBefore(lastSchoolDayNoe(n.year));
}

/// Wird hochgezaehlt, wenn Wrapped von aussen geoeffnet werden soll (Hinweis, Benachrichtigung).
final wrappedRequest = ValueNotifier<int>(0);

/// Schuljahr als Text, z. B. "2026/27".
String seasonLabel([DateTime? d]) {
  final y = schoolYearStart(d ?? DateTime.now()).year;
  return '$y/${((y + 1) % 100).toString().padLeft(2, '0')}';
}

/// Stunden pro Woche im Schnitt (nur Wochen seit der ersten Stunde, ohne Juli/August).
double weeklyRate(List<LogEntry> log, {DateTime? now}) {
  if (log.isEmpty) return 0;
  final n = now ?? DateTime.now();
  final first = log.map((e) => e.date).reduce((a, b) => a.isBefore(b) ? a : b);
  final days = n.difference(mondayOf(first)).inDays;
  final weeks = math.max(1.0, days / 7.0);
  return log.length / weeks;
}

/// Prognose: wann wird [goal] bei gleichem Tempo erreicht? null = schon erreicht oder kein Tempo.
DateTime? forecastDate(List<LogEntry> log, int hours, int goal, {DateTime? now}) {
  if (hours >= goal) return null;
  // Tempo der letzten 6 Wochen, sonst des ganzen Jahres
  final n = now ?? DateTime.now();
  final since = n.subtract(const Duration(days: 42));
  final recent = log.where((e) => e.date.isAfter(since)).length;
  var rate = recent / 6.0;
  if (rate < 0.2) rate = weeklyRate(log, now: n);
  if (rate <= 0.01) return null;
  final weeksLeft = (goal - hours) / rate;
  var d = n.add(Duration(days: (weeksLeft * 7).ceil()));
  // Sommerferien ueberspringen
  if (d.month == 7 || d.month == 8)
    d = DateTime(d.year, 9, 1).add(Duration(days: d.difference(DateTime(d.year, 7, 1)).inDays));
  return d;
}

String fmtDate(DateTime d) => '${d.day}. ${monthNames[d.month - 1]} ${d.year}';

/// Erstes Auftreten jedes Lehrers.
Map<String, DateTime> firstSeen(List<LogEntry> log) {
  final out = <String, DateTime>{};
  for (final e in log) {
    for (final t in e.t) {
      final c = out[t];
      if (c == null || e.date.isBefore(c)) out[t] = e.date;
    }
  }
  return out;
}

/// Erstes Datum je Fach (fuer "neues Fach").
Map<String, DateTime> firstSubject(List<LogEntry> log) {
  final out = <String, DateTime>{};
  for (final e in log) {
    final s = e.s;
    if (s == null || s.isEmpty) continue;
    final c = out[s];
    if (c == null || e.date.isBefore(c)) out[s] = e.date;
  }
  return out;
}

/// Kennzahlen einer Schulwoche (eintragen geht nur Montag bis Freitag).
class WeekFacts {
  final int hours, days, teachers, newTeachers, subjects, newSubjects, signed, specials, mornings, maxDay;
  const WeekFacts({
    this.hours = 0,
    this.days = 0,
    this.teachers = 0,
    this.newTeachers = 0,
    this.subjects = 0,
    this.newSubjects = 0,
    this.signed = 0,
    this.specials = 0,
    this.mornings = 0,
    this.maxDay = 0,
  });
}

WeekFacts weekFacts(List<LogEntry> log, DateTime monday) {
  final end = monday.add(const Duration(days: 7));
  final w = log.where((e) => !e.date.isBefore(monday) && e.date.isBefore(end)).toList();
  final first = firstSeen(log);
  final firstSub = firstSubject(log);
  final teachers = {for (final e in w) ...e.t};
  final subjects = {
    for (final e in w)
      if (e.s != null && e.s!.isNotEmpty) e.s!,
  };
  final perDay = <String, int>{};
  for (final e in w) {
    perDay[e.d] = (perDay[e.d] ?? 0) + 1;
  }
  return WeekFacts(
    hours: w.length,
    days: perDay.length,
    teachers: teachers.length,
    newTeachers: teachers.where((t) {
      final f = first[t];
      return f != null && !f.isBefore(monday) && f.isBefore(end);
    }).length,
    subjects: subjects.length,
    newSubjects: subjects.where((s) {
      final f = firstSub[s];
      return f != null && !f.isBefore(monday) && f.isBefore(end);
    }).length,
    signed: w.where((e) => e.signed).length,
    specials: w.where((e) => e.k == 's').length,
    mornings: w.where((e) => e.h <= 3).length,
    maxDay: perDay.values.fold(0, math.max),
  );
}
