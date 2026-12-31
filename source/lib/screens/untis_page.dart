import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/indy_api.dart';
import '../fun/subject_colors.dart';
import 'teacher_finder.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../untis.dart';
import 'entry_sheets.dart';
import 'qr_scan_page.dart';
import '../i18n.dart';

/// App im Vordergrund? (Timer laufen sonst im Hintergrund weiter und kosten Akku)
bool get _fg {
  final s = WidgetsBinding.instance.lifecycleState;
  return s == null || s == AppLifecycleState.resumed;
}

// ===================================================================
//  LUntis-Tab: Stundenplan im Untis-Format (Woche) und Tagesansicht
// ===================================================================

int _min(int hhmm) => hhmm ~/ 100 * 60 + hhmm % 100;
String _hm(int minutes) => '${minutes ~/ 60}:${(minutes % 60).toString().padLeft(2, '0')}';

const _cGreen = Color(0xFF1FC796);
const _cRed = Color(0xFFFF4D6D);
const _cRedBg = Color(0xFF8E1B3A);
const _cOrange = Color(0xFFFFA726);
const _cIndy = Color(0xFF7C5CFF);
const _cYellow = Color(0xFFFFD60A); // Stunde mit Test/Schularbeit
const _cSa = Color(0xFFFF4D6D); // Schularbeit
const _cTest = Color(0xFFFFA726); // Test

/// Farbe fuer einen Tag mit Pruefungen: Schularbeit vor Test.
Color _testColor(List<UntisTask> t) => t.any((x) => x.kind == 'sa') ? _cSa : _cTest;

/// Milchglas hinter dem Wochenplan. Staerke und Milchigkeit stellt man unter
/// Einstellungen → Liquid Glass → LUntis-Plan ein (im OG-Modus Standard).
class UntisFrost extends StatelessWidget {
  final double? blur, milk;
  final double radius;
  final bool roundBottom;
  const UntisFrost({super.key, this.blur, this.milk, this.radius = 22, this.roundBottom = false});

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    if (st.liquidOs && blur == null && milk == null) {
      // LiquidOS: der Plan liegt auf einer ruhigen, deckenden Karte (kein Weichzeichnen noetig)
      final r = Los.r(radius);
      return DecoratedBox(
        decoration: ShapeDecoration(
          color: Los.wallOf(context) ? Los.cardMaterial(dark) : Los.card(dark, st.oled),
          shape: RoundedSuperellipseBorder(
            borderRadius: roundBottom ? BorderRadius.circular(r) : BorderRadius.vertical(top: Radius.circular(r)),
          ),
        ),
        child: const SizedBox.expand(),
      );
    }
    final b = blur ?? (st.ogMode ? 26.0 : st.utGlassBlur);
    final m = (milk ?? (st.ogMode ? 0.62 : st.utGlassMilk)).clamp(0.0, 1.0);
    if (b < 0.5 && m < 0.01) return const SizedBox.shrink(); // ganz aus
    final r = roundBottom ? BorderRadius.circular(radius) : BorderRadius.vertical(top: Radius.circular(radius));
    final fill = DecoratedBox(
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: dark
              ? [const Color(0xFF24262E).withValues(alpha: m), const Color(0xFF16171C).withValues(alpha: m * 0.88)]
              : [
                  Colors.white.withValues(alpha: math.min(1.0, m * 1.22)),
                  const Color(0xFFEFF1F6).withValues(alpha: math.min(1.0, m * 1.1)),
                ],
        ),
        shape: RoundedSuperellipseBorder(
          borderRadius: r,
          side: BorderSide(color: Colors.white.withValues(alpha: (dark ? 0.06 : 0.25) + 0.35 * m * (dark ? 0.3 : 1.0))),
        ),
      ),
      child: const SizedBox.expand(),
    );
    if (b < 0.5) return fill; // ohne Weichzeichnen: spart Leistung
    return RepaintBoundary(
      child: ClipRSuperellipse(
        borderRadius: r,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: b, sigmaY: b),
          child: fill,
        ),
      ),
    );
  }
}

/// Vergangene Tage: entsaettigt und dunkler, damit der Blick bei heute und morgen bleibt.
class _Past extends StatelessWidget {
  final bool past;
  final double opacity;
  final Widget child;
  const _Past({required this.past, required this.child, this.opacity = 0.5});

  static const _grey = <double>[
    0.42, 0.50, 0.08, 0, 0, //
    0.22, 0.70, 0.08, 0, 0, //
    0.22, 0.50, 0.28, 0, 0, //
    0, 0, 0, 1, 0,
  ];

  @override
  Widget build(BuildContext context) {
    if (!past) return child;
    // Grau und Deckkraft in einer Farbmatrix: eine Zeichenebene statt zwei, gleiches Aussehen
    final m = [..._grey];
    m[18] = opacity;
    return RepaintBoundary(
      child: ColorFiltered(colorFilter: ColorFilter.matrix(m), child: child),
    );
  }
}

bool _isPast(DateTime d) {
  final n = DateTime.now();
  return d.isBefore(DateTime(n.year, n.month, n.day));
}

/// Ein Block im Plan: eine (zusammengefasste) Stunde und/oder ein IndY-Eintrag.
class _Block {
  final UntisLesson? l;
  final Map<String, dynamic>? indy;
  final int indyHour;
  final int s, e; // Minuten
  int lane = 0, lanes = 1, span = 1; // span: so viele Spuren breit, wie rechts frei ist
  UntisTask? test; // in dieser Stunde ist ein Test/eine Schularbeit
  _Block(this.l, this.s, this.e, {this.indy, this.indyHour = 0});
  bool get isTest => test != null || (l?.exam ?? false);
}

/// Eine Unterrichtsstunde im Raster.
class _Unit {
  final String name;
  final int s, e; // Minuten
  const _Unit(this.name, this.s, this.e);
}

class UntisTab extends StatefulWidget {
  final IndyApi api;
  final ValueNotifier<int> changed;

  /// 4.2.2: als eigene Seite ueber "Neuer Eintrag" geoeffnet: Zurueck-Knopf und Woche des Eintrags
  final VoidCallback? onBack;
  final DateTime? initialDate;
  const UntisTab({super.key, required this.api, required this.changed, this.onBack, this.initialDate});
  @override
  State<UntisTab> createState() => _UntisTabState();
}

class _UntisTabState extends State<UntisTab> {
  late DateTime _monday = _mondayOf(widget.initialDate) ?? _thisMonday();

  static DateTime? _mondayOf(DateTime? d) => d == null ? null : DateTime(d.year, d.month, d.day - (d.weekday - 1));
  DateTime? _shown; // Woche, deren Daten gerade angezeigt werden
  int _dir = 0; // Richtung der Wechsel-Animation (-1 zurueck, 1 vor, 0 nur blenden)
  UntisTarget? _target; // fremder Plan (Klasse/Lehrer/Raum), null = eigener
  Map<String, List<UntisTask>> _tests = {}; // Tests/Schularbeiten der angezeigten Woche (Datum -> Liste)
  List<UntisHoliday> _holidays = const []; // Ferien und Feiertage aus WebUntis

  UntisHoliday? _holiday(DateTime d) {
    for (final h in _holidays) {
      if (!h.covers(d)) continue;
      // eingebauter NOe-Kalender: nur wenn an dem Tag wirklich kein Unterricht stattfindet
      if (h.local && _hasClass(d)) continue;
      return h;
    }
    return null;
  }

  bool _hasClass(DateTime d) {
    final m = DateTime(d.year, d.month, d.day - (d.weekday - 1));
    if (m != _shown) return false; // Woche nicht geladen -> Kalender gilt
    for (final l in _week?[ymd(d)] ?? const <UntisLesson>[]) {
      if (!l.cancelled) return true;
    }
    return false;
  }

  Map<int, List<(String, int, int)>>? _grid;
  Map<String, List<UntisLesson>>? _week;
  final Map<String, Map<int, List<Map<String, dynamic>>>> _indy = {};
  String? _err;
  DateTime? _stand; // offline: Stand des angezeigten Plans
  bool _loading = false;
  int _day = 0; // Tagesansicht: 0 = Montag
  Timer? _clock;

  static DateTime _thisMonday() {
    final n = DateTime.now();
    var d = DateTime(n.year, n.month, n.day);
    if (d.weekday >= 6) d = DateTime(d.year, d.month, d.day + 8 - d.weekday); // Wochenende: naechste Woche
    return DateTime(d.year, d.month, d.day - (d.weekday - 1));
  }

