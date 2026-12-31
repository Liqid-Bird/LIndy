import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:shared_preferences/shared_preferences.dart';

import '../fun/grades.dart';
import '../fun/insights.dart';
import '../settings.dart';
import '../ui/ui.dart';
import 'challenges.dart';
import 'profile_model.dart';
import 'shapes.dart';
import '../i18n.dart';

/// Ein Erfolg. Freigeschaltet, sobald [progress] 1 erreicht.
class Achievement {
  final String id, title, desc, emoji;
  final int tier; // 0 Bronze, 1 Silber, 2 Gold, 3 Diamant, 4 Spezial
  final double progress; // 0..1
  final String progressText;
  final bool secret; // bis zur Freischaltung verborgen
  const Achievement(
    this.id,
    this.title,
    this.desc,
    this.emoji,
    this.tier,
    this.progress,
    this.progressText, {
    this.secret = false,
  });
  bool get unlocked => progress >= 1;
}

const tierNames = ['Bronze', 'Silber', 'Gold', 'Diamant', 'Spezial'];
const tierColors = [Color(0xFFCD7F32), Color(0xFFC9D1D9), Color(0xFFFFC83D), Color(0xFF7DF9FF), Color(0xFFFF4FD8)];

/// Alle Erfolge aus Statistik, Fehlstunden, Lehrernamen und Profil-Layout.
List<Achievement> computeAchievements({
  Map<String, dynamic>? stats,
  int? missing,
  Map<String, String> names = const {},
  PLayout? layout,
}) {
  final s = stats ?? const <String, dynamic>{};
  int i(String k) => (s[k] as num?)?.toInt() ?? 0;
  final out = <Achievement>[];
  void add(
    String id,
    String title,
    String desc,
    String emoji,
    int tier,
    num cur,
    num goal, {
    String? text,
    bool secret = false,
  }) {
    final p = goal <= 0 ? 0.0 : (cur / goal).clamp(0.0, 1.0).toDouble();
    out.add(
      Achievement(
        id,
        title,
        desc,
        emoji,
        tier,
        p,
        text ?? '${math.min(cur, goal).round()} / ${goal.round()}',
        secret: secret,
      ),
    );
  }

  final hours = i('hours'), signed = i('signed');
  final due = (s['due'] as num?)?.toInt() ?? hours;
  final quote = due == 0 ? 0.0 : signed / due;

  // ---- Stunden ----
  add('h10', 'Erste Schritte', '10 IndY-Stunden eingetragen', '👣', 0, hours, 10);
  add('h25', 'Warmgelaufen', '25 IndY-Stunden', '🏃', 0, hours, 25);
  add('h50', 'Halbe Hundert', '50 IndY-Stunden', '⚡', 1, hours, 50);
  add('h100', 'Hundert!', '100 IndY-Stunden. Respekt.', '💯', 2, hours, 100);
  add('h200', 'Doppelhundert', '200 IndY-Stunden', '🚀', 3, hours, 200);
  add('h300', 'IndY-Legende', '300 IndY-Stunden. Erzählt man sich noch in Jahren.', '👑', 3, hours, 300);

  // ---- Abzeichnen ----
  add('s25', 'Stempelsammler', '25 Stunden abgezeichnet', '🖋️', 0, signed, 25);
  add('s100', 'Stempelkönig', '100 Stunden abgezeichnet', '📜', 2, signed, 100);
  add(
    'q90',
    'Unterschriften-Jäger',
    'Mindestens 90 % abgezeichnet (ab 20 Stunden)',
    '✍️',
    2,
    due >= 20 ? quote : 0,
    0.9,
    text: '${(quote * 100).round()} % / 90 %',
  );
  add(
    'q100',
    'Perfektionist',
    'Wirklich alles abgezeichnet (ab 30 Stunden)',
    '🏅',
    3,
    due >= 30 ? quote : 0,
    1,
    text: '${(quote * 100).round()} % / 100 %',
  );

  // ---- Lehrer (mit Namen) ----
  final teachers = ((s['teachers'] as Map?)?.cast<String, dynamic>() ?? const <String, dynamic>{}).map(
    (k, v) => MapEntry(k, (v as num?)?.toInt() ?? 0),
  );
  final sortedT = teachers.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
  String nm(String tid) => names[tid]?.isNotEmpty == true ? names[tid]! : tid;
  var shownNext = false;
  for (final t in sortedT) {
    final n = nm(t.key);
    final tiers = [
      (10, 'Stammgast bei $n', '10 Stunden bei $n. Man grüßt sich jetzt.', '🤝', 0),
      (20, '20 Stunden bei $n', '20 Stunden bei $n verbracht. Ihr kennt euch inzwischen echt gut.', '🫶', 1),
      (40, 'Schatten von $n', '40 Stunden bei $n. Du gehörst quasi zum Inventar.', '🕴️', 2),
      (75, 'Ehrenmitglied bei $n', '75 Stunden bei $n. Eigentlich solltest du dort Miete zahlen.', '🏠', 3),
    ];
    for (final (goal, title, desc, emoji, tier) in tiers) {
      final id = 't${goal}_${t.key}';
      if (t.value >= goal) {
        add(id, title, desc, emoji, tier, t.value, goal);
      } else if (!shownNext) {
        // nur fuer den Lieblingslehrer den naechsten Schritt zeigen
        add(id, title, desc, emoji, tier, t.value, goal);
        shownNext = true;
        break;
      } else {
        break;
      }
    }
  }
  final tc = teachers.length;
  add('tc5', 'Weltenbummler', 'Bei 5 verschiedenen Lehrern', '🧭', 0, tc, 5);
  add('tc10', 'Kennt jeden', 'Bei 10 verschiedenen Lehrern', '🗺️', 1, tc, 10);
  add('tc20', 'Lehrer-Sammler', 'Bei 20 verschiedenen Lehrern. Gotta catch \'em all.', '📇', 2, tc, 20);
  if (sortedT.length >= 2 && sortedT[0].value >= 10 && sortedT[0].value == sortedT[1].value) {
    add('tie', 'Unentschieden', 'Zwei Lieblingslehrer mit genau gleich vielen Stunden', '⚖️', 4, 1, 1);
  }

  // ---- Faecher ----
  final subjects = ((s['subjects'] as Map?)?.cast<String, dynamic>() ?? const <String, dynamic>{}).map(
    (k, v) => MapEntry(k, (v as num?)?.toInt() ?? 0),
  );
  if (subjects.isNotEmpty) {
    final top = subjects.entries.reduce((a, b) => a.value >= b.value ? a : b);
    add('sub_${top.key}', '${top.key}-Fan', '15 Stunden ${top.key}', '🎯', 1, top.value, 15);
    add('sub_40', '${top.key}-Profi', '40 Stunden ${top.key}. Unterrichtest du bald selbst?', '🧠', 2, top.value, 40);
  }
  add('subs5', 'Allrounder', '5 verschiedene Fächer', '🎨', 1, subjects.length, 5);

  // ---- Serien ----
  final streak = i('streak');
  add('st3', 'Am Ball', '3 IndY-Tage in Folge mit Eintrag', '🔥', 0, streak, 3);
  add('st5', 'Durchstarter', '5 IndY-Tage in Folge', '☄️', 1, streak, 5);
  add('st10', 'Unaufhaltsam', '10 IndY-Tage in Folge', '🌋', 2, streak, 10);
  add('st20', 'Maschine', '20 IndY-Tage in Folge. Bist du ein Roboter?', '🤖', 3, streak, 20);

  // ---- Specials und Veranstaltungen ----
  add('sp1', 'Special Guest', 'Ein Special IndY besucht', '🎟️', 0, i('specials'), 1);
  add('sp5', 'Event-Profi', '5 Special IndYs', '🎪', 1, i('specials'), 5);
  add('ev3', 'Immer dabei', '3 Schulveranstaltungen', '🎉', 0, i('events'), 3);

  // ---- Woche, Monat, Tage ----
  final byMonth = ((s['byMonth'] as Map?)?.values ?? const []).map((v) => (v as num?)?.toInt() ?? 0);
  final bestMonth = byMonth.isEmpty ? 0 : byMonth.reduce(math.max);
  add('wk5', 'Power-Woche', '5 Stunden in einer Woche (diese Woche)', '💪', 1, i('week'), 5);
  add('mo15', 'Monats-Champion', '15 Stunden in einem Monat', '🏆', 2, bestMonth, 15);
  add('d25', 'Stammkunde', 'An 25 IndY-Tagen eingetragen', '🗓️', 1, i('days'), 25);
  add('d50', 'Dauergast', 'An 50 IndY-Tagen eingetragen', '🛋️', 2, i('days'), 50);

  // ---- Wochentage (lustig) ----
  final wd = (s['weekday'] as List?) ?? const [];
  int w(int k) => k < wd.length ? (wd[k] as num?)?.toInt() ?? 0 : 0;
  add('mon', 'Montagsmensch', '10 Stunden an Montagen. Wer macht sowas freiwillig?', '☕', 4, w(0), 10);
  add('fri', 'Freitags-Fleißbiene', '10 Stunden an Freitagen. Das Wochenende wartet.', '🐝', 4, w(4), 10);
  add('mid', 'Bergfest-Held', '10 Stunden an Mittwochen', '⛰️', 4, w(2), 10);

  // ---- Anwesenheit ----
  final abs = i('absences');
  add(
    'iron',
    'Eiserne Anwesenheit',
    '30 Stunden ohne eine einzige eingetragene Abwesenheit',
    '🛡️',
    2,
    abs == 0 ? hours : 0,
    30,
    text: abs == 0 ? '${math.min(hours, 30)} / 30' : 'leider eine Abwesenheit',
  );
  if (missing != null) {
    add(
      'nomiss',
      'Nie gefehlt',
      'Keine Fehlstunden (ab 20 Stunden)',
      '✅',
      1,
      missing == 0 ? hours : 0,
      20,
      text: missing == 0 ? '${math.min(hours, 20)} / 20' : '$missing Fehlstunden',
    );
  }
  add('ghost', 'Geist der Schule', '10 Abwesenheiten eingetragen. Buh!', '👻', 4, abs, 10, secret: true);

  // ---- Wochen-Challenges ----
  final log = logOf(s);
  final (chSingle, chFull) = challengeTotals(log);
  add('ch1', 'Herausforderer', 'Deine erste Wochen-Challenge geschafft', '🚩', 0, chSingle, 1);
  add('ch10', 'Challenge-Jäger', '10 Wochen-Challenges geschafft', '🎯', 1, chSingle, 10);
  add('ch30', 'Challenge-Legende', '30 Wochen-Challenges geschafft', '🏹', 3, chSingle, 30);
  add('chfull', 'Wochen-Sieger', 'Alle drei Challenges in einer Woche geschafft', '🥇', 2, chFull, 1);

  // ---- Saison ----
  int hoursWhere(bool Function(DateTime d) f) => log.where((e) => f(e.date)).length;
  int daysWhere(bool Function(DateTime d) f) => {
    for (final e in log)
      if (f(e.date)) e.d,
  }.length;
  add(
    'spook',
    'Gruselstunde',
    'IndY in der Halloween-Woche (27. bis 31. Oktober)',
    '🎃',
    4,
    hoursWhere((d) => d.month == 10 && d.day >= 27),
    1,
  );
  add('adv', 'Adventsfleiß', '10 IndY-Stunden im Dezember', '🎄', 4, hoursWhere((d) => d.month == 12), 10);
  add(
    'xmas',
    'Weihnachtself',
    'IndY in der Woche vor Weihnachten (15. bis 23. Dezember)',
    '🧝',
    4,
    hoursWhere((d) => d.month == 12 && d.day >= 15 && d.day <= 23),
    1,
  );
  add(
    'snowday',
    'Schneeflocke',
    'An 5 Tagen im Jänner oder Februar im IndY',
    '❄️',
    4,
    daysWhere((d) => d.month == 1 || d.month == 2),
    5,
  );
  add(
    'spring',
    'Frühlingsgefühle',
    '10 IndY-Stunden im März und April',
    '🌷',
    4,
    hoursWhere((d) => d.month == 3 || d.month == 4),
    10,
  );
  add('final', 'Endspurt', '5 IndY-Stunden im Juni', '🏁', 4, hoursWhere((d) => d.month == 6), 5);

  // ---- Besondere ----
  add(
    'top',
    'Musterschüler',
    '100 Stunden und mindestens 95 % abgezeichnet',
    '🎓',
    3,
    hours >= 100 && quote >= 0.95 ? 1 : math.min(hours / 100, quote / 0.95),
    1,
    text: '${math.min(hours, 100)} h · ${(quote * 100).round()} %',
  );
  add(
    '42',
    'Die Antwort auf alles',
    'Genau 42 Stunden. Das Universum nickt.',
    '🌌',
    4,
    hours == 42 ? 1 : 0,
    1,
    text: '???',
    secret: true,
  );
  add(
    '1337',
    'Elite',
    'Genau 133 oder 137 Stunden. Leet!',
    '🕶️',
    4,
    hours == 133 || hours == 137 ? 1 : 0,
    1,
    text: '???',
    secret: true,
  );

  // ---- Noten (Noten-Rechner) ----
  final subs = Grades.subjects.value;
  final all = [for (final x in subs) ...x.grades];
  if (all.isNotEmpty) {
    var streak = 0, best = 0, saOne = 0, rescued = 0, improved = 0;
    for (final x in subs) {
      streak = 0;
      var hadFive = false;
      for (final g in x.grades) {
        streak = g.v <= 1 ? streak + 1 : 0;
        if (streak > best) best = streak;
        if (g.kind == 0 && g.v <= 1) saOne++;
        if (g.v >= 5) hadFive = true;
        if (hadFive && g.v <= 2) rescued = 1;
      }
      // letzte Note hat den Schnitt um mindestens eine Viertelnote verbessert
      if (x.grades.length >= 3) {
        final before = Grades.avg(GradeSubject(x.name, grades: x.grades.sublist(0, x.grades.length - 1)));
        final now = Grades.avg(x);
        if (before != null && now != null && before - now >= 0.25) improved = 1;
      }
    }
    final avgAll = Grades.overall(subs);
    final graded = subs.where((x) => x.grades.isNotEmpty).toList();
    final noThree = graded.every((x) => (Grades.avg(x) ?? 5) < 2.5);
    add('g1', 'Notenbuch', 'Erste Note im Noten-Rechner eingetragen', '📒', 0, all.length, 1);
    add('g20', 'Buchhalter', '20 Noten eingetragen', '🧾', 1, all.length, 20);
    add('g111', 'Einser-Serie', '3 Einser hintereinander in einem Fach', '🥇', 1, best, 3);
    add('gsa1', 'Schularbeit gerockt', 'Ein Sehr gut auf eine Schularbeit', '🎯', 2, saOne, 1);
    add(
      'gup',
      'Aufwärts',
      'Die letzte Note hat einen Schnitt um mindestens eine Viertelnote verbessert',
      '📈',
      1,
      improved,
      1,
    );
    add(
      'gres',
      'Comeback',
      'Nach einem Fünfer in einem Fach wieder eine 2 oder besser',
      '🔥',
      2,
      rescued,
      1,
      secret: true,
    );
    add(
      'gavg2',
      'Alles im Griff',
      'Gesamtschnitt 2,0 oder besser (mindestens 3 Fächer)',
      '🧠',
      2,
      graded.length >= 3 && avgAll != null && avgAll <= 2.0 ? 1 : 0,
      1,
      text: avgAll == null ? 'noch kein Schnitt' : 'Ø ${Grades.avgLabel(avgAll)}',
    );
    add(
      'gvz',
      'Ausgezeichnet',
      'Gesamtschnitt 1,5 oder besser und kein Fach schlechter als 2 (mindestens 5 Fächer)',
      '🏆',
      3,
      graded.length >= 5 && avgAll != null && avgAll <= 1.5 && noThree ? 1 : 0,
      1,
      text: avgAll == null ? 'noch kein Schnitt' : 'Ø ${Grades.avgLabel(avgAll)}',
    );
  }

  // ---- Profil-Gestaltung ----
  if (layout != null) {
    final items = layout.items;
    final custom = layout.encode() != PLayout.defaults().encode();
    add('design', 'Innenarchitekt', 'Profil im Profil-Editor umgestaltet', '🛋️', 0, custom ? 1 : 0, 1);
    add(
      'aura3',
      'Aura-Meister',
      '3 Elemente mit leuchtender Aura',
      '✨',
      1,
      items.where((e) => e.aura != 'none').length,
      3,
    );
    add(
      'frame3',
      'Rahmenkünstler',
      '3 Elemente mit animiertem Rahmen',
      '🖼️',
      1,
      items.where((e) => (e.p['frame'] ?? 'none') != 'none').length,
      3,
    );
    add('photo3', 'Fotograf', '3 Fotos im Profil', '📸', 0, items.where((e) => e.kind == 'photo').length, 3);
    add(
      'move3',
      'Alles bewegt sich',
      '3 Elemente mit Bewegung',
      '🌀',
      1,
      items.where((e) => (e.p['motion'] ?? 'none') != 'none').length,
      3,
    );
    add('stat4', 'Statistik-Nerd', '4 Statistiken im Profil', '📊', 1, items.where((e) => e.kind == 'stat').length, 4);
    add(
      'badge3',
      'Angeber',
      '3 Abzeichen im Profil ausgestellt',
      '😎',
      4,
      items.where((e) => e.kind == 'badge').length,
      3,
    );
  }
  return out;
}

