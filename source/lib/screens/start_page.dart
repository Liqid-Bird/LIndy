import 'dart:async';
import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/indy_api.dart';
import '../fun/p5.dart';
import '../native.dart';
import '../share/entry_share.dart';
import '../fun/share_util.dart' show shareText;

import 'package:qr_flutter/qr_flutter.dart';

import 'about_page.dart';
import '../fun/grades.dart';
import '../fun/subject_colors.dart';
import 'grades_page.dart';
import 'entry_sheets.dart' show DaySheet;
import '../settings.dart';
import '../ui/ui.dart';
import '../untis.dart';
import '../websync.dart';
import '../i18n.dart';

/// App im Vordergrund? (Timer laufen sonst im Hintergrund weiter und kosten Akku)
bool get _fg {
  final s = WidgetsBinding.instance.lifecycleState;
  return s == null || s == AppLifecycleState.resumed;
}

// ===================================================================
//  Heute-Tab (bis 2.7 "Start"): Universal-Suche, Countdown bis zur Pause und nur das,
//  was gerade zaehlt (Aenderungen, offene Tests, Schularbeiten und Hausuebungen)
// ===================================================================

const _cSa = Color(0xFFFF4D6D);
const _cTest = Color(0xFFFFA726);
const _cHue = Color(0xFF0A84FF);
const _cGreen = Color(0xFF1FC796);

Color _kindColor(String k) => switch (k) {
  'sa' => _cSa,
  'test' => _cTest,
  _ => _cHue,
};
String _kindShort(String k) => switch (k) {
  'sa' => 'SA',
  'test' => 'T',
  _ => 'HÜ',
};

DateTime _day0(DateTime d) => DateTime(d.year, d.month, d.day);

/// "Heute", "Morgen", "Übermorgen" oder der Wochentag, dazu das Datum.
String _relDay(String date, {bool withDate = true}) {
  final d = DateTime.parse(date);
  final diff = _day0(d).difference(_day0(DateTime.now())).inDays;
  final name = switch (diff) {
    0 => 'Heute',
    1 => 'Morgen',
    2 => 'Übermorgen',
    _ => weekdayNames[d.weekday - 1],
  };
  return withDate ? '$name, ${d.day}.${d.month}.' : name;
}

/// Fuer die Universal-Suche: "Morgen, 2.12." und die Farbe der Art.
String relDayText(String date) => _relDay(date);
Color taskKindColor(String kind) => _kindColor(kind);

class StartPage extends StatefulWidget {
  final IndyApi api;
  final VoidCallback onOpenUntis;

  /// App-Aktion ausfuehren ('tab:untis', 'new_entry', 'settings', ...), z. B. aus der Universal-Suche.
  final ValueChanged<String> onAction;