  @override
  void initState() {
    super.initState();
    final wd = (widget.initialDate ?? DateTime.now()).weekday; // aus "Neuer Eintrag": gleich dessen Tag zeigen
    _day = wd <= 5 ? wd - 1 : 0;
    // jede Minute: Jetzt-Linie weiterschieben
    _clock = Timer.periodic(const Duration(minutes: 1), (_) {
      // nur wenn der Tab sichtbar ist (beim Zurueckkommen baut TickerMode ohnehin neu)
      if (mounted && TickerMode.of(context) && _fg) setState(() {});
    });
    widget.changed.addListener(_loadIndy);
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void dispose() {
    _clock?.cancel();
    widget.changed.removeListener(_loadIndy);
    super.dispose();
  }

  List<DateTime> _days(AppSettings st, [DateTime? monday]) {
    final m = monday ?? _monday;
    final sat = DateTime(m.year, m.month, m.day + 5);
    final hasSat = monday == null || monday == _shown ? (_week?[ymd(sat)] ?? const []).isNotEmpty : false;
    return [for (var i = 0; i < (st.utWeekend || hasSat ? 6 : 5); i++) DateTime(m.year, m.month, m.day + i)];
  }

  Future<void> _load({bool force = false}) async {
    final st = SettingsScope.of(context);
    if (!Untis.configured(st)) return;
    final target = _monday, who = _target;
    setState(() {
      _loading = true;
      _err = null;
    });
    // Offline zuerst: den letzten Stand sofort zeigen, frisch geladen wird danach leise
    if (who == null && _shown != target) {
      final cw = await Untis.cachedWeek(target);
      final cg = await Untis.instance.cachedGrid();
      if (mounted && target == _monday && _target == null && _shown != target && cg != null && cw.isNotEmpty) {
        setState(() {
          _grid = cg;
          _week = cw;
          _shown = target;
        });
      }
    }
    try {
      final g = await Untis.instance.timegrid(st);
      var hol = _holidays;
      try {
        hol = await Untis.instance.holidays(st);
      } catch (_) {}
      final w = await Untis.instance.week(st, target, force: force, target: who);
      final stand = who == null && Untis.instance.fromCache ? await Untis.lastSync() : null;
      // inzwischen weitergeblaettert? Dann gehoert das Ergebnis nicht mehr hierher.
      if (!mounted || target != _monday || who?.key != _target?.key) return;
      setState(() {
        _grid = g;
        _week = w;
        _shown = target;
        _holidays = hol;
        _stand = stand;
      });
      _loadIndy();
      _loadTests();
    } catch (e) {
      if (!mounted || target != _monday) return;
      // schon ein Stand da (aus dem Speicher)? Dann bleibt er stehen, statt eines Fehlers
      final keep = who == null && _target == null && _shown == target && _week != null;
      final at = keep ? await Untis.lastSync() : null;
      if (!mounted || target != _monday) return;
      setState(() {
        if (keep) {
          _stand = at ?? DateTime.now();
        } else {
          _err = '$e';
          _week = null;
        }
        _shown = target;
      });
      if (keep) {
        _loadIndy();
        _loadTests();
      }
    }
    if (mounted && target == _monday) setState(() => _loading = false);
  }

  /// Tests und Schularbeiten der Woche (WebUntis, Stundenplan, eigene Eintraege) fuer die Umrandung.
  Future<void> _loadTests() async {
    final shown = _shown;
    if (!mounted || shown == null || _target != null) return;
    final st = SettingsScope.of(context);
    final end = DateTime(shown.year, shown.month, shown.day + 6);
    final out = <String, List<UntisTask>>{};
    void add(UntisTask t) {
      if (t.kind == 'hue') return;
      if (t.date.compareTo(ymd(shown)) < 0 || t.date.compareTo(ymd(end)) > 0) return;
      (out[t.date] ??= []).add(t);
    }

    try {
      for (final t in (await Untis.instance.tasks(st, shown, end)).$1) {
        add(t);
      }
    } catch (_) {}
    try {
      final p = await SharedPreferences.getInstance();
      final raw = jsonDecode(p.getString('myTasks') ?? '[]') as List;
      for (final t in raw.map(UntisTask.fromJson).whereType<UntisTask>()) {
        add(t);
      }
    } catch (_) {}
    if (mounted && shown == _shown && _target == null) setState(() => _tests = out);
  }

  Future<void> _loadIndy() async {
    if (!mounted) return;
    final st = SettingsScope.of(context);
    if (!st.utIndy || _target != null) return;
    final days = _days(st, _shown);
    await Future.wait(
      days.map((d) async {
        try {
          _indy[ymd(d)] = await widget.api.entriesForDate(ymd(d));
        } catch (_) {}
      }),
    );
    if (mounted) setState(() {});
  }

  void _shiftWeek(int dir) {
    Haptic.select();
    setState(() {
      _dir = dir;
      _monday = DateTime(_monday.year, _monday.month, _monday.day + 7 * dir);
    });
    _load();
  }

  void _toToday() {
    final wd = DateTime.now().weekday;
    final m = _thisMonday();
    setState(() {
      _dir = m.isAfter(_monday) ? 1 : (m.isBefore(_monday) ? -1 : 0);
      _monday = m;
      _day = wd <= 5 ? wd - 1 : 0;
    });
    _load();
  }

  /// Fremden Plan zeigen (null = wieder den eigenen).
  void _setTarget(UntisTarget? t) {
    setState(() {
      _target = t;
      _week = null;
      _shown = null;
      _tests = {};
      _dir = 0;
    });
    _load();
  }

  Future<void> _pickPlan() async {
    final st = SettingsScope.of(context);
    final t = await showGlassSheet<UntisTarget>(context, _PlanPicker(st: st), title: 'Plan ansehen');
    if (t == null || !mounted) return;
    await _PlanPicker.remember(t);
    _setTarget(t);
  }

  Future<void> _findTeacher() async {
    final t = await openTeacherFinder(context);
    if (t == null || !mounted) return;
    await _PlanPicker.remember(t);
    _setTarget(t);
  }

  // ---------------- Daten aufbereiten ----------------

  /// Stundenraster eines Tages (WebUntis: 1 = Sonntag ... 7 = Samstag).
  List<_Unit> _units(DateTime d) {
    final g = _grid;
    if (g == null) return const [];
    var l = g[d.weekday % 7 + 1];
    if (l == null || l.isEmpty) l = g[2] ?? const [];
    return [for (final u in l) _Unit(u.$1, _min(u.$2), _min(u.$3))];
  }

  /// Alle Raster-Zeilen der Woche (fuer die Zeitspalte).
  List<_Unit> _allUnits(List<DateTime> days) {
    final m = <String, _Unit>{};
    for (final d in days) {
      for (final u in _units(d)) {
        m.putIfAbsent('${u.s}-${u.e}', () => u);
      }
    }
    final l = m.values.toList()..sort((a, b) => a.s.compareTo(b.s));
    return l;
  }

  /// Bloecke eines Tages: Doppelstunden zusammengefasst, IndY-Eintraege dazu, Spuren fuer Parallelstunden.
  List<_Block> _blocks(DateTime d, AppSettings st) {
    final raw = [...(_week?[ymd(d)] ?? const <UntisLesson>[])]..sort((a, b) => a.start.compareTo(b.start));
    // dieselbe Stunde mehrfach (2 Gruppen, mehrere Raeume oder Klassen): ein Balken statt nebeneinander
    final lessons = <UntisLesson>[];
    for (final x in raw) {
      final i = lessons.indexWhere((u) => u.sameSlot(x));
      if (i < 0) {
        lessons.add(x);
      } else {
        lessons[i] = lessons[i].combine(x);
      }
    }
    final merged = <UntisLesson>[];
    for (final x in lessons) {
      var done = false;
      for (var i = merged.length - 1; i >= 0; i--) {
        final p = merged[i];
        if (p.mergeKey != x.mergeKey) continue;
        final gap = _min(x.start) - _min(p.end);
        if (_min(x.start) < _min(p.end) && _min(x.end) <= _min(p.end)) {
          done = true; // doppelt geliefert
        } else if (gap >= 0 && gap <= 15) {
          merged[i] = p.withEnd(x.end);
          done = true;
        }
        break;
      }
      if (!done) merged.add(x);
    }
    final blocks = [for (final l in merged) _Block(l, _min(l.start), _min(l.end))];
    // IndY-Eintraege in ihre Stunde haengen (nur im eigenen Plan)
    if (st.utIndy && _target == null) {
      final units = _units(d);
      final entries = _indy[ymd(d)] ?? const {};
      entries.forEach((hour, list) {
        final real = list.where((e) => '${e['type']}' != 'entryabsence').toList();
        if (real.isEmpty) return;
        _Unit? u;
        for (final x in units) {
          if (x.name == '$hour') u = x;
        }
        u ??= hour >= 1 && hour <= units.length ? units[hour - 1] : null;
        if (u == null) return;
        final unit = u;
        _Block? host;
        for (final b in blocks) {
          final l = b.l;
          if (l != null && b.s < unit.e && b.e > unit.s && (l.isIndy || l.cancelled)) host = b;
        }
        if (host != null && host.indy == null) {
          blocks[blocks.indexOf(host)] = _Block(host.l, host.s, host.e, indy: real.first, indyHour: hour);
        } else if (!blocks.any((b) => b.s < unit.e && b.e > unit.s && b.l != null && !b.l!.cancelled)) {
          blocks.add(_Block(null, unit.s, unit.e, indy: real.first, indyHour: hour));
        }
      });
    }
    // Tests/Schularbeiten ihrer Stunde zuordnen (ueber die Uhrzeit, sonst ueber das Fach)
    for (final t in _tests[ymd(d)] ?? const <UntisTask>[]) {
      final base = UntisLesson.groupBase(t.subject).toLowerCase();
      for (final b in blocks) {
        final l = b.l;
        if (l == null || l.cancelled) continue;
        final hit = t.start > 0
            ? b.s <= _min(t.start) && _min(t.start) < b.e
            : base.isNotEmpty && UntisLesson.groupBase(l.subject).toLowerCase() == base;
        if (hit) b.test = t;
      }
    }
    blocks.sort((a, b) => a.s != b.s ? a.s.compareTo(b.s) : a.e.compareTo(b.e));
    _lanes(blocks);
    return blocks;
  }

  /// Fuer die Woche: lange Eintraege, die ueber mehrere Stunden quer liegen (Projekttag, Ausflug ...),
  /// kommen als Band oben in den Tag, statt den Tag in schmale Spalten zu zerteilen.
  (List<_Block>, List<_Block>) _layout(DateTime d, AppSettings st) {
    final all = _blocks(d, st);
    final events = <_Block>[];
    for (final b in all) {
      if (b.l == null) continue;
      final len = b.e - b.s;
      final over = all.where((o) => !identical(o, b) && o.s < b.e && o.e > b.s).length;
      if ((len >= 180 && over >= 2) || (len >= 300 && over >= 1)) events.add(b);
    }
    if (events.isEmpty) return (all, events);
    final rest = all.where((b) => !events.contains(b)).toList();
    _lanes(rest);
    return (rest, events);
  }

  /// Spuren fuer gleichzeitige Stunden (nebeneinander).
  static void _lanes(List<_Block> blocks) {
    for (final b in blocks) {
      b.lane = 0;
      b.lanes = 1;
      b.span = 1;
    }
    var cluster = <_Block>[];
    var clusterEnd = -1;
    void close() {
      final ends = <int>[];
      for (final b in cluster) {
        var lane = ends.indexWhere((e) => e <= b.s);
        if (lane < 0) {
          ends.add(b.e);
          lane = ends.length - 1;
        } else {
          ends[lane] = b.e;
        }
        b.lane = lane;
      }
      final lanes = math.max(1, ends.length);
      for (final b in cluster) {
        b.lanes = lanes;
        // nach rechts ausdehnen, solange dort zur selben Zeit nichts liegt
        var next = lanes;
        for (final o in cluster) {
          if (o.lane > b.lane && o.lane < next && o.s < b.e && o.e > b.s) next = o.lane;
        }
        b.span = next - b.lane;
      }
      cluster = [];
    }

    for (final b in blocks) {
      if (cluster.isNotEmpty && b.s >= clusterEnd) close();
      cluster.add(b);
      clusterEnd = math.max(clusterEnd, b.e);
    }
    if (cluster.isNotEmpty) close();
  }

  String _periods(_Block b, List<_Unit> units) {
    final hit = units.where((u) => u.s < b.e && u.e > b.s).toList();
    if (hit.isEmpty) return '';
    final a = hit.first.name, z = hit.last.name;
    return a == z ? '$a.' : '$a.–$z.';
  }

  List<String> _changes(DateTime d, AppSettings st) {
    final units = _units(d);
    final out = <String>[];
    for (final b in _blocks(d, st)) {
      final l = b.l;
      if (l == null) continue;
      final p = _periods(b, units);
      final pre = p.isEmpty ? '' : '$p Std · ';
      if (l.cancelled) {
        out.add('${pre}Entfall: ${l.longName}');
        continue;
      }
      for (final t in l.te.where((t) => t.changed)) {
        out.add('${pre}Vertretung ${l.subject}: ${t.label}${t.org!.isNotEmpty ? ' statt ${t.org}' : ''}');
      }
      for (final r in l.ro.where((r) => r.changed)) {
        out.add('${pre}Raum ${l.subject}: ${r.org!.isNotEmpty ? '${r.org} → ' : ''}${r.name}');
      }
      if (l.exam) out.add('$pre${l.examLabel}: ${l.longName}');
      if (l.irregular && !l.teacherChanged && !l.roomChanged) out.add('${pre}Geändert: ${l.longName}');
      if (l.substText.isNotEmpty) out.add('$pre${l.substText}');
    }
    return out;
  }

  // ---------------- Aufbau ----------------

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    if (!Untis.configured(st)) return _UntisSetup(onDone: () => _load(force: true));
    final days = _days(st);
    final thu = _monday.add(const Duration(days: 3));
    final kw = _isoWeek(thu);
    final last = days.last;
    final sub =
        'KW $kw · ${_monday.day}.${_monday.month == last.month ? '' : '${_monday.month}.'}–${last.day}.${last.month}.';
    final isNow = ymd(_monday) == ymd(_thisMonday());
    final t = _target;
    return Column(
      children: [
        ScreenHeader(
          title: 'Untis',
          subtitle: t == null && _stand != null ? '$sub · ${Untis.standText(_stand!)}' : sub,
          onBack: widget.onBack,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSize(
                duration: const Duration(milliseconds: 260),
                curve: Curves.easeOutCubic,
                child: isNow
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: GlassChip(label: 'Heute', icon: AppIcons.today, onTap: _toToday),
                      ),
              ),
              // Lehrer finden: wo ist wer gerade?
              GlassIconButton(icon: AppIcons.user, size: 40, onTap: _findTeacher),
              const SizedBox(width: 6),
              GlassIconButton(icon: AppIcons.search, size: 40, onTap: _pickPlan),
              const SizedBox(width: 6),
              GlassIconButton(icon: AppIcons.sliders, size: 40, onTap: _options),
            ],
          ),
        ),
        // Banner: fremder Plan
        AnimatedSize(
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutCubic,
          child: t == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: GlassPanel(
                    radius: 20,
                    color: accent,
                    tint: 0.2,
                    padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
                    child: Row(
                      children: [
                        Icon(
                          t.type == 2 ? AppIcons.user : (t.type == 4 ? AppIcons.school : AppIcons.profile),
                          size: 20,
                          color: onAccent(accent),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${t.kind} ${t.name}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: onAccent(accent)),
                              ),
                              if (t.long.isNotEmpty && t.long != t.name)
                                Text(
                                  t.long,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 12.5, color: onAccent(accent).withValues(alpha: 0.8)),
                                ),
                            ],
                          ),
                        ),
                        GlassChip(label: 'Mein Plan', icon: AppIcons.close, onTap: () => _setTarget(null)),
                      ],
                    ),
                  ),
                ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Row(
            children: [
              GlassIconButton(icon: AppIcons.chevLeft, size: 38, onTap: () => _shiftWeek(-1)),
              const SizedBox(width: 8),
              Expanded(
                child: GlassSegments(
                  labels: const ['Woche', 'Tag'],
                  index: st.utView,
                  onChanged: (i) {
                    _dir = 0;
                    st.update(() => st.utView = i);
                  },
                ),
              ),
              const SizedBox(width: 8),
              GlassIconButton(icon: AppIcons.chevRight, size: 38, onTap: () => _shiftWeek(1)),
            ],
          ),
        ),
        // duenner Ladebalken, waehrend die alte Woche noch zu sehen ist.
        // Nur bauen, wenn wirklich geladen wird: ein unsichtbarer Balken liefe sonst endlos weiter
        // und wuerde die App bei jedem Vsync neu zeichnen lassen.
        SizedBox(
          height: 3,
          child: _loading && _week != null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: ClipRSuperellipse(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(minHeight: 3, color: accent, backgroundColor: Colors.transparent),
                  ),
                )
              : null,
        ),
        Expanded(child: _body(st)),
      ],
    );
  }

  /// Wechsel-Animation: neue Woche/neuer Tag schiebt sich in Blaetter-Richtung herein.
  Widget _animated(String key, Widget child) {
    final dir = _dir;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 340),
      reverseDuration: const Duration(milliseconds: 240),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (cur, prev) => Stack(fit: StackFit.expand, children: [...prev, if (cur != null) cur]),
      transitionBuilder: (c, a) {
        final incoming = c.key == ValueKey(key);
        final begin = dir == 0 ? const Offset(0, 0.025) : Offset((incoming ? 0.22 : -0.22) * dir, 0);
        return GlassFade(
          opacity: a,
          child: SlideTransition(
            position: Tween<Offset>(begin: begin, end: Offset.zero).animate(a),
            child: c,
          ),
        );
      },
      child: KeyedSubtree(key: ValueKey(key), child: child),
    );
  }

  Widget _body(AppSettings st) {
    final shown = _shown;
    if (_week == null || _grid == null || shown == null) {
      if (_err != null) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FrostCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(AppIcons.warn, size: 30),
                  const SizedBox(height: 10),
                  Text(
                    _err!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 14),
                  GlassButton(label: 'Nochmal versuchen', icon: AppIcons.refresh, onPressed: () => _load(force: true)),
                  const SizedBox(height: 8),
                  GlassButton(
                    label: _target != null ? 'Zurück zu meinem Plan' : 'Konto & Schule',
                    filled: false,
                    onPressed: _target != null
                        ? () => _setTarget(null)
                        : () =>
                              Navigator.of(context)
                                  .push(MaterialPageRoute(builder: (_) => const UntisPage()))
                                  .then((_) => _load(force: true)),
                  ),
                ],
              ),
            ),
          ),
        );
      }
      return const Center(child: GlassSpinner());
    }
    final days = _days(st, shown);
    final idx = _day.clamp(0, days.length - 1);
    final weekKey = '${_target?.key ?? 'me'}|${ymd(shown)}';
    return GestureDetector(
      // Wischen: Woche bzw. Tag wechseln
      onHorizontalDragEnd: (d) {
        final v = d.primaryVelocity ?? 0;
        if (v.abs() < 350) return;
        final dir = v < 0 ? 1 : -1;
        if (st.utView == 0) {
          _shiftWeek(dir);
        } else {
          final n = idx + dir;
          if (n < 0) {
            _day = days.length - 1;
            _shiftWeek(-1);
          } else if (n >= days.length) {
            _day = 0;
            _shiftWeek(1);
          } else {
            Haptic.select();
            setState(() {
              _dir = dir;
              _day = n;
            });
          }
        }
      },
      child: st.utView == 0
          ? Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: ClipRSuperellipse(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                child: Stack(
                  children: [
                    const Positioned.fill(child: UntisFrost()),
                    Positioned.fill(child: _animated('w|$weekKey', _weekView(st, days))),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                _dayChips(days, idx),
                Expanded(child: _animated('d|$weekKey|$idx', _dayView(st, days))),
              ],
            ),
    );
  }

  static int _isoWeek(DateTime thursday) {
    final jan4 = DateTime.utc(thursday.year, 1, 4);
    final w1 = jan4.subtract(Duration(days: jan4.weekday - 1));
    return 1 + DateTime.utc(thursday.year, thursday.month, thursday.day).difference(w1).inDays ~/ 7;
  }

  // ---------------- Wochenansicht ----------------

  Widget _weekView(AppSettings st, List<DateTime> days) {
    final on = Theme.of(context).colorScheme.onSurface;
    final units = _allUnits(days);
    if (units.isEmpty) return const Center(child: Text('Kein Stundenraster gefunden.'));
    final dayStart = units.first.s, dayEnd = units.last.e;
    final shortest = units.map((u) => u.e - u.s).reduce(math.min);
    final k = math.max(1.45, 72 / math.max(30, shortest)); // Pixel pro Minute: jede Stunde mind. 72 px hoch
    final height = (dayEnd - dayStart) * k + 6;
    final today = ymd(DateTime.now());
    final now = DateTime.now();
    final nowMin = now.hour * 60 + now.minute;
    const timeW = 46.0;
    final showNow = days.any((d) => ymd(d) == today) && nowMin >= dayStart && nowMin <= dayEnd;
    final layouts = {for (final d in days) ymd(d): _layout(d, st)};
    final m0 = days.first;

    // Wochentage: bleiben beim Scrollen oben stehen
    final header = Container(
      padding: const EdgeInsets.fromLTRB(0, 9, 3, 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: on.withValues(alpha: 0.12))),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: timeW,
            child: Column(
              children: [
                Text(
                  'KW ${_isoWeek(m0.add(const Duration(days: 3)))}',
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: on.withValues(alpha: 0.65)),
                ),
                Text(
                  monthNames[m0.month - 1].substring(0, 3),
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          for (final d in days)
            Expanded(
              child: Pressable(
                onTap: () {
                  setState(() {
                    _dir = 0;
                    _day = days.indexOf(d);
                  });
                  st.update(() => st.utView = 1);
                },
                child: Builder(
                  builder: (_) {
                    final isToday = ymd(d) == today;
                    final past = _isPast(d);
                    final ch = _changes(d, st).length;
                    final events = layouts[ymd(d)]!.$2;
                    // Test ohne passende Stunde (z. B. anderes Fach-Kuerzel): als Kuerzel unter dem Datum
                    final matched = layouts[ymd(d)]!.$1.map((b) => b.test).whereType<UntisTask>().toSet();
                    final tests = (_tests[ymd(d)] ?? const <UntisTask>[]).where((t) => !matched.contains(t)).toList();
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      padding: const EdgeInsets.only(bottom: 3),
                      child: Column(
                        children: [
                          Text(
                            weekdayNames[d.weekday - 1].substring(0, 2),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: isToday ? accent : on.withValues(alpha: past ? 0.35 : 0.75),
                            ),
                          ),
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                            decoration: isToday
                                ? ShapeDecoration(
                                    color: accent,
                                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                                  )
                                : null,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '${d.day}',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                    color: isToday ? onAccent(accent) : (past ? on.withValues(alpha: 0.4) : on),
                                  ),
                                ),
                                if (ch > 0 && !past)
                                  Container(
                                    margin: const EdgeInsets.only(left: 3, bottom: 8),
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: isToday ? onAccent(accent) : _cGreen,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          // ganztaegige/lange Eintraege als Band
                          for (final ev in events.take(2))
                            Opacity(
                              opacity: past ? 0.5 : 1,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: _EventChip(b: ev, onTap: () => _showBlock(d, ev)),
                              ),
                            ),
                          if (events.length > 2)
                            Text(
                              '+${events.length - 2}',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: on.withValues(alpha: 0.6),
                              ),
                            ),
                          // Pruefungen des Tages
                          for (final t in tests.take(2))
                            Opacity(
                              opacity: past ? 0.5 : 1,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: _TestChip(task: t),
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );

    Widget timeColumn() => SizedBox(
      width: timeW,
      height: height,
      child: Stack(
        children: [
          for (var i = 0; i < units.length; i++) ...[
            Positioned(
              top: (units[i].s - dayStart) * k,
              left: 0,
              right: 0,
              height: (units[i].e - units[i].s) * k,
              child: Column(
                children: [
                  Text(
                    _hm(units[i].s),
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: on.withValues(alpha: 0.7)),
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        '${units[i].name}.',
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  // Ende nur zeigen, wenn danach eine Pause kommt
                  if (i == units.length - 1 || units[i + 1].s > units[i].e)
                    Text(
                      _hm(units[i].e),
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: on.withValues(alpha: 0.7)),
                    ),
                ],
              ),
            ),
          ],
        ],
      ),
    );

    Widget dayColumn(DateTime d) {
      final blocks = layouts[ymd(d)]!.$1;
      final isToday = ymd(d) == today;
      final past = _isPast(d);
      return LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth;
          return SizedBox(
            height: height,
            child: _Past(
              past: past,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  for (final b in blocks)
                    Positioned(
                      top: (b.s - dayStart) * k + 1.5,
                      height: math.max(22.0, (b.e - b.s) * k - 3),
                      left: b.lane * w / b.lanes + 1.5,
                      width: w * b.span / b.lanes - 3,
                      // heute schon geschafft: grau wie vergangene Tage
                      child: _Past(
                        past: isToday && b.e <= nowMin,
                        child: _WeekCell(b: b, st: st, onTap: () => _showBlock(d, b)),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      );
    }

    return Column(
      children: [
        header,
        Expanded(
          child: DropRefresh(
            onRefresh: () => _load(force: true),
            child: ListView(
              physics: skinPhysics(always: true),
              padding: const EdgeInsets.only(bottom: 120),
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(0, 8, 3, 8),
                  child: LayoutBuilder(
                    builder: (context, box) {
                      final colW = (box.maxWidth - timeW) / days.length;
                      // Ferien/Feiertage: aufeinanderfolgende Tage mit demselben Eintrag als eine Flaeche
                      final runs = <(int, int, UntisHoliday)>[];
                      for (var i = 0; i < days.length; i++) {
                        final h = _holiday(days[i]);
                        if (h == null) continue;
                        if (runs.isNotEmpty && identical(runs.last.$3, h) && runs.last.$1 + runs.last.$2 == i) {
                          runs[runs.length - 1] = (runs.last.$1, runs.last.$2 + 1, h);
                        } else {
                          runs.add((i, 1, h));
                        }
                      }
                      return Stack(
                        children: [
                          // Linien an den Stundengrenzen
                          for (final u in units)
                            Positioned(
                              top: (u.s - dayStart) * k,
                              left: timeW,
                              right: 0,
                              child: Container(height: 1, color: on.withValues(alpha: 0.1)),
                            ),
                          for (final r in runs)
                            Positioned(
                              top: 0,
                              bottom: 0,
                              left: timeW + r.$1 * colW + 2,
                              width: r.$2 * colW - 4,
                              child: _Past(
                                past: _isPast(days[r.$1 + r.$2 - 1]),
                                child: _HolidayPanel(h: r.$3, wide: r.$2 * colW >= 150),
                              ),
                            ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              timeColumn(),
                              for (final d in days) Expanded(child: dayColumn(d)),
                            ],
                          ),
                          if (showNow)
                            Positioned(
                              top: (nowMin - dayStart) * k - 1,
                              left: timeW - 4,
                              right: 0,
                              child: IgnorePointer(
                                child: Row(
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                                    ),
                                    Expanded(child: Container(height: 2, color: accent)),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ---------------- Tagesansicht ----------------

  Widget _dayView(AppSettings st, List<DateTime> days) {
    final on = Theme.of(context).colorScheme.onSurface;
    final idx = _day.clamp(0, days.length - 1);
    final d = days[idx];
    final units = _units(d);
    final blocks = _blocks(d, st);
    final changes = _changes(d, st);
    final isToday = ymd(d) == ymd(DateTime.now());
    final now = DateTime.now();
    final nowMin = now.hour * 60 + now.minute;

    // freie Stunden zwischen den Bloecken
    final rows = <Widget>[];
    var cursor = blocks.isEmpty ? 0 : blocks.first.s;
    for (final b in blocks) {
      final free = units.where((u) => u.s >= cursor && u.e <= b.s).toList();
      if (free.isNotEmpty && cursor > 0) {
        rows.add(
          _FreeRow(
            label: free.length == 1
                ? '${free.first.name}. Stunde frei'
                : '${free.first.name}.–${free.last.name}. Stunde frei',
          ),
        );
      }
      rows.add(
        Appear(
          index: rows.length,
          // heute schon geschafft: grau wie vergangene Tage
          child: _Past(
            past: isToday && b.e <= nowMin,
            opacity: 0.6,
            child: _DayCard(b: b, periods: _periods(b, units), onTap: () => _showBlock(d, b)),
          ),
        ),
      );
      cursor = math.max(cursor, b.e);
    }

    return DropRefresh(
      onRefresh: () => _load(force: true),
      child: ListView(
        physics: skinPhysics(always: true),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
        children: [
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${weekdayNames[d.weekday - 1]}, ${d.day}. ${monthNames[d.month - 1]}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
              ),
              if (_isPast(d)) StateChip(label: 'Vorbei', color: on.withValues(alpha: 0.5)),
            ],
          ),
          const SizedBox(height: 10),
          if ((_tests[ymd(d)] ?? const <UntisTask>[]).isNotEmpty) ...[
            _TestsCard(tests: _tests[ymd(d)]!),
            const SizedBox(height: 12),
          ],
          if (changes.isNotEmpty) ...[
            FrostCard(
              radius: 22,
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(AppIcons.swap, size: 18, color: _cGreen),
                      SizedBox(width: 8),
                      Text('Änderungen', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                    ],
                  ),
                  const SizedBox(height: 6),
                  for (final c in changes)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('•  ', style: TextStyle(fontWeight: FontWeight.w900)),
                          Expanded(child: Text(c, style: const TextStyle(fontSize: 14.5, height: 1.3))),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (_holiday(d) != null) ...[
            _Past(
              past: _isPast(d),
              opacity: 0.6,
              child: SizedBox(height: 190, child: _HolidayPanel(h: _holiday(d)!, wide: true)),
            ),
            const SizedBox(height: 12),
          ],
          if (blocks.isEmpty && _holiday(d) == null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 40),
              child: Center(
                child: Text(
                  liquidOsOf(context) ? 'Kein Unterricht' : 'Kein Unterricht 🎉',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.7)),
                ),
              ),
            ),
          _Past(
            past: _isPast(d),
            opacity: 0.6,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows),
          ),
        ],
      ),
    );
  }

  /// Tage zum Antippen (bleiben stehen, nur der Inhalt wechselt animiert).
  Widget _dayChips(List<DateTime> days, int idx) {
    final on = Theme.of(context).colorScheme.onSurface;
    final today = ymd(DateTime.now());
    return Padding(
      padding: const EdgeInsets.fromLTRB(13, 0, 13, 8),
      child: Row(
        children: [
          for (var i = 0; i < days.length; i++)
            Expanded(
              child: Pressable(
                onTap: () {
                  if (i == idx) return;
                  Haptic.select();
                  setState(() {
                    _dir = i > idx ? 1 : -1;
                    _day = i;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  decoration: ShapeDecoration(
                    color: i == idx
                        ? accent
                        : (_holiday(days[i]) != null ? accent.withValues(alpha: 0.3) : on.withValues(alpha: 0.08)),
                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Column(
                    children: [
                      Text(
                        weekdayNames[days[i].weekday - 1].substring(0, 2),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: i == idx
                              ? onAccent(accent)
                              : (ymd(days[i]) == today ? accent : on.withValues(alpha: _isPast(days[i]) ? 0.35 : 0.75)),
                        ),
                      ),
                      Text(
                        '${days[i].day}',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                          color: i == idx ? onAccent(accent) : on.withValues(alpha: _isPast(days[i]) ? 0.4 : 1.0),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ---------------- Details ----------------

  void _showBlock(DateTime d, _Block b) {
    final l = b.l;
    final units = _units(d);
    final p = _periods(b, units);
    if (l == null) {
      // nur IndY: Tag im IndY-Fenster oeffnen
      showGlassSheet<String>(context, DaySheet(api: widget.api, date: d)).then((msg) {
        if (msg != null && mounted) {
          showToast(context, msg);
          widget.changed.value++;
        }
      });
      return;
    }
    showGlassSheet<void>(
      context,
      _LessonDetails(
        l: l,
        periods: p,
        indy: b.indy,
        onIndy: () {
          Navigator.pop(context);
          showGlassSheet<String>(context, DaySheet(api: widget.api, date: d));
        },
      ),
      title: l.longName,
    );
  }

  void _options() {
    final st = SettingsScope.of(context);
    showGlassSheet<void>(
      context,
      StatefulBuilder(
        builder: (ctx, set) {
          Widget sw(String t, String sub, bool v, void Function(bool) f) => Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                      Text(sub, style: const TextStyle(fontSize: 12.5)),
                    ],
                  ),
                ),
                GlassSwitch(
                  value: v,
                  onChanged: (x) {
                    f(x);
                    set(() {});
                  },
                ),
              ],
            ),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Oben in jeder Stunde', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
              const SizedBox(height: 8),
              GlassSegments(
                labels: const ['Lehrer', 'Fach'],
                index: st.utTeacherFirst ? 0 : 1,
                onChanged: (i) {
                  st.update(() => st.utTeacherFirst = i == 0);
                  set(() {});
                },
              ),
              const SizedBox(height: 10),
              sw('Raum anzeigen', 'Raum in der Wochenansicht', st.utRoom, (v) => st.update(() => st.utRoom = v)),
              sw(
                'Samstag anzeigen',
                'Auch ohne Unterricht am Samstag',
                st.utWeekend,
                (v) => st.update(() => st.utWeekend = v),
              ),
              sw('IndY im Plan', 'Deine IndY-Einträge in ihrer Stunde', st.utIndy, (v) {
                st.update(() => st.utIndy = v);
                if (v) _loadIndy();
              }),
              const SizedBox(height: 12),
              GlassButton(
                label: 'Neu laden',
                icon: AppIcons.refresh,
                onPressed: () {
                  Navigator.pop(ctx);
                  _load(force: true);
                },
              ),
              const SizedBox(height: 6),
              Text(
                'Ferien & Feiertage: ${Untis.instance.holidayInfo} · dazu der NÖ-Ferienkalender',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Theme.of(ctx).colorScheme.onSurface.withValues(alpha: 0.55)),
              ),
              const SizedBox(height: 8),
              GlassButton(
                label: 'Andere Pläne ansehen',
                icon: AppIcons.search,
                filled: false,
                onPressed: () {
                  Navigator.pop(ctx);
                  _pickPlan();
                },
              ),
              const SizedBox(height: 8),
              GlassButton(
                label: 'Konto & Schule',
                filled: false,
                onPressed: () {
                  Navigator.pop(ctx);
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (_) => const UntisPage()))
                      .then((_) => _load(force: true));
                },
              ),
            ],
          );
        },
      ),
      title: 'Stundenplan',
    );
  }
}

// ===================================================================
//  Zelle in der Wochenansicht
// ===================================================================

class _WeekCell extends StatelessWidget {
  final _Block b;
  final AppSettings st;
  final VoidCallback onTap;
  const _WeekCell({required this.b, required this.st, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final l = b.l;
    final indy = b.indy;
    Color bg = dark ? const Color(0xFF262A33) : const Color(0xFFFFFFFF);
    Color? border;
    var fg = dark ? Colors.white : const Color(0xFF15151B);
    var stripe = l == null ? _cIndy : subjectColor(l.subject);
    var strike = false;
    if (l == null) {
      bg = _cIndy.withValues(alpha: 0.92);
      border = const Color(0xFFB9A8FF);
      fg = Colors.white;
      stripe = Colors.white;
    } else if (l.cancelled) {
      bg = _cRedBg;
      border = _cRed;
      fg = Colors.white;
      strike = true;
    } else if (b.isTest) {
      // Stunde mit Test/Schularbeit: gelb
      bg = _cYellow;
      border = const Color(0xFFC9A400);
      fg = const Color(0xFF1A1A1A);
    } else if (l.changed) {
      border = _cGreen;
    }

    TextStyle ts(double size, {bool bold = false, double alpha = 1}) => TextStyle(
      fontSize: size,
      height: 1.15,
      fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
      color: fg.withValues(alpha: alpha),
      decoration: strike ? TextDecoration.lineThrough : null,
      decorationColor: fg,
    );

    Widget chip(String t) => Container(
      margin: const EdgeInsets.only(top: 2),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: ShapeDecoration(
        color: _cGreen,
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(5)),
      ),
      child: Text(
        t,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.black),
      ),
    );

    final teacherText = l == null ? '' : l.te.map((e) => e.name).join(', ');
    final roomText = l == null ? '' : l.ro.map((e) => e.name).join(', ');

    // normale Breite: untereinander
    Widget wide() {
      final lines = <Widget>[];
      if (l == null) {
        lines.add(Text('IndY', maxLines: 1, style: ts(14, bold: true)));
        lines.add(Text('${indy?['tid'] ?? ''}', maxLines: 1, overflow: TextOverflow.ellipsis, style: ts(12.5)));
        if ('${indy?['room'] ?? ''}'.isNotEmpty) {
          lines.add(Text('${indy?['room']}', maxLines: 1, overflow: TextOverflow.ellipsis, style: ts(12.5)));
        }
      } else {
        Widget teacher() {
          if (l.te.isEmpty) return const SizedBox.shrink();
          if (l.te.any((e) => e.changed) && !l.cancelled) return chip(teacherText);
          return Text(
            teacherText,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: st.utTeacherFirst ? ts(14.5, bold: true) : ts(12.5, alpha: 0.85),
          );
        }

        final subject = Text(
          l.subject,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: st.utTeacherFirst ? ts(12.5, alpha: 0.85) : ts(14.5, bold: true),
        );
        if (st.utTeacherFirst) {
          lines.add(teacher());
          lines.add(subject);
        } else {
          lines.add(subject);
          lines.add(teacher());
        }
        if (st.utRoom && l.ro.isNotEmpty) {
          lines.add(
            l.ro.any((e) => e.changed) && !l.cancelled
                ? chip(roomText)
                : Text(roomText, maxLines: 1, overflow: TextOverflow.ellipsis, style: ts(12.5, bold: true, alpha: 0.9)),
          );
        }
        if (indy != null) {
          lines.add(
            Container(
              margin: const EdgeInsets.only(top: 2),
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: ShapeDecoration(
                color: _cIndy,
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(5)),
              ),
              child: Text(
                'IndY ${indy['tid'] ?? ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.white),
              ),
            ),
          );
        }
      }
      return Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: 4,
            margin: const EdgeInsets.fromLTRB(4, 5, 0, 5),
            decoration: ShapeDecoration(
              color: stripe,
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(2)),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(5, 4, 3, 3),
              child: ClipRect(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: lines),
              ),
            ),
          ),
        ],
      );
    }

    // sehr schmal (Parallelstunden): Text hochkant, damit er lesbar bleibt
    Widget narrow() {
      final main = l == null ? 'IndY' : l.subject;
      final rest = l == null
          ? '${indy?['tid'] ?? ''}'
          : [if (l.te.isNotEmpty) teacherText, if (st.utRoom && l.ro.isNotEmpty) roomText].join(' · ');
      return Column(
        children: [
          Container(height: 4, margin: const EdgeInsets.fromLTRB(4, 4, 4, 0), color: stripe),
          Expanded(
            child: RotatedBox(
              quarterTurns: 1,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: main, style: ts(14, bold: true)),
                        if (rest.isNotEmpty) TextSpan(text: '  $rest', style: ts(12.5, alpha: 0.85)),
                      ],
                    ),
                    maxLines: 1,
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return Pressable(
      scale: 0.96,
      onTap: onTap,
      child: Container(
        decoration: ShapeDecoration(
          color: bg,
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(9),
            side: border == null ? BorderSide.none : BorderSide(color: border, width: 2),
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: LayoutBuilder(
          builder: (context, c) => Stack(
            children: [
              Positioned.fill(child: c.maxWidth < 48 ? narrow() : wide()),
              if (l != null && l.hasInfo && c.maxWidth >= 48)
                Positioned(
                  right: 3,
                  bottom: 3,
                  child: Icon(AppIcons.info2, size: 14, color: fg.withValues(alpha: 0.75)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ferien/Feiertag: ganz in der LUntis-Farbe, mit Namen. Schmal: Name hochkant.
class _HolidayPanel extends StatelessWidget {
  final UntisHoliday h;
  final bool wide;
  const _HolidayPanel({required this.h, required this.wide});

  @override
  Widget build(BuildContext context) {
    final fg = onAccent(accent);
    final kind = Text(
      h.kind.toUpperCase(),
      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: fg.withValues(alpha: 0.8)),
    );
    return Container(
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color.lerp(accent, Colors.white, 0.12)!, Color.lerp(accent, Colors.black, 0.22)!],
        ),
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: wide
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(h.emoji, style: const TextStyle(fontSize: 34)),
                    const SizedBox(height: 6),
                    Text(
                      h.label,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, height: 1.15, color: fg),
                    ),
                    const SizedBox(height: 4),
                    kind,
                  ],
                ),
              ),
            )
          : Column(
              children: [
                const SizedBox(height: 12),
                Text(h.emoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 8),
                Expanded(
                  child: RotatedBox(
                    quarterTurns: 3,
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            h.label,
                            maxLines: 1,
                            style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900, color: fg),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                RotatedBox(quarterTurns: 3, child: kind),
                const SizedBox(height: 12),
              ],
            ),
    );
  }
}

/// Pruefung als kleines Band unter dem Wochentag.
class _TestChip extends StatelessWidget {
  final UntisTask task;
  const _TestChip({required this.task});
  @override
  Widget build(BuildContext context) {
    final c = task.kind == 'sa' ? _cSa : _cTest;
    final label = '${task.kind == 'sa' ? 'SA' : 'Test'}${task.subject.isNotEmpty ? ' ${task.subject}' : ''}';
    return Container(
      height: 22,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: const EdgeInsets.symmetric(horizontal: 5),
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        color: c,
        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(7)),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w900, color: onAccent(c)),
      ),
    );
  }
}

/// Tagesansicht: Tests und Schularbeiten des Tages.
class _TestsCard extends StatelessWidget {
  final List<UntisTask> tests;
  const _TestsCard({required this.tests});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final c = _testColor(tests);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: ShapeDecoration(
        color: c.withValues(alpha: 0.14),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: c, width: 2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              liquidOsOf(context)
                  ? Icon(AppIcons.flag, size: 17, color: c)
                  : Text(tests.any((t) => t.kind == 'sa') ? '📝' : '🧪', style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Text(
                tests.length == 1 ? (tests.first.kind == 'sa' ? 'Schularbeit' : 'Test') : 'Prüfungen',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          for (final t in tests)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    [
                      t.kind == 'sa' ? 'Schularbeit' : (t.title.isNotEmpty ? t.title : 'Test'),
                      if (t.subject.isNotEmpty) t.subject,
                      if (t.start > 0) fmtTime(t.start),
                      if (t.room.isNotEmpty) t.room,
                    ].join(' · '),
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  if (t.text.isNotEmpty)
                    Text(t.text, style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.75))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Langer Eintrag (Projekttag, Ausflug ...) als Band unter dem Wochentag.
class _EventChip extends StatelessWidget {
  final _Block b;
  final VoidCallback onTap;
  const _EventChip({required this.b, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l = b.l;
    final c = l == null
        ? _cIndy
        : l.cancelled
        ? _cRed
        : (l.exam ? _cOrange : subjectColor(l.subject));
    final label = l == null ? 'IndY' : (l.longName.length <= 16 ? l.longName : l.subject);
    return Pressable(
      onTap: onTap,
      child: Container(
        height: 22,
        margin: const EdgeInsets.symmetric(horizontal: 3),
        padding: const EdgeInsets.symmetric(horizontal: 5),
        alignment: Alignment.center,
        decoration: ShapeDecoration(
          color: c,
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(7)),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            color: onAccent(c),
            decoration: l != null && l.cancelled ? TextDecoration.lineThrough : null,
          ),
        ),
      ),
    );
  }
}

// ===================================================================
//  Andere Plaene: Klassen, Lehrer, Raeume
// ===================================================================

class _PlanPicker extends StatefulWidget {
  final AppSettings st;
  const _PlanPicker({required this.st});
  @override
  State<_PlanPicker> createState() => _PlanPickerState();

  /// Zuletzt angesehene Plaene merken (max. 6).
  static Future<void> remember(UntisTarget t) async {
    final p = await SharedPreferences.getInstance();
    final list = await recent();
    final next = [t, ...list.where((x) => x.key != t.key)].take(6).toList();
    await p.setString('utRecent', jsonEncode([for (final x in next) x.toJson()]));
  }

  static Future<List<UntisTarget>> recent() async {
    final p = await SharedPreferences.getInstance();
    try {
      final raw = jsonDecode(p.getString('utRecent') ?? '[]') as List;
      return raw.map(UntisTarget.fromJson).whereType<UntisTarget>().toList();
    } catch (_) {
      return const [];
    }
  }
}

class _PlanPickerState extends State<_PlanPicker> {
  static const _types = [1, 2, 4];
  int _type = 1;
  final _q = TextEditingController();
  List<UntisTarget>? _list;
  List<UntisTarget> _recent = const [];
  String? _err;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _PlanPicker.recent().then((r) {
      if (mounted) setState(() => _recent = r);
    });
    _fetch();
  }

  @override
  void dispose() {
    _q.dispose();
    super.dispose();
  }

  Future<void> _fetch() async {
    setState(() {
      _loading = true;
      _err = null;
    });
    final type = _type;
    try {
      final l = await Untis.instance.elements(widget.st, type);
      if (mounted && type == _type) setState(() => _list = l);
    } catch (e) {
      if (mounted && type == _type) {
        setState(() {
          _list = null;
          _err = '$e';
        });
      }
    }
    if (mounted && type == _type) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final q = _q.text.trim().toLowerCase();
    final all = _list ?? const <UntisTarget>[];
    final hits = q.isEmpty
        ? all
        : all.where((t) => t.name.toLowerCase().contains(q) || t.long.toLowerCase().contains(q)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_recent.isNotEmpty) ...[
          Text(
            'Zuletzt angesehen',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.65)),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in _recent)
                GlassChip(
                  label: '${t.kind} ${t.name}',
                  icon: t.type == 2 ? AppIcons.user : (t.type == 4 ? AppIcons.school : AppIcons.profile),
                  onTap: () => Navigator.pop(context, t),
                ),
            ],
          ),
          const SizedBox(height: 14),
        ],
        GlassSegments(
          labels: const ['Klassen', 'Lehrer', 'Räume'],
          index: _types.indexOf(_type),
          onChanged: (i) {
            if (_types[i] == _type) return;
            setState(() {
              _type = _types[i];
              _list = null;
            });
            _fetch();
          },
        ),
        const SizedBox(height: 10),
        GlassField(
          controller: _q,
          hint: switch (_type) {
            2 => 'Lehrer suchen …',
            4 => 'Raum suchen …',
            _ => 'Klasse suchen …',
          },
          icon: AppIcons.search,
          autocorrect: false,
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 10),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: GlassSpinner()),
          ),
        if (_err != null)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              _err!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        if (!_loading && _err == null && hits.isEmpty)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Nichts gefunden.',
              textAlign: TextAlign.center,
              style: TextStyle(color: on.withValues(alpha: 0.6)),
            ),
          ),
        for (final t in hits.take(150))
          Pressable(
            onTap: () => Navigator.pop(context, t),
            child: Container(
              margin: const EdgeInsets.only(bottom: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: ShapeDecoration(
                color: on.withValues(alpha: 0.07),
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 84,
                    child: Text(
                      t.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      t.long,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.7)),
                    ),
                  ),
                  Icon(AppIcons.chevRight, size: 16, color: on.withValues(alpha: 0.4)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

// ===================================================================
//  Tagesansicht
// ===================================================================

class _FreeRow extends StatelessWidget {
  final String label;
  const _FreeRow({required this.label});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, color: on.withValues(alpha: 0.12))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              label,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: on.withValues(alpha: 0.55)),
            ),
          ),
          Expanded(child: Container(height: 1, color: on.withValues(alpha: 0.12))),
        ],
      ),
    );
  }
}

