// IndY-Eintraege teilen: Link (WhatsApp & Co.) oder QR-Code. Wer den Link oeffnet oder den Code
// in LIndy scannt, sieht den Eintrag fertig ausgefuellt und traegt sich mit einem Tipp dazu ein.
import 'dart:async';
import 'dart:convert';
import 'dart:io' show ZLibCodec;
import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:qr_flutter/qr_flutter.dart';

import '../api/indy_api.dart';
import '../background.dart';
import '../fun/share_util.dart';
import '../native.dart';
import '../screens/qr_scan_page.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../i18n.dart';

/// Ein geteilter Eintrag. Kurze Schluessel, damit Link und QR-Code klein bleiben.
class SharedEntry {
  final bool special;
  final String date; // yyyy-mm-dd
  final int hour;
  final String tid, subject, activity; // fuer die Buchung
  final String room, teacher, subjectName, from; // nur zur Anzeige
  const SharedEntry({
    required this.special,
    required this.date,
    required this.hour,
    required this.tid,
    required this.subject,
    required this.activity,
    this.room = '',
    this.teacher = '',
    this.subjectName = '',
    this.from = '',
  });

  DateTime get day => DateTime.parse(date);
  String get dayText => '${weekdayNames[day.weekday - 1]}, ${day.day}.${day.month}.';
  String get teacherText => teacher.isEmpty ? tid : teacher;
  String get subjectText => subjectName.isEmpty ? subject : subjectName;

  /// 4.1.6: kompaktes Format statt JSON (Link 40-60 % kuerzer, QR-Code groeber). Erstes Byte = Art:
  /// 3 = Text, 4 = Text mit Deflate gepackt (nur wenn kuerzer). Der Text sind Felder, getrennt mit \x1f:
  /// Tag (yyMMdd), Absender, dann je Stunde 7 Felder: Stunde (+100 = Special), Kuerzel, Fach, Taetigkeit,
  /// Raum, Lehrername, Fachname. Alte Links (JSON, erstes Byte '{') liest [parse] weiterhin.
  static String codeOf(List<SharedEntry> l) {
    final f = l.first;
    String c(String s) => s.replaceAll(RegExp(r'[\x00-\x1f]'), ' ');
    final flat = [
      f.date.substring(2).replaceAll('-', ''),
      c(f.from),
      for (final e in l) ...[
        '${e.hour + (e.special ? 100 : 0)}',
        c(e.tid),
        c(e.subject),
        c(e.activity),
        c(e.room),
        c(e.teacher),
        c(e.subjectName),
      ],
    ].join('\x1f');
    final raw = utf8.encode(flat);
    final z = ZLibCodec(raw: true, level: 9).encode(raw);
    return base64Url.encode(z.length < raw.length ? [4, ...z] : [3, ...raw]).replaceAll('=', '');
  }

  /// Kompaktes Format (3/4) in die alte JSON-Form bringen, damit dieselbe Pruefung greift.
  static Map<String, dynamic>? _fromFlat(List<int> b) {
    final body = b[0] == 4 ? ZLibCodec(raw: true).decode(b.sublist(1)) : b.sublist(1);
    if (body.length > 8000) return null; // Schutz vor aufgeblasenen Fremd-Links
    final p = utf8.decode(body).split('\x1f');
    if (p.length < 9 || (p.length - 2) % 7 != 0 || !RegExp(r'^\d{6}$').hasMatch(p[0])) return null;
    return {
      'v': 2,
      'd': '20${p[0].substring(0, 2)}-${p[0].substring(2, 4)}-${p[0].substring(4)}',
      'f': p[1],
      'e': [
        for (var i = 2; i < p.length; i += 7)
          {
            'k': (int.tryParse(p[i]) ?? -1) >= 100 ? 's' : 'n',
            'h': (int.tryParse(p[i]) ?? -1) % 100,
            't': p[i + 1],
            's': p[i + 2],
            'a': p[i + 3],
            'r': p[i + 4],
            'tn': p[i + 5],
            'sn': p[i + 6],
          },
      ],
    };
  }

  /// Link zur Teilen-Seite auf GitHub Pages (oeffnet LIndy, sonst Download).
  static String linkOf(AppSettings st, List<SharedEntry> l) => '${shareBase(st)}/e/#${codeOf(l)}';