  /// Wird nach jedem neuen IndY-Eintrag hochgezaehlt (dann laedt der IndY-Bereich neu).
  final ValueNotifier<int>? changed;
  const StartPage({super.key, required this.api, required this.onOpenUntis, required this.onAction, this.changed});
  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> with WidgetsBindingObserver {
  Map<String, List<UntisLesson>> _lessons = const {};
  List<UntisHoliday> _hol = const [];
  List<UntisTask> _tasks = const [];
  List<UntisTask> _own = const [];
  Set<String> _done = {};
  String? _taskErr;
  DateTime? _stand; // offline: Stand der angezeigten Daten
  bool _showDone = false; // erledigte Eintraege einblenden
  bool _loading = false, _loaded = false;
  bool _weekendChecked = false;

  /// Freitag nach der letzten Stunde: einmal pro Woche ein kleiner Wochenend-Moment
  Future<void> _checkWeekend() async {
    final n = DateTime.now();
    if (n.weekday != 5) return;
    final today = (_lessons[ymd(n)] ?? const <UntisLesson>[]).where((l) => !l.cancelled || l.isIndy).toList();
    if (today.isEmpty) return;
    final end = today.map((l) => l.end).reduce((a, b) => a > b ? a : b);
    if (n.hour * 100 + n.minute < end) {
      // noch Unterricht: genau zum Schluss nochmal schauen (falls die App offen bleibt)
      final e = DateTime(n.year, n.month, n.day, end ~/ 100, end % 100);
      Timer(e.difference(n) + const Duration(seconds: 2), () {
        if (mounted && _fg) _checkWeekend();
      });
      return;
    }
    final p = await SharedPreferences.getInstance();
    if (p.getString('weekendShown') == ymd(n) || !mounted) return;
    await p.setString('weekendShown', ymd(n));
    if (mounted) showWeekendMoment(context);
  }

  bool? _wasConfigured;
  DateTime? _lastLoad;
  Timer? _refresh;
  // IndY: heute (falls IndY-Tag) und der naechste IndY-Tag, je Stunde die Eintraege
  List<(DateTime, Map<int, List<Map<String, dynamic>>>)> _indy = const [];
  Map<String, String> _subjectNames = const {}; // IndY-Fachkuerzel -> Name
  Map<String, String> _teacherNames = const {}; // Kuerzel -> Name
  bool _indyLoaded = false;
  String? _indyErr;

  DateTime get _today => _day0(DateTime.now());
  DateTime get _monday => DateTime(_today.year, _today.month, _today.day - (_today.weekday - 1));
  DateTime get _sunday => DateTime(_monday.year, _monday.month, _monday.day + 6);
  DateTime get _end => DateTime(_monday.year, _monday.month, _monday.day + 13); // Sonntag naechste Woche

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadLocal();
    Grades.load();
    widget.changed?.addListener(_loadIndy);
    WebSync.pulled.addListener(_loadLocal); // im Web geaendert: eigene Aufgaben neu lesen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _load();
      _loadHolidays();
      _loadIndy();
    });
    _refresh = Timer.periodic(const Duration(minutes: 30), (_) {
      if (_fg) _load(force: true); // im Hintergrund kein Netz
    });
    // Tests/Schularbeiten von heute verschwinden, sobald ihre Stunde vorbei ist: jede Minute pruefen
    _tick = Timer.periodic(const Duration(minutes: 1), (_) {
      if (!_fg || !mounted) return;
      final over = _overCount();
      if (over != _lastOver) setState(() => _lastOver = over);
    });
  }

  Timer? _tick;
  int _lastOver = 0;

  int _overCount() => [..._tasks, ..._own].where(_over).length;

  /// Test oder Schularbeit von heute, deren Stunde schon vorbei ist (dann nicht mehr auf Heute).
  /// Ende: von WebUntis, sonst die Stunde, die zur Anfangszeit beginnt, sonst die (Doppel-)Stunde
  /// des Fachs heute. Ohne Anhaltspunkt bleibt der Eintrag bis morgen stehen.
  bool _over(UntisTask t) {
    final today = ymd(_today);
    if (t.kind == 'hue' || t.date != today) return false;
    var end = t.end;
    if (end == 0) {
      final les = [...?_lessons[today]]..sort((x, y) => x.start.compareTo(y.start));
      final su = t.subject.trim().toLowerCase();
      // erste passende Stunde, dann direkt anschliessende Stunden desselben Fachs dazu (Doppelstunde)
      var i = les.indexWhere(
        (l) =>
            !l.cancelled &&
            (t.start > 0
                ? l.start == t.start
                : su.isNotEmpty && (l.subject.toLowerCase() == su || l.longName.toLowerCase() == su)),
      );
      if (i < 0) return false;
      end = les[i].end;
      while (i + 1 < les.length &&
          les[i + 1].subject == les[i].subject &&
          !les[i + 1].cancelled &&
          _mins(les[i + 1].start) - _mins(end) <= 15) {
        i++;
        end = les[i].end;
      }
    }
    final n = DateTime.now();
    return n.hour * 100 + n.minute >= end;
  }

  static int _mins(int hhmm) => hhmm ~/ 100 * 60 + hhmm % 100;

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.changed?.removeListener(_loadIndy);
    WebSync.pulled.removeListener(_loadLocal);
    _refresh?.cancel();
    _tick?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.resumed) {
      _load();
      _loadIndy(quiet: true);
    }
  }

  DateTime? _indyAt;

  /// IndY-Eintraege fuer heute (wenn IndY-Tag) und den naechsten IndY-Tag.
  Future<void> _loadIndy({bool quiet = false}) async {
    final at = _indyAt;
    if (quiet && at != null && DateTime.now().difference(at) < const Duration(minutes: 3)) return;
    _indyAt = DateTime.now();
    final api = widget.api;
    final t = _today;
    try {
      var days = <DateTime>[];
      try {
        final m = await api.dayStatus(ymd(t), ymd(DateTime(t.year, t.month, t.day + 8)));
        days = [
          for (final k in m.keys)
            if (DateTime.tryParse(k) != null) _day0(DateTime.parse(k)),
        ]..sort();
      } catch (_) {
        days = [t, DateTime(t.year, t.month, t.day + 1)];
      }
      final pick = [if (days.contains(t)) t, ...days.where((d) => d.isAfter(t)).take(1)];
      final out = <(DateTime, Map<int, List<Map<String, dynamic>>>)>[];
      for (final d in pick) {
        out.add((d, await api.entriesForDate(ymd(d))));
      }
      // Namen fuer Fach und Lehrer (beides gecacht bzw. selten)
      if (_subjectNames.isEmpty) {
        try {
          _subjectNames = {for (final s in await api.subjects()) '${s['subject']}': '${s['longname'] ?? ''}'.trim()};
        } catch (_) {}
      }
      try {
        _teacherNames = {for (final o in await api.offers()) o.teacher: o.fullname};
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _indy = out;
        _indyErr = null;
        _indyLoaded = true;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _indyErr = errorText(e);
        _indyLoaded = true;
      });
    }
  }

  Future<void> _openDay(DateTime d) async {
    final msg = await showGlassSheet<String>(context, DaySheet(api: widget.api, date: d));
    if (msg != null && mounted) {
      showToast(context, msg);
      widget.onAction('changed');
    }
    _loadIndy();
  }

  Future<void> _scan() async {
    if (await receiveSharedEntry(context, widget.api) && mounted) {
      showToast(context, 'Eingetragen');
      widget.onAction('changed');
    }
  }

  /// Ferien fuer den Countdown (WebUntis + eingebauter NOe-Kalender, geht auch ohne LUntis-Anmeldung).
  Future<void> _loadHolidays() async {
    if (!mounted) return;
    try {
      final h = await Untis.instance.holidays(SettingsScope.of(context));
      if (mounted) setState(() => _hol = h);
    } catch (_) {}
  }

  Future<void> _loadLocal() async {
    final p = await SharedPreferences.getInstance();
    try {
      final raw = jsonDecode(p.getString('myTasks') ?? '[]') as List;
      _own = raw.map(UntisTask.fromJson).whereType<UntisTask>().toList();
    } catch (_) {
      _own = const [];
    }
    _done = (p.getStringList('taskDone') ?? const []).toSet();
    // Offline zuerst: den letzten Stand sofort zeigen, frisch geladen wird danach leise
    final next = DateTime(_monday.year, _monday.month, _monday.day + 7);
    final w1 = await Untis.cachedWeek(_monday);
    final w2 = await Untis.cachedWeek(next);
    final ct = await Untis.cachedTasks(_today, _end);
    if (!_loaded) {
      if (_lessons.isEmpty) _lessons = {...w1, ...w2};
      if (_tasks.isEmpty) _tasks = ct;
    }
    if (mounted) setState(() {});
  }

  Future<void> _saveLocal() async {
    final p = await SharedPreferences.getInstance();
    // alte eigene Eintraege (vor dieser Woche) aufraeumen
    final keepFrom = ymd(_monday);
    _own = _own.where((t) => t.date.compareTo(keepFrom) >= 0).toList();
    await p.setString('myTasks', jsonEncode([for (final t in _own) t.toJson()]));
    await p.setStringList('taskDone', _done.toList());
    WebSync.touch('tasks');
    WebSync.touch('done');
  }

  Future<void> _load({bool force = false}) async {
    if (!mounted) return;
    final st = SettingsScope.of(context);
    if (!Untis.configured(st)) {
      setState(() => _loaded = true);
      return;
    }
    final last = _lastLoad;
    if (!force && last != null && DateTime.now().difference(last) < const Duration(minutes: 5)) return;
    _lastLoad = DateTime.now();
    setState(() => _loading = true);
    var les = <String, List<UntisLesson>>{};
    var weeksOk = 0;
    for (final m in [_monday, DateTime(_monday.year, _monday.month, _monday.day + 7)]) {
      try {
        les.addAll(await Untis.instance.week(st, m));
        weeksOk++;
      } catch (_) {}
    }
    final fromCache = Untis.instance.fromCache;
    // IndY-Stunden (heute und morgen) in den Plan haengen, sonst wirken sie wie Freistunden
    try {
      final grid = await Untis.instance.timegrid(st);
      final indy = <String, Map<int, List<Map<String, dynamic>>>>{};
      for (final off in [0, 1]) {
        final d = ymd(DateTime(_today.year, _today.month, _today.day + off));
        try {
          indy[d] = await widget.api.entriesForDate(d);
        } catch (_) {}
      }
      les = _withIndy(les, indy, grid);
    } catch (_) {}
    (List<UntisTask>, String?) t = (const <UntisTask>[], null);
    try {
      t = await Untis.instance.tasks(st, _today, _end);
    } catch (e) {
      t = (const <UntisTask>[], '$e');
    }
    // nichts frisch bekommen, aber ein Stand ist da: der bleibt stehen ("Stand 07:42" statt Fehler)
    final keepOld = weeksOk == 0 && _lessons.isNotEmpty;
    final stand = keepOld || fromCache ? (await Untis.lastSync() ?? DateTime.now()) : null;
    if (!mounted) return;
    setState(() {
      if (!keepOld) _lessons = les;
      if (t.$1.isNotEmpty || !keepOld) _tasks = t.$1;
      _taskErr = t.$2;
      _stand = stand;
      _loading = false;
      _loaded = true;
    });
  }

  /// IndY-Eintraege als Stunden einsetzen: ersetzen eine IndY-Stunde aus Untis (oder eine entfallene)
  /// in derselben Zeit, eine echte Stunde hat Vorrang.
  static Map<String, List<UntisLesson>> _withIndy(
    Map<String, List<UntisLesson>> les,
    Map<String, Map<int, List<Map<String, dynamic>>>> indy,
    Map<int, List<(String, int, int)>> grid,
  ) {
    final out = {
      for (final e in les.entries) e.key: [...e.value],
    };
    indy.forEach((date, hours) {
      final d = DateTime.parse(date);
      final g = grid[d.weekday % 7 + 1];
      final units = (g == null || g.isEmpty) ? (grid[2] ?? const <(String, int, int)>[]) : g;
      if (units.isEmpty) return;
      final list = out[date] ??= <UntisLesson>[];
      hours.forEach((hour, entries) {
        final real = entries.where((e) => '${e['type']}' != 'entryabsence').toList();
        if (real.isEmpty) return;
        (String, int, int)? u;
        for (final x in units) {
          if (x.$1 == '$hour') u = x;
        }
        u ??= hour >= 1 && hour <= units.length ? units[hour - 1] : null;
        if (u == null) return;
        final s = u.$2, e = u.$3;
        list.removeWhere((l) => l.start < e && l.end > s && (l.isIndy || l.cancelled));
        if (list.any((l) => l.start < e && l.end > s && !l.cancelled)) return;
        final x = real.first;
        final who = '${x['tid'] ?? ''}'.trim(), room = '${x['room'] ?? ''}'.trim();
        list.add(
          UntisLesson(
            date: date,
            start: s,
            end: e,
            su: [UntisEl('IndY', who.isEmpty ? 'IndY' : 'IndY bei $who')],
            te: [if (who.isNotEmpty) UntisEl(who, '')],
            ro: [if (room.isNotEmpty) UntisEl(room, '')],
          ),
        );
      });
      list.sort((a, b) => a.start.compareTo(b.start));
    });
    return out;
  }

  bool _isDone(UntisTask t) => t.doneRemote ? !_done.contains(t.id) : _done.contains(t.id);

  void _toggle(UntisTask t) {
    Haptic.select();
    setState(() => _done.contains(t.id) ? _done.remove(t.id) : _done.add(t.id));
    _saveLocal();
  }

  Future<void> _add() async {
    final t = await showGlassSheet<UntisTask>(
      context,
      _AddTask(from: _today, to: _end, subjects: _subjects().keys.toList()),
      title: 'Neuer Eintrag',
    );
    if (t == null || !mounted) return;
    setState(() => _own = [..._own, t]);
    await _saveLocal();
    if (mounted) showToast(context, '${t.kindLabel} eingetragen');
  }

  Future<void> _delete(UntisTask t) async {
    final ok = await showGlassConfirm(
      context,
      title: 'Eintrag löschen?',
      message: '${t.kindLabel}${t.subject.isNotEmpty ? ' in ${t.subject}' : ''} am ${_relDay(t.date)}',
      confirmLabel: 'Löschen',
      danger: true,
    );
    if (!ok || !mounted) return;
    setState(() => _own = _own.where((x) => x.id != t.id).toList());
    await _saveLocal();
  }

  /// Fach-Kuerzel -> langer Name (aus dem Stundenplan).
  Map<String, String> _subjects() {
    final m = <String, String>{};
    for (final list in _lessons.values) {
      for (final l in list) {
        if (l.su.isNotEmpty) m.putIfAbsent(l.su.first.name, () => l.su.first.long);
      }
    }
    return m;
  }

  void _showTask(UntisTask t) {
    final names = _subjects();
    showGlassSheet<void>(
      context,
      _TaskDetails(
        task: t,
        subjectLong: names[t.subject] ?? '',
        done: _isDone(t),
        onToggle: t.kind == 'hue'
            ? () {
                Navigator.pop(context);
                _toggle(t);
              }
            : null,
        onDelete: t.own
            ? () {
                Navigator.pop(context);
                _delete(t);
              }
            : null,
      ),
      title: t.kindLabel,
    );
  }

  /// Aenderungen (Entfall, Vertretung, Raum) fuer heute (noch kommend) und morgen.
  List<(String, String)> _changes() {
    final out = <(String, String)>[];
    final now = DateTime.now();
    final nowHm = now.hour * 100 + now.minute;
    for (final off in [0, 1]) {
      final d = DateTime(_today.year, _today.month, _today.day + off);
      final when = off == 0 ? 'Heute' : 'Morgen';
      for (final l in _lessons[ymd(d)] ?? const <UntisLesson>[]) {
        if (off == 0 && l.end <= nowHm) continue;
        final at = fmtTime(l.start);
        if (l.cancelled && !l.isIndy) {
          out.add((when, '$at  ${l.longName} entfällt'));
        } else {
          for (final t in l.te.where((t) => t.changed)) {
            out.add((when, '$at  ${l.subject}: Vertretung ${t.label}'));
          }
          for (final r in l.ro.where((r) => r.changed)) {
            out.add((when, '$at  ${l.subject}: Raum ${r.name}${r.org!.isNotEmpty ? ' statt ${r.org}' : ''}'));
          }
        }
      }
    }
    return out;
  }

  /// IndY: heute (wenn IndY-Tag) und der naechste IndY-Tag, mit Teilen und "Eintragen".
  Widget _indySection(Color on, bool los, int Function() next) {
    if (!_indyLoaded) return const SizedBox.shrink();
    final err = _indyErr;
    final count = _indy.fold<int>(
      0,
      (n, d) => n + d.$2.values.expand((l) => l).where((e) => '${e['type']}' != 'entryabsence').length,
    );
    return _Section(
      index: next(),
      icon: AppIcons.school,
      color: accent,
      title: 'IndY',
      sub: count == 0 ? 'nichts eingetragen' : (count == 1 ? '1 Stunde eingetragen' : '$count Stunden eingetragen'),
      trailing: GlassChip(label: 'Empfangen', icon: AppIcons.nfc, onTap: _scan),
      children: [
        if (err != null && _indy.isEmpty)
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 8, 2, 10),
            child: Text(
              'IndY gerade nicht erreichbar.',
              style: TextStyle(fontSize: 14.5, color: on.withValues(alpha: 0.75)),
            ),
          ),
        for (final (d, hours) in _indy) ...[
          _DayLabel(_relDay(ymd(d)), today: d == _today),
          ...() {
            final rows = <Widget>[];
            for (final h in hours.keys.toList()..sort()) {
              for (final e in hours[h]!) {
                if (rows.isNotEmpty) rows.add(Hairline(indent: los ? 54 : 52));
                rows.add(
                  _IndyRow(
                    hour: h,
                    entry: e,
                    subjectName: _subjectNames['${e['subject']}'] ?? '',
                    teacherName: _teacherNames['${e['tid']}'] ?? '',
                    onTap: () => _openDay(d),
                    onShare: canShareEntry(e, d) ? () => showShareEntry(context, widget.api, d, hours) : null,
                  ),
                );
              }
            }
            if (rows.isEmpty) {
              final open = inBookingWindow(d);
              rows.add(
                Pressable(
                  scale: 0.985,
                  onTap: () => _openDay(d),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    child: Row(
                      children: [
                        Icon(open ? AppIcons.newEntry : AppIcons.calendar, size: 20, color: on.withValues(alpha: 0.55)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            open ? 'Noch nichts eingetragen' : 'Kein Eintrag',
                            style: TextStyle(fontSize: 15.5, color: on.withValues(alpha: 0.75)),
                          ),
                        ),
                        // noch leer: gleich empfangen (NFC/QR) oder selbst eintragen
                        if (open) ...[
                          GlassChip(label: 'Empfangen', icon: AppIcons.nfc, onTap: _scan),
                          const SizedBox(width: 6),
                          GlassChip(label: 'Eintragen', icon: AppIcons.newEntry, onTap: () => _openDay(d)),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }
            return rows;
          }(),
        ],
      ],
    );
  }

  /// Noten-Rechner im Start-Tab: Gesamtschnitt und die Faecher mit ihrem Schnitt.
  Widget _gradesSection(Color on, int Function() next) {
    final sugg = _subjects().values.where((v) => v.trim().isNotEmpty).toSet().toList()..sort();
    void openAll() => Navigator.of(context).push(MaterialPageRoute(builder: (_) => GradesPage(suggestions: sugg)));
    final idx = next(); // Reihenfolge beim Einblenden: gleich hier vergeben, nicht erst im Builder
    return ListenableBuilder(
      listenable: Listenable.merge([Grades.subjects, Grades.lockTick]),
      builder: (context, _) {
        final list = Grades.subjects.value;
        if (!Grades.visible(SettingsScope.of(context))) {
          return _Section(
            index: idx,
            icon: AppIcons.lock,
            color: const Color(0xFF30C55A),
            title: 'Noten',
            sub: 'geschützt',
            trailing: GlassChip(label: 'Entsperren', icon: AppIcons.fingerprint, onTap: Grades.unlock),
            children: const [SizedBox(height: 6)],
          );
        }
        final all = Grades.overall(list);
        // Semesterende/Schulschluss: Zeugnis-Rueckblick anbieten
        final m = DateTime.now().month, d = DateTime.now().day;
        final report =
            all != null && ((m == 1 && d >= 25) || (m == 2 && d <= 20) || (m == 6 && d >= 20) || (m == 7 && d <= 15));
        return _Section(
          index: idx,
          icon: AppIcons.trophy,
          color: const Color(0xFF30C55A),
          title: 'Noten',
          sub: all == null
              ? 'Schnitt-Rechner'
              : 'Ø ${Grades.avgLabel(all)} · ${list.length} ${list.length == 1 ? 'Fach' : 'Fächer'}',
          trailing: GlassChip(
            label: list.isEmpty ? 'Fach' : 'Alle',
            icon: list.isEmpty ? AppIcons.plus : AppIcons.chevRight,
            onTap: list.isEmpty ? () => addSubjectSheet(context, sugg) : openAll,
          ),
          children: [
            if (list.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(2, 6, 2, 10),
                child: Text(
                  'Trag deine Noten ein: LIndy rechnet den Schnitt und sagt dir, was du bei der nächsten Schularbeit brauchst.',
                  style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.78)),
                ),
              ),
            for (final (k, s) in list.indexed) ...[
              if (k > 0) const Hairline(indent: 0),
              Pressable(
                scale: 0.985,
                onTap: openAll,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  child: Row(
                    children: [
                      SubjectStripe(s.name),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              s.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              s.grades.isEmpty
                                  ? 'noch keine Note'
                                  : [for (final g in s.grades.reversed.take(6)) Grades.label(g.v)].join('  ·  '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Pressable(
                        scale: 0.9,
                        onTap: () => gradeSheet(context, s),
                        child: Padding(
                          padding: const EdgeInsets.all(6),
                          child: Icon(AppIcons.plusCircle, size: 26, color: accent),
                        ),
                      ),
                      const SizedBox(width: 4),
                      GradeBadge(value: Grades.avg(s), size: 44, radius: 14),
                    ],
                  ),
                ),
              ),
            ],
            if (report)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: GlassButton(
                  label: 'Zeugnis-Rückblick',
                  icon: AppIcons.wrapped,
                  filled: false,
                  height: 48,
                  onPressed: () => openGradeWrapped(context),
                ),
              ),
            const SizedBox(height: 6),
          ],
        );
      },
    );
  }

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 5) return 'Gute Nacht';
    if (h < 11) return 'Guten Morgen';
    if (h < 18) return 'Hallo';
    return 'Guten Abend';
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final configured = Untis.configured(st);
    if (_wasConfigured != configured) {
      // LUntis gerade verbunden (oder getrennt): neu laden
      final was = _wasConfigured;
      _wasConfigured = configured;
      if (was != null) WidgetsBinding.instance.addPostFrameCallback((_) => _load(force: true));
    }
    final n = DateTime.now();
    final a = ymd(_today), z = ymd(_end), sun = ymd(_sunday);
    // Tests/Schularbeiten, deren Stunde heute schon vorbei ist, sind weg
    final all =
        [
            ..._tasks,
            ..._own.where((t) => t.date.compareTo(a) >= 0 && t.date.compareTo(z) <= 0),
          ].where((t) => !_over(t)).toList()
          ..sort((x, y) => x.date != y.date ? x.date.compareTo(y.date) : x.start.compareTo(y.start));
    // Heute zeigt nur, was noch zaehlt: Erledigtes ist ausgeblendet (auf Wunsch wieder da)
    final open = all.where((t) => !_isDone(t)).toList();
    final doneCount = all.length - open.length;
    final shown = _showDone ? all : open;
    final thisWeek = shown.where((t) => t.date.compareTo(sun) <= 0).toList();
    final nextWeek = shown.where((t) => t.date.compareTo(sun) > 0).toList();
    final names = _subjects();
    final changes = _changes();
    final brk = _nextBreak(_hol, _today);
    final allDone = open.isEmpty && (_loaded || !configured);
    if (_loaded && !_weekendChecked) {
      _weekendChecked = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _checkWeekend());
    }
    final stand = _stand;
    final los = st.liquidOs;
    var i = 0;

    Widget section(String title, String sub, List<UntisTask> list, IconData icon, Color color) {
      if (list.isEmpty) return const SizedBox.shrink(); // leere Bereiche verschwinden
      final byDay = <String, List<UntisTask>>{};
      for (final t in list) {
        (byDay[t.date] ??= []).add(t);
      }
      // ein Kasten je Bereich: Ueberschrift auf der Karte (gut lesbar), Tage darin mit feinen Trennlinien
      return _Section(
        index: i++,
        icon: icon,
        color: color,
        title: title,
        sub: sub,
        children: [
          for (final e in byDay.entries) ...[
            _DayLabel(_relDay(e.key), today: e.key == a),
            Column(
              children: [
                for (final (k, t) in e.value.indexed) ...[
                  if (k > 0) Hairline(indent: los ? 40 : 52),
                  if (los)
                    _LosTaskRow(
                      task: t,
                      subjectLong: names[t.subject] ?? '',
                      done: _isDone(t),
                      onTap: () => _showTask(t),
                      onToggle: t.kind == 'hue' ? () => _toggle(t) : null,
                      onLongPress: t.own ? () => _delete(t) : null,
                    )
                  else
                    _TaskTile(
                      task: t,
                      subjectLong: names[t.subject] ?? '',
                      done: _isDone(t),
                      onTap: () => _showTask(t),
                      onToggle: t.kind == 'hue' ? () => _toggle(t) : null,
                      onLongPress: t.own ? () => _delete(t) : null,
                    ),
                ],
              ],
            ),
          ],
        ],
      );
    }

    final nextMon = DateTime(_monday.year, _monday.month, _monday.day + 7);
    // Reihenfolge nach Tageszeit: am Abend (nach Schulschluss bzw. ab 16 Uhr) zuerst die Aufgaben
    final todayL = (_lessons[ymd(n)] ?? const <UntisLesson>[]).where((l) => !l.cancelled || l.isIndy);
    final lastEnd = todayL.isEmpty ? null : todayL.map((l) => l.end).reduce((x, y) => x > y ? x : y);
    final evening = n.hour >= 16 || (lastEnd != null && n.hour * 100 + n.minute >= lastEnd);
    List<Widget> dayPart() => [
      // 0. Pausen-Countdown (4.3.0, Einstellung): nur waehrend des Schultags
      if (st.pauseCountdown && configured) _PauseCard(lessons: _lessons),
      // 1. Tagesablauf: jetzt + der Tag als Zeitleiste
      _DayFlow(index: i++, lessons: _lessons, configured: configured, loaded: _loaded, onOpenUntis: widget.onOpenUntis),
      // 2. Heute: Aenderungen im Plan und IndY
      if (changes.isNotEmpty) ...[
        const SizedBox(height: 12),
        Appear(
          index: i++,
          child: _ChangesCard(items: changes),
        ),
      ],
      _indySection(on, los, () => i++),
      // 3. Noten-Rechner
      _gradesSection(on, () => i++),
    ];
    List<Widget> taskPart() => [
      // 4. Aufgaben
      if (allDone)
        _Section(
          index: i++,
          icon: AppIcons.checkCircle,
          color: const Color(0xFF34C759),
          title: 'Aufgaben',
          sub: configured ? 'nächste zwei Wochen' : '',
          children: [_AllDone(configured: configured)],
        ),
      section(
        'Diese Woche',
        'bis ${_relDay(sun, withDate: false)}, ${_sunday.day}.${_sunday.month}.',
        thisWeek,
        AppIcons.list,
        const Color(0xFFFF9F0A),
      ),
      section(
        'Nächste Woche',
        '${nextMon.day}.${nextMon.month}. – ${_end.day}.${_end.month}.',
        nextWeek,
        AppIcons.week,
        const Color(0xFF5E5CE6),
      ),
      if (doneCount > 0)
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: Center(
            child: GlassChip(
              label: _showDone ? 'Erledigte ausblenden' : 'Erledigte anzeigen ($doneCount)',
              icon: _showDone ? AppIcons.eyeOff : AppIcons.eye,
              onTap: () {
                Haptic.select();
                setState(() => _showDone = !_showDone);
              },
            ),
          ),
        ),
    ];
    // Ferienmodus: waehrend der Ferien zuerst die Ferien-Karte, dann Noten und Aufgaben (Schulsachen nach unten)
    final holiday = st.holidayMode && brk != null && brk.$2;
    final ordered = holiday
        ? [
            _HolidayHero(index: i++, h: brk.$1, days: brk.$3, lessons: _lessons),
            _gradesSection(on, () => i++),
            ...taskPart(),
            _indySection(on, los, () => i++),
          ]
        : evening
        ? [...taskPart(), ...dayPart()]
        : [...dayPart(), ...taskPart()];
    return DropRefresh(
      onRefresh: () => Future.wait([_load(force: true), _loadIndy()]),
      child: ListView(
        physics: skinPhysics(always: true),
        padding: const EdgeInsets.only(bottom: 130),
        children: [
          ScreenHeader(
            title: 'Heute',
            // LiquidOS: nur das Datum, klein ueber dem Titel (wie "Heute" im App Store)
            subtitle: los
                ? '${weekdayNames[n.weekday - 1]}, ${n.day}. ${monthNames[n.month - 1]}'.toUpperCase()
                : '${_greeting()} · ${weekdayNames[n.weekday - 1]}, ${n.day}. ${monthNames[n.month - 1]}',
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassIconButton(icon: AppIcons.globe, size: los ? 40 : 42, onTap: () => _pickLang(context)),
                const SizedBox(width: 8),
                _ShareLindyButton(size: los ? 40 : 42),
                const SizedBox(width: 8),
                GlassIconButton(icon: AppIcons.plus, size: los ? 40 : 42, onTap: _add),
              ],
            ),
          ),
          Constrained(
            maxWidth: 680,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // LiquidOS mit Glas: die Suche sitzt als runder Knopf neben der Tab-Leiste (wie iOS 26)
                  if (stand != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: _Note(
                        icon: AppIcons.offline,
                        text: '${Untis.standText(stand)} · lädt nach, sobald Netz da ist',
                      ),
                    ),
                  // Ferien: schmale Leiste ganz oben, sobald die naechsten Ferien bekannt sind
                  if (brk != null && !holiday) ...[
                    const SizedBox(height: 12),
                    Appear(
                      index: i++,
                      child: _BreakBar(h: brk.$1, ongoing: brk.$2, days: brk.$3),
                    ),
                  ],
                  ...ordered,
                  if (!configured)
                    const Padding(
                      padding: EdgeInsets.only(top: 14),
                      child: _Note(
                        icon: AppIcons.info,
                        text:
                            'Verbinde Untis, dann kommen Tests, Schularbeiten und Hausübungen automatisch aus WebUntis. '
                            'Eigene Einträge gehen mit dem Plus oben.',
                      ),
                    )
                  else if (_taskErr != null && _tasks.isEmpty && !_loading && stand == null)
                    const Padding(
                      padding: EdgeInsets.only(top: 14),
                      child: _Note(
                        icon: AppIcons.warn,
                        text:
                            'Hausübungen und Prüfungen aus WebUntis gerade nicht abrufbar. '
                            'Prüfungen aus dem Stundenplan und eigene Einträge siehst du trotzdem.',
                      ),
                    ),
                  if (_loading && !_loaded && _lessons.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Center(child: GlassSpinner()),
                    ),
                  const SizedBox(height: 26),
                  FrostCard(
                    radius: 24,
                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                    child: GlassCell(
                      icon: AppIcons.info,
                      iconColor: accent,
                      title: 'Über uns',
                      subtitle: 'Wer hinter LIndy steckt',
                      chevron: true,
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Nichts mehr offen: kurze Bestaetigung statt leerer Listen.
class _AllDone extends StatelessWidget {
  final bool configured;
  const _AllDone({required this.configured});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    if (liquidOsOf(context)) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(2, 8, 2, 10),
        child: Row(
          children: [
            const Icon(AppIcons.checkCircle, size: 34, color: Color(0xFF34C759)),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Alles erledigt',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.3),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    configured
                        ? 'Keine offenen Tests oder Hausübungen in den nächsten zwei Wochen.'
                        : 'Nichts offen. Eigene Einträge gehen mit dem Plus oben.',
                    style: TextStyle(fontSize: 14, height: 1.3, color: on.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 8, 2, 10),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(color: _cGreen, shape: BoxShape.circle),
            child: const Icon(AppIcons.check, size: 22, color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Alles erledigt',
                  style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700, letterSpacing: -0.2),
                ),
                const SizedBox(height: 2),
                Text(
                  configured
                      ? 'Keine offenen Tests, Schularbeiten oder Hausübungen in den nächsten zwei Wochen.'
                      : 'Nichts offen. Eigene Tests und Hausübungen trägst du mit dem Plus oben ein.',
                  style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.7)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================================
//  Countdown
// ===================================================================

/// Eine Stunde in Sekunden seit Mitternacht.
class _Slot {
  final int s, e;
  final UntisLesson l;
  const _Slot(this.s, this.e, this.l);
}

class _Cd {
  final IconData icon;
  final String label, big;
  final double? progress;
  final String? now, next, foot;
  const _Cd(this.icon, this.label, this.big, {this.progress, this.now, this.next, this.foot});
}

List<_Slot> _slotsOf(Map<String, List<UntisLesson>> lessons, String date) {
  // IndY zaehlt als Stunde (auch wenn Untis sie als entfallen fuehrt), sonst waere es eine "Freistunde"
  final l = (lessons[date] ?? const <UntisLesson>[]).where((x) => !x.cancelled || x.isIndy).toList();
  int sec(int hhmm) => (hhmm ~/ 100 * 60 + hhmm % 100) * 60;
  final out = [for (final x in l) _Slot(sec(x.start), sec(x.end), x)];
  out.sort((a, b) => a.s != b.s ? a.s.compareTo(b.s) : a.e.compareTo(b.e));
  return out;
}

String _fmt(int s) {
  if (s < 0) s = 0;
  final h = s ~/ 3600, m = s % 3600 ~/ 60, x = s % 60;
  final mm = m.toString().padLeft(2, '0'), ss = x.toString().padLeft(2, '0');
  return h > 0 ? '$h:$mm:$ss' : '$m:$ss';
}

String _where(UntisLesson l) {
  final r = l.ro.map((e) => e.name).join(', ');
  final name = l.longName;
  return [name, if (r.isNotEmpty) r].join(' · ') + (l.roomChanged ? '  (neuer Raum!)' : '');
}

/// Was der Countdown gerade zeigt (Karte und Vollbild).
_Cd _computeCd(Map<String, List<UntisLesson>> lessons, DateTime now) {
  final nowS = now.hour * 3600 + now.minute * 60 + now.second;
  final today = _slotsOf(lessons, ymd(now));
  if (today.isNotEmpty) {
    final lastEnd = today.map((x) => x.e).reduce((a, b) => a > b ? a : b);
    final endTxt = 'Schulschluss heute ${fmtTime(lastEnd ~/ 60 ~/ 60 * 100 + lastEnd ~/ 60 % 60)}';
    if (nowS < today.first.s) {
      final f = today.first;
      return _Cd(
        AppIcons.clock,
        'Schule beginnt in',
        _fmt(f.s - nowS),
        next: '1. Stunde: ${_where(f.l)}',
        foot: endTxt,
      );
    }
    if (nowS < lastEnd) {
      var idx = -1;
      for (var i = 0; i < today.length; i++) {
        if (today[i].s <= nowS && nowS < today[i].e) {
          idx = i;
          break;
        }
      }
      if (idx >= 0) {
        final cur = today[idx];
        // ohne Pause aufeinanderfolgende Stunden zusammen
        var chainEnd = cur.e;
        var j = idx;
        while (j + 1 < today.length && today[j + 1].s - chainEnd < 60) {
          j++;
          if (today[j].e > chainEnd) chainEnd = today[j].e;
        }
        final later = today.where((x) => x.s >= chainEnd).toList();
        final last = later.isEmpty;
        return _Cd(
          last ? AppIcons.sparkle : AppIcons.clock,
          last ? 'Schluss in' : 'Pause in',
          _fmt(chainEnd - nowS),
          progress: (nowS - cur.s) / (cur.e - cur.s),
          now: 'Jetzt: ${_where(cur.l)}',
          next: last ? 'Danach: Schluss für heute 🎉' : 'Danach: ${_where(later.first.l)}',
          foot: last ? null : endTxt,
        );
      }
      final next = today.firstWhere((x) => x.s > nowS);
      final prevEnd = today.where((x) => x.e <= nowS).fold<int>(today.first.s, (a, x) => x.e > a ? x.e : a);
      final gap = next.s - prevEnd;
      final free = gap > 25 * 60;
      return _Cd(
        free ? AppIcons.sparkle : AppIcons.clock,
        free ? 'Freistunde, noch' : 'Pause, noch',
        _fmt(next.s - nowS),
        progress: gap > 0 ? (nowS - prevEnd) / gap : null,
        next: 'Gleich: ${_where(next.l)}',
        foot: endTxt,
      );
    }
  }
  // heute vorbei oder frei: naechster Schultag
  for (var off = 1; off <= 9; off++) {
    final d = DateTime(now.year, now.month, now.day + off);
    final s = _slotsOf(lessons, ymd(d));
    if (s.isEmpty) continue;
    final f = s.first;
    final when = off == 1 ? 'Morgen' : weekdayNames[d.weekday - 1];
    return _Cd(
      AppIcons.sparkle,
      today.isNotEmpty ? 'Schluss für heute 🎉' : (now.weekday >= 6 ? 'Wochenende 🎉' : 'Heute frei 🎉'),
      '$when ${fmtTime(f.l.start)}',
      next: 'Erste Stunde: ${_where(f.l)}',
    );
  }
  return const _Cd(AppIcons.sparkle, 'Frei 🎉', '', next: 'In den nächsten Tagen steht kein Unterricht im Plan.');
}

/// 4.3.0: Pausen-Countdown als Karte auf Heute (Einstellung "Pausen-Countdown").
/// Zeigt Sekunden bis zur Pause, zum Schluss oder zum Schulbeginn (ab einer Stunde davor);
/// ausserhalb des Schultags unsichtbar. Antippen oeffnet das Vollbild.
class _PauseCard extends StatefulWidget {
  final Map<String, List<UntisLesson>> lessons;
  const _PauseCard({required this.lessons});
  @override
  State<_PauseCard> createState() => _PauseCardState();
}

class _PauseCardState extends State<_PauseCard> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && _fg && TickerMode.of(context)) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final c = _computeCd(widget.lessons, now);
    final today = _slotsOf(widget.lessons, ymd(now));
    final nowS = now.hour * 3600 + now.minute * 60 + now.second;
    final soon = today.isNotEmpty && nowS < today.first.s && today.first.s - nowS <= 3600;
    final inDay = today.isNotEmpty && nowS >= today.first.s && c.progress != null;
    if (!soon && !inDay) return const SizedBox.shrink();
    final on = Theme.of(context).colorScheme.onSurface;
    final los = liquidOsOf(context);
    final sub = c.next ?? '';
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Pressable(
        scale: 0.98,
        onTap: () => openPauseFull(context, lessons: widget.lessons),
        child: FrostCard(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              Icon(c.icon, size: 24, color: accent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(c.label, style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7))),
                    Text(
                      c.big,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w300,
                        height: 1.1,
                        color: accent,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    if (sub.isNotEmpty)
                      Text(
                        los ? noEmoji(sub) : sub,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7)),
                      ),
                  ],
                ),
              ),
              Icon(AppIcons.fullscreen, size: 20, color: on.withValues(alpha: 0.5)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tagesablauf: was jetzt laeuft und der ganze Tag als Zeitleiste mit Jetzt-Linie
/// (ohne sekuendlichen Countdown). Nach Schulschluss: der naechste Schultag.
class _DayFlow extends StatefulWidget {
  final Map<String, List<UntisLesson>> lessons;
  final bool configured, loaded;
  final VoidCallback onOpenUntis;
  final int index;
  const _DayFlow({
    required this.lessons,
    required this.configured,
    required this.loaded,
    required this.onOpenUntis,
    required this.index,
  });
  @override
  State<_DayFlow> createState() => _DayFlowState();
}

/// Eine Zeile im Tagesablauf (Doppelstunden zusammengefasst)
class _FlowRow {
  final int s, e; // Sekunden seit Mitternacht
  final UntisLesson l;
  const _FlowRow(this.s, this.e, this.l);
}

class _DayFlowState extends State<_DayFlow> {
  Timer? _t;
  final _taps = TapCounter();

  @override
  void initState() {
    super.initState();
    // die Jetzt-Linie wandert mit: alle 20 s reicht (kein Sekunden-Countdown mehr)
    _t = Timer.periodic(const Duration(seconds: 20), (_) {
      if (mounted && _fg && TickerMode.of(context)) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  static int _sec(int hhmm) => (hhmm ~/ 100 * 60 + hhmm % 100) * 60;
  static String _t2(int s) => fmtTime(s ~/ 3600 * 100 + s % 3600 ~/ 60);

  List<_FlowRow> _rows(String date) {
    final l = [...(widget.lessons[date] ?? const <UntisLesson>[])]
      ..sort((a, b) => a.start != b.start ? a.start.compareTo(b.start) : a.subject.compareTo(b.subject));
    final out = <_FlowRow>[];
    for (final x in l) {
      final s = _sec(x.start), e = _sec(x.end);
      // Doppelstunde: gleiches Fach, Raum, Lehrer, direkt anschliessend -> eine Zeile
      final i = out.lastIndexWhere(
        (r) =>
            r.l.subject == x.subject &&
            r.l.cancelled == x.cancelled &&
            r.l.ro.map((e) => e.name).join() == x.ro.map((e) => e.name).join() &&
            r.l.te.map((e) => e.name).join() == x.te.map((e) => e.name).join() &&
            s - r.e <= 15 * 60 &&
            s >= r.e,
      );
      if (i >= 0 && i == out.length - 1) {
        out[i] = _FlowRow(out[i].s, e, out[i].l);
      } else {
        out.add(_FlowRow(s, e, x));
      }
    }
    return out;
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final now = DateTime.now();
    final nowS = now.hour * 3600 + now.minute * 60 + now.second;
    void tapHead() {
      if (_taps.tap()) openP5(context);
    }

    if (!widget.configured) {
      return _Section(
        index: widget.index,
        icon: AppIcons.clock,
        color: accent,
        title: 'Tagesablauf',
        sub: 'Untis ist noch nicht verbunden',
        trailing: GlassChip(label: 'Verbinden', icon: AppIcons.link, onTap: widget.onOpenUntis),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 6, 2, 10),
            child: Text(
              'Verbinde Untis, dann siehst du hier deinen Tag: welche Stunde jetzt läuft, wo und was danach kommt.',
              style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.78)),
            ),
          ),
        ],
      );
    }

    // heute, solange noch Unterricht kommt - sonst der naechste Schultag
    var day = DateTime(now.year, now.month, now.day);
    var rows = _rows(ymd(day));
    final active = rows.where((r) => !r.l.cancelled || r.l.isIndy).toList();
    final today = active.isNotEmpty && nowS < active.map((r) => r.e).reduce((a, b) => a > b ? a : b);
    if (!today) {
      rows = const [];
      for (var off = 1; off <= 9; off++) {
        final d = DateTime(now.year, now.month, now.day + off);
        final r = _rows(ymd(d));
        if (r.any((x) => !x.l.cancelled || x.l.isIndy)) {
          day = d;
          rows = r;
          break;
        }
      }
    }
    final live = rows.where((r) => !r.l.cancelled || r.l.isIndy).toList();
    final hadToday = active.isNotEmpty;

    if (live.isEmpty) {
      return _Section(
        index: widget.index,
        icon: AppIcons.sparkle,
        color: accent,
        title: widget.loaded ? 'Frei 🎉' : 'Tagesablauf',
        sub: widget.loaded ? 'In den nächsten Tagen steht kein Unterricht im Plan' : 'lädt …',
        trailing: GlassChip(label: 'Plan', icon: AppIcons.calendar, onTap: widget.onOpenUntis),
        children: const [SizedBox(height: 6)],
      );
    }

    final first = live.first, lastEnd = live.map((r) => r.e).reduce((a, b) => a > b ? a : b);
    final cur = today ? live.where((r) => r.s <= nowS && nowS < r.e).firstOrNull : null;
    final next = today ? live.where((r) => r.s > nowS).firstOrNull : null;
    String room(UntisLesson l) => l.ro.map((e) => e.name).join(', ');

    final String title, sub;
    final IconData icon;
    if (!today) {
      final off = day.difference(DateTime(now.year, now.month, now.day)).inDays;
      title = off == 1 ? 'Morgen' : weekdayNames[day.weekday - 1];
      sub = '${hadToday ? 'Schluss für heute 🎉 · ' : ''}Beginn ${_t2(first.s)} · Schluss ${_t2(lastEnd)}';
      icon = AppIcons.sparkle;
    } else if (cur != null) {
      title = cur.l.longName;
      sub = ['jetzt', if (room(cur.l).isNotEmpty) room(cur.l), 'bis ${_t2(cur.e)}'].join(' · ');
      icon = AppIcons.clock;
    } else if (nowS < first.s) {
      title = 'Heute';
      sub = 'Beginn ${_t2(first.s)} · Schluss ${_t2(lastEnd)}';
      icon = AppIcons.clock;
    } else {
      final free = next != null && next.s - nowS > 25 * 60;
      title = free ? 'Freistunde' : 'Pause';
      sub = next == null ? '' : 'weiter um ${_t2(next.s)} · ${next.l.longName}';
      icon = AppIcons.sparkle;
    }

    // Jetzt-Linie zwischen den Zeilen (vor der naechsten Stunde), in der laufenden Stunde als Fortschritt
    final nowLineBefore = today && cur == null ? rows.indexWhere((r) => r.s > nowS) : -1;
    final children = <Widget>[];
    for (final (k, r) in rows.indexed) {
      if (k == nowLineBefore) children.add(_NowLine(label: 'jetzt ${fmtTime(now.hour * 100 + now.minute)}'));
      final isCur = identical(r, cur);
      children.add(
        _FlowTile(
          row: r,
          past: today && r.e <= nowS,
          current: isCur,
          progress: isCur ? ((nowS - r.s) / (r.e - r.s)).clamp(0.0, 1.0) : null,
          onTap: widget.onOpenUntis,
        ),
      );
    }
    children.add(const SizedBox(height: 4));

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: tapHead,
      child: _Section(
        index: widget.index,
        icon: icon,
        color: cur != null ? subjectColor(cur.l.subject) : accent,
        title: title,
        sub: sub,
        trailing: GlassChip(label: 'Plan', icon: AppIcons.calendar, onTap: widget.onOpenUntis),
        children: children,
      ),
    );
  }
}