class _DayCard extends StatelessWidget {
  final _Block b;
  final String periods;
  final VoidCallback onTap;
  const _DayCard({required this.b, required this.periods, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final l = b.l;
    final indy = b.indy;
    final stripe = l == null ? _cIndy : subjectColor(l.subject);
    final badges = <Widget>[
      if (l != null && l.cancelled) const StateChip(label: 'Entfall', color: _cRed),
      if (l != null && !l.cancelled && l.teacherChanged) const StateChip(label: 'Vertretung', color: _cGreen),
      if (l != null && !l.cancelled && l.roomChanged) const StateChip(label: 'Raumänderung', color: _cGreen),
      if (b.isTest)
        StateChip(
          label: b.test != null ? (b.test!.kind == 'sa' ? 'Schularbeit' : 'Test') : l!.examLabel,
          color: const Color(0xFFC9A400),
        ),
      if (l != null && l.irregular && !l.teacherChanged && !l.roomChanged && !l.cancelled)
        const StateChip(label: 'Geändert', color: _cGreen),
      if (indy != null) const StateChip(label: 'IndY', color: _cIndy),
    ];

    Widget line(IconData icon, List<UntisEl> els) {
      if (els.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: on.withValues(alpha: 0.6)),
            const SizedBox(width: 6),
            Expanded(
              child: Wrap(
                spacing: 6,
                runSpacing: 2,
                children: [
                  for (final e in els) ...[
                    Text(
                      e.label,
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: e.changed && !(l?.cancelled ?? false) ? _cGreen : on,
                      ),
                    ),
                    if (e.changed && e.org!.isNotEmpty)
                      Text(
                        'statt ${e.org}',
                        style: TextStyle(
                          fontSize: 13.5,
                          color: on.withValues(alpha: 0.55),
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    }

    final texts = l == null
        ? const <String>[]
        : [l.substText, l.info, if (l.su.isNotEmpty) l.lstext].where((t) => t.isNotEmpty).toList();

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Pressable(
        onTap: onTap,
        child: FrostCard(
          radius: 22,
          tint: l != null && l.cancelled
              ? _cRedBg.withValues(alpha: 0.55)
              : (b.isTest ? _cYellow.withValues(alpha: 0.32) : null),
          padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 58,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(periods, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                    Text(
                      '${_hm(b.s)}\n${_hm(b.e)}',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 11.5, height: 1.2, color: on.withValues(alpha: 0.6)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                // Fachfarbe als Streifen links
                child: Container(
                  padding: const EdgeInsets.only(left: 10),
                  decoration: BoxDecoration(
                    border: Border(left: BorderSide(color: stripe, width: 4)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l == null ? 'IndY' : l.longName,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          decoration: l != null && l.cancelled ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      if (l != null) ...[line(AppIcons.user, l.te), line(AppIcons.school, l.ro)],
                      if (indy != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            'IndY bei ${indy['tid'] ?? '?'}'
                            '${'${indy['subject'] ?? ''}'.isNotEmpty ? ' · ${indy['subject']}' : ''}'
                            '${'${indy['room'] ?? ''}'.isNotEmpty ? ' · Raum ${indy['room']}' : ''}',
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: _cIndy),
                          ),
                        ),
                      if (badges.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Wrap(spacing: 6, runSpacing: 6, children: badges),
                      ],
                      for (final t in texts)
                        Container(
                          margin: const EdgeInsets.only(top: 8),
                          padding: const EdgeInsets.all(8),
                          decoration: ShapeDecoration(
                            color: on.withValues(alpha: 0.07),
                            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Icon(AppIcons.info2, size: 15, color: on.withValues(alpha: 0.6)),
                              const SizedBox(width: 6),
                              Expanded(child: Text(t, style: const TextStyle(fontSize: 13.5, height: 1.3))),
                            ],
                          ),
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

/// Alles zu einer Stunde.
class _LessonDetails extends StatelessWidget {
  final UntisLesson l;
  final String periods;
  final Map<String, dynamic>? indy;
  final VoidCallback onIndy;
  const _LessonDetails({required this.l, required this.periods, required this.indy, required this.onIndy});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    Widget row(String k, Widget v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 92,
            child: Text(
              k,
              style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.6), fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: v),
        ],
      ),
    );
    Widget els(List<UntisEl> l) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final e in l)
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: e.label,
                  style: TextStyle(fontWeight: FontWeight.w800, color: e.changed ? _cGreen : on, fontSize: 15),
                ),
                if (e.long.isNotEmpty && e.long != e.name)
                  TextSpan(
                    text: '  ${e.name}',
                    style: TextStyle(color: on.withValues(alpha: 0.55)),
                  ),
                if (e.changed && e.org!.isNotEmpty)
                  TextSpan(
                    text: '  statt ${e.org}',
                    style: TextStyle(color: on.withValues(alpha: 0.55), decoration: TextDecoration.lineThrough),
                  ),
              ],
            ),
          ),
      ],
    );
    final status = l.cancelled
        ? ('Entfällt', _cRed)
        : l.exam
        ? (l.examLabel, _cOrange)
        : l.changed
        ? ('Geändert', _cGreen)
        : ('Wie geplant', on.withValues(alpha: 0.7));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        row(
          'Zeit',
          Text(
            '${periods.isEmpty ? '' : '$periods Stunde · '}${fmtTime(l.start)}–${fmtTime(l.end)}',
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
        row(
          'Status',
          Text(
            status.$1,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: status.$2),
          ),
        ),
        if (l.su.isNotEmpty) row('Fach', els(l.su)),
        if (l.te.isNotEmpty) row('Lehrer', els(l.te)),
        if (l.ro.isNotEmpty) row('Raum', els(l.ro)),
        if (l.kl.isNotEmpty)
          row('Klasse', Text(l.kl.map((e) => e.name).join(', '), style: const TextStyle(fontSize: 15))),
        for (final t in [l.substText, l.info, l.lstext].where((t) => t.isNotEmpty))
          Container(
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.all(10),
            decoration: ShapeDecoration(
              color: on.withValues(alpha: 0.07),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(t, style: const TextStyle(fontSize: 14.5, height: 1.35)),
          ),
        if (indy != null || l.isIndy) ...[
          const SizedBox(height: 14),
          GlassButton(
            label: indy != null ? 'IndY: ${indy!['tid'] ?? ''} · Tag öffnen' : 'IndY für diesen Tag',
            icon: AppIcons.calendar,
            onPressed: onIndy,
          ),
        ],
      ],
    );
  }
}

// ===================================================================
//  Einrichtung direkt im Tab: Schule suchen, anmelden
// ===================================================================

class _UntisSetup extends StatefulWidget {
  final VoidCallback onDone;
  const _UntisSetup({required this.onDone});
  @override
  State<_UntisSetup> createState() => _UntisSetupState();
}

class _UntisSetupState extends State<_UntisSetup> {
  final _q = TextEditingController();
  final _user = TextEditingController();
  final _pw = TextEditingController();
  Timer? _deb;
  List<UntisSchool> _results = const [];
  UntisSchool? _school;
  String? _err, _searchErr, _qrErr;
  bool _busy = false, _searching = false;
  String? _indyPw;

  @override
  void initState() {
    super.initState();
    // IndY-Zugang vorschlagen (oft dieselben Schul-Zugangsdaten)
    const ss = FlutterSecureStorage();
    ss.read(key: 'cred_u').then((u) {
      if (u != null && _user.text.isEmpty && mounted) setState(() => _user.text = u);
    });
    ss.read(key: 'cred_p').then((p) {
      if (mounted) setState(() => _indyPw = p);
    });
  }

  @override
  void dispose() {
    _deb?.cancel();
    _q.dispose();
    _user.dispose();
    _pw.dispose();
    super.dispose();
  }

  void _search(String q) {
    _deb?.cancel();
    _deb = Timer(const Duration(milliseconds: 450), () async {
      if (q.trim().length < 3) {
        setState(() => _results = const []);
        return;
      }
      setState(() {
        _searching = true;
        _searchErr = null;
      });
      try {
        final r = await Untis.searchSchools(q);
        if (mounted) setState(() => _results = r);
      } catch (e) {
        if (mounted) setState(() => _searchErr = '$e');
      }
      if (mounted) setState(() => _searching = false);
    });
  }

  Future<void> _connect() async {
    final s = _school;
    final st = SettingsScope.of(context);
    if (s == null) {
      setState(() => _err = 'Bitte zuerst deine Schule wählen.');
      return;
    }
    if (_user.text.trim().isEmpty || _pw.text.isEmpty) {
      setState(() => _err = 'Benutzername und Passwort fehlen.');
      return;
    }
    setState(() {
      _busy = true;
      _err = null;
    });
    st.update(() {
      st.untisServer = s.server;
      st.untisSchool = s.login;
      st.untisUser = _user.text.trim();
    });
    await Untis.savePassword(_pw.text);
    await Untis.saveQrKey(''); // Passwort-Anmeldung statt QR-Code
    Untis.instance.reset();
    try {
      await Untis.instance.login(st);
      if (!mounted) return;
      Haptic.ok();
      widget.onDone();
      setState(() {});
    } catch (e) {
      // Zugang nicht behalten, wenn er nicht funktioniert
      st.update(() => st.untisUser = '');
      if (mounted) setState(() => _err = '$e');
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _fromQr(String raw) async {
    final st = SettingsScope.of(context);
    setState(() => _qrErr = null);
    try {
      await Untis.instance.connectQr(st, raw);
      if (!mounted) return;
      Haptic.ok();
      widget.onDone();
    } catch (e) {
      if (mounted) setState(() => _qrErr = '$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final s = _school;
    final qrErr = _qrErr;
    Widget line() => Expanded(child: Container(height: 1, color: on.withValues(alpha: 0.15)));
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
    return ListView(
      physics: skinPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        ScreenHeader(title: 'Untis', subtitle: 'Dein Stundenplan'),
        Constrained(
          maxWidth: 560,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FrostCard(
                radius: 26,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(AppIcons.school, size: 26),
                        SizedBox(width: 10),
                        Text('Untis einrichten', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Melde dich einmal mit deinem WebUntis-Konto an. Dann siehst du hier deinen Stundenplan mit '
                      'Vertretungen, Raumänderungen, Entfällen und deinen IndY-Stunden.',
                      style: TextStyle(fontSize: 14, height: 1.35, color: on.withValues(alpha: 0.8)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              FrostCard(
                radius: 26,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Row(
                      children: [
                        Icon(AppIcons.qr, size: 24),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Mit QR-Code – am schnellsten',
                            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'WebUntis im Browser öffnen → Profil → Freigaben → bei „Zugriff über Untis Mobile“ auf '
                      '„Anzeigen“. Dann den QR-Code scannen oder einen Screenshot davon hochladen. '
                      'Kein Passwort nötig.',
                      style: TextStyle(fontSize: 13.5, height: 1.35, color: on.withValues(alpha: 0.8)),
                    ),
                    const SizedBox(height: 12),
                    QrLoginButtons(onCode: _fromQr),
                    if (qrErr != null) ...[
                      const SizedBox(height: 10),
                      Text(
                        qrErr,
                        style: const TextStyle(color: Color(0xFFFF453A), fontWeight: FontWeight.w700),
                      ),
                    ],
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 18, 4, 0),
                child: Row(
                  children: [
                    line(),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'ODER MIT PASSWORT',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.9,
                          color: on.withValues(alpha: 0.55),
                        ),
                      ),
                    ),
                    line(),
                  ],
                ),
              ),
              label('Schule'),
              if (s == null) ...[
                GlassField(controller: _q, hint: 'Schule suchen, z. B. Ybbs', onChanged: _search, autocorrect: false),
                if (_searching)
                  const Padding(
                    padding: EdgeInsets.all(12),
                    child: Center(child: GlassSpinner()),
                  ),
                if (_searchErr != null) Padding(padding: const EdgeInsets.all(8), child: Text(_searchErr!)),
                for (final r in _results.take(8))
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Pressable(
                      onTap: () => setState(() {
                        _school = r;
                        _results = const [];
                      }),
                      child: FrostCard(
                        radius: 18,
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(r.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                            if (r.address.isNotEmpty)
                              Text(r.address, style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.65))),
                          ],
                        ),
                      ),
                    ),
                  ),
              ] else
                FrostCard(
                  radius: 18,
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(AppIcons.checkCircle, color: Color(0xFF30D158)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                            Text(s.server, style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.6))),
                          ],
                        ),
                      ),
                      TextButton(onPressed: () => setState(() => _school = null), child: const Text('Ändern')),
                    ],
                  ),
                ),
              label('Benutzername'),
              GlassField(controller: _user, hint: 'dein WebUntis-Benutzer', autocorrect: false),
              label('Passwort'),
              GlassField(controller: _pw, hint: 'WebUntis-Passwort', obscure: true),
              if (_indyPw != null && _indyPw!.isNotEmpty) ...[
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: GlassChip(
                    label: 'Passwort von IndY übernehmen',
                    icon: AppIcons.duplicate,
                    onTap: () => setState(() => _pw.text = _indyPw!),
                  ),
                ),
              ],
              if (_err != null) ...[
                const SizedBox(height: 12),
                Text(
                  _err!,
                  style: const TextStyle(color: Color(0xFFFF453A), fontWeight: FontWeight.w700),
                ),
              ],
              const SizedBox(height: 18),
              GlassButton(
                label: 'Verbinden',
                icon: AppIcons.school,
                loading: _busy,
                onPressed: _busy ? null : _connect,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute(builder: (_) => const UntisPage()))
                        .then((_) => widget.onDone()),
                child: const Text('Server und Schule selbst eingeben'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
