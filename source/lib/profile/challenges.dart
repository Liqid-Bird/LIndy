import 'package:flutter/material.dart' hide Text;

import '../fun/insights.dart';
import '../ui/ui.dart';
import '../i18n.dart';

/// Eine Wochen-Challenge. Jede Woche gibt es drei, fuer alle gleich (aus der Kalenderwoche).
/// Aus einer [group] kommt hoechstens eine pro Woche (z. B. nicht "2 Fächer" und "3 Fächer" zugleich).
class Challenge {
  final String id, title, emoji, group;
  final int goal;
  final int Function(WeekFacts f) value;
  const Challenge(this.id, this.title, this.emoji, this.goal, this.value, {String? group}) : group = group ?? id;
}

/// Nur Challenges, bei denen man wirklich etwas anders macht. Stunden-, Tages- und Uhrzeit-Ziele
/// ("3 Stunden", "Frühaufsteher", "Doppelpack", "abzeichnen lassen") sind raus: IndY muss man
/// ohnehin machen, die hätte man nur durch Vergessen nicht geschafft.
final challengePool = <Challenge>[
  Challenge('new1', 'Ein Lehrer, bei dem du noch nie warst', '🆕', 1, (f) => f.newTeachers),
  Challenge('newsub', 'Ein Fach, das du bei IndY noch nie hattest', '🧭', 1, (f) => f.newSubjects),
  Challenge('t3', 'Bei 3 verschiedenen Lehrern', '👥', 3, (f) => f.teachers, group: 'teach'),
  Challenge('t2', 'Bei 2 verschiedenen Lehrern', '🤝', 2, (f) => f.teachers, group: 'teach'),
  Challenge('sub2', '2 verschiedene Fächer', '📚', 2, (f) => f.subjects, group: 'sub'),
  Challenge('sub3', '3 verschiedene Fächer', '🎨', 3, (f) => f.subjects, group: 'sub'),
  Challenge('sp1', 'Ein Special IndY besuchen', '🎟️', 1, (f) => f.specials),
];

int _seed(String s) {
  var h = 17;
  for (final c in s.codeUnits) {
    h = (h * 31 + c) & 0x7fffffff;
  }
  return h;
}

/// Die drei Challenges der Woche, die am [monday] beginnt.
List<Challenge> challengesFor(DateTime monday) {
  final pool = [...challengePool];
  var h = _seed(weekKey(monday));
  final out = <Challenge>[];
  while (out.length < 3 && pool.isNotEmpty) {
    h = (h * 1103515245 + 12345) & 0x7fffffff;
    final c = pool.removeAt(h % pool.length);
    if (out.any((o) => o.group == c.group)) continue;
    out.add(c);
  }
  return out;
}

class ChallengeState {
  final Challenge c;
  final int value;
  const ChallengeState(this.c, this.value);
  bool get done => value >= c.goal;
  double get progress => (value / c.goal).clamp(0.0, 1.0);
}

List<ChallengeState> challengeStates(List<LogEntry> log, DateTime monday) {
  final f = weekFacts(log, monday);
  return [for (final c in challengesFor(monday)) ChallengeState(c, c.value(f))];
}

/// Geschaffte Challenges im Schuljahr: (einzelne Challenges, Wochen mit allen drei).
(int, int) challengeTotals(List<LogEntry> log, {DateTime? now}) {
  if (log.isEmpty) return (0, 0);
  final n = now ?? DateTime.now();
  var m = mondayOf(schoolYearStart(n));
  final end = mondayOf(n);
  var single = 0, full = 0;
  while (!m.isAfter(end)) {
    final s = challengeStates(log, m);
    final d = s.where((x) => x.done).length;
    single += d;
    if (d == s.length && s.isNotEmpty) full++;
    m = DateTime(m.year, m.month, m.day + 7);
  }
  return (single, full);
}

/// Karte "Wochen-Challenges" fuers Profil (natuerliche Groesse 352 x 168).
class ChallengeCard extends StatelessWidget {
  final List<ChallengeState> states;
  final int total;
  const ChallengeCard({super.key, required this.states, required this.total});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    // Eintragen geht nur Montag bis Freitag: am Freitag ist Schluss, das Wochenende zählt nicht
    final n = DateTime.now();
    final left = 5 - n.weekday; // Tage bis Freitag
    return Container(
      width: 352,
      height: 168,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: ShapeDecoration(
        color: on.withValues(alpha: 0.07),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(color: accent.withValues(alpha: 0.55)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(AppIcons.flag, size: 18),
              const SizedBox(width: 6),
              const Text('Wochen-Challenges', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
              const Spacer(),
              Text(
                left < 0
                    ? 'Woche vorbei'
                    : left == 0
                    ? 'heute letzter Tag'
                    : 'noch $left ${left == 1 ? 'Tag' : 'Tage'}',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.6)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final s in states)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  Text(s.done ? '✅' : s.c.emoji, style: const TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.c.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            decoration: s.done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        const SizedBox(height: 3),
                        ClipRSuperellipse(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: s.progress,
                            minHeight: 5,
                            color: s.done ? const Color(0xFF30D158) : accent,
                            backgroundColor: on.withValues(alpha: 0.12),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${s.value.clamp(0, s.c.goal)}/${s.c.goal}',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
          const Spacer(),
          Text(
            '$total Challenges geschafft dieses Schuljahr',
            style: TextStyle(fontSize: 11.5, color: on.withValues(alpha: 0.6)),
          ),
        ],
      ),
    );
  }
}