/// Medaille eines Erfolgs (natuerliche Groesse 110 x 140).
class AchievementBadge extends StatelessWidget {
  final Achievement? a;
  final bool showTitle;
  const AchievementBadge({super.key, required this.a, this.showTitle = true});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final ach = a;
    final c = ach == null ? Colors.grey : tierColors[ach.tier.clamp(0, 4)];
    final emoji = ach == null || (ach.secret && !ach.unlocked) ? '❓' : ach.emoji;
    final title = ach == null || (ach.secret && !ach.unlocked) ? 'Geheim' : ach.title;
    Widget medal = Container(
      width: 96,
      height: 96,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color.lerp(c, Colors.white, 0.6)!, c, Color.lerp(c, Colors.black, 0.35)!],
        ),
        boxShadow: [BoxShadow(color: c.withValues(alpha: 0.55), blurRadius: 18, offset: const Offset(0, 4))],
        border: Border.all(color: Colors.white.withValues(alpha: 0.8), width: 3),
      ),
      child: Center(
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.black.withValues(alpha: 0.18),
            border: Border.all(color: Colors.white.withValues(alpha: 0.35), width: 1.5),
          ),
          alignment: Alignment.center,
          child: Text(emoji, style: const TextStyle(fontSize: 38)),
        ),
      ),
    );
    if (ach != null && !ach.unlocked) {
      medal = Opacity(
        opacity: 0.55,
        child: ColorFiltered(colorFilter: ColorFilter.matrix(photoFilterMatrix('bw')!), child: medal),
      );
    }
    return SizedBox(
      width: 110,
      height: showTitle ? 140 : 100,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              medal,
              if (ach != null && !ach.unlocked)
                const Positioned(right: 2, bottom: 2, child: Icon(AppIcons.lock, size: 20, color: Colors.white)),
            ],
          ),
          if (showTitle) ...[
            const SizedBox(height: 6),
            Text(
              title,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, height: 1.15, fontWeight: FontWeight.w800, color: on),
            ),
          ],
        ],
      ),
    );
  }
}

