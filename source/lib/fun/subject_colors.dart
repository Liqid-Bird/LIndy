import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Fachfarben – ueberall gleich (Stundenplan, Heute, Aufgaben, IndY, Noten).
/// Reihenfolge: Farbe aus WebUntis (die Schule legt sie fest, wie in der Untis-App)
/// -> bekannte Farben aus der Untis-App -> eigene, gut unterscheidbare Farbe je Fach.
class SubjectColors {
  static const _key = 'subjectColors_v1';

  /// Kurzname (gross) -> Farbe aus WebUntis
  static final Map<String, Color> _untis = {};

  /// Langname (klein) -> Kurzname, damit auch Noten-Faecher (Langnamen) die Farbe finden
  static final Map<String, String> _long = {};

  /// aendert sich, sobald Farben aus WebUntis geladen sind
  static final ValueNotifier<int> version = ValueNotifier(0);

  /// Farben wie in der Untis-App (Screenshot), falls WebUntis keine liefert
  static const _known = <String, Color>{
    'ITP2': Color(0xFF14B4FF),
    'MEDT': Color(0xFFFF9A7A),
    'E1': Color(0xFFC8102E),
    'AM': Color(0xFFFFB300),
    'D': Color(0xFFFFE135),
    'ITSI_1': Color(0xFFB85C00),
    'ITSI': Color(0xFFB85C00),
    'NWTK': Color(0xFFB85C00),
    'COPR': Color(0xFF00C07F),
    'BSPM': Color(0xFF4C8079),
  };

  /// Palette fuer Faecher ohne Farbe (iOS-26-Farben, gut unterscheidbar)
  static const _palette = [
    Color(0xFF0088FF), // blau
    Color(0xFF34C759), // gruen
    Color(0xFF6155F5), // indigo
    Color(0xFFFF8D28), // orange
    Color(0xFFFF2D55), // pink
    Color(0xFFCB30E0), // lila
    Color(0xFF00C3D0), // tuerkis
    Color(0xFF00C8B3), // mint
    Color(0xFFAC7F5E), // braun
    Color(0xFF5AC8FA), // hellblau
    Color(0xFFFF6482), // rosa
    Color(0xFF8E8CF0), // flieder
  ];

  static Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final raw = p.getString(_key);
    if (raw == null) return;
    try {
      final j = jsonDecode(raw) as Map;
      _apply(Map<String, dynamic>.from(j['c'] as Map? ?? {}), Map<String, dynamic>.from(j['l'] as Map? ?? {}));
    } catch (_) {}
  }

  /// Faecher aus WebUntis (getSubjects): {name, longName, backColor}
  static Future<void> fromUntis(List subjects) async {
    final c = <String, dynamic>{}, l = <String, dynamic>{};
    for (final s in subjects) {
      if (s is! Map) continue;
      final name = '${s['name'] ?? ''}'.trim().toUpperCase();
      if (name.isEmpty) continue;
      final long = '${s['longName'] ?? ''}'.trim().toLowerCase();
      if (long.isNotEmpty) l[long] = name;
      final hex = '${s['backColor'] ?? ''}'.replaceAll('#', '').trim();
      if (RegExp(r'^[0-9a-fA-F]{6}$').hasMatch(hex)) c[name] = hex;
    }
    _apply(c, l);
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode({'c': c, 'l': l}));
  }

  static void _apply(Map<String, dynamic> c, Map<String, dynamic> l) {
    _untis
      ..clear()
      ..addAll({
        for (final e in c.entries)
          if (_usable(int.parse('${e.value}', radix: 16)))
            e.key: Color(0xFF000000 | int.parse('${e.value}', radix: 16)),
      });
    _long
      ..clear()
      ..addAll({for (final e in l.entries) e.key: '${e.value}'});
    version.value++;
  }

  /// Weiss/Grau aus WebUntis heisst "keine Farbe" -> eigene Farbe nehmen
  static bool _usable(int rgb) {
    final r = (rgb >> 16) & 0xff, g = (rgb >> 8) & 0xff, b = rgb & 0xff;
    final mx = [r, g, b].reduce((a, x) => a > x ? a : x), mn = [r, g, b].reduce((a, x) => a < x ? a : x);
    return mx - mn > 24; // sonst unbunt
  }

  /// Farbe fuer ein Fach (Kurzname wie "ITP2" oder Langname wie "Deutsch").
  static Color of(String name) {
    var k = name.trim().toUpperCase();
    if (k.isEmpty) return _palette[0];
    if (!_untis.containsKey(k) && !_known.containsKey(k)) {
      final s = _long[name.trim().toLowerCase()];
      if (s != null) k = s;
    }
    final c = _untis[k] ?? _known[k];
    if (c != null) return c;
    var h = 7;
    for (final u in k.codeUnits) {
      h = (h * 31 + u) & 0x7fffffff;
    }
    return _palette[h % _palette.length];
  }
}

/// Kurzform fuer ueberall
Color subjectColor(String s) => SubjectColors.of(s);

/// Farbstreifen wie in der Untis-App (links neben dem Fach)
class SubjectStripe extends StatelessWidget {
  final String subject;
  final double height;
  const SubjectStripe(this.subject, {super.key, this.height = 34});
  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
    valueListenable: SubjectColors.version,
    builder: (_, _, _) => Container(
      width: 4,
      height: height,
      decoration: ShapeDecoration(color: subjectColor(subject), shape: const StadiumBorder()),
    ),
  );
}