  /// Nachricht fuer WhatsApp & Co.
  static String messageOf(AppSettings st, List<SharedEntry> l) {
    final f = l.first;
    final hours = l.map((e) => '${e.hour}.').join(' + ');
    final lines = l.map(
      (e) =>
          '${l.length > 1 ? '${e.hour}. ' : ''}${e.subjectText} bei ${e.teacherText}${e.room.isEmpty ? '' : ', Raum ${e.room}'}',
    );
    return 'IndY am ${f.dayText} · $hours Stunde\n${lines.join('\n')}\nMit LIndy dazu eintragen: ${linkOf(st, l)}';
  }

  /// Aus Link, App-Link oder reinem Code lesen. Prueft alle Felder (fremde Links!), null = ungueltig.
  static List<SharedEntry>? parse(String raw) {
    var s = raw.trim();
    final hash = s.indexOf('#');
    if (hash >= 0) {
      s = s.substring(hash + 1);
    } else if (s.startsWith('lindy://')) {
      final u = Uri.tryParse(s);
      s = u?.queryParameters['c'] ?? (u?.pathSegments.isNotEmpty == true ? u!.pathSegments.last : '');
    }
    if (!RegExp(r'^[A-Za-z0-9_-]{10,3000}$').hasMatch(s)) return null;
    try {
      final b = base64Url.decode(base64Url.normalize(s));
      final j = b.isNotEmpty && (b[0] == 3 || b[0] == 4) ? _fromFlat(b) : jsonDecode(utf8.decode(b));
      if (j is! Map) return null;
      String str(Map m, String k, int max) {
        final v = m[k];
        if (v == null) return '';
        if (v is! String || v.length > max) throw const FormatException();
        return v.trim();
      }

      final d = str(j, 'd', 10), from = str(j, 'f', 40);
      if (!RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(d) || DateTime.tryParse(d) == null) return null;
      SharedEntry one(Map m) {
        final t = str(m, 't', 12), h = m['h'];
        if (h is! int || h < 0 || h > 20 || t.isEmpty || !RegExp(r'^[\wÄÖÜäöüß.\- ]+$').hasMatch(t)) {
          throw const FormatException();
        }
        return SharedEntry(
          special: m['k'] == 's',
          date: d,
          hour: h,
          tid: t,
          subject: str(m, 's', 20),
          activity: str(m, 'a', 300),
          room: str(m, 'r', 30),
          teacher: str(m, 'tn', 60),
          subjectName: str(m, 'sn', 60),
          from: from,
        );
      }

      if (j['v'] == 1) return [one(j)];
      final l = j['e'];
      if (j['v'] != 2 || l is! List || l.isEmpty || l.length > 12) return null;
      return [for (final m in l) one(m as Map)]..sort((x, y) => x.hour.compareTo(y.hour));
    } catch (_) {
      return null;
    }
  }
}

/// Basis der Teilen-Links: GitHub Pages des Update-Repos (Liqid-Bird/LIndy).
String shareBase(AppSettings st) {
  final s = st.updateSource.trim();
  final m = RegExp(r'github\.com/([\w.-]+)/([\w.-]+)').firstMatch(s) ?? RegExp(r'^([\w.-]+)/([\w.-]+)$').firstMatch(s);
  final (user, repo) = m == null ? ('Liqid-Bird', 'LIndy') : (m[1]!, m[2]!.replaceAll(RegExp(r'\.git$'), ''));
  return 'https://${user.toLowerCase()}.github.io/$repo';
}

/// Kann man diesen Eintrag sinnvoll teilen? Nur echte Stunden, die der Freund noch buchen kann.
bool canShareEntry(Map<String, dynamic> e, DateTime date) {
  final type = '${e['type']}';
  return (type == 'entrynormal' || type == 'entryspecial') &&
      '${e['tid'] ?? ''}'.isNotEmpty &&
      '${e['tid']}' != 'null' &&
      inBookingWindow(date);
}

String? _myName;