/// Eine Stunde im Tagesablauf: Zeit, Fachfarbe, Fach, Raum/Lehrer, Hinweise
class _FlowTile extends StatelessWidget {
  final _FlowRow row;
  final bool past, current;
  final double? progress;
  final VoidCallback onTap;
  const _FlowTile({required this.row, required this.past, required this.current, this.progress, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final l = row.l;
    final c = subjectColor(l.subject);
    final roomTxt = l.ro.map((e) => e.name).join(', ');
    final teacher = l.te.map((e) => e.label).join(', ');
    String t(int s) => fmtTime(s ~/ 3600 * 100 + s % 3600 ~/ 60);
    final tag = l.cancelled && !l.isIndy
        ? ('entfällt', const Color(0xFFFF453A))
        : l.exam
        ? (l.examLabel, const Color(0xFFFF9F0A))
        : l.isIndy
        ? ('IndY', accent)
        : l.roomChanged
        ? ('neuer Raum', const Color(0xFF30C55A))
        : null;
    final p = progress;
    return Pressable(
      scale: 0.985,
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: past ? 0.45 : 1,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 3),
          padding: EdgeInsets.fromLTRB(current ? 8 : 0, 8, current ? 8 : 0, 8),
          decoration: current
              ? ShapeDecoration(
                  color: c.withValues(alpha: 0.13),
                  // konzentrisch zur Karte (26 - 14 Abstand)
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(concentric(26, 14))),
                )
              : null,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 46,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t(row.s),
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: current ? c : null,
                          ),
                        ),
                        Text(
                          t(row.e),
                          style: TextStyle(
                            fontSize: 12,
                            color: on.withValues(alpha: 0.55),
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SubjectStripe(l.subject, height: 38),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.longName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                            decoration: l.cancelled && !l.isIndy ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        Text(
                          [if (roomTxt.isNotEmpty) roomTxt, if (teacher.isNotEmpty) teacher].join(' · '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.68)),
                        ),
                      ],
                    ),
                  ),
                  if (tag != null)
                    Container(
                      margin: const EdgeInsets.only(left: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: ShapeDecoration(
                        color: tag.$2.withValues(alpha: 0.16),
                        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(9)),
                      ),
                      child: Text(
                        tag.$1,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: tag.$2),
                      ),
                    ),
                ],
              ),
              if (p != null) ...[
                const SizedBox(height: 8),
                // laufende Stunde: Fortschritt als duenne Linie (statt Countdown)
                ClipRSuperellipse(
                  borderRadius: BorderRadius.circular(3),
                  child: SizedBox(
                    height: 4,
                    child: LinearProgressIndicator(
                      value: p,
                      backgroundColor: c.withValues(alpha: 0.18),
                      valueColor: AlwaysStoppedAnimation(c),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Jetzt-Linie zwischen zwei Stunden
class _NowLine extends StatelessWidget {
  final String label;
  const _NowLine({required this.label});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: ShapeDecoration(
            color: accent,
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(7)),
          ),
          child: Text(
            label,
            style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: onAccent(accent)),
          ),
        ),
        Expanded(child: Container(height: 2, color: accent)),
      ],
    ),
  );
}

