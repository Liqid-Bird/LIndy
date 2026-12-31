import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'api/indy_api.dart';
import 'native.dart';
import 'settings.dart';
import 'untis.dart';
import 'ui/glass.dart' show noEmoji;

// ===================================================================
//  Tagesuebersicht am Morgen (Push)
//  Die App rechnet fuer heute bis Ende naechster Woche vor, was ansteht: Tests, Schularbeiten,
//  faellige Hausuebungen, Aenderungen im Plan, IndY und die erste Stunde. Android zeigt zur
//  eingestellten Uhrzeit den heutigen Tag als Benachrichtigung.
// ===================================================================

class DayBrief {
  static IndyApi? api;
  static DateTime? _last;

  /// Nur Ein/Aus und Uhrzeit weitergeben (z. B. nach einer Aenderung in den Einstellungen).
  static Future<void> settingsChanged(AppSettings st) => LindyNative.briefSet({'on': st.briefOn, 'min': st.briefMin});

  /// Uebersicht neu rechnen (hoechstens alle 20 Minuten, ausser [force]).
  static Future<void> refresh(AppSettings st, {bool force = false}) async {
    if (!st.briefOn) {
      await settingsChanged(st);
      return;
    }
    final now = DateTime.now();
    final last = _last;
    if (!force && last != null && now.difference(last) < const Duration(minutes: 20)) {
      await settingsChanged(st);
      return;
    }
    _last = now;
    try {
      final days = await _build(st);
      if (st.liquidOs) {
        // LiquidOS: Mitteilungen ohne Emojis (ruhig und sachlich)
        for (final d in days.values) {
          if (d is Map && d['l'] is List) d['l'] = [for (final l in d['l'] as List) noEmoji('$l')];
        }
      }
      await LindyNative.briefSet({'on': true, 'min': st.briefMin, 'days': days});
    } catch (_) {
      await settingsChanged(st);
    }
  }

