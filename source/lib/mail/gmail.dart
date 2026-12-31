// Gmail ohne Browser: Anmeldung ueber das Google-Konto des Handys (Credential Manager),
// danach holt LIndy die Mails selbst ueber die Gmail-API (nur lesen).
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Web-Client-ID aus der Google Cloud (beim Bauen aus ~/.lindy/google_client_id).
/// Leer = E-Mail ist in diesem Build nicht eingerichtet.
const kGoogleClientId = String.fromEnvironment('LINDY_GOOGLE_CLIENT_ID');

/// Von der Schule freigegeben? (beim Bauen: ~/.lindy/mail_freigegeben). Vorher zeigt der Tab
/// "Noch nicht freigegeben"; zum Testen laesst er sich per langem Druck darauf trotzdem oeffnen.
const kMailOpen = bool.fromEnvironment('LINDY_MAIL_OPEN');

/// 4.2.1: E-Mail vorerst ueberall ausgeblendet (Tab + Einstellungen). Code bleibt, zum Zurueckholen auf true.
const kMailEnabled = false;

const _scope = 'https://www.googleapis.com/auth/gmail.readonly';
const _api = 'https://gmail.googleapis.com/gmail/v1/users/me';

/// Eine Zeile im Posteingang.
class MailSummary {
  final String id, threadId, fromName, fromMail, subject, snippet;
  final DateTime date;
  final bool unread;
  const MailSummary({
    required this.id,
    required this.threadId,
    required this.fromName,
    required this.fromMail,
    required this.subject,
    required this.snippet,
    required this.date,
    required this.unread,
  });

  Map<String, dynamic> toJson() => {
    'i': id,
    't': threadId,
    'n': fromName,
    'm': fromMail,
    's': subject,
    'p': snippet,
    'd': date.millisecondsSinceEpoch,
    'u': unread,
  };

  static MailSummary fromJson(Map<String, dynamic> j) => MailSummary(
    id: j['i'] as String,
    threadId: j['t'] as String? ?? '',
    fromName: j['n'] as String? ?? '',
    fromMail: j['m'] as String? ?? '',
    subject: j['s'] as String? ?? '',
    snippet: j['p'] as String? ?? '',
    date: DateTime.fromMillisecondsSinceEpoch(j['d'] as int? ?? 0),
    unread: j['u'] as bool? ?? false,
  );
}

/// Eine geoeffnete Mail. [text] enthaelt Links als `\u0001Text\u0002URL\u0003`.
class MailMessage {
  final MailSummary head;
  final String to, text;
  final List<(String, int)> attachments; // (Dateiname, Bytes)
  const MailMessage({required this.head, required this.to, required this.text, required this.attachments});

  /// Reiner Text ohne Link-Markierungen (z. B. fuer die KI-Zusammenfassung).
  String get plain => text.replaceAllMapped(RegExp('\u0001([^\u0002]*)\u0002[^\u0003]*\u0003'), (m) => m[1]!);
}

/// Ein Anhang irgendwo im Postfach (fuer die Anhaenge-Ablage).
class MailAttachment {
  final String messageId, attachmentId, name, mime, from, subject;
  final int size;
  final DateTime date;
  const MailAttachment({
    required this.messageId,
    required this.attachmentId,
    required this.name,
    required this.mime,
    required this.from,
    required this.subject,
    required this.size,
    required this.date,
  });

  Map<String, dynamic> toJson() => {
    'm': messageId,
    'a': attachmentId,
    'n': name,
    't': mime,
    'f': from,
    's': subject,
    'b': size,
    'd': date.millisecondsSinceEpoch,
  };
  static MailAttachment fromJson(Map<String, dynamic> j) => MailAttachment(
    messageId: '${j['m']}',
    attachmentId: '${j['a']}',
    name: '${j['n']}',
    mime: '${j['t'] ?? ''}',
    from: '${j['f'] ?? ''}',
    subject: '${j['s'] ?? ''}',
    size: (j['b'] as num?)?.toInt() ?? 0,
    date: DateTime.fromMillisecondsSinceEpoch((j['d'] as num?)?.toInt() ?? 0),
  );
}

