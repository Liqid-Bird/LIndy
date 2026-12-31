import 'api/indy_api.dart' show ymd;
import 'native.dart';
import 'settings.dart';
import 'untis.dart';

// ===================================================================
//  Pausen-Countdown als dauerhafte Benachrichtigung (und Samsung Now Bar / Live-Update)
//  Die App rechnet fuer heute bis in 8 Tagen die Abschnitte vor: vor der 1. Stunde,
//  jede Stunde (Countdown bis zur Pause bzw. zum Schluss) und jede Pause/Freistunde.
//  Android zaehlt in der Benachrichtigung selbst herunter und schaltet an jeder Grenze weiter.
// ===================================================================

class PauseLive {
  static DateTime? _last;

  /// Nur Ein/Aus weitergeben (z. B. nach einer Aenderung in den Einstellungen).
  static Future<void> settingsChanged(AppSettings st) =>
      LindyNative.pauseSet({'on': st.pauseNotif, 'live': st.pauseNotif && st.pauseLive});

  /// Abschnitte neu rechnen (hoechstens alle 20 Minuten, ausser [force]).
  static Future<void> refresh(AppSettings st, {bool force = false}) async {
    if (!st.pauseNotif || !Untis.configured(st)) {
      await LindyNative.pauseSet({'on': false, 'live': false, 'phases': const []});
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
      final phases = await _build(st);
      await LindyNative.pauseSet({'on': true, 'live': st.pauseLive, 'phases': phases});
    } catch (_) {
      await settingsChanged(st);
    }
  }

  static Future<List<Map<String, dynamic>>> _build(AppSettings st) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
    final les = <String, List<UntisLesson>>{};
    for (final m in [monday, DateTime(monday.year, monday.month, monday.day + 7)]) {
      try {
        les.addAll(await Untis.instance.week(st, m));
      } catch (_) {}
    }
    final out = <Map<String, dynamic>>[];
    for (var off = 0; off <= 8; off++) {
      final d = DateTime(today.year, today.month, today.day + off);
      out.addAll(_day(d, les[ymd(d)] ?? const []));
    }
    // nur, was noch nicht vorbei ist
    final ms = now.millisecondsSinceEpoch;
    return out.where((p) => (p['t'] as int) > ms).toList();
  }

  static String _where(UntisLesson l) {
    final r = l.ro.map((e) => e.name).join(', ');
    return [l.longName, if (r.isNotEmpty) r].join(' · ') + (l.roomChanged ? ' (neuer Raum!)' : '');
  }

  /// Abschnitte eines Tages: {f: von, t: bis, w: Countdown-Ziel, title, text} (Zeiten in ms).
  static List<Map<String, dynamic>> _day(DateTime d, List<UntisLesson> lessons) {
    int at(int hhmm) => DateTime(d.year, d.month, d.day, hhmm ~/ 100, hhmm % 100).millisecondsSinceEpoch;
    // IndY zaehlt als Stunde (auch wenn Untis sie als entfallen fuehrt)
    final sl = [
      for (final l in lessons)
        if (!l.cancelled || l.isIndy) (s: at(l.start), e: at(l.end), l: l),
    ]..sort((a, b) => a.s != b.s ? a.s.compareTo(b.s) : a.e.compareTo(b.e));
    if (sl.isEmpty) return const [];
    final out = <Map<String, dynamic>>[];
    Map<String, dynamic> ph(int f, int t, int w, String title, String text) => {
      'f': f,
      't': t,
      'w': w,
      'title': title,
      'text': text,
    };

    // eine Stunde vor Beginn: "Schule beginnt in"
    final first = sl.first;
    out.add(ph(first.s - 3600 * 1000, first.s, first.s, 'Schule beginnt in', '1. Stunde: ${_where(first.l)}'));

    var i = 0;
    while (i < sl.length) {
      // Stunden ohne Pause dazwischen gehoeren zusammen
      var chainEnd = sl[i].e;
      var j = i;
      while (j + 1 < sl.length && sl[j + 1].s - chainEnd < 60 * 1000) {
        j++;
        if (sl[j].e > chainEnd) chainEnd = sl[j].e;
      }
      final last = j + 1 >= sl.length;
      final nextL = last ? null : sl[j + 1].l;
      // innerhalb der Kette: an jedem Stundenbeginn wechselt "Jetzt"
      final starts = <int>{for (var k = i; k <= j; k++) sl[k].s}.toList()..sort();
      for (var k = 0; k < starts.length; k++) {
        final f = starts[k];
        final t = k + 1 < starts.length ? starts[k + 1] : chainEnd;
        if (t <= f) continue;
        var cur = sl[i];
        for (var q = i; q <= j; q++) {
          if (sl[q].s <= f) cur = sl[q];
        }
        final then = last ? 'Danach: Schluss für heute 🎉' : 'Danach: ${_where(nextL!)}';
        out.add(ph(f, t, chainEnd, last ? 'Schluss in' : 'Pause in', 'Jetzt: ${_where(cur.l)}\n$then'));
      }
      // Pause bzw. Freistunde bis zur naechsten Stunde
      if (!last) {
        final nx = sl[j + 1];
        final free = nx.s - chainEnd > 25 * 60 * 1000;
        out.add(ph(chainEnd, nx.s, nx.s, free ? 'Freistunde, noch' : 'Pause, noch', 'Gleich: ${_where(nx.l)}'));
      }
      i = j + 1;
    }
    return out;
  }
}
