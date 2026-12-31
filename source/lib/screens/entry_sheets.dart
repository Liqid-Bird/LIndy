import 'package:flutter/material.dart' hide Text;

import '../api/indy_api.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../share/entry_share.dart';
import 'new_entry_page.dart';
import 'pickers.dart';
import '../i18n.dart';

const _typeLabels = {
  'entrynormal': 'Regulärer Schultag',
  'entryspecial': 'Special IndY',
  'entryfreeroom': 'Freiraum',
  'entryschoolevent': 'Schulveranstaltung',
  'entryabsence': 'Abwesenheit',
};

const _green = Color(0xFF34C759);
const _red = Color(0xFFFF453A);

// ============ Schnelleintrag aus der Stundenliste ============
/// Gibt true zurueck, wenn ein Eintrag gespeichert wurde.
Future<bool> showQuickEntry(BuildContext context, IndyApi api, Offer o) async {
  final ok = await showGlassSheet<bool>(context, QuickEntrySheet(api: api, offer: o));
  return ok == true;
}

class QuickEntrySheet extends StatefulWidget {
  final IndyApi api;
  final Offer offer;
  const QuickEntrySheet({super.key, required this.api, required this.offer});
  @override
  State<QuickEntrySheet> createState() => _QuickEntrySheetState();
}

class _QuickEntrySheetState extends State<QuickEntrySheet> {
  List<String> _dates = [];
  List<Map<String, dynamic>> _subjects = [];
  final Map<String, int> _occ = {}; // Datum -> bereits eingebucht (fehlt = unbekannt)
  String? _date, _subject, _error;
  final _act = TextEditingController();
  bool _loading = true, _busy = false, _prefilled = false;

  @override
  void initState() {
    super.initState();
    _act.text = widget.offer.area;
    _act.addListener(() {
      if (mounted) setState(() {});
    });
    _init();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_prefilled) return;
    _prefilled = true;
    // Das Fach des eigenen Shortcuts vorschlagen, sonst bewusst nichts vorwaehlen.
    _subject = SettingsScope.of(context).scSubject;
  }

  @override
  void dispose() {
    _act.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    try {
      final now = DateTime.now();
      final vd = await widget.api.validDays(
        ymd(DateTime(now.year, now.month, now.day + 1)),
        ymd(DateTime(now.year, now.month, now.day + 7)),
      );
      _subjects = await widget.api.subjects();
      _dates = vd
          .map((e) => '${e['date']}')
          .where((d) => DateTime.tryParse(d) != null && widget.offer.matches(DateTime.parse(d)))
          .toList();
      if (_dates.isNotEmpty) _date = _dates.first;
      await Future.wait(
        _dates.map((d) async {
          try {
            final m = await widget.api.occupancy(d, force: true);
            _occ[d] = m[widget.offer.occKey] ?? 0;
          } catch (_) {} // nur Zusatzinfo
        }),
      );
      if (_subject != null && !_subjects.any((s) => s['subject'] == _subject)) _subject = null;
    } catch (e) {
      _error = errorText(e);
    }
    if (mounted) setState(() => _loading = false);
  }

  /// Ist der gewaehlte Termin ausgebucht? (Nur bei normalen Angeboten sicher berechenbar.)
  bool _full(String d) {
    final n = _occ[d];
    return !widget.offer.special && widget.offer.slimit > 0 && n != null && n >= widget.offer.slimit;
  }

  bool get _valid => _date != null && !_full(_date!) && _subject != null && _act.text.trim().length >= 5;

  Future<void> _submit() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.api.postEntry(widget.offer.special ? 'special' : 'normal', {
        'indy_date': _date,
        'hour': widget.offer.hour,
        'tid': widget.offer.teacher,
        'subject': _subject,
        'activity': _act.text.trim(),
      });
      if (mounted) {
        Haptic.ok();
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = errorText(e);
          _busy = false;
        });
      }
    }
  }

  Future<void> _pickSubject() async {
    final v = await pickSubject(context, _subjects, selected: _subject);
    if (v != null && mounted) setState(() => _subject = v);
  }

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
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

  @override
  Widget build(BuildContext context) {
    final o = widget.offer;
    final on = Theme.of(context).colorScheme.onSurface;
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(36),
        child: Center(child: GlassSpinner()),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '${o.teacher} · ${o.fullname}',
          style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -0.4),
        ),
        const SizedBox(height: 2),
        Text(
          '${o.dayLong} · ${o.hour}. Stunde · ${o.room}',
          style: TextStyle(fontSize: 14.5, color: on.withValues(alpha: 0.7)),
        ),
        const SizedBox(height: 18),
        _label('Datum'),
        if (_dates.isEmpty)
          Text(
            'Keine passenden IndY-Tage in den nächsten 7 Tagen.',
            style: TextStyle(color: on.withValues(alpha: 0.75)),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final d in _dates)
                GlassChip(
                  label: dmy(d).substring(0, 5),
                  selected: _date == d,
                  color: _full(d) ? const Color(0xFFFF453A) : null,
                  onTap: () => setState(() => _date = d),
                ),
            ],
          ),
        if (_date != null) ...[
          const SizedBox(height: 12),
          OccupancyBar(count: _occ[_date], limit: o.slimit, label: 'am ${dmy(_date!).substring(0, 5)}'),
          if (_full(_date!))
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                'Dieser Termin ist voll belegt.',
                style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.7)),
              ),
            ),
        ],
        const SizedBox(height: 16),
        _label('Fach'),
        SelectField(
          hint: 'Fach auswählen',
          value: _subject == null
              ? null
              : () {
                  final m = _subjects.where((s) => s['subject'] == _subject);
                  return m.isEmpty ? _subject : '${_subject!}  ${m.first['longname'] ?? ''}';
                }(),
          onTap: _pickSubject,
        ),
        const SizedBox(height: 16),
        _label('Beschreibung'),
        GlassField(controller: _act, hint: 'Tätigkeit (mind. 5 Zeichen)'),
        const SizedBox(height: 18),
        ShakeError(text: _error),
        GlassButton(icon: AppIcons.check, label: 'Eintragen', loading: _busy, onPressed: _valid ? _submit : null),
      ],
    );
  }
}