/// Eintrag aus dem Kalender in einen [SharedEntry] verwandeln (Lehrername, Raum, Fachname, eigener Vorname).
Future<SharedEntry> sharedFromEntry(IndyApi api, DateTime date, int hour, Map<String, dynamic> e) async {
  String v(String k) {
    final x = '${e[k] ?? ''}';
    return x == 'null' ? '' : x.trim();
  }

  final tid = v('tid'), subject = v('subject');
  var room = v('room'), teacher = '', subjectName = '';
  try {
    final o = (await api.offers()).where((o) => o.teacher == tid && o.hour == hour && o.matches(date));
    if (o.isNotEmpty) {
      teacher = o.first.fullname;
      if (room.isEmpty) room = o.first.room;
    }
  } catch (_) {}
  try {
    final s = (await api.subjects()).where((s) => s['subject'] == subject);
    if (s.isNotEmpty) subjectName = '${s.first['longname'] ?? ''}'.trim();
  } catch (_) {}
  try {
    _myName ??= '${(await api.student())['firstname'] ?? ''}'.trim();
  } catch (_) {}
  return SharedEntry(
    special: v('type') == 'entryspecial',
    date: ymd(date),
    hour: hour,
    tid: tid,
    subject: subject,
    activity: v('activity'),
    room: room,
    teacher: teacher,
    subjectName: subjectName,
    from: _myName ?? '',
  );
}

// ===================================================================
//  Teilen (Absender)
// ===================================================================

/// Teilen-Fenster fuer einen Tag: alle teilbaren Stunden sind vorausgewaehlt, antippen waehlt ab.
Future<void> showShareEntry(
  BuildContext context,
  IndyApi api,
  DateTime date,
  Map<int, List<Map<String, dynamic>>> hours,
) {
  Haptic.tap();
  final list = Future.wait([
    for (final h in hours.keys.toList()..sort())
      for (final e in hours[h]!)
        if (canShareEntry(e, date)) sharedFromEntry(api, date, h, e),
  ]);
  return showGlassSheet(context, _ShareSheet(future: list), title: 'Eintrag teilen');
}

class _ShareSheet extends StatefulWidget {
  final Future<List<SharedEntry>> future;
  const _ShareSheet({required this.future});
  @override
  State<_ShareSheet> createState() => _ShareSheetState();
}

class _ShareSheetState extends State<_ShareSheet> {
  final _off = <int>{}; // abgewaehlte Stunden
  final Future<int> _nfc = LindyNative.nfcState();

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    return FutureBuilder<List<SharedEntry>>(
      future: widget.future,
      builder: (context, snap) {
        final all = snap.data;
        if (all == null) {
          return const Padding(
            padding: EdgeInsets.all(36),
            child: Center(child: GlassSpinner()),
          );
        }
        final sel = all.where((e) => !_off.contains(e.hour)).toList();
        final link = sel.isEmpty ? null : SharedEntry.linkOf(st, sel);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final e in all)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Pressable(
                  scale: 0.98,
                  onTap: all.length < 2
                      ? null
                      : () => setState(() => _off.contains(e.hour) ? _off.remove(e.hour) : _off.add(e.hour)),
                  child: EntrySummary(
                    entry: e,
                    trailing: all.length < 2
                        ? null
                        : Icon(
                            _off.contains(e.hour) ? AppIcons.circle : AppIcons.checkCircle,
                            color: _off.contains(e.hour) ? on.withValues(alpha: 0.3) : accent,
                          ),
                  ),
                ),
              ),
            const SizedBox(height: 8),
            if (link != null)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(22)),
                  ),
                  child: QrImageView(data: link, size: 210, backgroundColor: Colors.white),
                ),
              ),
            const SizedBox(height: 10),
            Text(
              link == null
                  ? 'Wähle mindestens eine Stunde.'
                  : 'Daneben? Dein Freund scannt den Code in LIndy auf „Heute“ oder einfach mit der Kamera.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.62)),
            ),
            const SizedBox(height: 18),
            FutureBuilder<int>(
              future: _nfc,
              builder: (context, n) => (n.data ?? 0) == 0
                  ? const SizedBox.shrink()
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: GlassButton(
                        icon: AppIcons.nfc,
                        label: 'Per NFC – Handy an Handy',
                        onPressed: link == null
                            ? null
                            : () => showGlassSheet<String>(context, NfcSheet(send: link), title: 'Per NFC teilen'),
                      ),
                    ),
            ),
            GlassButton(
              icon: AppIcons.share,
              label: 'Per Nachricht senden',
              onPressed: link == null ? null : () => shareText(SharedEntry.messageOf(st, sel)),
            ),
            const SizedBox(height: 10),
            GlassButton(
              icon: AppIcons.link,
              label: 'Link kopieren',
              filled: false,
              height: 52,
              onPressed: link == null
                  ? null
                  : () async {
                      await Clipboard.setData(ClipboardData(text: link));
                      Haptic.select();
                      if (context.mounted) showToast(context, 'Link kopiert');
                    },
            ),
          ],
        );
      },
    );
  }
}

