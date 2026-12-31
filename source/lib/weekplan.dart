import 'dart:convert';

import 'package:flutter/material.dart' hide Text;

import 'api/indy_api.dart';
import 'background.dart';
import 'native.dart';
import 'screens/pickers.dart';
import 'settings.dart';
import 'websync.dart';
import 'ui/ui.dart';
import 'i18n.dart';

/// Eine Stamm-Stunde: jede Woche gleich (Wochentag, Stunde, Lehrer, Fach, Taetigkeit).
class PlanSlot {
  final int day; // 0 = Montag
  final int hour;
  final String teacher, subject, activity;
  const PlanSlot(this.day, this.hour, this.teacher, this.subject, this.activity);
  Map<String, dynamic> toJson() => {'d': day, 'h': hour, 't': teacher, 's': subject, 'a': activity};
  static PlanSlot? fromJson(Object? o) {
    if (o is! Map) return null;
    return PlanSlot(
      (o['d'] as num?)?.toInt() ?? 0,
      (o['h'] as num?)?.toInt() ?? 0,
      '${o['t'] ?? ''}',
      '${o['s'] ?? ''}',
      '${o['a'] ?? ''}',
    );
  }

  String get label => '${weekdayNames[day.clamp(0, 6)]}, $hour. Std. · $teacher';
}

List<PlanSlot> loadPlan(AppSettings st) {
  try {
    final l = jsonDecode(st.weekPlan ?? '[]') as List;
    return l.map(PlanSlot.fromJson).whereType<PlanSlot>().toList()
      ..sort((a, b) => a.day != b.day ? a.day.compareTo(b.day) : a.hour.compareTo(b.hour));
  } catch (_) {
    return [];
  }
}

void savePlan(AppSettings st, List<PlanSlot> l) {
  st.update(() => st.weekPlan = l.isEmpty ? null : jsonEncode([for (final s in l) s.toJson()]));
  WebSync.touch('plan');
}

// ===================================================================
//  Einstellungs-Seite: Stamm-Stunden verwalten
// ===================================================================

class WeekPlanPage extends StatefulWidget {
  final IndyApi api;
  const WeekPlanPage({super.key, required this.api});
  @override
  State<WeekPlanPage> createState() => _WeekPlanPageState();
}

class _WeekPlanPageState extends State<WeekPlanPage> {
  bool _busy = false;

