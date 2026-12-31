import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../settings.dart';
import '../ui/ui.dart';
import 'pickers.dart';
import 'untis_page.dart' show UntisTab;
import '../i18n.dart';

/// 4.2.2: Angefangener Eintrag je Tag. Bleibt erhalten, wenn man die Seite verlaesst (z. B. um in LUntis
/// zu schauen), solange die App laeuft; nach dem Eintragen geloescht.
class _Draft {
  final int type;
  final String? tid, subject;
  final Set<int> hours;
  final String text;
  const _Draft(this.type, this.tid, this.subject, this.hours, this.text);
}

final _drafts = <String, _Draft>{};

// ======================= Vollbild: Neuer Eintrag =======================
class NewEntryPage extends StatefulWidget {
  final IndyApi api;
  final DateTime date;
  const NewEntryPage({super.key, required this.api, required this.date});
  @override
  State<NewEntryPage> createState() => _NewEntryPageState();
}

class _NewEntryPageState extends State<NewEntryPage> {
  int _type = 0; // 0 regulaer, 1 Schulveranstaltung, 2 Abwesenheit
  String? _tid, _subject, _error, _loadErr;
  final Set<int> _hours = {};
  final _text = TextEditingController();
  List<Offer> _offers = [];
  List<Map<String, dynamic>> _subjects = [], _absent = [], _counts = [];
  List<int> _dayHours = [];
  List<TeacherRow> _teachers = [];
  bool _loading = true, _busy = false, _countsOk = false, _sent = false;
  final _untisChanged = ValueNotifier<int>(0);

  @override
  void initState() {
    super.initState();
    _text.addListener(() {
      if (mounted) setState(() {});
    });
    _load();
  }

  @override
  void dispose() {
    // Entwurf merken, wenn schon etwas eingestellt ist und nicht eingetragen wurde
    final d = ymd(widget.date);
    if (_sent) {
      _drafts.remove(d);
    } else if (!_loading &&
        (_type != 0 || _tid != null || _subject != null || _hours.isNotEmpty || _text.text.trim().isNotEmpty)) {
      _drafts[d] = _Draft(_type, _tid, _subject, {..._hours}, _text.text);
    }
    _untisChanged.dispose();
    _text.dispose();
    super.dispose();
  }

  /// Entwurf wieder einsetzen. Lehrer/Stunden nur, wenn sie heute noch gelten (Angebot kann sich geaendert haben).
  bool _restore() {
    final dr = _drafts[ymd(widget.date)];
    if (dr == null) return false;
    _type = dr.type;
    _tid = _teachers.any((r) => r.tid == dr.tid) ? dr.tid : null;
    _subject = _subjects.any((s) => s['subject'] == dr.subject) ? dr.subject : null;
    _text.text = dr.text;
    _hours
      ..clear()
      ..addAll(dr.hours.where((h) => _dayHours.contains(h) && _blocked(h) == null));
    return true;
  }