/// Kompakte Zusammenfassung: Stunden-Abzeichen, Tag, Fach, Lehrer, Raum.
class EntrySummary extends StatelessWidget {
  final SharedEntry entry;
  final Widget? trailing;
  const EntrySummary({super.key, required this.entry, this.trailing});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final s = entry;
    final meta = [s.teacherText, if (s.room.isNotEmpty) 'Raum ${s.room}'].join(' · ');
    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            color: accent,
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(17)),
          ),
          child: Text(
            '${s.hour}',
            style: TextStyle(fontSize: 23, fontWeight: FontWeight.w700, color: onAccent(accent), height: 1),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${s.dayText} · ${s.hour}. Stunde',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: accent),
              ),
              const SizedBox(height: 1),
              Text(
                s.subjectText.isEmpty ? (s.special ? 'Special IndY' : 'IndY') : s.subjectText,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, letterSpacing: -0.2),
              ),
              Text(
                meta,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, color: on.withValues(alpha: 0.65)),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 10), trailing!],
      ],
    );
  }
}

/// Kleiner runder Teilen-Knopf fuer Eintrags-Zeilen (ruhig, kein Glas auf Glas).
class ShareEntryButton extends StatelessWidget {
  final VoidCallback onTap;
  const ShareEntryButton({super.key, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Semantics(
      button: true,
      label: 'Eintrag teilen',
      child: Pressable(
        onTap: onTap,
        child: Container(
          width: 38,
          height: 38,
          margin: const EdgeInsets.only(left: 8),
          decoration: BoxDecoration(color: on.withValues(alpha: 0.08), shape: BoxShape.circle),
          child: Icon(AppIcons.share, size: 18, color: accent),
        ),
      ),
    );
  }
}

// ===================================================================
//  Empfangen
// ===================================================================

/// Geteilte Stunden zeigen und gleich automatisch eintragen. true = mindestens eine eingetragen.
Future<bool> showReceiveEntry(BuildContext context, IndyApi api, List<SharedEntry> l) async {
  var booked = false;
  final from = l.first.from;
  await showGlassSheet<void>(
    context,
    _ReceiveSheet(api: api, entries: l, onBooked: () => booked = true),
    title: from.isEmpty
        ? 'Geteilter Eintrag'
        : '$from teilt ${l.length == 1 ? 'einen Eintrag' : '${l.length} Stunden'}',
  );
  return booked;
}

/// Empfangen: per NFC (Handy an Handy) oder QR-Code, dann gleich eintragen. true = eingetragen.
Future<bool> receiveSharedEntry(BuildContext context, IndyApi api) async {
  String? v;
  if (await LindyNative.nfcState() > 0 && context.mounted) {
    v = await showGlassSheet<String>(context, const NfcSheet(), title: 'Eintrag empfangen');
    if (v == null) return false; // weggewischt
  }
  if (!context.mounted) return false;
  if (v == null || v == 'qr') {
    v = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (_) =>
            const QrScanPage(title: 'Eintrag scannen', hint: 'Halte die Kamera auf den QR-Code aus „Eintrag teilen“.'),
      ),
    );
    if (v == null || !context.mounted) return false;
  }
  final l = SharedEntry.parse(v);
  if (l == null) {
    showToast(context, 'Das ist kein LIndy-Eintrag.', error: true);
    return false;
  }
  return showReceiveEntry(context, api, l);
}

/// NFC Handy an Handy mit Wellen-Animation. [send] = Link, der gesendet wird; ohne = Empfangen
/// (Ergebnis: der Link, 'qr' fuer "Stattdessen QR-Code" oder null).
class NfcSheet extends StatefulWidget {
  final String? send;
  const NfcSheet({super.key, this.send});
  @override
  State<NfcSheet> createState() => _NfcSheetState();
}

class _NfcSheetState extends State<NfcSheet> with SingleTickerProviderStateMixin {
  late final _wave = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat();
  int _nfc = 2; // 0 kein NFC, 1 aus, 2 an
  bool _done = false;
  Timer? _poll;

