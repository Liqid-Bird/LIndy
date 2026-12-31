import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/indy_api.dart';
import 'native.dart';
import 'settings.dart';
import 'untis.dart';
import 'widget_look.dart';
import 'ui/legend.dart';
import 'i18n.dart';

/// Daten fuer die vier Android-Homescreen-Widgets (Klarglas-Look):
/// naechste Stunden, Lieblingslehrer, Schnelleintrag, Tagesuebersicht.
/// Auf anderen Plattformen passiert nichts (Fehler werden verschluckt).
class WidgetSync {
  static const _ch = MethodChannel('lindy/widget');
  static const _short = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];

  static final Map<String, dynamic> _data = {};
  static DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);
  static bool _busy = false;
  static Timer? _styleT;

  static String _hex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0')}';

  static String _s(Object? v) {
    final t = '${v ?? ''}'.trim();
    return t == 'null' ? '' : t;
  }

  static String _dm(DateTime d) => '${_short[d.weekday - 1]} ${d.day}.${d.month}.';

  /// "Heute", "Morgen" oder "Di 24.11."
  static String _rel(DateTime d, DateTime today) {
    final diff = DateTime(d.year, d.month, d.day).difference(today).inDays;
    if (diff == 0) return 'Heute';
    if (diff == 1) return 'Morgen';
    return _dm(d);
  }

  /// Kurzbezeichnung eines Eintrags, z. B. "KUE · M".
  static String _title(Map<String, dynamic> e) {
    final tid = _s(e['tid']), subj = _s(e['subject']);
    return switch (_s(e['type'])) {
      'entryspecial' => tid.isEmpty ? 'Special IndY' : 'Special · $tid',
      'entryschoolevent' => 'Schulveranstaltung',
      'entryfreeroom' => 'Freiraum',
      _ => [tid, subj].where((x) => x.isNotEmpty).join(' · '),
    };
  }

  static String _sub(Map<String, dynamic> e) =>
      [_s(e['activity']), _s(e['room'])].where((x) => x.isNotEmpty).join(' · ');

  static Future<Map<int, List<Map<String, dynamic>>>?> _entries(IndyApi api, DateTime d) async {
    try {
      return await api.entriesForDate(ymd(d));
    } catch (_) {
      return null;
    }
  }

  static void _style(AppSettings st) {
    _data['theme'] = st.themeMode.index; // 0 System, 1 Hell, 2 Dunkel
    _data['level'] = st.level; // 0 Performance, 1 Ausgewogen, 2 Quality
    final look = widgetLook(st);
    final wc = look.badge ?? st.widgetAccent; // null = ohne Farbe
    _data['neutral'] = wc == null || look.badge != null;
    _data['accent'] = _hex(wc ?? const Color(0xEBFFFFFF));
    _data['tint'] = st.tint; // Abdunkelung des Klarglases
    _data['look'] = look.toJson(); // 4.0: Design der Widgets
  }

  static Future<void> _push() async {
    try {
      await _ch.invokeMethod<bool>('update', jsonEncode(trJson(_data)));
    } catch (_) {}
  }

  /// Aktion aus einem angetippten Widget ('new_entry', 'tab:1', ...), nur einmal lesbar.
  static Future<String?> takeAction() async {
    try {
      return await _ch.invokeMethod<String>('takeAction');
    } catch (_) {
      return null;
    }
  }

  /// Tag fuer den Schnelleintrag: naechster offener IndY-Tag, sonst der naechste buchbare.
  static Future<DateTime?> entryDay(IndyApi api) async {
    final n = DateTime.now();
    final m = await api.dayStatus(ymd(DateTime(n.year, n.month, n.day + 1)), ymd(DateTime(n.year, n.month, n.day + 7)));
    final days = <(DateTime, DayStatus)>[
      for (final e in m.entries)
        if (DateTime.tryParse(e.key) != null) (DateTime.parse(e.key), e.value),
    ]..sort((a, b) => a.$1.compareTo(b.$1));
    for (final d in days) {
      if (d.$2 == DayStatus.openEditable) return d.$1;
    }
    return days.isEmpty ? null : days.first.$1;
  }

  /// Holt alles vom Server und aktualisiert die Widgets.
  /// Hoechstens alle 30 Sekunden, ausser [force].
  static Future<void> refresh(IndyApi api, AppSettings st, {bool force = false}) async {
    if (_busy || LindyNative.ios) return; // keine Homescreen-Widgets auf dem iPhone
    if (!force && DateTime.now().difference(_last) < const Duration(seconds: 30)) return;
    _busy = true;
    try {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final status = await api.dayStatus(ymd(today), ymd(DateTime(now.year, now.month, now.day + 7)));
      final days = <(DateTime, DayStatus)>[
        for (final e in status.entries)
          if (DateTime.tryParse(e.key) != null && !DateTime.parse(e.key).isBefore(today))
            (DateTime.parse(e.key), e.value),
      ]..sort((a, b) => a.$1.compareTo(b.$1));

      // Angebote (meist schon im Speicher): Namen der Lehrer, Stunden pro Tag
      List<Offer> offers = const [];
      try {
        offers = await api.offers();
      } catch (_) {}
      final names = <String, String>{
        for (final o in offers)
          if (o.fullname.isNotEmpty) o.teacher: o.fullname,
      };

      // Eintraege der naechsten IndY-Tage, alle gleichzeitig
      final first = days.take(5).toList();
      final entries = await Future.wait(first.map((d) => _entries(api, d.$1)));

      // ---- Naechste Stunden (eigene Eintraege, ohne Abwesenheiten) ----
      final next = <Map<String, dynamic>>[];
      for (var i = 0; i < first.length && next.length < 4; i++) {
        final m = entries[i];
        if (m == null) continue;
        for (final h in m.keys.toList()..sort()) {
          for (final e in m[h]!) {
            if (_s(e['type']) == 'entryabsence') continue;
            final signed = e['signed'] == 1;
            next.add({
              'h': '$h',
              'a': '${_rel(first[i].$1, today)} · ${_title(e)}${signed ? '  ✓' : ''}',
              'b': _sub(e),
            });
            if (next.length >= 4) break;
          }
          if (next.length >= 4) break;
        }
      }

      // ---- Tagesuebersicht: heute, sonst der naechste IndY-Tag ----
      Map<String, dynamic>? day;
      if (first.isNotEmpty) {
        final dd = first.first;
        final m = entries.first;
        final hours = <int>{
          for (final o in offers)
            if (!o.special && o.matches(dd.$1)) o.hour,
          ...?m?.keys,
        }.toList()..sort();
        final rows = <Map<String, dynamic>>[];
        for (final h in hours) {
          final list = m?[h] ?? const <Map<String, dynamic>>[];
          if (list.isEmpty) {
            rows.add({'h': '$h', 'a': m == null ? '–' : 'Nicht eingetragen', 'bc': '#FF8E8E93', 'dim': true});
          } else if (_s(list.first['type']) == 'entryabsence') {
            rows.add({'h': '$h', 'a': 'Abwesend', 'bc': _hex(const Color(0xFFFF5722))});
          } else {
            final e = list.first;
            rows.add({'h': '$h', 'a': '${_title(e)}${e['signed'] == 1 ? '  ✓' : ''}'});
          }
        }
        final diff = dd.$1.difference(today).inDays;
        final name = diff == 0 ? 'Heute' : (diff == 1 ? 'Morgen' : weekdayNames[dd.$1.weekday - 1]);
        day = {'t': '$name · ${_dm(dd.$1)}', 's': statusLabel(dd.$2), 'sc': _hex(statusColor(dd.$2)), 'rows': rows};
      }

      // ---- Schnelleintrag ----
      final later = days.where((d) => d.$1.isAfter(today)).toList();
      final open = later.where((d) => d.$2 == DayStatus.openEditable).toList();
      final quick = open.isNotEmpty
          ? {'t': _rel(open.first.$1, today), 's': open.length == 1 ? 'noch offen' : 'noch offen · ${open.length} Tage'}
          : {
              't': 'Alles erledigt',
              's': later.isEmpty ? 'kein IndY-Tag in Sicht' : 'nächster: ${_rel(later.first.$1, today)}',
            };

      // ---- Lieblingslehrer (aus der Profil-Statistik) ----
      final fav = <Map<String, dynamic>>[];
      var total = 0;
      try {
        final raw = (await SharedPreferences.getInstance()).getString('stats');
        if (raw != null) {
          final s = (jsonDecode(raw) as Map).cast<String, dynamic>();
          total = (s['hours'] as num?)?.toInt() ?? 0;
          final t = (s['teachers'] as Map?)?.cast<String, dynamic>() ?? const {};
          final sorted = t.entries.toList()..sort((a, b) => ((b.value as num?) ?? 0).compareTo((a.value as num?) ?? 0));
          for (final e in sorted.take(3)) {
            fav.add({'k': e.key, 'n': names[e.key] ?? '', 'c': (e.value as num?)?.toInt() ?? 0});
          }
        }
      } catch (_) {}

      // ---- Naechste Stunde (Widget): Stunden von heute bis in 7 Tagen aus LUntis ----
      final lessons = <Map<String, dynamic>>[];
      if (Untis.configured(st)) {
        final mon = DateTime(today.year, today.month, today.day - (today.weekday - 1));
        final les = <String, List<UntisLesson>>{};
        for (final m in [mon, DateTime(mon.year, mon.month, mon.day + 7)]) {
          try {
            les.addAll(await Untis.instance.week(st, m));
          } catch (_) {}
        }
        for (var off = 0; off <= 7; off++) {
          final d = DateTime(today.year, today.month, today.day + off);
          int at(int hm) => DateTime(d.year, d.month, d.day, hm ~/ 100, hm % 100).millisecondsSinceEpoch;
          final dl = [
            for (final l in les[ymd(d)] ?? const <UntisLesson>[])
              if (!l.cancelled || l.isIndy) l,
          ]..sort((a, b) => a.start.compareTo(b.start));
          for (final l in dl) {
            lessons.add({'s': at(l.start), 'e': at(l.end), 'n': l.longName, 'r': l.ro.map((x) => x.name).join(', ')});
          }
        }
      }
      if (Untis.configured(st)) _data['lessons'] = lessons;

      _data
        ..['in'] = true
        ..['ts'] = now.millisecondsSinceEpoch
        ..['next'] = next
        ..['day'] = day
        ..['quick'] = quick
        ..['fav'] = fav
        ..['favTotal'] = total;
      _style(st);
      _last = DateTime.now();
      await _push();
    } catch (_) {
      // Offline o. ae.: Widgets behalten ihren letzten Stand.
    } finally {
      _busy = false;
    }
  }

  /// Nur Stil (Akzent, Theme, Glas-Stufe, Toenung) neu senden, gebuendelt.
  static void restyle(AppSettings st) {
    _styleT?.cancel();
    _styleT = Timer(const Duration(milliseconds: 900), () {
      if (_data.isEmpty) return;
      _style(st);
      _push();
    });
  }

  /// Beim Abmelden: Widgets zuruecksetzen.
  static Future<void> clear() async {
    _data
      ..clear()
      ..['in'] = false;
    _last = DateTime.fromMillisecondsSinceEpoch(0);
    await _push();
  }
}