class MailException implements Exception {
  final String message;
  final bool relogin; // true = Anmeldung abgelaufen/fehlt, Anmelde-Knopf zeigen
  const MailException(this.message, {this.relogin = false});
  @override
  String toString() => message;
}

class MailService {
  MailService._();
  static final MailService instance = MailService._();

  bool get configured => kGoogleClientId.isNotEmpty;

  Future<void>? _init;
  GoogleSignInAccount? _account;
  String? _token;
  String? _next; // Seite fuer "Mehr laden"
  bool get hasMore => _next != null;

  Future<void> _ready() => _init ??= GoogleSignIn.instance.initialize(serverClientId: kGoogleClientId);

  /// Still wieder anmelden (ohne Dialog): erst nur das Gmail-Token, sonst leichte Anmeldung.
  Future<bool> restore() async {
    if (!configured) return false;
    try {
      await _ready();
      if (await _getToken() != null) return true;
      _account ??= await GoogleSignIn.instance.attemptLightweightAuthentication();
      return _account != null && await _getToken() != null;
    } catch (_) {
      return false;
    }
  }

  /// Google-Konto waehlen und Gmail-Lesezugriff erlauben. Gibt die E-Mail-Adresse zurueck.
  Future<String> signIn() async {
    if (!configured) throw const MailException('E-Mail ist in dieser LIndy-Version nicht eingerichtet.');
    try {
      await _ready();
      final a = await GoogleSignIn.instance.authenticate(scopeHint: const [_scope]);
      final auth = await a.authorizationClient.authorizeScopes(const [_scope]);
      _account = a;
      _token = auth.accessToken;
      return a.email;
    } on GoogleSignInException catch (e) {
      throw MailException(_why(e));
    }
  }

  Future<void> signOut() async {
    final t = _token;
    _account = null;
    _token = null;
    _next = null;
    try {
      await _ready();
      if (t != null) await GoogleSignIn.instance.authorizationClient.clearAuthorizationToken(accessToken: t);
      await GoogleSignIn.instance.disconnect();
    } catch (_) {}
    (await SharedPreferences.getInstance()).remove('mailCache');
  }

  static String _why(GoogleSignInException e) => switch (e.code) {
    GoogleSignInExceptionCode.canceled => 'Anmeldung abgebrochen.',
    GoogleSignInExceptionCode.interrupted => 'Anmeldung unterbrochen. Bitte nochmal versuchen.',
    GoogleSignInExceptionCode.uiUnavailable => 'Anmeldung gerade nicht möglich. Bitte nochmal versuchen.',
    GoogleSignInExceptionCode.clientConfigurationError || GoogleSignInExceptionCode.providerConfigurationError =>
      'Google-Anmeldung ist falsch eingerichtet (Client-ID/SHA-1 in der Google Cloud prüfen).',
    _
        when RegExp(
          'admin|policy|blocked|access_denied|org_internal',
          caseSensitive: false,
        ).hasMatch('${e.description}') =>
      'Deine Schule hat LIndy für Schulkonten noch nicht freigegeben (Google-Admin → App-Zugriff).',
    _ => 'Anmeldung fehlgeschlagen${e.description == null ? '' : ': ${e.description}'}',
  };

  /// Gueltiges Zugriffs-Token ohne Dialog (null = neu anmelden noetig).
  Future<String?> _getToken({bool fresh = false}) async {
    if (!fresh && _token != null) return _token;
    await _ready();
    final old = _token;
    if (fresh && old != null) {
      try {
        await GoogleSignIn.instance.authorizationClient.clearAuthorizationToken(accessToken: old);
      } catch (_) {}
    }
    final client = _account?.authorizationClient ?? GoogleSignIn.instance.authorizationClient;
    final auth = await client.authorizationForScopes(const [_scope]);
    return _token = auth?.accessToken;
  }

