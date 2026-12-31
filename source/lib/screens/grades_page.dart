import 'package:flutter/material.dart' hide Text;

import '../fun/grades.dart';
import '../fun/wrapped.dart';
import '../settings.dart';
import '../fun/subject_colors.dart';
import '../ui/ui.dart';
import '../i18n.dart';

/// Noten-Rechner: Faecher mit Noten, gewichteter Schnitt und "Was brauche ich?".
class GradesPage extends StatelessWidget {
  /// Faecher aus LUntis als Vorschlaege (Langnamen)
  final List<String> suggestions;
  const GradesPage({super.key, this.suggestions = const []});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: ListenableBuilder(
            listenable: Listenable.merge([Grades.subjects, Grades.lockTick]),
            builder: (context, _) {
              final list = Grades.subjects.value;
              if (!Grades.visible(SettingsScope.of(context))) return const _Locked();
              final all = Grades.overall(list);
              final count = list.fold<int>(0, (n, s) => n + s.grades.length);
              return Column(
                children: [
                  ScreenHeader(
                    title: 'Noten',
                    subtitle: all == null ? 'Noch keine Noten' : 'Ø ${Grades.avgLabel(all)} · $count Noten',
                    onBack: () => Navigator.pop(context),
                    trailing: GlassIconButton(
                      icon: AppIcons.plus,
                      size: 40,
                      onTap: () => addSubjectSheet(context, suggestions),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      physics: skinPhysics(),
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                      children: [
                        Constrained(
                          maxWidth: 640,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _OverallCard(avg: all, subjects: list.length, count: count),
                              const SizedBox(height: 14),
                              if (list.isEmpty)
                                FrostCard(
                                  radius: 26,
                                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
                                  child: Column(
                                    children: [
                                      const Text(
                                        'Leg ein Fach an und trag deine Noten ein. LIndy rechnet den Schnitt '
                                        'und sagt dir, was du bei der nächsten Schularbeit brauchst.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 15, height: 1.35),
                                      ),
                                      const SizedBox(height: 14),
                                      GlassButton(
                                        label: 'Fach hinzufügen',
                                        icon: AppIcons.plus,
                                        onPressed: () => addSubjectSheet(context, suggestions),
                                      ),
                                    ],
                                  ),
                                ),
                              for (final (i, s) in list.indexed) ...[
                                if (i > 0) const SizedBox(height: 12),
                                Appear(
                                  index: i,
                                  child: SubjectCard(subject: s),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Gesamtschnitt + wie stark Schularbeiten zaehlen.
class _OverallCard extends StatelessWidget {
  final double? avg;
  final int subjects, count;
  const _OverallCard({required this.avg, required this.subjects, required this.count});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final st = SettingsScope.of(context);
    final a = avg;
    return FrostCard(
      radius: 26,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              // konzentrisch: 26 aussen - 14 Abstand = 12
              GradeBadge(value: a, size: 64, radius: concentric(26, 14), big: true),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Gesamtschnitt', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(
                      a == null
                          ? 'Mittel aller Fächer'
                          : '$subjects ${subjects == 1 ? 'Fach' : 'Fächer'} · $count ${count == 1 ? 'Note' : 'Noten'}',
                      style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.7)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Schularbeiten zählen',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 6),
          ValueListenableBuilder<int>(
            valueListenable: Grades.saWeight,
            builder: (context, w, _) => GlassSegments(
              labels: const ['einfach', 'doppelt', 'dreifach'],
              index: w - 1,
              height: 40,
              onChanged: (i) => Grades.setSaWeight(i + 1),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Icon(AppIcons.fingerprint, size: 19, color: on.withValues(alpha: 0.75)),
              const SizedBox(width: 10),
              const Expanded(
                child: Text('Mit Fingerabdruck schützen', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              ),
              GlassSwitch(
                value: st.gradesLock,
                onChanged: (v) async {
                  Haptic.select();
                  // einschalten nur, wenn das Entsperren auf diesem Handy klappt
                  if (v && !await Grades.unlock()) return;
                  st.update(() => st.gradesLock = v);
                },
              ),
            ],
          ),
          if (a != null) ...[
            const SizedBox(height: 12),
            GlassButton(
              label: 'Zeugnis-Rückblick',
              icon: AppIcons.wrapped,
              filled: false,
              height: 50,
              onPressed: () => openGradeWrapped(context),
            ),
          ],
        ],
      ),
    );
  }
}

/// Ein Fach: Schnitt, alle Noten als Kaestchen, Ziel und was man noch braucht.
class SubjectCard extends StatelessWidget {
  final GradeSubject subject;

  /// kompakt fuer den Start-Tab (ohne Ziel-Zeile)
  final bool compact;
  const SubjectCard({super.key, required this.subject, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final s = subject;
    final a = Grades.avg(s);
    final need = Grades.need(s);
    return FrostCard(
      radius: 26,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Pressable(
            scale: 0.985,
            onTap: () => subjectSheet(context, s),
            child: Row(
              children: [
                SubjectStripe(s.name, height: 26),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: -0.2),
                  ),
                ),
                const SizedBox(width: 8),
                if (Grades.trend(s).abs() >= 0.05) ...[
                  // Trend durch die letzte Note
                  Icon(
                    Grades.trend(s) > 0 ? AppIcons.up : AppIcons.down,
                    size: 20,
                    color: Grades.trend(s) > 0 ? const Color(0xFF30C55A) : const Color(0xFFFF453A),
                  ),
                  const SizedBox(width: 6),
                ],
                // konzentrisch zur Kartenecke: 26 - 12 = 14
                GradeBadge(value: a, size: 46, radius: concentric(26, 12)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (i, g) in s.grades.indexed)
                Pressable(
                  scale: 0.92,
                  onTap: () => gradeSheet(context, s, index: i),
                  child: _GradeChip(grade: g),
                ),
              Pressable(
                scale: 0.92,
                onTap: () => gradeSheet(context, s),
                child: _AddChip(on: on),
              ),
            ],
          ),
          if (!compact && s.grades.length >= 2) ...[
            const SizedBox(height: 12),
            // Notenverlauf: Punkte je Note (Schularbeit groesser), Linie = Schnitt nach jeder Note
            SizedBox(
              height: 86,
              child: CustomPaint(painter: _ChartPainter(s, on), size: Size.infinite),
            ),
          ],
          if (!compact) ...[
            const SizedBox(height: 12),
            Pressable(
              scale: 0.985,
              onTap: () => subjectSheet(context, s),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: ShapeDecoration(
                  color: on.withValues(alpha: 0.06),
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Row(
                  children: [
                    Icon(AppIcons.target, size: 18, color: accent),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: 'Ziel Ø ${Grades.label(s.target)}: ',
                              style: const TextStyle(fontWeight: FontWeight.w700),
                            ),
                            TextSpan(
                              text: switch (need.kind) {
                                NeedKind.safe => 'schaffst du sicher',
                                NeedKind.impossible => 'mit einer Schularbeit nicht mehr erreichbar',
                                NeedKind.need => 'nächste Schularbeit mindestens ${Grades.label(need.grade)}',
                              },
                            ),
                          ],
                        ),
                        style: TextStyle(fontSize: 14, height: 1.3, color: on.withValues(alpha: 0.85)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Notenverlauf eines Fachs: 1 oben, 5 unten.
class _ChartPainter extends CustomPainter {
  final GradeSubject s;
  final Color on;
  _ChartPainter(this.s, this.on);

  @override
  void paint(Canvas canvas, Size size) {
    const left = 18.0, pad = 6.0;
    final w = size.width - left - pad, h = size.height - 2 * pad;
    double y(double v) => pad + (v - 1) / 4 * h;
    final g = s.grades;
    double x(int i) => left + (g.length == 1 ? w / 2 : i * w / (g.length - 1));
    final grid = Paint()
      ..color = on.withValues(alpha: 0.1)
      ..strokeWidth = 1;
    final tp = TextPainter(textDirection: TextDirection.ltr);
    for (var v = 1; v <= 5; v++) {
      canvas.drawLine(Offset(left, y(v.toDouble())), Offset(size.width - pad, y(v.toDouble())), grid);
      if (v == 1 || v == 3 || v == 5) {
        tp.text = TextSpan(
          text: '$v',
          style: TextStyle(fontSize: 10, color: on.withValues(alpha: 0.5)),
        );
        tp.layout();
        tp.paint(canvas, Offset(0, y(v.toDouble()) - tp.height / 2));
      }
    }
    // laufender Schnitt
    final path = Path();
    for (var i = 0; i < g.length; i++) {
      final a = Grades.avg(GradeSubject(s.name, grades: g.sublist(0, i + 1)))!;
      i == 0 ? path.moveTo(x(i), y(a)) : path.lineTo(x(i), y(a));
    }
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = accent,
    );
    for (var i = 0; i < g.length; i++) {
      final c = Grades.color(g[i].v);
      final r = g[i].kind == 0 ? 5.5 : 4.0;
      canvas.drawCircle(Offset(x(i), y(g[i].v)), r + 1.5, Paint()..color = on.withValues(alpha: 0.15));
      canvas.drawCircle(Offset(x(i), y(g[i].v)), r, Paint()..color = c);
    }
  }

  @override
  bool shouldRepaint(_ChartPainter o) => true; // Noten werden in place geaendert
}

/// Gesperrt: erst entsperren, dann Noten zeigen.
class _Locked extends StatelessWidget {
  const _Locked();
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      children: [
        ScreenHeader(title: 'Noten', onBack: () => Navigator.pop(context)),
        const Spacer(),
        Icon(AppIcons.lock, size: 46, color: on.withValues(alpha: 0.7)),
        const SizedBox(height: 14),
        const Text('Noten sind geschützt', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
        const SizedBox(height: 18),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: GlassButton(label: 'Entsperren', icon: AppIcons.fingerprint, onPressed: Grades.unlock),
        ),
        const Spacer(flex: 2),
      ],
    );
  }
}

/// Zeugnis-Rueckblick (Folien wie beim Wrapped)
void openGradeWrapped(BuildContext context) {
  Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<void>(
      opaque: true,
      transitionDuration: const Duration(milliseconds: 420),
      pageBuilder: (_, _, _) => WrappedPage(data: WrappedData.from(null, const {}, const [], null), grades: true),
      transitionsBuilder: (_, a, _, child) => GlassFade(
        opacity: a,
        child: ScaleTransition(scale: Tween(begin: 0.94, end: 1.0).animate(a), child: child),
      ),
    ),
  );
}

/// Farbiges Squircle-Kaestchen mit Note bzw. Schnitt.
class GradeBadge extends StatelessWidget {
  final double? value;
  final double size, radius;
  final bool big;
  const GradeBadge({super.key, required this.value, this.size = 44, this.radius = 14, this.big = false});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final v = value;
    final c = v == null ? on.withValues(alpha: 0.35) : Grades.color(v);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: c.withValues(alpha: 0.18),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: c.withValues(alpha: 0.55), width: 1.2),
        ),
      ),
      child: FittedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Text(
            v == null ? '–' : Grades.avgLabel(v),
            style: TextStyle(
              fontSize: big ? 22 : 15,
              fontWeight: FontWeight.w800,
              color: v == null ? on.withValues(alpha: 0.5) : c,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ),
    );
  }
}

class _GradeChip extends StatelessWidget {
  final Grade grade;
  const _GradeChip({required this.grade});
  @override
  Widget build(BuildContext context) {
    final c = Grades.color(grade.v);
    return Container(
      constraints: const BoxConstraints(minWidth: 46),
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: ShapeDecoration(
        color: c.withValues(alpha: 0.16),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: c.withValues(alpha: grade.kind == 0 ? 0.8 : 0.35),
            width: grade.kind == 0 ? 1.6 : 1,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            Grades.label(grade.v),
            style: TextStyle(fontSize: 16, height: 1.05, fontWeight: FontWeight.w800, color: c),
          ),
          Text(
            Grades.kindsShort[grade.kind],
            style: TextStyle(fontSize: 10, height: 1.1, fontWeight: FontWeight.w700, color: c.withValues(alpha: 0.85)),
          ),
        ],
      ),
    );
  }
}

class _AddChip extends StatelessWidget {
  final Color on;
  const _AddChip({required this.on});
  @override
  Widget build(BuildContext context) => Container(
    width: 46,
    height: 46,
    decoration: ShapeDecoration(
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: on.withValues(alpha: 0.25), width: 1.2),
      ),
    ),
    child: Icon(AppIcons.plus, size: 22, color: accent),
  );
}

// ---------------------------------------------------------------------
//  Sheets
// ---------------------------------------------------------------------

/// Noten-Auswahl 1, 1-2, 2 ... 5
const _values = [1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0];

String _today() {
  final n = DateTime.now();
  return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
}

/// Neue Note (index == null) oder Note bearbeiten.
Future<void> gradeSheet(BuildContext context, GradeSubject s, {int? index}) => showGlassSheet<void>(
  context,
  _GradeSheet(subject: s, index: index),
  title: s.name,
);

class _GradeSheet extends StatefulWidget {
  final GradeSubject subject;
  final int? index;
  const _GradeSheet({required this.subject, this.index});
  @override
  State<_GradeSheet> createState() => _GradeSheetState();
}

class _GradeSheetState extends State<_GradeSheet> {
  late int _kind;
  double? _v;
  late final TextEditingController _note;