  bool get _sending => widget.send != null;

  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    _nfc = await LindyNative.nfcState();
    if (!mounted) return;
    setState(() {});
    if (_nfc == 2) return _go();
    // NFC aus: warten, bis es in den Einstellungen eingeschaltet wurde
    _poll = Timer.periodic(const Duration(seconds: 1), (_) async {
      if (await LindyNative.nfcState() == 2 && mounted) {
        _poll?.cancel();
        setState(() => _nfc = 2);
        _go();
      }
    });
  }

  Future<void> _go() async {
    final s = widget.send;
    if (s != null) {
      final before = await LindyNative.nfcSent();
      await LindyNative.nfcSend(s);
      _poll = Timer.periodic(const Duration(milliseconds: 400), (_) async {
        if (await LindyNative.nfcSent() != before) {
          _poll?.cancel();
          _success(null);
        }
      });
    } else {
      final v = await LindyNative.nfcReceive();
      if (v != null) _success(v);
    }
  }

  void _success(String? v) {
    if (!mounted || _done) return;
    Haptic.ok();
    setState(() => _done = true);
    Future.delayed(const Duration(milliseconds: 1100), () {
      if (mounted) Navigator.pop(context, v);
    });
  }

  @override
  void dispose() {
    _poll?.cancel();
    _wave.dispose();
    _sending ? LindyNative.nfcSendStop() : LindyNative.nfcReceiveStop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    const green = Color(0xFF34C759);
    final c = _done ? green : accent;
    final (title, sub) = switch ((_nfc, _done)) {
      (_, true) => (
        _sending ? 'Gesendet!' : 'Empfangen!',
        _sending ? 'Dein Freund ist gleich eingetragen.' : 'Wird eingetragen …',
      ),
      (1, _) => ('NFC ist aus', 'Schalte NFC ein, dann geht es sofort los.'),
      _ => (
        'Handys aneinanderhalten',
        _sending
            ? 'Rückseiten aneinander. Dein Freund tippt in LIndy auf „Heute“ → „Empfangen“.'
            : 'Rückseiten aneinander. Dein Freund tippt beim Teilen auf „Per NFC“.',
      ),
    };
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 230,
          child: AnimatedBuilder(
            animation: _wave,
            builder: (_, child) => CustomPaint(
              painter: _Waves(_wave.value, c, active: _nfc == 2 || _done),
              child: child,
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 550),
                switchInCurve: Curves.elasticOut,
                transitionBuilder: (w, a) => ScaleTransition(scale: a, child: w),
                child: Container(
                  key: ValueKey(_done),
                  width: 92,
                  height: 92,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: c.withValues(alpha: 0.45), blurRadius: 30, spreadRadius: 2)],
                  ),
                  child: Icon(_done ? AppIcons.check : AppIcons.nfc, size: 44, color: onAccent(c)),
                ),
              ),
            ),
          ),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Column(
            key: ValueKey(title),
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, letterSpacing: -0.3),
              ),
              const SizedBox(height: 6),
              Text(
                sub,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, height: 1.35, color: on.withValues(alpha: 0.65)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (_nfc == 1 && !_done) ...[
          GlassButton(icon: AppIcons.nfc, label: 'NFC einschalten', onPressed: LindyNative.nfcSettings),
          const SizedBox(height: 10),
        ],
        if (!_sending && !_done)
          GlassButton(
            icon: AppIcons.qrScan,
            label: 'Stattdessen QR-Code scannen',
            filled: false,
            height: 52,
            onPressed: () => Navigator.pop(context, 'qr'),
          ),
      ],
    );
  }
}

/// Drei Wellen, die vom Handy-Symbol nach aussen laufen.
class _Waves extends CustomPainter {
  final double t;
  final Color color;
  final bool active;
  const _Waves(this.t, this.color, {required this.active});
  @override
  void paint(Canvas canvas, Size s) {
    if (!active) return;
    final c = s.center(Offset.zero);
    final maxR = math.min(s.width, s.height) / 2;
    for (var i = 0; i < 3; i++) {
      final p = (t + i / 3) % 1.0;
      final r = 46 + (maxR - 46) * Curves.easeOut.transform(p);
      canvas.drawCircle(
        c,
        r,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3 * (1 - p) + 0.5
          ..color = color.withValues(alpha: 0.55 * (1 - p)),
      );
    }
  }

  @override
  bool shouldRepaint(_Waves o) => o.t != t || o.color != color || o.active != active;
}

class _ReceiveSheet extends StatefulWidget {
  final IndyApi api;
  final List<SharedEntry> entries;
  final VoidCallback onBooked;
  const _ReceiveSheet({required this.api, required this.entries, required this.onBooked});
  @override
  State<_ReceiveSheet> createState() => _ReceiveSheetState();
}