  Future<Map<String, dynamic>> _get(String path) async {
    var t = await _getToken();
    for (var attempt = 0; attempt < 2; attempt++) {
      if (t == null) throw const MailException('Bitte melde dich neu mit Google an.', relogin: true);
      final http.Response r;
      try {
        r = await http
            .get(Uri.parse('$_api/$path'), headers: {'Authorization': 'Bearer $t'})
            .timeout(const Duration(seconds: 20));
      } on TimeoutException {
        throw const MailException('Gmail antwortet nicht. Bitte später nochmal.');
      } catch (_) {
        throw const MailException('Keine Internetverbindung.');
      }
      if (r.statusCode == 401 && attempt == 0) {
        t = await _getToken(fresh: true); // Token abgelaufen: einmal still erneuern
        continue;
      }
      if (r.statusCode == 403) {
        throw const MailException('Kein Zugriff auf Gmail. Evtl. blockiert die Schule Apps von Drittanbietern.');
      }
      if (r.statusCode >= 300) throw MailException('Gmail-Fehler (${r.statusCode}).');
      return jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
    }
    throw const MailException('Bitte melde dich neu mit Google an.', relogin: true);
  }

  /// Zuletzt geladener Posteingang (sofort sichtbar, auch offline).
  Future<List<MailSummary>> cached() async {
    final raw = (await SharedPreferences.getInstance()).getString('mailCache');
    if (raw == null) return [];
    try {
      return [for (final j in jsonDecode(raw) as List) MailSummary.fromJson(j as Map<String, dynamic>)];
    } catch (_) {
      return [];
    }
  }

  /// Posteingang laden. [more] haengt die naechste Seite an (Liste dann nur die neuen Mails).
  Future<List<MailSummary>> inbox({bool more = false, int max = 30}) async {
    if (more && _next == null) return [];
    final page = more ? '&pageToken=${Uri.encodeQueryComponent(_next!)}' : '';
    final list = await _get('messages?labelIds=INBOX&maxResults=$max$page');
    _next = list['nextPageToken'] as String?;
    final ids = [for (final m in (list['messages'] as List? ?? const [])) (m as Map)['id'] as String];
    final out = <MailSummary>[];
    // in Zehnergruppen parallel (schont das Gmail-Kontingent)
    for (var i = 0; i < ids.length; i += 10) {
      final part = await Future.wait(
        ids
            .skip(i)
            .take(10)
            .map((id) => _get('messages/$id?format=metadata&metadataHeaders=From&metadataHeaders=Subject')),
      );
      out.addAll(part.map(_summary));
    }
    if (!more) {
      (await SharedPreferences.getInstance()).setString('mailCache', jsonEncode([for (final m in out) m.toJson()]));
    }
    return out;
  }

  /// Ganze Mail holen (Text, Empfaenger, Anhaenge).
  Future<MailMessage> message(String id) async {
    final j = await _get('messages/$id?format=full');
    final payload = (j['payload'] as Map?)?.cast<String, dynamic>() ?? {};
    String? plain, html;
    final atts = <(String, int)>[];
    void walk(Map<String, dynamic> p) {
      final mime = (p['mimeType'] as String? ?? '').toLowerCase();
      final body = (p['body'] as Map?)?.cast<String, dynamic>() ?? {};
      final name = p['filename'] as String? ?? '';
      if (name.isNotEmpty) {
        atts.add((name, body['size'] as int? ?? 0));
      } else if (body['data'] is String) {
        final cs = RegExp(r'charset="?([^";\s]+)', caseSensitive: false).firstMatch(_header(p, 'Content-Type'))?[1];
        if (mime == 'text/plain') plain ??= _decode(body['data'] as String, cs);
        if (mime == 'text/html') html ??= _decode(body['data'] as String, cs);
      }
      for (final c in (p['parts'] as List? ?? const [])) {
        walk((c as Map).cast<String, dynamic>());
      }
    }

    walk(payload);
    final text = html != null ? htmlToText(html!) : _linkify(plain ?? (j['snippet'] as String? ?? ''));
    return MailMessage(head: _summary(j), to: _header(payload, 'To'), text: text.trim(), attachments: atts);
  }