/// Karte "Erfolge" fuers Profil (natuerliche Groesse 352 x 84).
class TrophyCard extends StatelessWidget {
  final List<Achievement> list;
  final VoidCallback? onTap;
  const TrophyCard({super.key, required this.list, this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final done = list.where((a) => a.unlocked).toList()..sort((a, b) => b.tier.compareTo(a.tier));
    return Pressable(
      onTap: onTap,
      child: Container(
        width: 352,
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: ShapeDecoration(
          color: on.withValues(alpha: 0.07),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: tierColors[2].withValues(alpha: 0.6)),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [const Color(0xFFFFF1A8), tierColors[2], const Color(0xFFB8860B)]),
                boxShadow: [BoxShadow(color: tierColors[2].withValues(alpha: 0.5), blurRadius: 14)],
              ),
              alignment: Alignment.center,
              child: const Text('🏆', style: TextStyle(fontSize: 26)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Erfolge', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  Text(
                    '${done.length} von ${list.length} freigeschaltet',
                    style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            ),
            for (final a in done.take(3))
              Padding(
                padding: const EdgeInsets.only(left: 2),
                child: Text(a.emoji, style: const TextStyle(fontSize: 22)),
              ),
            const SizedBox(width: 4),
            Icon(AppIcons.chevRight, size: 18, color: on.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }
}

/// Uebersicht aller Erfolge.
class AchievementsPage extends StatefulWidget {
  final List<Achievement> list;
  const AchievementsPage({super.key, required this.list});
  @override
  State<AchievementsPage> createState() => _AchievementsPageState();
}

class _AchievementsPageState extends State<AchievementsPage> {
  int _filter = 0;

  void _details(Achievement a) {
    final hidden = a.secret && !a.unlocked;
    final c = tierColors[a.tier.clamp(0, 4)];
    showGlassSheet<void>(
      context,
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.scale(scale: 1.3, child: AchievementBadge(a: a, showTitle: false)),
          const SizedBox(height: 18),
          Text(
            hidden ? 'Geheimer Erfolg' : a.title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          Text(
            hidden ? 'Wird verraten, sobald du ihn schaffst.' : a.desc,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, height: 1.3),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
            decoration: ShapeDecoration(
              color: c.withValues(alpha: 0.25),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(tierNames[a.tier.clamp(0, 4)], style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 14),
          if (!a.unlocked) ...[
            ClipRSuperellipse(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(value: a.progress, minHeight: 10, color: c),
            ),
            const SizedBox(height: 6),
            Text(hidden ? '???' : a.progressText, style: const TextStyle(fontWeight: FontWeight.w700)),
          ] else
            const Text('Freigeschaltet!', style: TextStyle(fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final all = [...widget.list]
      ..sort((a, b) {
        if (a.unlocked != b.unlocked) return a.unlocked ? -1 : 1;
        return a.unlocked ? b.tier.compareTo(a.tier) : b.progress.compareTo(a.progress);
      });
    final shown = switch (_filter) {
      1 => all.where((a) => a.unlocked).toList(),
      2 => all.where((a) => !a.unlocked).toList(),
      _ => all,
    };
    final done = all.where((a) => a.unlocked).length;
    return Scaffold(
      body: AppBackground(
        sigma: st.bgBlur,
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: 'Erfolge',
                subtitle: '$done von ${all.length} freigeschaltet',
                onBack: () => Navigator.pop(context),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GlassSegments(
                  labels: const ['Alle', 'Geschafft', 'Offen'],
                  index: _filter,
                  onChanged: (i) => setState(() => _filter = i),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: SingleChildScrollView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 40),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 6,
                    runSpacing: 14,
                    children: [
                      for (final a in shown)
                        Pressable(
                          onTap: () => _details(a),
                          child: AchievementBadge(a: a),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===================================================================
//  Meldung bei neuen Erfolgen
// ===================================================================

/// Zeigt neu freigeschaltete Erfolge an (jeder nur einmal). Beim allerersten Mal
/// gibt es eine Zusammenfassung statt einer Flut von Meldungen.
Future<void> announceAchievements(BuildContext context, List<Achievement> list) => _announceChain = _announceChain
    .then((_) => context.mounted ? _announce(context, list) : null)
    .catchError((Object _) {});

Future<void> _announceChain = Future.value();

Future<void> _announce(BuildContext context, List<Achievement> list) async {
  final p = await SharedPreferences.getInstance();
  final unlocked = {
    for (final a in list)
      if (a.unlocked) a.id,
  };
  final seenRaw = p.getStringList('achSeen');
  if (seenRaw == null) {
    await p.setStringList('achSeen', unlocked.toList());
    if (unlocked.isNotEmpty && context.mounted) {
      _showUnlock(context, null, unlocked.length);
    }
    return;
  }
  final seen = seenRaw.toSet();
  final fresh = list.where((a) => a.unlocked && !seen.contains(a.id)).toList()
    ..sort((a, b) => b.tier.compareTo(a.tier));
  if (fresh.isEmpty) return;
  await p.setStringList('achSeen', {...seen, ...unlocked}.toList());
  if (context.mounted) _showUnlock(context, fresh.first, fresh.length);
}

void _showUnlock(BuildContext context, Achievement? a, int count) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  var removed = false;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _UnlockView(
      a: a,
      count: count,
      onDone: () {
        if (removed) return;
        removed = true;
        entry.remove();
      },
    ),
  );
  overlay.insert(entry);
  Haptic.ok();
}

class _UnlockView extends StatefulWidget {
  final Achievement? a;
  final int count;
  final VoidCallback onDone;
  const _UnlockView({required this.a, required this.count, required this.onDone});
  @override
  State<_UnlockView> createState() => _UnlockViewState();
}

class _UnlockViewState extends State<_UnlockView> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 650),
    reverseDuration: const Duration(milliseconds: 280),
  );
  late final CurvedAnimation _slide = CurvedAnimation(
    parent: _c,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );
  late final CurvedAnimation _pop = CurvedAnimation(parent: _c, curve: Curves.elasticOut, reverseCurve: Curves.easeIn);

  @override
  void initState() {
    super.initState();
    _c.forward();
    Future.delayed(const Duration(milliseconds: 4200), _hide);
  }

  Future<void> _hide() async {
    if (!mounted || _c.status == AnimationStatus.reverse) return;
    await _c.reverse();
    widget.onDone();
  }

  @override
  void dispose() {
    _slide.dispose();
    _pop.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.a;
    final c = a == null ? tierColors[2] : tierColors[a.tier.clamp(0, 4)];
    final title = a == null ? '${widget.count} Erfolge freigeschaltet!' : a.title;
    final sub = a == null
        ? 'Schau sie dir im Profil unter „Erfolge" an.'
        : (widget.count > 1 ? '${a.desc}\n+ ${widget.count - 1} weitere' : a.desc);
    return Positioned.fill(
      child: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: FadeTransition(
              opacity: _c,
              child: SlideTransition(
                position: Tween<Offset>(begin: const Offset(0, -1.4), end: Offset.zero).animate(_slide),
                child: GestureDetector(
                  onTap: _hide,
                  child: Material(
                    type: MaterialType.transparency,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Container(
                        decoration: ShapeDecoration(
                          shadows: [BoxShadow(color: c.withValues(alpha: 0.45), blurRadius: 28)],
                          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(30)),
                        ),
                        child: GlassPanel(
                          radius: 30,
                          tint: 0.22,
                          padding: const EdgeInsets.fromLTRB(12, 12, 18, 12),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ScaleTransition(
                                scale: _pop,
                                child: Container(
                                  width: 54,
                                  height: 54,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    gradient: LinearGradient(colors: [Color.lerp(c, Colors.white, 0.6)!, c]),
                                    border: Border.all(color: Colors.white.withValues(alpha: 0.8), width: 2),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(a?.emoji ?? '🏆', style: const TextStyle(fontSize: 28)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      a == null
                                          ? 'Willkommen bei den Erfolgen'
                                          : 'Erfolg freigeschaltet · ${tierNames[a.tier.clamp(0, 4)]}',
                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: c),
                                    ),
                                    Text(title, style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800)),
                                    Text(
                                      sub,
                                      maxLines: 3,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