Route<void> _fullRoute(Map<String, List<UntisLesson>> lessons) => PageRouteBuilder<void>(
  opaque: true,
  transitionDuration: const Duration(milliseconds: 380),
  reverseTransitionDuration: const Duration(milliseconds: 260),
  pageBuilder: (_, _, _) => _CountdownFull(lessons: lessons),
  transitionsBuilder: (_, a, _, child) => GlassFade(
    opacity: a,
    child: ScaleTransition(
      scale: Tween<double>(begin: 0.94, end: 1).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
      child: child,
    ),
  ),
);

/// Pausen-Countdown im Vollbild oeffnen (aus der Suche oder vom Widget). Ohne [lessons]: letzter Stand.
Future<void> openPauseFull(BuildContext context, {Map<String, List<UntisLesson>>? lessons}) async {
  var les = lessons ?? const <String, List<UntisLesson>>{};
  if (les.isEmpty) {
    final n = DateTime.now();
    final mon = DateTime(n.year, n.month, n.day - (n.weekday - 1));
    final w1 = await Untis.cachedWeek(mon);
    final w2 = await Untis.cachedWeek(DateTime(mon.year, mon.month, mon.day + 7));
    les = {...w1, ...w2};
  }
  if (!context.mounted) return;
  await Navigator.of(context, rootNavigator: true).push(_fullRoute(les));
}