class _ReceiveSheetState extends State<_ReceiveSheet> {
  final _status = <int, String>{}; // Stunde -> '' = eingetragen, sonst Grund; fehlt = laeuft noch
  final _full = <int, Offer>{}; // volle Stunden (Platz-frei-Wecker)

  @override
  void initState() {
    super.initState();
    _run();
  }

  /// Prueft jede Stunde (Zeitfenster, Angebot, schon eingetragen, voll) und traegt sie sofort ein.
  Future<void> _run() async {
    final api = widget.api, first = widget.entries.first, day = first.day;
    String? common;
    if (!inBookingWindow(day)) {
      common = day.isAfter(DateTime.now())
          ? 'Noch zu früh: buchbar ab ${dmy(ymd(bookableFrom(day)))}.'
          : 'Vorbei oder nicht mehr änderbar (nur bis 23:59 am Vortag).';
    }
    var offers = <Offer>[];
    var occ = <String, int>{};
    var mine = <int, List<Map<String, dynamic>>>{};
    if (common == null) {
      try {
        offers = await api.offers();
      } catch (_) {} // offline: der Server entscheidet
      try {
        occ = await api.occupancy(first.date, force: true);
      } catch (_) {}
      try {
        mine = await api.entriesForDate(first.date);
      } catch (_) {}
    }
    for (final e in widget.entries) {
      String r;
      final o = offers.where((o) => o.teacher == e.tid && o.hour == e.hour && o.matches(day)).firstOrNull;
      if (common != null) {
        r = common;
      } else if (offers.isNotEmpty && o == null) {
        r = 'Gibt es bei dir an diesem Tag nicht.';
      } else if ((mine[e.hour] ?? const []).any((x) => '${x['tid']}' == e.tid)) {
        r = 'Du bist hier schon eingetragen.';
      } else if (o != null && !o.special && o.slimit > 0 && (occ[o.occKey] ?? 0) >= o.slimit) {
        _full[e.hour] = o;
        r = 'Gerade voll.';
      } else {
        try {
          await api.postEntry(e.special ? 'special' : 'normal', {
            'indy_date': e.date,
            'hour': e.hour,
            'tid': e.tid,
            'subject': e.subject,
            'activity': e.activity,
          });
          r = '';
          widget.onBooked();
        } catch (err) {
          r = errorText(err);
        }
      }
      if (!mounted) return;
      setState(() => _status[e.hour] = r);
    }
    if (_status.values.any((r) => r.isEmpty)) {
      Haptic.ok();
    } else {
      Haptic.bad();
    }
  }

  Future<void> _watch(SharedEntry e, Offer o) async {
    final on = await BgSync.toggleWatch(
      Watch(e.date, o.teacher, o.hour, o.slimit, '${o.teacher}, ${e.dayText} ${o.hour}. Std.'),
    );
    if (mounted) {
      showToast(context, on ? 'Ich melde mich, sobald ein Platz frei wird' : 'Wecker aus');
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final done = _status.length == widget.entries.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (i, e) in widget.entries.indexed) ...[
          Appear(
            index: i,
            child: EntrySummary(
              entry: e,
              trailing: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                switchInCurve: Curves.elasticOut,
                transitionBuilder: (w, a) => ScaleTransition(scale: a, child: w),
                child: switch (_status[e.hour]) {
                  null => const GlassSpinner(key: ValueKey('wait'), radius: 10),
                  '' => const Icon(AppIcons.checkCircle, key: ValueKey('ok'), color: Color(0xFF34C759), size: 28),
                  _ => Icon(AppIcons.warn, key: const ValueKey('no'), color: on.withValues(alpha: 0.5), size: 22),
                },
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(66, 4, 0, 14),
            child: Row(
              children: [
                Expanded(
                  child: Text(switch (_status[e.hour]) {
                    null => 'Wird eingetragen …',
                    '' => 'Eingetragen',
                    final r => r,
                  }, style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.65))),
                ),
                if (_full[e.hour] case final o? when !LindyNative.ios)
                  GlassChip(
                    label: BgSync.watching('${e.date}|${o.teacher}|${o.hour}') ? 'Wecker aus' : 'Melden, wenn frei',
                    icon: AppIcons.bell,
                    onTap: () => _watch(e, o),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 4),
        GlassButton(
          icon: AppIcons.check,
          label: 'Fertig',
          filled: false,
          height: 52,
          onPressed: done ? () => Navigator.pop(context) : null,
        ),
      ],
    );
  }
}