  @override
  void initState() {
    super.initState();
    final i = widget.index;
    final g = i == null ? null : widget.subject.grades[i];
    _kind = g?.kind ?? 0;
    _v = g?.v;
    _note = TextEditingController(text: g?.note ?? '');
  }

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _save() {
    final v = _v;
    if (v == null) return;
    final i = widget.index;
    final old = i == null ? null : widget.subject.grades[i];
    final g = Grade(v, _kind, old?.date ?? _today(), _note.text.trim());
    Grades.edit((_) {
      if (i == null) {
        widget.subject.grades.add(g);
      } else {
        widget.subject.grades[i] = g;
      }
    });
    Haptic.ok();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassSegments(labels: Grades.kinds, index: _kind, height: 40, onChanged: (k) => setState(() => _kind = k)),
        const SizedBox(height: 16),
        Text(
          'Note',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, c) {
            // 5 pro Zeile: ganze Noten oben, Zwischennoten darunter
            final w = (c.maxWidth - 4 * 8) / 5;
            Widget pick(double v) {
              final sel = _v == v;
              final col = Grades.color(v);
              return Pressable(
                scale: 0.9,
                onTap: () {
                  Haptic.select();
                  setState(() => _v = v);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  width: w,
                  height: 48,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: sel ? col : col.withValues(alpha: 0.14),
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(14),
                      side: BorderSide(color: col.withValues(alpha: sel ? 1 : 0.4), width: 1.2),
                    ),
                  ),
                  child: Text(
                    Grades.label(v),
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: sel ? onAccent(col) : col),
                  ),
                ),
              );
            }