/// Details eines Tests / einer Hausuebung (nur ansehen), z. B. aus der Universal-Suche.
void showTaskDetails(BuildContext context, UntisTask t, {String subjectLong = ''}) {
  showGlassSheet<void>(
    context,
    _TaskDetails(task: t, subjectLong: subjectLong, done: false),
    title: t.kindLabel,
  );
}

/// Pausen-Countdown im Vollbild: riesige Ziffern, Bildschirm bleibt an, quer und hoch.
class _CountdownFull extends StatefulWidget {
  final Map<String, List<UntisLesson>> lessons;
  const _CountdownFull({required this.lessons});
  @override
  State<_CountdownFull> createState() => _CountdownFullState();
}

class _CountdownFullState extends State<_CountdownFull> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    LindyNative.keepScreenOn(true);
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    LindyNative.keepScreenOn(false);
    SystemChrome.setPreferredOrientations(const []);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c0 = _computeCd(widget.lessons, DateTime.now());
    // LiquidOS: ohne Emojis
    final c = liquidOsOf(context)
        ? _Cd(
            c0.icon,
            noEmoji(c0.label),
            c0.big,
            progress: c0.progress,
            now: c0.now == null ? null : noEmoji(c0.now!),
            next: c0.next == null ? null : noEmoji(c0.next!),
            foot: c0.foot,
          )
        : c0;
    final p = c.progress;
    final land = MediaQuery.orientationOf(context) == Orientation.landscape;
    const dim = Color(0x99FFFFFF);
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.of(context).maybePop(),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // ruhiges Leuchten in der Akzentfarbe
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0, -0.2),
                  radius: 1.1,
                  colors: [accent.withValues(alpha: 0.22), Colors.black],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: land ? 48 : 24, vertical: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(c.icon, color: accent, size: 26),
                        const SizedBox(width: 10),
                        Flexible(
                          child: Text(
                            c.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                    if (c.big.isNotEmpty)
                      Flexible(
                        child: FittedBox(
                          fit: BoxFit.contain,
                          child: Text(
                            c.big,
                            style: const TextStyle(
                              fontSize: 200,
                              height: 1.05,
                              fontWeight: FontWeight.w300,
                              letterSpacing: -6,
                              color: Colors.white,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      ),
                    if (p != null) ...[
                      const SizedBox(height: 12),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: ClipRSuperellipse(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: p.clamp(0.0, 1.0),
                            minHeight: 10,
                            color: accent,
                            backgroundColor: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 18),
                    for (final t in [c.now, c.next, c.foot])
                      if (t != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            t,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: land ? 20 : 18,
                              fontWeight: t == c.now ? FontWeight.w700 : FontWeight.w500,
                              color: t == c.now ? Colors.white : dim,
                            ),
                          ),
                        ),
                    const SizedBox(height: 24),
                    const Text('Tippen zum Schließen', style: TextStyle(fontSize: 13, color: Color(0x66FFFFFF))),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================================================================
//  Bausteine
// ===================================================================

/// Naechste (oder laufende) Ferien: (Ferien, laeuft gerade, Tage).
(UntisHoliday, bool, int)? _nextBreak(List<UntisHoliday> all, DateTime today) {
  final f = all.where((h) => h.kind == 'Ferien' && !h.end.isBefore(today)).toList()
    // frueheste zuerst; bei gleichem Beginn die Angabe der Schule vor dem eingebauten Kalender
    ..sort((a, b) => a.start != b.start ? a.start.compareTo(b.start) : (a.local ? 1 : 0) - (b.local ? 1 : 0));
  if (f.isEmpty) return null;
  final h = f.first;
  if (h.covers(today)) return (h, true, h.end.difference(today).inDays + 1);
  return (h, false, h.start.difference(today).inDays);
}

/// Ferienmodus: grosse Ferien-Karte mit Countdown bis Schulbeginn und Fortschritt der Ferien.
class _HolidayHero extends StatelessWidget {
  final int index;
  final UntisHoliday h;
  final int days; // Ferientage inkl. heute
  final Map<String, List<UntisLesson>> lessons;
  const _HolidayHero({required this.index, required this.h, required this.days, required this.lessons});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final l = h.label.toLowerCase();
    final summer = l.contains('sommer');
    final c = summer ? const Color(0xFFFF9F0A) : const Color(0xFF0A84FF);
    final total = h.end.difference(h.start).inDays + 1;
    final done = (total - days).clamp(0, total);
    final back = DateTime(h.end.year, h.end.month, h.end.day + 1);
    // erster echter Schultag nach den Ferien (Wochenende ueberspringen)
    var school = back;
    while (school.weekday > 5) {
      school = DateTime(school.year, school.month, school.day + 1);
    }
    final first = (lessons[ymd(school)] ?? const <UntisLesson>[]).where((x) => !x.cancelled).toList()
      ..sort((a, b) => a.start.compareTo(b.start));
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Appear(
        index: index,
        child: FrostCard(
          radius: 26,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: ShapeDecoration(
                      color: c.withValues(alpha: 0.18),
                      // konzentrisch: 26 - 16 = 10 -> mindestens etwas runder
                      shape: RoundedSuperellipseBorder(
                        borderRadius: BorderRadius.circular(concentric(26, 16, min: 12)),
                      ),
                    ),
                    child: Icon(summer ? AppIcons.sun : AppIcons.snow, size: 24, color: c),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          h.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: -0.3),
                        ),
                        Text(
                          '${h.start.day}.${h.start.month}. – ${h.end.day}.${h.end.month}.${h.end.year}',
                          style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$days',
                    style: TextStyle(
                      fontSize: 64,
                      height: 0.95,
                      fontWeight: FontWeight.w300,
                      color: c,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        days == 1 ? 'letzter Ferientag' : 'Ferientage übrig',
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRSuperellipse(
                borderRadius: BorderRadius.circular(4),
                child: SizedBox(
                  height: 8,
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : done / total,
                    backgroundColor: c.withValues(alpha: 0.18),
                    valueColor: AlwaysStoppedAnimation(c),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Schule wieder ab ${weekdayNames[school.weekday - 1]}, ${school.day}.${school.month}.'
                '${first.isEmpty ? '' : ' · 1. Stunde ${fmtTime(first.first.start)} ${first.first.longName}'}',
                style: TextStyle(fontSize: 14, height: 1.3, color: on.withValues(alpha: 0.78)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ferien-Countdown als schmale, einfarbige Leiste ueber dem Stunden-Countdown.
/// "Weihnachtsferien · in 16 Tagen" bzw. waehrend der Ferien "noch 5 Tage". Antippen zeigt die Daten.
class _BreakBar extends StatelessWidget {
  final UntisHoliday h;
  final bool ongoing;
  final int days;
  const _BreakBar({required this.h, required this.ongoing, required this.days});
  @override
  Widget build(BuildContext context) {
    final fg = onAccent(accent);
    final when = ongoing
        ? (days == 1 ? 'letzter Ferientag' : 'noch $days Tage')
        : (days == 0 ? 'ab heute' : (days == 1 ? 'ab morgen' : 'in $days Tagen'));
    final l = h.label.toLowerCase();
    final icon = l.contains('sommer')
        ? AppIcons.sun
        : (RegExp('weihnacht|semester|winter|energie').hasMatch(l) ? AppIcons.snow : AppIcons.calendar);
    return Pressable(
      scale: 0.98,
      onTap: () => showToast(
        context,
        '${h.label}: ${h.start.day}.${h.start.month}. – ${h.end.day}.${h.end.month}.${h.end.year}',
      ),
      child: Container(
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: ShapeDecoration(
          color: accent,
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: Row(
          children: [
            Icon(icon, size: 17, color: fg),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                h.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600, color: fg),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              when,
              style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChangesCard extends StatelessWidget {
  final List<(String, String)> items;
  const _ChangesCard({required this.items});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final los = liquidOsOf(context);
    return FrostCard(
      radius: 22,
      padding: EdgeInsets.fromLTRB(los ? 16 : 14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(AppIcons.swap, size: 18, color: _cGreen),
              const SizedBox(width: 8),
              Text(
                'Änderungen im Plan',
                style: los
                    ? const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w600, letterSpacing: -0.3)
                    : const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: -0.2),
              ),
            ],
          ),
          const SizedBox(height: 4),
          for (final it in items.take(5))
            Padding(
              padding: const EdgeInsets.only(top: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 66,
                    child: Text(
                      it.$1,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: los ? FontWeight.w400 : FontWeight.w600,
                        color: on.withValues(alpha: los ? 0.5 : 0.55),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      it.$2,
                      style: TextStyle(fontSize: los ? 15 : 14.5, height: 1.3, fontWeight: FontWeight.w400),
                    ),
                  ),
                ],
              ),
            ),
          if (items.length > 5)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '+ ${items.length - 5} weitere im Untis-Tab',
                style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.55)),
              ),
            ),
        ],
      ),
    );
  }
}

class _TaskTile extends StatelessWidget {
  final UntisTask task;
  final String subjectLong;
  final bool done;
  final VoidCallback onTap;
  final VoidCallback? onToggle, onLongPress;
  const _TaskTile({
    required this.task,
    required this.subjectLong,
    required this.done,
    required this.onTap,
    this.onToggle,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final t = task;
    final c = _kindColor(t.kind);
    final diff = _day0(DateTime.parse(t.date)).difference(_day0(DateTime.now())).inDays;
    final title = subjectLong.isNotEmpty ? subjectLong : (t.subject.isNotEmpty ? t.subject : t.kindLabel);
    final meta = [
      if (t.kind != 'hue') t.title.isNotEmpty ? t.title : t.kindLabel else 'Hausübung',
      if (t.start > 0) fmtTime(t.start),
      if (t.room.isNotEmpty) t.room,
      if (t.own) 'eigener Eintrag',
    ].join(' · ');
    // Zeile in der Tageskarte (Standard-Design): getoentes Kuerzel statt Vollfarbe, ruhigere Schrift
    return GestureDetector(
      onLongPress: onLongPress,
      child: Pressable(
        scale: 0.985,
        onTap: onTap,
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 250),
          opacity: done ? 0.5 : 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: ShapeDecoration(
                    color: c.withValues(alpha: 0.15),
                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(13)),
                  ),
                  child: Text(
                    _kindShort(t.kind),
                    style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w800, color: c, height: 1),
                  ),
                ),
                const SizedBox(width: 10),
                SubjectStripe(t.subject.isNotEmpty ? t.subject : subjectLong),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.2,
                          decoration: done ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      Text(
                        t.text.isNotEmpty ? '$meta · ${t.text}' : meta,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.58)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (onToggle != null)
                  Pressable(
                    onTap: onToggle,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done ? _cGreen : Colors.transparent,
                        border: Border.all(color: done ? _cGreen : on.withValues(alpha: 0.32), width: 1.6),
                      ),
                      child: done ? const Icon(AppIcons.check, size: 16, color: Colors.white) : null,
                    ),
                  )
                else
                  Text(
                    switch (diff) {
                      0 => 'heute',
                      1 => 'morgen',
                      _ => 'in $diff T.',
                    },
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: diff <= 1 ? FontWeight.w700 : FontWeight.w500,
                      color: diff <= 1 ? c : on.withValues(alpha: 0.5),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// LiquidOS: eine Zeile in der gruppierten Liste (Abhaken links wie in Erinnerungen).
class _LosTaskRow extends StatelessWidget {
  final UntisTask task;
  final String subjectLong;
  final bool done;
  final VoidCallback onTap;
  final VoidCallback? onToggle, onLongPress;
  const _LosTaskRow({
    required this.task,
    required this.subjectLong,
    required this.done,
    required this.onTap,
    this.onToggle,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final t = task;
    final c = _kindColor(t.kind);
    final diff = _day0(DateTime.parse(t.date)).difference(_day0(DateTime.now())).inDays;
    final title = subjectLong.isNotEmpty ? subjectLong : (t.subject.isNotEmpty ? t.subject : t.kindLabel);
    final meta = [
      if (t.kind != 'hue') t.title.isNotEmpty ? t.title : t.kindLabel else 'Hausübung',
      if (t.start > 0) fmtTime(t.start),
      if (t.room.isNotEmpty) t.room,
    ].join(' · ');
    final toggle = onToggle;
    return GestureDetector(
      onLongPress: onLongPress,
      child: Pressable(
        scale: 0.985,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 11),
          child: Row(
            children: [
              SizedBox(
                width: 26,
                child: toggle != null
                    ? Pressable(
                        onTap: toggle,
                        // Abhaken je System: iOS/One UI Kreis, HyperOS runder 24er-Kreis gefuellt,
                        // Nothing eckiges Kaestchen (wie seine Checkliste), invertiert
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: Los.skin == Skin.hyper ? 24 : 23,
                          height: Los.skin == Skin.hyper ? 24 : 23,
                          // Nothing: abgehakt = invertiertes Kaestchen (Rot bleibt dem "jetzt" vorbehalten)
                          decoration: ShapeDecoration(
                            color: done ? (Los.skin == Skin.nothing ? on : accent) : Colors.transparent,
                            shape: Los.skin == Skin.nothing
                                ? RoundedSuperellipseBorder(
                                    borderRadius: BorderRadius.circular(5),
                                    side: BorderSide(color: done ? on : on.withValues(alpha: 0.3), width: 1.5),
                                  )
                                : CircleBorder(
                                    side: BorderSide(color: done ? accent : on.withValues(alpha: 0.3), width: 1.5),
                                  ),
                          ),
                          child: done
                              ? Icon(
                                  AppIcons.check,
                                  size: 14,
                                  color: Los.skin == Skin.nothing
                                      ? (Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white)
                                      : onAccent(accent),
                                )
                              : null,
                        ),
                      )
                    : Center(
                        child: Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                        ),
                      ),
              ),
              const SizedBox(width: 10),
              SubjectStripe(t.subject.isNotEmpty ? t.subject : subjectLong),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                        letterSpacing: -0.2,
                        color: done ? on.withValues(alpha: 0.4) : null,
                        decoration: done ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      t.text.isNotEmpty ? '$meta · ${t.text}' : meta,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.55)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                switch (diff) {
                  0 => 'Heute',
                  1 => 'Morgen',
                  _ => 'in $diff Tagen',
                },
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: diff <= 1 ? FontWeight.w600 : FontWeight.w400,
                  color: diff <= 1 ? c : on.withValues(alpha: 0.45),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskDetails extends StatelessWidget {
  final UntisTask task;
  final String subjectLong;
  final bool done;
  final VoidCallback? onToggle, onDelete;
  const _TaskDetails({required this.task, required this.subjectLong, required this.done, this.onToggle, this.onDelete});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final t = task;
    Widget row(String k, String v) => v.isEmpty
        ? const SizedBox.shrink()
        : Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 84,
                  child: Text(
                    k,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: on.withValues(alpha: 0.6)),
                  ),
                ),
                Expanded(
                  child: Text(v, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        row(
          'Fach',
          [
            if (subjectLong.isNotEmpty) subjectLong,
            if (t.subject.isNotEmpty && t.subject != subjectLong) t.subject,
          ].join(' · '),
        ),
        row('Art', t.kind == 'hue' ? 'Hausübung' : (t.title.isNotEmpty ? t.title : t.kindLabel)),
        row(t.kind == 'hue' ? 'Fällig' : 'Am', _relDay(t.date)),
        row('Uhrzeit', t.start > 0 ? fmtTime(t.start) : ''),
        row('Raum', t.room),
        row('Lehrer', t.teacher),
        if (t.text.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              color: on.withValues(alpha: 0.07),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(t.text, style: const TextStyle(fontSize: 15, height: 1.4)),
          ),
        if (onToggle != null) ...[
          const SizedBox(height: 16),
          GlassButton(
            label: done ? 'Doch nicht erledigt' : 'Erledigt',
            icon: AppIcons.check,
            filled: !done,
            onPressed: onToggle,
          ),
        ],
        if (onDelete != null) ...[
          const SizedBox(height: 8),
          GlassButton(label: 'Löschen', icon: AppIcons.trash, filled: false, danger: true, onPressed: onDelete),
        ],
      ],
    );
  }
}

/// Eigenen Test, eigene Schularbeit oder Hausuebung eintragen.
class _AddTask extends StatefulWidget {
  final DateTime from, to;
  final List<String> subjects;
  const _AddTask({required this.from, required this.to, required this.subjects});
  @override
  State<_AddTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<_AddTask> {
  static const _kinds = ['sa', 'test', 'hue'];
  int _kind = 2;
  final _subject = TextEditingController();
  final _text = TextEditingController();
  late DateTime _date = _defaultDay();
  String? _err;

  DateTime _defaultDay() {
    var d = DateTime(widget.from.year, widget.from.month, widget.from.day + 1);
    while (d.weekday >= 6) {
      d = DateTime(d.year, d.month, d.day + 1);
    }
    return d.isAfter(widget.to) ? widget.from : d;
  }

  @override
  void dispose() {
    _subject.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final days = <DateTime>[
      for (var d = widget.from; !d.isAfter(widget.to); d = DateTime(d.year, d.month, d.day + 1))
        if (d.weekday <= 5) d,
    ];
    Widget label(String t) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 14, 4, 6),
      child: Text(
        t.toUpperCase(),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.9,
          color: on.withValues(alpha: 0.6),
        ),
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        GlassSegments(
          labels: const ['Schularbeit', 'Test', 'Hausübung'],
          index: _kind,
          onChanged: (i) => setState(() => _kind = i),
        ),
        label('Fach'),
        GlassField(
          controller: _subject,
          hint: 'z. B. Mathe oder AM',
          autocorrect: false,
          onChanged: (_) => setState(() {}),
        ),
        if (widget.subjects.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final s in widget.subjects.take(14))
                GlassChip(label: s, selected: _subject.text == s, onTap: () => setState(() => _subject.text = s)),
            ],
          ),
        ],
        label(_kinds[_kind] == 'hue' ? 'Fällig am' : 'Am'),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final d in days)
              GlassChip(
                label: '${weekdayNames[d.weekday - 1].substring(0, 2)} ${d.day}.${d.month}.',
                selected: ymd(d) == ymd(_date),
                onTap: () => setState(() => _date = d),
              ),
          ],
        ),
        label('Notiz (optional)'),
        GlassField(controller: _text, hint: 'z. B. Kapitel 3, Seite 42'),
        if (_err != null) ...[
          const SizedBox(height: 10),
          Text(
            _err!,
            style: const TextStyle(color: Color(0xFFFF453A), fontWeight: FontWeight.w700),
          ),
        ],
        const SizedBox(height: 16),
        GlassButton(
          label: 'Eintragen',
          icon: AppIcons.plus,
          onPressed: () {
            final su = _subject.text.trim();
            if (su.isEmpty) {
              setState(() => _err = 'Bitte ein Fach eintragen.');
              return;
            }
            final k = _kinds[_kind];
            Navigator.pop(
              context,
              UntisTask(
                id: 'own:${DateTime.now().microsecondsSinceEpoch}',
                kind: k,
                date: ymd(_date),
                subject: su,
                title: switch (k) {
                  'sa' => 'Schularbeit',
                  'test' => 'Test',
                  _ => 'Hausübung',
                },
                text: _text.text.trim(),
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Abschnitts-Kopf, gleich fuer alle Bereiche: Titel, leiser Zusatz, optional ein Knopf rechts.
/// Bereich als eigener Kasten: Kopfzeile (farbiges Symbol, grosse Ueberschrift, Untertitel) liegt
/// auf der Karte statt direkt auf dem Hintergrund - auf jedem Hintergrund gut lesbar.
/// Squircle-Ecken; das Symbol ist konzentrisch zur Kartenecke (26 - 12 = 14).
class _Section extends StatelessWidget {
  final int index;
  final IconData icon;
  final Color color;
  final String title, sub;
  final Widget? trailing;
  final List<Widget> children;
  const _Section({
    required this.index,
    required this.icon,
    required this.color,
    required this.title,
    this.sub = '',
    this.trailing,
    required this.children,
  });

  static const radius = 26.0, pad = 12.0;

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final los = liquidOsOf(context);
    final tr = trailing;
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Appear(
        index: index,
        child: FrostCard(
          radius: radius,
          padding: EdgeInsets.fromLTRB(14, pad, 14, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: ShapeDecoration(
                      color: color.withValues(alpha: 0.17),
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(concentric(radius, pad))),
                    ),
                    child: Icon(icon, size: 20, color: color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: los ? uf('InterDisplay') : null,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            height: 1.15,
                          ),
                        ),
                        if (sub.isNotEmpty)
                          Text(
                            sub,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13.5, height: 1.25, color: on.withValues(alpha: 0.68)),
                          ),
                      ],
                    ),
                  ),
                  if (tr != null) ...[const SizedBox(width: 8), tr],
                ],
              ),
              const SizedBox(height: 4),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Hinweis als kleine Karte statt loser Text auf dem Hintergrund.