  Future<void> _add() async {
    final st = SettingsScope.of(context);
    setState(() => _busy = true);
    List<Offer> offers;
    List<Map<String, dynamic>> subjects;
    try {
      offers = (await widget.api.offers()).where((o) => !o.special && o.dayIndex < 5).toList()
        ..sort(
          (a, b) => a.dayIndex != b.dayIndex
              ? a.dayIndex.compareTo(b.dayIndex)
              : (a.hour != b.hour ? a.hour.compareTo(b.hour) : a.teacher.compareTo(b.teacher)),
        );
      subjects = await widget.api.subjects();
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        showToast(context, errorText(e), error: true);
      }
      return;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    final o = await pickFromList<Offer>(context, 'Stunde wählen', [
      for (final o in offers)
        PickItem<Offer>(
          o,
          '${o.dayLong}, ${o.hour}. Stunde',
          subtitle: '${o.teacher}${o.fullname.isNotEmpty ? ' · ${o.fullname}' : ''}',
          trailing: o.room,
        ),
    ]);
    if (o == null || !mounted) return;
    final subj = await pickSubject(context, subjects, selected: st.scSubject);
    if (subj == null || !mounted) return;
    final ctrl = TextEditingController(text: o.area.length >= 5 ? o.area : '');
    final act = await showGlassSheet<String>(
      context,
      Builder(
        builder: (ctx) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Was machst du in dieser Stunde? (mindestens 5 Zeichen, wird bei jedem Eintrag verwendet)',
              style: TextStyle(fontSize: 13.5),
            ),
            const SizedBox(height: 12),
            GlassField(controller: ctrl, hint: 'z. B. Hausübung Mathematik'),
            const SizedBox(height: 14),
            GlassButton(
              label: 'Übernehmen',
              onPressed: () {
                final t = ctrl.text.trim();
                if (t.length < 5) {
                  showToast(ctx, 'Bitte mindestens 5 Zeichen', error: true);
                  return;
                }
                Navigator.pop(ctx, t);
              },
            ),
          ],
        ),
      ),
      title: 'Tätigkeit',
    );
    ctrl.dispose();
    if (act == null || !mounted) return;
    final l = loadPlan(st)
      ..removeWhere((s) => s.day == o.dayIndex && s.hour == o.hour)
      ..add(PlanSlot(o.dayIndex, o.hour, o.teacher, subj, act));
    savePlan(st, l);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final plan = loadPlan(st);
    final on = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: 'Wochenplan',
                subtitle: 'Deine Stamm-Stunden',
                onBack: () => Navigator.pop(context),
                trailing: GlassIconButton(icon: AppIcons.plus, onTap: _busy ? null : _add),
              ),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                  children: [
                    CellGroup(
                      footer:
                          'Lege fest, welche IndY-Stunden du jede Woche besuchst. In der Stundenliste trägt '
                          '„Woche eintragen" dann alle freien Stamm-Stunden der nächsten 7 Tage auf einmal ein. '
                          'Volle Stunden kannst du mit der Glocke beobachten.',
                      children: [
                        if (plan.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 18),
                            child: Text(
                              _busy ? 'Lade Angebote …' : 'Noch keine Stamm-Stunden. Tippe auf +',
                              style: TextStyle(color: on.withValues(alpha: 0.7)),
                            ),
                          ),
                        for (final s in plan)
                          GlassCell(
                            icon: AppIcons.week,
                            iconColor: accent,
                            title: s.label,
                            subtitle: '${s.subject} · ${s.activity}',
                            trailing: GlassIconButton(
                              icon: AppIcons.trash,
                              size: 36,
                              onTap: () {
                                savePlan(st, plan.where((x) => !(x.day == s.day && x.hour == s.hour)).toList());
                                setState(() {});
                              },
                            ),
                          ),
                      ],
                    ),
                  ],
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
//  "Woche eintragen": alle Stamm-Stunden der naechsten 7 Tage
// ===================================================================

enum _St { ready, booked, full, missing, done, failed }

class _Cand {
  final PlanSlot slot;
  final String date;
  final Offer? offer;
  _St state;
  String? error;
  int? count;
  _Cand(this.slot, this.date, this.offer, this.state);
}

/// Zeigt, welche Stamm-Stunden eingetragen werden, und traegt sie auf Wunsch ein.
/// Gibt true zurueck, wenn mindestens ein Eintrag gemacht wurde.
Future<bool> runWeekPlan(BuildContext context, IndyApi api, AppSettings st) async {
  final plan = loadPlan(st);
  if (plan.isEmpty) return false;
  final r = await showGlassSheet<bool>(
    context,
    _WeekRun(api: api, plan: plan),
    title: 'Woche eintragen',
  );
  return r == true;
}

class _WeekRun extends StatefulWidget {
  final IndyApi api;
  final List<PlanSlot> plan;
  const _WeekRun({required this.api, required this.plan});
  @override
  State<_WeekRun> createState() => _WeekRunState();
}

class _WeekRunState extends State<_WeekRun> {
  List<_Cand>? _c;
  String? _err;
  bool _busy = false, _any = false;

  @override
  void initState() {
    super.initState();
    _prepare();
  }

  Future<void> _prepare() async {
    try {
      final n = DateTime.now();
      final from = DateTime(n.year, n.month, n.day + 1), to = DateTime(n.year, n.month, n.day + 7);
      final valid = {for (final v in await widget.api.validDays(ymd(from), ymd(to))) '${v['date']}'};
      final offers = await widget.api.offers();
      final out = <_Cand>[];
      for (var i = 1; i <= 7; i++) {
        final d = DateTime(n.year, n.month, n.day + i);
        final ds = ymd(d);
        if (!valid.contains(ds) || !inBookingWindow(d)) continue;
        for (final s in widget.plan.where((s) => s.day == d.weekday - 1)) {
          Offer? o;
          for (final x in offers) {
            if (!x.special && x.teacher == s.teacher && x.hour == s.hour && x.dayIndex == s.day) o = x;
          }
          out.add(_Cand(s, ds, o, o == null ? _St.missing : _St.ready));
        }
      }
      // bereits eingetragen? voll?
      final byDate = <String, List<_Cand>>{};
      for (final c in out) {
        (byDate[c.date] ??= []).add(c);
      }
      await Future.wait(
        byDate.entries.map((e) async {
          try {
            final entries = await widget.api.entriesForDate(e.key);
            final occ = await widget.api.occupancy(e.key, force: true);
            for (final c in e.value) {
              if ((entries[c.slot.hour] ?? const []).isNotEmpty) {
                c.state = _St.booked;
                continue;
              }
              final o = c.offer;
              if (o == null) continue;
              c.count = occ[o.occKey] ?? 0;
              if (o.slimit > 0 && c.count! >= o.slimit) c.state = _St.full;
            }
          } catch (_) {}
        }),
      );
      if (mounted) setState(() => _c = out);
    } catch (e) {
      if (mounted) setState(() => _err = errorText(e));
    }
  }