  /// Anhaenge-Ablage: alle Anhaenge der letzten Mails (ohne eingebettete Bilder aus Signaturen).
  Future<List<MailAttachment>> attachments({int max = 50}) async {
    final q = Uri.encodeQueryComponent('has:attachment');
    final list = await _get('messages?q=$q&maxResults=$max');
    final ids = [for (final m in (list['messages'] as List? ?? const [])) (m as Map)['id'] as String];
    const part = 'filename,mimeType,headers,body(size,attachmentId)';
    final fields = Uri.encodeQueryComponent(
      'id,threadId,snippet,labelIds,internalDate,payload($part,parts($part,parts($part,parts($part))))',
    );
    final out = <MailAttachment>[];
    for (var i = 0; i < ids.length; i += 10) {
      final msgs = await Future.wait(ids.skip(i).take(10).map((id) => _get('messages/$id?format=full&fields=$fields')));
      for (final j in msgs) {
        final head = _summary(j);
        void walk(Map<String, dynamic> p) {
          final name = p['filename'] as String? ?? '';
          final body = (p['body'] as Map?)?.cast<String, dynamic>() ?? {};
          final att = body['attachmentId'] as String?;
          final disp = _header(p, 'Content-Disposition').toLowerCase();
          final mime = (p['mimeType'] as String? ?? '').toLowerCase();
          // eingebettete Bilder (Logos in Signaturen) gehoeren nicht in die Ablage
          final inline = disp.startsWith('inline') && mime.startsWith('image/');
          if (name.isNotEmpty && att != null && !inline) {
            out.add(
              MailAttachment(
                messageId: head.id,
                attachmentId: att,
                name: name,
                mime: mime,
                from: head.fromName,
                subject: head.subject,
                size: body['size'] as int? ?? 0,
                date: head.date,
              ),
            );
          }
          for (final c in (p['parts'] as List? ?? const [])) {
            walk((c as Map).cast<String, dynamic>());
          }
        }

        walk((j['payload'] as Map?)?.cast<String, dynamic>() ?? {});
      }
    }
    (await SharedPreferences.getInstance()).setString('mailAtt', jsonEncode([for (final a in out) a.toJson()]));
    return out;
  }

  /// Zuletzt geladene Anhaenge-Liste (sofort sichtbar).
  Future<List<MailAttachment>> cachedAttachments() async {
    final raw = (await SharedPreferences.getInstance()).getString('mailAtt');
    if (raw == null) return [];
    try {
      return [for (final j in jsonDecode(raw) as List) MailAttachment.fromJson(j as Map<String, dynamic>)];
    } catch (_) {
      return [];
    }
  }

  /// Anhang laden (einmal, danach aus dem Cache) und den Dateipfad liefern.
  Future<String> download(MailAttachment a) async {
    final dir = await getTemporaryDirectory();
    final safe = a.name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    final f = File('${dir.path}/anhaenge/${a.messageId}_$safe');
    if (await f.exists() && await f.length() > 0) return f.path;
    final j = await _get('messages/${a.messageId}/attachments/${Uri.encodeComponent(a.attachmentId)}');
    final data = base64Url.decode(base64Url.normalize(j['data'] as String? ?? ''));
    await f.parent.create(recursive: true);
    await f.writeAsBytes(data, flush: true);
    return f.path;
  }

  static String _header(Map<String, dynamic> p, String name) {
    for (final h in (p['headers'] as List? ?? const [])) {
      final m = h as Map;
      if ((m['name'] as String).toLowerCase() == name.toLowerCase()) return m['value'] as String? ?? '';
    }
    return '';
  }

  static MailSummary _summary(Map<String, dynamic> j) {
    final p = (j['payload'] as Map?)?.cast<String, dynamic>() ?? {};
    final from = _header(p, 'From');
    final m = RegExp(r'^\s*"?([^"<]*?)"?\s*<([^>]+)>').firstMatch(from);
    final mail = (m?[2] ?? from).trim();
    final name = (m?[1] ?? '').trim();
    return MailSummary(
      id: j['id'] as String,
      threadId: j['threadId'] as String? ?? '',
      fromName: name.isEmpty ? mail.split('@').first : name,
      fromMail: mail,
      subject: _header(p, 'Subject').trim(),
      snippet: _entities(j['snippet'] as String? ?? ''),
      date: DateTime.fromMillisecondsSinceEpoch(int.tryParse('${j['internalDate']}') ?? 0),
      unread: (j['labelIds'] as List? ?? const []).contains('UNREAD'),
    );
  }