class _Note extends StatelessWidget {
  final IconData icon;
  final String text;
  const _Note({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return FrostCard(
      radius: 18,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, size: 17, color: on.withValues(alpha: 0.7)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(fontSize: 13.5, height: 1.35, color: on.withValues(alpha: 0.82))),
          ),
        ],
      ),
    );
  }
}

/// Tages-Ueberschrift ueber einer gruppierten Karte ("HEUTE, 4.12.").
class _DayLabel extends StatelessWidget {
  final String text;
  final bool today;
  const _DayLabel(this.text, {this.today = false});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    // liegt jetzt in der Karte: kraeftiger und gut lesbar
    return Padding(
      padding: const EdgeInsets.fromLTRB(2, 12, 2, 4),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 12.5,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.6,
          color: today ? accent : on.withValues(alpha: 0.62),
        ),
      ),
    );
  }
}

/// Eine IndY-Stunde: Stunde, Fach, Lehrer und Raum, Taetigkeit; rechts Teilen.
class _IndyRow extends StatelessWidget {
  final int hour;
  final Map<String, dynamic> entry;
  final String subjectName, teacherName;
  final VoidCallback onTap;
  final VoidCallback? onShare;
  const _IndyRow({
    required this.hour,
    required this.entry,
    required this.subjectName,
    required this.teacherName,
    required this.onTap,
    this.onShare,
  });
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    String v(String k) {
      final x = '${entry[k] ?? ''}'.trim();
      return x == 'null' ? '' : x;
    }