  static Future<Map<String, dynamic>> _build(AppSettings st) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
    final end = DateTime(monday.year, monday.month, monday.day + 13);
    final les = <String, List<UntisLesson>>{};
    var tasks = <UntisTask>[];
    Map<int, List<(String, int, int)>>? grid;
    if (Untis.configured(st)) {
      for (final m in [monday, DateTime(monday.year, monday.month, monday.day + 7)]) {
        try {
          les.addAll(await Untis.instance.week(st, m));
        } catch (_) {}
      }
      try {
        tasks = [...(await Untis.instance.tasks(st, today, end)).$1];
      } catch (_) {}
      try {
        grid = await Untis.instance.timegrid(st);
      } catch (_) {}
    }
    // eigene Eintraege und Erledigt-Haken aus dem Start-Tab
    final p = await SharedPreferences.getInstance();
    try {
      final raw = jsonDecode(p.getString('myTasks') ?? '[]') as List;
      tasks.addAll(raw.map(UntisTask.fromJson).whereType<UntisTask>());
    } catch (_) {}
    final doneIds = (p.getStringList('taskDone') ?? const []).toSet();
    bool done(UntisTask t) => t.doneRemote ? !doneIds.contains(t.id) : doneIds.contains(t.id);
    // IndY fuer heute und morgen (spaeter ist es noch nicht fix)
    final indy = <String, Map<int, List<Map<String, dynamic>>>>{};
    final a = api;
    if (a != null) {
      for (final off in [0, 1]) {
        final d = ymd(DateTime(today.year, today.month, today.day + off));
        try {
          indy[d] = await a.entriesForDate(d);
        } catch (_) {}
      }
    }
    // Fach-Kuerzel -> langer Name
    final names = <String, String>{};
    for (final l in les.values.expand((x) => x)) {
      if (l.su.isNotEmpty && l.su.first.long.isNotEmpty) names.putIfAbsent(l.su.first.name, () => l.su.first.long);
    }
    final out = <String, dynamic>{};
    for (var d = today; !d.isAfter(end); d = DateTime(d.year, d.month, d.day + 1)) {
      final key = ymd(d);
      out[key] = _day(
        d,
        les[key] ?? const [],
        tasks.where((t) => t.date == key && !(t.kind == 'hue' && done(t))).toList(),
        indy[key],
        grid,
        names,
      );
    }
    return out;
  }

  static String _hm(int hhmm) => '${hhmm ~/ 100}:${(hhmm % 100).toString().padLeft(2, '0')}';

  static Map<String, dynamic> _day(
    DateTime d,
    List<UntisLesson> lessons,
    List<UntisTask> tasks,
    Map<int, List<Map<String, dynamic>>>? indy,
    Map<int, List<(String, int, int)>>? grid,
    Map<String, String> names,
  ) {
    final g = grid?[d.weekday % 7 + 1];
    final units = (g == null || g.isEmpty) ? (grid?[2] ?? const <(String, int, int)>[]) : g;
    String period(int start) {
      for (final u in units) {
        if (u.$2 == start) return '${u.$1}. Std.';
      }
      return _hm(start);
    }

    String subj(String s) => names[s] ?? s;
    final real = [...lessons.where((l) => !l.cancelled)]..sort((a, b) => a.start.compareTo(b.start));
    final tests = tasks.where((t) => t.kind != 'hue').toList();
    final hw = tasks.where((t) => t.kind == 'hue').toList();
    final lines = <String>[];

    for (final t in tests) {
      final what = t.kind == 'sa' ? 'Schularbeit' : (t.title.isNotEmpty ? t.title : 'Test');
      final at = t.start > 0 ? ' · ${period(t.start)}' : '';
      lines.add('${t.kind == 'sa' ? '📝' : '🧪'} $what${t.subject.isNotEmpty ? ' · ${subj(t.subject)}' : ''}$at');
    }
    if (hw.isNotEmpty) {
      final subs = {for (final t in hw) t.subject.isNotEmpty ? t.subject : 'ohne Fach'}.join(', ');
      lines.add('📚 Hausübung fällig: $subs');
    }
    final changes = <String>[];
    for (final l in [...lessons]..sort((a, b) => a.start.compareTo(b.start))) {
      final p = period(l.start);
      if (l.cancelled && !l.isIndy) {
        changes.add('❌ $p ${l.subject} entfällt');
      } else if (!l.cancelled) {
        for (final t in l.te.where((t) => t.changed)) {
          changes.add('🔄 $p ${l.subject}: Vertretung ${t.label}');
        }
        for (final r in l.ro.where((r) => r.changed)) {
          final org = r.org ?? '';
          changes.add('🚪 $p ${l.subject} in ${r.name}${org.isNotEmpty ? ' statt $org' : ''}');
        }
      }
    }
    lines.addAll(changes.take(4));
    if (changes.length > 4) lines.add('… und ${changes.length - 4} weitere Änderungen');
    if (indy != null) {
      final hours = indy.entries.where((e) => e.value.any((x) => '${x['type']}' != 'entryabsence')).toList()
        ..sort((a, b) => a.key.compareTo(b.key));
      for (final e in hours) {
        final x = e.value.firstWhere((x) => '${x['type']}' != 'entryabsence');
        final who = '${x['tid'] ?? ''}'.trim(), room = '${x['room'] ?? ''}'.trim();
        lines.add('🟣 IndY ${e.key}. Std.${who.isNotEmpty ? ' bei $who' : ''}${room.isNotEmpty ? ' · $room' : ''}');
      }
    }
    if (real.isNotEmpty) {
      final f = real.first;
      final room = f.ro.map((r) => r.name).join(', ');
      lines.add('⏰ Beginn ${_hm(f.start)} · ${subj(f.subject)}${room.isNotEmpty ? ' in $room' : ''}');
    }
    if (tests.isEmpty && hw.isEmpty && changes.isEmpty && real.isNotEmpty) {
      lines.insert(0, '✅ Keine Tests, keine Hausübung, keine Änderungen');
    }
    final free = real.isEmpty && tests.isEmpty && hw.isEmpty;
    final endT = real.isEmpty ? 0 : real.map((l) => l.end).reduce((a, b) => a > b ? a : b);
    final title = free
        ? 'Heute frei'
        : real.isEmpty
        ? 'Heute steht etwas an'
        : tests.isNotEmpty
        ? 'Heute ${tests.first.kind == 'sa' ? 'Schularbeit' : 'Test'}! · ${_hm(real.first.start)}–${_hm(endT)}'
        : 'Dein Tag · ${_hm(real.first.start)}–${_hm(endT)}';
    return {'t': title, 'l': lines, 'skip': free};
  }
}
