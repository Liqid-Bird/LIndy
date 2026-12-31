import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../native.dart';
import '../settings.dart';
import '../websync.dart';

/// Noten-Rechner (nur auf dem Handy gespeichert, laeuft mit dem Backup mit).
/// Oesterreichische Noten 1-5 mit Zwischennoten (1-2 = 1,5 ...). Schularbeiten zaehlen mehrfach.
class Grade {
  final double v; // 1.0 .. 5.0 in halben Schritten
  final int kind; // 0 Schularbeit, 1 Test, 2 Muendlich, 3 Mitarbeit
  final String date; // yyyy-mm-dd
  final String note;
  const Grade(this.v, this.kind, this.date, [this.note = '']);

  Map<String, dynamic> toJson() => {'v': v, 'k': kind, 'd': date, if (note.isNotEmpty) 'x': note};
  static Grade fromJson(Map<String, dynamic> j) =>
      Grade((j['v'] as num).toDouble(), (j['k'] as num?)?.toInt() ?? 1, '${j['d'] ?? ''}', '${j['x'] ?? ''}');
}

class GradeSubject {
  String name;
  double target; // gewuenschter Schnitt
  final List<Grade> grades;
  GradeSubject(this.name, {this.target = 2.0, List<Grade>? grades}) : grades = grades ?? [];

  Map<String, dynamic> toJson() => {
    'n': name,
    't': target,
    'g': [for (final g in grades) g.toJson()],
  };
  static GradeSubject fromJson(Map<String, dynamic> j) => GradeSubject(
    '${j['n']}',
    target: (j['t'] as num?)?.toDouble() ?? 2.0,
    grades: [for (final g in (j['g'] as List? ?? const [])) Grade.fromJson(Map<String, dynamic>.from(g as Map))],
  );
}

/// Ergebnis von "Was brauche ich?"
enum NeedKind { safe, need, impossible }

class GradeNeed {
  final NeedKind kind;
  final double grade; // schlechteste Note, die noch reicht (bei need)
  const GradeNeed(this.kind, [this.grade = 0]);
}

class Grades {
  static const _key = 'grades_v1', _keyW = 'grades_sa_weight';
  static const kinds = ['Schularbeit', 'Test', 'Mündlich', 'Mitarbeit'];
  static const kindsShort = ['SA', 'T', 'M', 'MA'];

  /// alle Faecher; aendert sich -> Start-Tab und Noten-Seite bauen neu
  static final ValueNotifier<List<GradeSubject>> subjects = ValueNotifier([]);

  /// wie oft eine Schularbeit zaehlt (1-3)
  static final ValueNotifier<int> saWeight = ValueNotifier(2);
  static bool _loaded = false;

  static Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    final p = await SharedPreferences.getInstance();
    saWeight.value = p.getInt(_keyW) ?? 2;
    final raw = p.getString(_key);
    if (raw == null) return;
    try {
      subjects.value = [
        for (final s in jsonDecode(raw) as List) GradeSubject.fromJson(Map<String, dynamic>.from(s as Map)),
      ];
    } catch (_) {}
  }

  static Future<void> _save() async {
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode([for (final s in subjects.value) s.toJson()]));
    await p.setInt(_keyW, saWeight.value);
    WebSync.touch('grades');
    WebSync.touch('saw');
  }

  /// Neu aus dem Speicher lesen (nach dem Abgleich mit LIndy Web).
  static Future<void> reload() async {
    _loaded = false;
    await load();
    subjects.value = [...subjects.value]; // Schnitte neu rechnen
  }

  /// Aenderung anwenden und speichern
  static void edit(void Function(List<GradeSubject> list) f) {
    final list = [...subjects.value];
    f(list);
    subjects.value = list;
    _save();
  }

  static void setSaWeight(int w) {
    saWeight.value = w;
    subjects.value = [...subjects.value]; // Schnitte neu rechnen
    _save();
  }

  static double weight(int kind) => kind == 0 ? saWeight.value.toDouble() : 1.0;

  // ---- Sperre (optional, Fingerabdruck/Gesicht) ----
  static DateTime? _unlockedUntil;
  static final ValueNotifier<int> lockTick = ValueNotifier(0);

  /// Noten sichtbar? (Sperre aus oder in den letzten 10 Minuten entsperrt)
  static bool visible(AppSettings st) => !st.gradesLock || (_unlockedUntil?.isAfter(DateTime.now()) ?? false);

  static Future<bool> unlock() async {
    final ok = await LindyNative.authenticate('Noten anzeigen');
    if (ok) {
      _unlockedUntil = DateTime.now().add(const Duration(minutes: 10));
      lockTick.value++;
    }
    return ok;
  }

  /// Veraenderung durch die letzte Note: >0 besser geworden, <0 schlechter (in Noten)
  static double trend(GradeSubject s) {
    if (s.grades.length < 2) return 0;
    final before = avg(GradeSubject(s.name, grades: s.grades.sublist(0, s.grades.length - 1)));
    final now = avg(s);
    return before == null || now == null ? 0 : before - now;
  }

  /// gewichteter Schnitt eines Fachs (null ohne Noten)
  static double? avg(GradeSubject s) {
    var sum = 0.0, w = 0.0;
    for (final g in s.grades) {
      sum += g.v * weight(g.kind);
      w += weight(g.kind);
    }
    return w == 0 ? null : sum / w;
  }

  /// Gesamtschnitt: Mittel der Fach-Schnitte
  static double? overall([List<GradeSubject>? list]) {
    final a = <double>[
      for (final s in list ?? subjects.value)
        if (avg(s) case final v?) v,
    ];
    return a.isEmpty ? null : a.reduce((x, y) => x + y) / a.length;
  }

  /// Welche Note braucht man bei der naechsten Arbeit der Art [kind], damit der Schnitt <= Ziel ist?
  static GradeNeed need(GradeSubject s, {int kind = 0}) {
    var sum = 0.0, w = 0.0;
    for (final g in s.grades) {
      sum += g.v * weight(g.kind);
      w += weight(g.kind);
    }
    final wn = weight(kind);
    final bound = (s.target * (w + wn) - sum) / wn; // naechste Note muss <= bound sein
    if (bound >= 5) return const GradeNeed(NeedKind.safe);
    if (bound < 1) return const GradeNeed(NeedKind.impossible);
    return GradeNeed(NeedKind.need, (bound * 2).floorToDouble() / 2); // auf Zwischennoten abrunden
  }

  /// 1 -> "1", 1.5 -> "1–2", Schnitt 2.14 -> "2,14"
  static String label(double v) {
    if ((v * 2).roundToDouble() == v * 2) {
      final i = v.floor();
      return v == i ? '$i' : '$i–${i + 1}';
    }
    return v.toStringAsFixed(2).replaceAll('.', ',');
  }

  static String avgLabel(double v) => v.toStringAsFixed(2).replaceAll('.', ',');

  /// 1 gruen ... 5 rot
  static Color color(double v) {
    const stops = [Color(0xFF30C55A), Color(0xFF8BC34A), Color(0xFFF2B705), Color(0xFFFF8A1F), Color(0xFFFF453A)];
    final t = ((v - 1) / 4).clamp(0.0, 1.0) * 4;
    final i = t.floor().clamp(0, 3);
    return Color.lerp(stops[i], stops[i + 1], t - i)!;
  }
}