    final type = v('type');
    final absent = type == 'entryabsence';
    final subj = v('subject');
    final title = absent
        ? 'Abwesend'
        : (subjectName.isNotEmpty
              ? subjectName
              : (subj.isNotEmpty ? subj : (type == 'entryspecial' ? 'Special IndY' : 'IndY')));
    final tid = v('tid'), room = v('room'), act = v('activity');
    final meta = [
      if (tid.isNotEmpty) teacherName.isNotEmpty ? teacherName : tid,
      if (room.isNotEmpty) 'Raum $room',
      if (entry['signed'] == 1) 'abgezeichnet',
    ].join(' · ');
    final share = onShare;
    final c = absent ? on.withValues(alpha: 0.45) : accent;
    return Pressable(
      scale: 0.985,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: ShapeDecoration(
                color: c.withValues(alpha: 0.14),
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(13)),
              ),
              child: Text(
                '$hour',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: c, height: 1),
              ),
            ),
            if (!absent && subj.isNotEmpty) ...[
              const SizedBox(width: 10),
              SubjectStripe(subj),
              const SizedBox(width: 10),
            ] else
              const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                      color: absent ? c : null,
                    ),
                  ),
                  if (meta.isNotEmpty || act.isNotEmpty)
                    Text(
                      [meta, act].where((x) => x.isNotEmpty).join(' · '),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.55)),
                    ),
                ],
              ),
            ),
            if (share != null) ShareEntryButton(onTap: share),
          ],
        ),
      ),
    );
  }
}