  static String _decode(String data, String? charset) {
    final bytes = base64Url.decode(base64Url.normalize(data));
    final cs = (charset ?? 'utf-8').toLowerCase();
    if (cs.contains('8859') || cs.contains('1252') || cs.contains('latin')) return latin1.decode(bytes);
    return utf8.decode(bytes, allowMalformed: true);
  }
}

String _entities(String s) => s.replaceAllMapped(RegExp(r'&(#x?[0-9a-fA-F]+|[a-zA-Z]+);'), (m) {
  final e = m[1]!;
  if (e.startsWith('#x') || e.startsWith('#X')) {
    return String.fromCharCode(int.tryParse(e.substring(2), radix: 16) ?? 32);
  }
  if (e.startsWith('#')) return String.fromCharCode(int.tryParse(e.substring(1)) ?? 32);
  return const {
        'amp': '&',
        'lt': '<',
        'gt': '>',
        'quot': '"',
        'apos': "'",
        'nbsp': ' ',
        'auml': 'ä',
        'ouml': 'ö',
        'uuml': 'ü',
        'Auml': 'Ä',
        'Ouml': 'Ö',
        'Uuml': 'Ü',
        'szlig': 'ß',
        'euro': '€',
        'ndash': '–',
        'mdash': '—',
        'hellip': '…',
        'bdquo': '„',
        'ldquo': '“',
        'rdquo': '”',
        'rsquo': '’',
        'lsquo': '‘',
        'copy': '©',
        'shy': '',
        'zwnj': '',
      }[e] ??
      m[0]!;
});

final _urlRe = RegExp(r'https?://[^\s<>"\u0001\u0002\u0003]+[^\s<>"\u0001\u0002\u0003.,;:!?)\]]');

/// Nackte Adressen im Text als Links markieren.
String _linkify(String s) => s.replaceAllMapped(_urlRe, (m) => '\u0001${m[0]}\u0002${m[0]}\u0003');

/// HTML-Mail grob in lesbaren Text umwandeln (Absaetze, Listen, Links bleiben erhalten).
String htmlToText(String html) {
  var s = html
      .replaceAll(RegExp(r'<(head|style|script|title)[^>]*>[\s\S]*?</\1\s*>', caseSensitive: false), '')
      .replaceAll(RegExp(r'<!--[\s\S]*?-->'), '')
      .replaceAll(RegExp(r'\s+'), ' ');
  s = s.replaceAllMapped(
    RegExp(r'''<a\b[^>]*?href\s*=\s*["']([^"']+)["'][^>]*>([\s\S]*?)</a\s*>''', caseSensitive: false),
    (m) {
      final url = _entities(m[1]!.trim());
      final label = _entities(m[2]!.replaceAll(RegExp(r'<[^>]+>'), '')).trim();
      if (!url.startsWith('http') || label.isEmpty) return label;
      return '\u0001$label\u0002$url\u0003';
    },
  );
  s = s
      .replaceAll(RegExp(r'<br\s*/?>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'<li\b[^>]*>', caseSensitive: false), '\n• ')
      .replaceAll(RegExp(r'</(p|div|tr|h[1-6]|ul|ol|table|blockquote)\s*>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'<(p|h[1-6]|tr)\b[^>]*>', caseSensitive: false), '\n')
      .replaceAll(RegExp(r'</t[dh]\s*>', caseSensitive: false), '  ')
      .replaceAll(RegExp(r'<[^>\u0001\u0002\u0003]+>'), '');
  s = _entities(s);
  // Bild-Platzhalter wie [image: Logo] und Leerzeilen-Berge entfernen
  final lines = s.split('\n').map((l) => l.trim()).toList();
  s = lines.join('\n').replaceAll(RegExp(r'\n{3,}'), '\n\n');
  // Nackte Adressen ausserhalb von Links ebenfalls markieren
  final parts = s.split(RegExp('(?=\u0001)|(?<=\u0003)'));
  return parts.map((p) => p.startsWith('\u0001') ? p : _linkify(p)).join();
}