  /// LUntis ueber dem Eintrag oeffnen; beim Zurueckkommen ist alles noch so wie vorher.
  void _peekUntis() {
    Haptic.select();
    final st = SettingsScope.of(context);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Scaffold(
          body: AppBackground(
            sigma: st.bgBlur,
            child: SafeArea(
              bottom: false,
              child: UntisTab(
                api: widget.api,
                changed: _untisChanged,
                initialDate: widget.date,
                onBack: () => Navigator.pop(ctx),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _load() async {
    final d = ymd(widget.date);
    // Alle vier Anfragen gleichzeitig starten (statt nacheinander).
    final fOffers = _attempt(widget.api.offers());
    final fSubjects = _attempt(widget.api.subjects());
    final fAbsent = _attempt(widget.api.teacherAbsences());
    final fCounts = _attempt(widget.api.studentCount(d));

    final (offers, eOffers) = await fOffers;
    if (offers != null) {
      _offers = offers.where((o) => !o.special && o.matches(widget.date)).toList();
      _dayHours = _offers.map((o) => o.hour).toSet().toList()..sort();
      _teachers = teacherRows(_offers);
    }
    final (subjects, eSubjects) = await fSubjects;
    if (subjects != null) _subjects = subjects;
    final err = eOffers ?? eSubjects;
    if (err != null) _loadErr = errorText(err);

    // Nur Zusatzinfos: duerfen fehlen
    final (absent, _) = await fAbsent;
    if (absent != null) _absent = absent.where((a) => a['indy_date'] == d).toList();
    final (counts, _) = await fCounts;
    if (counts != null) {
      _counts = counts;
      _countsOk = true;
    }
    final restored = _restore();
    if (mounted) setState(() => _loading = false);
    if (restored && mounted) showToast(context, 'Angefangener Eintrag wiederhergestellt.');
  }

  /// Grund, warum eine Stunde gesperrt ist (null = frei).
  String? _blocked(int h) {
    if (_type == 2) return null;
    if (_tid == null) return 'Erst Lehrer wählen';
    if (_type == 1) return null;
    final o = _offers.where((o) => o.teacher == _tid && o.hour == h);
    if (o.isEmpty) return 'wird nicht angeboten';
    if (_absent.any((a) => a['teacher'] == _tid && a['hour'] == h)) return 'Lehrer abwesend';
    final n = _countFor(h) ?? 0;
    if (o.first.slimit > 0 && n >= o.first.slimit) return 'voll belegt';
    return null;
  }

  /// Bereits eingebuchte Schueler beim gewaehlten Lehrer in dieser Stunde (null = unbekannt).
  int? _countFor(int h) {
    if (_tid == null || !_countsOk) return null;
    return _counts
        .where((c) => '${c['teacher_id']}' == _tid && ((c['hour'] as num?)?.toInt() ?? -1) == h)
        .fold<int>(0, (p, c) => p + ((c['student_count'] as num?)?.toInt() ?? 0));
  }

  /// Beschriftung der Stunden-Kachel inkl. Belegung ("3. Stunde · 7/12").
  String _hourLabel(int h) {
    final base = '$h. Stunde';
    if (_type == 2) return base;
    final o = _offers.where((o) => o.teacher == _tid && o.hour == h);
    final n = _countFor(h);
    if (o.isEmpty || n == null) return base;
    final lim = o.first.slimit;
    return lim > 0 ? '$base · $n/$lim' : '$base · $n';
  }

  bool get _valid {
    if (_hours.isEmpty) return false;
    return switch (_type) {
      0 => _tid != null && _subject != null && _text.text.trim().length >= 5,
      1 => _tid != null && _text.text.trim().length >= 5,
      _ => true,
    };
  }

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    final d = ymd(widget.date);
    final hours = _hours.toList()..sort();
    var done = 0;
    try {
      for (final h in hours) {
        switch (_type) {
          case 0:
            await widget.api.postEntry('normal', {
              'indy_date': d,
              'hour': h,
              'tid': _tid,
              'subject': _subject,
              'activity': _text.text.trim(),
            });
          case 1:
            await widget.api.postEntry('schoolevent', {
              'indy_date': d,
              'hour': h,
              'tid': _tid,
              'description': _text.text.trim(),
            });
          default:
            await widget.api.postEntry('absence', {'indy_date': d, 'hour': h});
        }
        done++;
      }
      _sent = true;
      if (mounted) {
        Haptic.ok();
        Navigator.pop(context, 'Eintrag gespeichert.');
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = done > 0 ? '$done Stunde(n) gespeichert, dann Fehler: ${errorText(e)}' : errorText(e);
          _busy = false;
        });
      }
    }
  }

  void _setType(int t) {
    if (t == _type) return;
    Haptic.select();
    setState(() {
      _type = t;
      _error = null;
      _hours.clear();
      if (t == 2) _hours.addAll(_dayHours);
    });
  }

  Future<void> _pickTeacher() async {
    final v = await pickTeacher(context, _teachers, selected: _tid);
    if (v != null && mounted) {
      setState(() {
        _tid = v;
        _hours.removeWhere((h) => _blocked(h) != null);
      });
    }
  }

  Future<void> _pickSubject() async {
    final v = await pickSubject(context, _subjects, selected: _subject);
    if (v != null && mounted) setState(() => _subject = v);
  }

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 4),
    child: Text(
      t.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.9,
        color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
      ),
    ),
  );

  Widget _form(Color on) {
    final tr = _teachers.where((r) => r.tid == _tid);
    final subj = _subjects.where((s) => s['subject'] == _subject);
    final len = _text.text.trim().length;
    final blockedHours = (_type != 2 && _tid != null)
        ? [
            for (final h in _dayHours)
              if (_blocked(h) != null) h,
          ]
        : <int>[];
    return SingleChildScrollView(
      physics: skinPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      child: Constrained(
        maxWidth: 640,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassSegments(labels: const ['Regulär', 'Veranstaltung', 'Abwesend'], index: _type, onChanged: _setType),
            const SizedBox(height: 14),
            GlassPanel(
              radius: 32,
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 320),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_loadErr != null) ...[
                      Text(_loadErr!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                      const SizedBox(height: 12),
                    ],
                    if (_type != 2) ...[
                      _label('Lehrer'),
                      SelectField(
                        icon: AppIcons.user,
                        hint: 'Lehrer auswählen',
                        value: tr.isEmpty ? null : '${tr.first.tid}  ${tr.first.name}  ·  ${tr.first.room}',
                        onTap: _pickTeacher,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 6),
                        child: Row(
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: ShapeDecoration(
                                color: const Color(0xFFFF453A),
                                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(3)),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'Rot: Lehrkraft hat Sprechstunde, nur begrenzt verfügbar',
                                style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.65)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    _label('Stunden'),
                    if (_dayHours.isEmpty)
                      Text(
                        'An diesem Tag gibt es keine IndY-Stunden.',
                        style: TextStyle(color: on.withValues(alpha: 0.7)),
                      )
                    else
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final h in _dayHours)
                            GlassChip(
                              label: _hourLabel(h),
                              selected: _hours.contains(h),
                              color: _blocked(h) == 'voll belegt' ? const Color(0xFFFF453A) : null,
                              onTap: _blocked(h) != null
                                  ? null
                                  : () => setState(() => _hours.contains(h) ? _hours.remove(h) : _hours.add(h)),
                            ),
                        ],
                      ),
                    if (_type != 2 && _tid != null && _countsOk && _dayHours.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Text(
                          'Zahl = bereits eingebucht / verfügbare Plätze',
                          style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.55)),
                        ),
                      ),
                    for (final h in blockedHours)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          '$h. Stunde: ${_blocked(h)}',
                          style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.6)),
                        ),
                      ),
                    if (_type == 0) ...[
                      const SizedBox(height: 14),
                      _label('Fach'),
                      SelectField(
                        hint: 'Fach auswählen',
                        value: _subject == null
                            ? null
                            : (subj.isEmpty ? _subject : '${subj.first['subject']}  ${subj.first['longname'] ?? ''}'),
                        onTap: _pickSubject,
                      ),
                    ],
                    if (_type != 2) ...[
                      const SizedBox(height: 14),
                      _label(_type == 0 ? 'Tätigkeit' : 'Beschreibung'),
                      GlassField(
                        controller: _text,
                        hint: 'Mindestens 5 Zeichen',
                        maxLines: 3,
                        keyboard: TextInputType.multiline,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 6, right: 4),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            '$len / 5',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: len >= 5 ? accent : on.withValues(alpha: 0.5),
                            ),
                          ),
                        ),
                      ),
                    ] else
                      Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(AppIcons.info, size: 17, color: on.withValues(alpha: 0.6)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Du wirst für die gewählten Stunden als abwesend eingetragen.',
                                style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.7)),
                              ),
                            ),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return Scaffold(
      body: AppBackground(
        sigma: st.bgBlur,
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: 'Neuer Eintrag',
                subtitle: '${weekdayNames[widget.date.weekday - 1]}, ${dmy(ymd(widget.date))}',
                onBack: () => Navigator.pop(context),
                // in LUntis schauen, ohne den Eintrag zu verlieren
                trailing: GlassIconButton(icon: AppIcons.week, size: 40, onTap: _peekUntis),
              ),
              Expanded(child: _loading ? const Center(child: GlassSpinner()) : _form(on)),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                child: Constrained(
                  maxWidth: 640,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ShakeError(text: _error),
                      GlassButton(
                        icon: AppIcons.check,
                        label: 'Eintragen',
                        loading: _busy,
                        onPressed: _valid && !_loading ? _submit : null,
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

/// Wartet auf [f] und liefert (Ergebnis, Fehler) statt zu werfen.
Future<(T?, Object?)> _attempt<T>(Future<T> f) async {
  try {
    return (await f, null);
  } catch (e) {
    return (null, e);
  }
}