            return Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [for (final v in _values.where((v) => v == v.floorToDouble())) pick(v)],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [for (final v in _values.where((v) => v != v.floorToDouble())) pick(v)],
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 14),
        GlassField(hint: 'Notiz (optional, z. B. Thema)', controller: _note, icon: AppIcons.edit),
        const SizedBox(height: 16),
        GlassButton(label: 'Speichern', icon: AppIcons.check, onPressed: _v == null ? null : _save),
        if (widget.index != null) ...[
          const SizedBox(height: 10),
          GlassButton(
            label: 'Note löschen',
            icon: AppIcons.trash,
            filled: false,
            danger: true,
            onPressed: () {
              Grades.edit((_) => widget.subject.grades.removeAt(widget.index!));
              Navigator.pop(context);
            },
          ),
        ],
      ],
    );
  }
}

/// Neues Fach (mit Vorschlaegen aus LUntis).
Future<void> addSubjectSheet(BuildContext context, List<String> suggestions) =>
    showGlassSheet<void>(context, _AddSubjectSheet(suggestions: suggestions), title: 'Fach hinzufügen');

class _AddSubjectSheet extends StatefulWidget {
  final List<String> suggestions;
  const _AddSubjectSheet({required this.suggestions});
  @override
  State<_AddSubjectSheet> createState() => _AddSubjectSheetState();
}