  Future<void> _book() async {
    final list = _c;
    if (list == null) return;
    setState(() => _busy = true);
    for (final c in list.where((c) => c.state == _St.ready)) {
      try {
        await widget.api.postEntry('normal', {
          'indy_date': c.date,
          'hour': c.slot.hour,
          'tid': c.slot.teacher,
          'subject': c.slot.subject,
          'activity': c.slot.activity,
        });
        c.state = _St.done;
        _any = true;
      } catch (e) {
        c.state = _St.failed;
        c.error = errorText(e);
      }
      if (mounted) setState(() {});
    }
    if (mounted) {
      setState(() => _busy = false);
      if (_any) Haptic.ok();
    }
  }

  Future<void> _watch(_Cand c) async {
    final o = c.offer;
    if (o == null) return;
    final on = await BgSync.toggleWatch(
      Watch(c.date, o.teacher, o.hour, o.slimit, '${o.teacher}, ${weekdayNames[c.slot.day]} ${o.hour}. Std.'),
    );
    if (mounted) {
      showToast(context, on ? 'Ich melde mich, sobald ein Platz frei wird 🔔' : 'Wecker aus');
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final c = _c;
    if (_err != null) return Text(_err!);
    if (c == null)
      return const Padding(
        padding: EdgeInsets.all(30),
        child: Center(child: GlassSpinner()),
      );
    if (c.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 16),
        child: Text('In den nächsten 7 Tagen gibt es keinen IndY-Tag mit deinen Stamm-Stunden.'),
      );
    }
    final ready = c.where((x) => x.state == _St.ready).length;
    (String, Color) info(_Cand x) => switch (x.state) {
      _St.ready => ('wird eingetragen', accent),
      _St.booked => ('schon eingetragen', const Color(0xFF30D158)),
      _St.full => ('voll (${x.count}/${x.offer?.slimit})', const Color(0xFFFF9F0A)),
      _St.missing => ('Angebot gibt es nicht mehr', const Color(0xFFFF453A)),
      _St.done => ('eingetragen ✓', const Color(0xFF30D158)),
      _St.failed => (x.error ?? 'Fehler', const Color(0xFFFF453A)),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final x in c) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${weekdayNames[x.slot.day]} ${dmy(x.date)} · ${x.slot.hour}. Std.',
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                      Text('${x.slot.teacher} · ${x.slot.subject}', style: TextStyle(color: on.withValues(alpha: 0.7))),
                      Text(
                        info(x).$1,
                        style: TextStyle(color: info(x).$2, fontWeight: FontWeight.w700, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                if (x.state == _St.full && !LindyNative.ios)
                  GlassIconButton(
                    icon: BgSync.watching('${x.date}|${x.offer?.teacher}|${x.offer?.hour}')
                        ? AppIcons.bell
                        : AppIcons.bellOff,
                    size: 40,
                    onTap: () => _watch(x),
                  ),
              ],
            ),
          ),
          const Hairline(),
        ],
        const SizedBox(height: 16),
        if (c.any((x) => x.state == _St.done || x.state == _St.failed))
          GlassButton(label: 'Fertig', onPressed: () => Navigator.pop(context, _any))
        else
          GlassButton(
            label: ready == 0 ? 'Nichts einzutragen' : '$ready ${ready == 1 ? 'Stunde' : 'Stunden'} eintragen',
            loading: _busy,
            onPressed: ready == 0 || _busy ? null : _book,
          ),
      ],
    );
  }
}