/// Wochenend-Moment: Konfetti in den Fachfarben faellt von oben, "Wochenende!" ploppt auf, Haptik.
void showWeekendMoment(BuildContext context) {
  final ov = Overlay.maybeOf(context, rootOverlay: true);
  if (ov == null) return;
  late final OverlayEntry e;
  e = OverlayEntry(builder: (_) => _WeekendBurst(onDone: () => e.remove()));
  ov.insert(e);
}

class _WeekendBurst extends StatefulWidget {
  final VoidCallback onDone;
  const _WeekendBurst({required this.onDone});
  @override
  State<_WeekendBurst> createState() => _WeekendBurstState();
}

class _WeekendBurstState extends State<_WeekendBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600));

  @override
  void initState() {
    super.initState();
    Haptic.ok();
    Future.delayed(const Duration(milliseconds: 140), Haptic.select);
    Future.delayed(const Duration(milliseconds: 280), Haptic.select);
    _c.forward().whenComplete(widget.onDone);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value;
        // Schild: ploppt mit Feder auf, blendet am Ende aus
        final pop = Curves.elasticOut.transform((t / 0.35).clamp(0.0, 1.0));
        final fade = t < 0.8 ? 1.0 : (1 - (t - 0.8) / 0.2);
        return Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: _Confetti(t)),
            Center(
              child: Opacity(
                opacity: fade.clamp(0.0, 1.0),
                child: Transform.scale(
                  scale: 0.6 + 0.4 * pop,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                    decoration: ShapeDecoration(
                      color: accent,
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(26)),
                      shadows: const [BoxShadow(color: Color(0x40000000), blurRadius: 24, offset: Offset(0, 8))],
                    ),
                    child: Text(
                      'Wochenende! 🎉',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: onAccent(accent),
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _Confetti extends CustomPainter {
  final double t;
  _Confetti(this.t);
  static const _colors = [
    Color(0xFF0088FF),
    Color(0xFF34C759),
    Color(0xFFFF9F0A),
    Color(0xFFFF2D55),
    Color(0xFFCB30E0),
    Color(0xFFFFCC00),
    Color(0xFF00C3D0),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final fade = t < 0.75 ? 1.0 : (1 - (t - 0.75) / 0.25).clamp(0.0, 1.0);
    for (var i = 0; i < 70; i++) {
      // feste Zufallswerte je Stueck (ohne Random-Objekt: gleiche Bahn in jedem Bild)
      final a = ((i * 7919) % 1000) / 1000, b = ((i * 104729) % 1000) / 1000, c = ((i * 1299709) % 1000) / 1000;
      final x = size.width * a + math.sin(t * 6 + i) * 18;
      final y = -20 + (size.height + 40) * (t * (0.7 + 0.6 * b)) - 60 * c;
      if (y < -20 || y > size.height + 20) continue;
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(t * 10 * (b - 0.5) + i);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: 7 + 5 * c, height: 4 + 3 * a),
          const Radius.circular(1.5),
        ),
        Paint()..color = _colors[i % _colors.length].withValues(alpha: fade),
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_Confetti o) => o.t != t;
}

/// 4.3.0: Sprache waehlen (Deutsch / English), auch unter Einstellungen.
Future<void> _pickLang(BuildContext context) async {
  final st = SettingsScope.of(context);
  final v = await showGlassSheet<String>(
    context,
    Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (k, t) in const [('de', 'Deutsch'), ('en', 'English')])
          GlassCell(
            icon: AppIcons.globe,
            title: t,
            trailing: st.lang == k ? Icon(AppIcons.check, color: accent) : null,
            onTap: () => Navigator.of(context).pop(k),
          ),
      ],
    ),
    title: 'Sprache · Language',
  );
  if (v == null || v == st.lang) return;
  Haptic.select();
  st.update(() => st.lang = v);
}

/// "LIndy weitergeben": QR-Knopf mit "Teilen" darunter, oeffnet einen QR-Code zu den GitHub-Releases.
class _ShareLindyButton extends StatelessWidget {
  final double size;
  const _ShareLindyButton({required this.size});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GlassIconButton(icon: AppIcons.qr, size: size, onTap: () => openShareLindy(context)),
        const SizedBox(height: 3),
        Text(
          'Teilen',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: on.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}

/// Releases-Seite des Update-Repos (Liqid-Bird/LIndy)
String releasesUrl(AppSettings st) {
  final s = st.updateSource.trim();
  final m = RegExp(r'github\.com/([\w.-]+)/([\w.-]+)').firstMatch(s) ?? RegExp(r'^([\w.-]+)/([\w.-]+)$').firstMatch(s);
  final (user, repo) = m == null ? ('Liqid-Bird', 'LIndy') : (m[1]!, m[2]!.replaceAll(RegExp(r'\.git$'), ''));
  return 'https://github.com/$user/$repo/releases/latest';
}

void openShareLindy(BuildContext context) {
  Haptic.tap();
  final url = releasesUrl(SettingsScope.of(context));
  showGlassSheet(
    context,
    Builder(
      builder: (context) {
        final on = Theme.of(context).colorScheme.onSurface;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(22)),
                ),
                child: QrImageView(data: url, size: 210, backgroundColor: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Freund scannt den Code mit der Kamera und lädt die neueste LIndy-APK direkt von GitHub.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.62)),
            ),
            const SizedBox(height: 18),
            GlassButton(icon: AppIcons.share, label: 'Link senden', onPressed: () => shareText('Hol dir LIndy: $url')),
            const SizedBox(height: 10),
            GlassButton(
              icon: AppIcons.link,
              label: 'Link kopieren',
              filled: false,
              height: 52,
              onPressed: () {
                Clipboard.setData(ClipboardData(text: url));
                Haptic.ok();
                showToast(context, 'Link kopiert');
              },
            ),
          ],
        );
      },
    ),
    title: 'LIndy weitergeben',
  );
}