class _AddSubjectSheetState extends State<_AddSubjectSheet> {
  final _name = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _add(String name) {
    final n = name.trim();
    if (n.isEmpty) return;
    final exists = Grades.subjects.value.any((s) => s.name.toLowerCase() == n.toLowerCase());
    if (!exists) Grades.edit((l) => l.add(GradeSubject(n)));
    Haptic.ok();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final have = {for (final s in Grades.subjects.value) s.name.toLowerCase()};
    final sugg = [
      for (final s in widget.suggestions)
        if (!have.contains(s.toLowerCase())) s,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassField(
          hint: 'Fach, z. B. Mathematik',
          controller: _name,
          icon: AppIcons.school,
          autofocus: sugg.isEmpty,
          action: TextInputAction.done,
          onSubmitted: _add,
        ),
        if (sugg.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            'Aus deinem Stundenplan',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final s in sugg) GlassChip(label: s, onTap: () => _add(s))],
          ),
        ],
        const SizedBox(height: 16),
        GlassButton(label: 'Hinzufügen', icon: AppIcons.plus, onPressed: () => _add(_name.text)),
      ],
    );
  }
}

/// Fach: Ziel-Schnitt, umbenennen, loeschen.
Future<void> subjectSheet(BuildContext context, GradeSubject s) =>
    showGlassSheet<void>(context, _SubjectSheet(subject: s), title: s.name);

