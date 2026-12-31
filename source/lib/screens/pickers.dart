import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../ui/ui.dart';
import '../i18n.dart';

/// Lehrer mit Kuerzel, Name, Raum und Sprechstunden-Markierung.
class TeacherRow {
  final String tid, name, room;
  final bool consult;
  const TeacherRow(this.tid, this.name, this.room, this.consult);
}

List<TeacherRow> teacherRows(Iterable<Offer> offers) {
  final m = <String, TeacherRow>{};
  for (final o in offers.where((o) => !o.special)) {
    final r = m[o.teacher];
    m[o.teacher] = TeacherRow(
      o.teacher,
      o.fullname,
      (r != null && r.room.isNotEmpty) ? r.room : o.room,
      (r?.consult ?? false) || o.consult,
    );
  }
  return m.values.toList()..sort((a, b) => a.tid.toLowerCase().compareTo(b.tid.toLowerCase()));
}

/// Ein Eintrag in einer Auswahlliste.
class PickItem<T> {
  final T value;
  final String title;
  final String? subtitle, trailing;
  final bool flag; // roter Marker (z. B. Sprechstunde)
  const PickItem(this.value, this.title, {this.subtitle, this.trailing, this.flag = false});
  String get search => '$title ${subtitle ?? ''} ${trailing ?? ''}'.toLowerCase();
}

/// Auswahlliste im Glas-Fenster (mit Suche ab 9 Eintraegen).
Future<T?> pickFromList<T>(BuildContext context, String title, List<PickItem<T>> items, {T? selected}) {
  return showGlassSheet<T>(
    context,
    _PickerBody<T>(items: items, selected: selected),
    title: title,
  );
}

class _PickerBody<T> extends StatefulWidget {
  final List<PickItem<T>> items;
  final T? selected;
  const _PickerBody({required this.items, this.selected});
  @override
  State<_PickerBody<T>> createState() => _PickerBodyState<T>();
}

class _PickerBodyState<T> extends State<_PickerBody<T>> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final q = _q.trim().toLowerCase();
    final list = q.isEmpty ? widget.items : widget.items.where((i) => i.search.contains(q)).toList();
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.items.length > 8)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassField(
              hint: 'Suchen',
              icon: AppIcons.search,
              autocorrect: false,
              onChanged: (v) => setState(() => _q = v),
            ),
          ),
        if (list.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text(
              'Nichts gefunden.',
              textAlign: TextAlign.center,
              style: TextStyle(color: on.withValues(alpha: 0.6)),
            ),
          ),
        for (var i = 0; i < list.length; i++) ...[
          if (i > 0) const Hairline(),
          Pressable(
            scale: 0.98,
            onTap: () => Navigator.pop(context, list[i].value),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 4),
              child: Row(
                children: [
                  if (list[i].flag)
                    Container(
                      width: 10,
                      height: 10,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: ShapeDecoration(
                        color: const Color(0xFFFF453A),
                        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(3)),
                      ),
                    ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(list[i].title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                        if (list[i].subtitle != null)
                          Text(list[i].subtitle!, style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.62))),
                      ],
                    ),
                  ),
                  if (list[i].trailing != null)
                    Text(list[i].trailing!, style: const TextStyle(fontWeight: FontWeight.w700)),
                  if (widget.selected != null && widget.selected == list[i].value)
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Icon(AppIcons.check, size: 20, color: accent),
                    ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

Future<String?> pickTeacher(BuildContext context, List<TeacherRow> rows, {String? selected}) => pickFromList<String>(
  context,
  'Lehrer auswählen',
  [for (final r in rows) PickItem<String>(r.tid, '${r.tid}  ${r.name}', trailing: r.room, flag: r.consult)],
  selected: selected,
);

Future<String?> pickSubject(BuildContext context, List<Map<String, dynamic>> subs, {String? selected}) =>
    pickFromList<String>(context, 'Fach auswählen', [
      for (final s in subs) PickItem<String>('${s['subject']}', '${s['subject']}', subtitle: '${s['longname'] ?? ''}'),
    ], selected: selected);