// ============ Tages-Fenster aus dem Kalender ============
class DaySheet extends StatefulWidget {
  final IndyApi api;
  final DateTime date;
  const DaySheet({super.key, required this.api, required this.date});
  @override
  State<DaySheet> createState() => _DaySheetState();
}

class _DaySheetState extends State<DaySheet> {
  Map<int, List<Map<String, dynamic>>> _entries = {};
  List<int> _hours = [];
  bool _loading = true, _busy = false;
  String? _error;

  /// Aenderungen sind bis 23:59 am Vortag moeglich.
  bool get _editable => inBookingWindow(widget.date);

  List<(int, Map<String, dynamic>)> get _flat => [
    for (final h in _entries.keys.toList()..sort())
      for (final e in _entries[h]!) (h, e),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      _entries = await widget.api.entriesForDate(ymd(widget.date));
    } catch (e) {
      _error = errorText(e);
    }
    try {
      final offers = await widget.api.offers();
      _hours = {..._entries.keys, ...offers.where((o) => o.matches(widget.date)).map((o) => o.hour)}.toList()..sort();
    } catch (e) {
      _error ??= errorText(e);
      _hours = _entries.keys.toList()..sort();
    }
    if (mounted) setState(() => _loading = false);
  }

  Future<void> _shortcut() async {
    final st = SettingsScope.of(context);
    final d = ymd(widget.date);
    setState(() {
      _busy = true;
      _error = null;
    });
    var done = 0;
    try {
      if (st.scMode == 0) {
        // Stunden, die schon als abwesend eingetragen sind, auslassen
        final already = {
          for (final e in _entries.entries)
            if (e.value.any((x) => '${x['type']}' == 'entryabsence')) e.key,
        };
        final todo = _hours.where((h) => !already.contains(h)).toList();
        if (_hours.isEmpty) throw IndyApiException('Keine IndY-Stunden an diesem Tag.');
        if (todo.isEmpty) throw IndyApiException('Du bist schon für alle Stunden als abwesend eingetragen.');
        for (final h in todo) {
          await widget.api.postEntry('absence', {'indy_date': d, 'hour': h});
          done++;
        }
      } else {
        final hs = st.scHours.where(_hours.contains).toList();
        if (st.scTid == null || st.scSubject == null || st.scActivity.trim().length < 5 || hs.isEmpty) {
          throw IndyApiException('Schnelleintrag ist nicht vollständig eingerichtet (Einstellungen → Shortcut).');
        }
        for (final h in hs) {
          await widget.api.postEntry('normal', {
            'indy_date': d,
            'hour': h,
            'tid': st.scTid,
            'subject': st.scSubject,
            'activity': st.scActivity.trim(),
          });
          done++;
        }
      }
      if (mounted) {
        Haptic.ok();
        Navigator.pop(context, st.scMode == 0 ? 'Als abwesend eingetragen.' : 'Schnelleintrag gespeichert.');
      }
    } catch (e) {
      if (mounted) {
        Haptic.bad();
        setState(() {
          _error = done > 0 ? '$done Stunde(n) gespeichert, dann Fehler: ${errorText(e)}' : errorText(e);
          _busy = false;
        });
      }
    }
  }

  Future<void> _new() async {
    final msg = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) => NewEntryPage(api: widget.api, date: widget.date),
      ),
    );
    if (msg != null && mounted) Navigator.pop(context, msg);
  }

  /// Status des Tages mit dem Code vom Server (hilft, falsche Zuordnungen zu finden).
  Widget _statusChip(int code) {
    final s = dayStatusFromInt(code);
    final c = statusColor(s);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: ShapeDecoration(
        color: c.withValues(alpha: 0.2),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: c),
        ),
      ),
      child: Text(
        '${statusLabel(s)} · Code $code',
        style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final shortcutLabel = st.scMode == 0
        ? 'Für IndY abwesend setzen'
        : 'Schnelleintrag · ${st.scTid ?? '?'} · ${st.scHours.join('+')}';
    final flat = _flat;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          weekdayNames[widget.date.weekday - 1].toUpperCase(),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w800, letterSpacing: 1.8, color: accent),
        ),
        const SizedBox(height: 2),
        Text(
          dmy(ymd(widget.date)),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -0.8),
        ),
        if (widget.api.rawStatus[ymd(widget.date)] != null) ...[
          const SizedBox(height: 8),
          Center(child: _statusChip(widget.api.rawStatus[ymd(widget.date)]!)),
        ],
        const SizedBox(height: 18),
        if (_loading)
          const Padding(
            padding: EdgeInsets.all(26),
            child: Center(child: GlassSpinner()),
          )
        else ...[
          if (flat.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 14),
              child: Column(
                children: [
                  Icon(AppIcons.calendar, size: 34, color: on.withValues(alpha: 0.4)),
                  const SizedBox(height: 8),
                  Text(
                    'Keine IndY-Einträge vorhanden.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 15, color: on.withValues(alpha: 0.7)),
                  ),
                ],
              ),
            ),
          for (var i = 0; i < flat.length; i++)
            StaggerIn(delayMs: i * 90, slide: const Offset(0, 0.15), child: _entryCard(flat[i].$1, flat[i].$2, on)),
          ShakeError(text: _error),
          if (_editable) ...[
            const SizedBox(height: 6),
            GlassButton(
              icon: st.scMode == 0 ? AppIcons.absent : AppIcons.bolt,
              label: shortcutLabel,
              loading: _busy,
              onPressed: _shortcut,
            ),
            const SizedBox(height: 10),
            // Empfangen (NFC oder QR) gleich unter der Schnellaktion, damit es sofort sichtbar ist
            GlassButton(
              filled: false,
              icon: AppIcons.nfc,
              label: 'NFC empfangen',
              onPressed: _busy
                  ? null
                  : () async {
                      if (await receiveSharedEntry(context, widget.api) && mounted)
                        Navigator.pop(context, 'Eingetragen.');
                    },
            ),
            const SizedBox(height: 10),
            GlassButton(filled: false, icon: AppIcons.newEntry, label: 'Neuer Eintrag', onPressed: _busy ? null : _new),
          ] else
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(AppIcons.lock, size: 14, color: on.withValues(alpha: 0.55)),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      widget.date.isAfter(DateTime.now())
                          ? 'Buchbar ab ${dmy(ymd(bookableFrom(widget.date)))} (bis 7 Tage im Voraus).'
                          : 'Änderungen sind nur bis 23:59 am Vortag möglich.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12.5, color: on.withValues(alpha: 0.65)),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }

  Widget _entryCard(int h, Map<String, dynamic> e, Color on) {
    final type = '${e['type']}';
    final parts = [
      '${e['subject'] ?? ''}',
      '${e['tid'] ?? ''}',
      '${e['room'] ?? ''}',
    ].where((s) => s.isNotEmpty && s != 'null').join(' · ');
    final activity = '${e['activity'] ?? ''}';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: on.withValues(alpha: 0.07),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(color: on.withValues(alpha: 0.08)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.lerp(accent, Colors.white, 0.2)!, accent],
              ),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(13)),
            ),
            child: Text(
              '$h',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: onAccent(accent)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_typeLabels[type] ?? type, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
                if (activity.isNotEmpty && activity != 'null')
                  Padding(padding: const EdgeInsets.only(top: 1), child: Text(activity)),
                if (parts.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(parts, style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.68))),
                  ),
                if (e['signed'] == 1 || e['lehrerAbsenz'] == 1)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: [
                        if (e['signed'] == 1) const StateChip(label: 'Abgezeichnet', color: _green),
                        if (e['lehrerAbsenz'] == 1) const StateChip(label: 'Lehrer abwesend', color: _red),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          if (canShareEntry(e, widget.date))
            ShareEntryButton(onTap: () => showShareEntry(context, widget.api, widget.date, _entries)),
        ],
      ),
    );
  }
}
