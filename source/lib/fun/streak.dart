/// Abzeichnungs-Serie: Wochen in Folge, in denen alle IndY-Stunden abgezeichnet waren.
/// [log] ist die Stunden-Liste aus der Profil-Statistik ({'d': 'yyyy-mm-dd', 'g': 0..4}):
/// g 0 = offen (bricht die Serie), 1 abgezeichnet, 2 heute, 3 Lehrer abwesend, 4 vom KV erledigt.
/// Wochen ohne IndY (Ferien) unterbrechen nichts; die laufende Woche zaehlt erst, wenn alles fertig ist.
int signStreak(List<dynamic> log, DateTime now) {
  assert(_selfCheck());
  final ok = <DateTime, bool>{};
  for (final e in log) {
    if (e is! Map) continue;
    final d = DateTime.tryParse('${e['d']}');
    if (d == null) continue;
    final mon = DateTime(d.year, d.month, d.day - (d.weekday - 1));
    final g = (e['g'] as num?)?.toInt() ?? 0;
    ok[mon] = (ok[mon] ?? true) && g != 0 && g != 2;
  }
  final thisMon = DateTime(now.year, now.month, now.day - (now.weekday - 1));
  final weeks = ok.keys.toList()..sort((a, b) => b.compareTo(a));
  var n = 0;
  for (final w in weeks) {
    if (ok[w]!) {
      n++;
    } else if (w != thisMon) {
      break; // laufende Woche mit offenen Stunden: noch nicht verloren
    }
  }
  return n;
}

bool _checked = false;
bool _selfCheck() {
  if (_checked) return true;
  _checked = true;
  final now = DateTime(2026, 12, 2); // Mittwoch
  Map<String, Object> h(String d, int g) => {'d': d, 'g': g};
  // 3 volle Wochen, laufende Woche noch offen -> 3
  assert(
    signStreak([
          h('2026-11-10', 1),
          h('2026-11-17', 4),
          h('2026-11-24', 1),
          h('2026-11-26', 3),
          h('2026-12-01', 0),
        ], now) ==
        3,
  );
  // offene Stunde vor 2 Wochen bricht ab -> 1
  assert(signStreak([h('2026-11-17', 0), h('2026-11-24', 1)], now) == 1);
  // Ferienwoche dazwischen (keine Eintraege) bricht nicht ab -> 2
  assert(signStreak([h('2026-11-10', 1), h('2026-11-24', 1)], now) == 2);
  return true;
}