class _SubjectSheet extends StatefulWidget {
  final GradeSubject subject;
  const _SubjectSheet({required this.subject});
  @override
  State<_SubjectSheet> createState() => _SubjectSheetState();
}

class _SubjectSheetState extends State<_SubjectSheet> {
  late final TextEditingController _name = TextEditingController(text: widget.subject.name);

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final s = widget.subject;
    const targets = [1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Ziel-Schnitt',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in targets)
              GlassChip(
                label: Grades.label(t),
                selected: s.target == t,
                color: Grades.color(t),
                onTap: () {
                  Haptic.select();
                  Grades.edit((_) => s.target = t);
                  setState(() {});
                },
              ),
          ],
        ),
        const SizedBox(height: 16),
        GlassField(hint: 'Name', controller: _name, icon: AppIcons.edit, action: TextInputAction.done),
        const SizedBox(height: 16),
        GlassButton(
          label: 'Fertig',
          icon: AppIcons.check,
          onPressed: () {
            final n = _name.text.trim();
            if (n.isNotEmpty && n != s.name) Grades.edit((_) => s.name = n);
            Navigator.pop(context);
          },
        ),
        const SizedBox(height: 10),
        GlassButton(
          label: 'Fach löschen',
          icon: AppIcons.trash,
          filled: false,
          danger: true,
          onPressed: () async {
            final ok = await showGlassConfirm(
              context,
              title: '${s.name} löschen?',
              message: 'Alle ${s.grades.length} Noten in diesem Fach werden gelöscht.',
              confirmLabel: 'Löschen',
              danger: true,
            );
            if (!ok || !context.mounted) return;
            Grades.edit((l) => l.remove(s));
            Navigator.pop(context);
          },
        ),
      ],
    );
  }
}
