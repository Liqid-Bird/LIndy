import 'dart:async' show TimeoutException;
import 'dart:io';
import 'dart:math' as math;
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path_provider/path_provider.dart';

String ymd(DateTime d) => '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

String dmy(String s) {
  final p = s.split('-');
  return p.length == 3 ? '${p[2]}.${p[1]}.${p[0]}' : s;
}

const weekdayNames = ['Montag', 'Dienstag', 'Mittwoch', 'Donnerstag', 'Freitag', 'Samstag', 'Sonntag'];
const monthNames = [
  'Januar',
  'Februar',
  'März',
  'April',
  'Mai',
  'Juni',
  'Juli',
  'August',
  'September',
  'Oktober',
  'November',
  'Dezember',
];

/// Buchbar: ab morgen bis heute + 7 Tage (Kalendertage, egal ob IndY-Tag).
bool inBookingWindow(DateTime d) {
  final n = DateTime.now();
  final today = DateTime(n.year, n.month, n.day);
  final day = DateTime(d.year, d.month, d.day);
  return day.isAfter(today) && !day.isAfter(DateTime(n.year, n.month, n.day + 7));
}

DateTime bookableFrom(DateTime d) => DateTime(d.year, d.month, d.day - 7);

const _dayKeys = ['mo', 'di', 'mi', 'do', 'fr', 'sa', 'so'];

class IndyApiException implements Exception {
  final String message;
  final int? status;
  IndyApiException(this.message, [this.status]);
  @override
  String toString() => message;
}

/// Lesbarer Fehlertext fuer jede Art von Fehler (auch unerwartete).
String errorText(Object e) => e is IndyApiException ? e.message : 'Unerwarteter Fehler: $e';

enum DayStatus { openEditable, editable, unsigned, signed, excused, kvSigned, missing, unexcused, unknown }

/// Status-Codes von /validdays/status/. 4 = fehlend, 5 = vom KV entschuldigt,
/// 6 = vom KV abgezeichnet (KV hat die fehlende Unterschrift erledigt).
/// Vorher war 4 = entschuldigt und 5 = fehlend (entschuldigte Tage wirkten "fehlend"),
/// danach 6 = "nicht entschuldigt" (vom KV abgezeichnete Tage wirkten "nicht entschuldigt").
/// Unbekannte Codes zeigt das Tages-Fenster mit Nummer an.
DayStatus dayStatusFromInt(int v) => switch (v) {
  0 => DayStatus.openEditable,
  1 => DayStatus.editable,
  2 => DayStatus.unsigned,
  3 => DayStatus.signed,
  4 => DayStatus.missing,
  5 => DayStatus.excused,
  6 => DayStatus.kvSigned,
  _ => DayStatus.unknown,
};

/// Ein IndY-Angebot (regulaer aus /hour/, special aus /specialindy/).
class Offer {
  final String day, teacher, fullname, room, area;
  final int hour, slimit;
  final bool special, consult; // consult = Sprechstunde
  final String? start, end;
  Offer.fromJson(Map<String, dynamic> j, {required this.special})
    : day = '${j['day'] ?? ''}',
      teacher = '${j['teacher'] ?? ''}',
      fullname = '${j['fullname'] ?? ''}',
      room = '${j['room'] ?? ''}',
      area = '${j['area_of_expertise'] ?? ''}',
      hour = (j['hour'] as num?)?.toInt() ?? 0,
      slimit = (j['slimit'] as num?)?.toInt() ?? 0,
      consult = ((j['consultation'] as num?)?.toInt() ?? 0) == 1,
      start = j['start_date'] as String?,
      end = j['end_date'] as String?;

  /// Wochentag 0 = Montag ... 6 = Sonntag (99 = unbekannt).
  int get dayIndex {
    if (day.length < 2) return 99;
    final i = _dayKeys.indexOf(day.substring(0, 2).toLowerCase());
    return i < 0 ? 99 : i;
  }

  /// Schluessel fuer die Belegungs-Tabelle von [IndyApi.occupancy].
  String get occKey => '$teacher|$hour';

  /// Naechster buchbarer Termin (ab morgen bis heute + 7), null wenn keiner.
  DateTime? get nextDate {
    final n = DateTime.now();
    for (var i = 1; i <= 7; i++) {
      final d = DateTime(n.year, n.month, n.day + i);
      if (matches(d)) return d;
    }
    return null;
  }

  /// Voller Wochentagsname (oder der Rohtext, falls unbekannt).
  String get dayLong => dayIndex < 7 ? weekdayNames[dayIndex] : day;

  /// Passt das Angebot auf diesen Kalendertag?
  bool matches(DateTime d) {
    if (dayIndex != d.weekday - 1) return false;
    if (!special) return true;
    final s = ymd(d);
    return (start == null || s.compareTo(start!) >= 0) && (end == null || s.compareTo(end!) <= 0);
  }
}

class IndyApi {
  static const base = _base;
  static const _base = 'https://indy.sz-ybbs.ac.at:8443';

  /// Offline-Modus: null = online, sonst der Stand der angezeigten Daten.
  static final offline = ValueNotifier<DateTime?>(null);

  /// Warum offline (kurz, fuer den Hinweis oben), null = unbekannt/Netz.
  static final offlineWhy = ValueNotifier<String?>(null);

  /// Fehler beim Verbinden in eine klare Meldung uebersetzen. Wichtig: Ein abgelaufenes oder
  /// ungueltiges Zertifikat des Schul-Servers ist kein Netzproblem und kein Fehler von LIndy.
  static (String, String?) _netError(Object e) {
    final t = '$e';
    if (e is HandshakeException ||
        e is TlsException ||
        t.contains('CERTIFICATE_VERIFY_FAILED') ||
        t.contains('HandshakeException')) {
      final expired = t.contains('expired');
      return (
        expired
            ? 'Das Sicherheitszertifikat des IndY-Servers ist abgelaufen. Das muss die Schule erneuern – '
                  'an LIndy oder deinem Internet liegt es nicht. Danach geht alles wieder von selbst.'
            : 'Der IndY-Server hat kein gültiges Sicherheitszertifikat. Das muss die Schule beheben – '
                  'an LIndy oder deinem Internet liegt es nicht.',
        expired ? 'Zertifikat der Schule abgelaufen' : 'Zertifikat der Schule ungültig',
      );
    }
    if (e is TimeoutException) return ('Der IndY-Server antwortet gerade nicht.', 'Server antwortet nicht');
    return ('Keine Verbindung zum Server.', null);
  }

  /// Wird aufgerufen, wenn sich die Tokens aendern (fuer den Hintergrund-Dienst).
  static void Function(String? access, String? refresh)? onTokens;

  /// Tokens uebernehmen, die der Hintergrund-Dienst inzwischen erneuert hat.
  Future<void> adoptTokens(String access, String? refresh) async {
    _access = access;
    if (refresh != null && refresh.isNotEmpty) _refresh = refresh;
    await _storage.write(key: 'access', value: _access);
    if (_refresh != null) await _storage.write(key: 'refresh', value: _refresh);
  }

  String? get accessToken => _access;
  String? get refreshToken => _refresh;
  static const _timeout = Duration(seconds: 15);
  final _storage = const FlutterSecureStorage();

  /// Ein gemeinsamer Client: Verbindungen bleiben offen (kein neuer TLS-Aufbau pro Anfrage).
  final _client = http.Client();
  String? _access, _refresh;
  List<Offer>? _offers;
  List<Map<String, dynamic>>? _subjects;

  // ---------- Sitzung ----------
  Future<bool> restoreSession() async {
    _access = await _storage.read(key: 'access');
    _refresh = await _storage.read(key: 'refresh');
    final e = int.tryParse(await _storage.read(key: 'enc') ?? '');
    if (e != null && e >= 0 && e < 4) {
      _enc = e;
      _encOk = true;
    }
    final u = await _storage.read(key: 'cred_u');
    return _access != null || _refresh != null || u != null;
  }

  Future<(String, String)?> savedCredentials() async {
    final u = await _storage.read(key: 'cred_u');
    final p = await _storage.read(key: 'cred_p');
    return (u != null && p != null) ? (u, p) : null;
  }

  /// Abmelden. Das gelernte Eintragsformat ('enc') bleibt bewusst erhalten.
  Future<void> logout() async {
    _access = _refresh = null;
    _offers = null;
    _subjects = null;
    _occCache.clear();
    _reauthRun = null;
    for (final k in const ['access', 'refresh', 'cred_u', 'cred_p']) {
      await _storage.delete(key: k);
    }
    onTokens?.call(null, null);
    await clearOffline();
  }

  Future<void> login(String username, String password, {bool remember = false}) async {
    final http.Response r;
    try {
      r = await _client
          .post(
            Uri.parse('$_base/token'),
            headers: {'Content-Type': 'application/x-www-form-urlencoded'},
            body: {'username': username, 'password': password},
          )
          .timeout(_timeout);
    } catch (e) {
      final (msg, why) = _netError(e);
      offlineWhy.value = why;
      throw IndyApiException(msg);
    }
    if (r.statusCode == 200) {
      await _saveTokens(_decodeMap(r));
      if (remember) {
        await _storage.write(key: 'cred_u', value: username);
        await _storage.write(key: 'cred_p', value: password);
      } else {
        await _storage.delete(key: 'cred_u');
        await _storage.delete(key: 'cred_p');
      }
    } else if ([400, 401, 422].contains(r.statusCode)) {
      throw IndyApiException('Benutzername oder Passwort stimmt nicht.', r.statusCode);
    } else {
      throw IndyApiException('Server-Fehler (${r.statusCode}).', r.statusCode);
    }
  }

  Map<String, dynamic> _decodeMap(http.Response r) {
    try {
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is Map) return j.cast<String, dynamic>();
    } catch (_) {}
    throw IndyApiException('Unerwartete Antwort vom Server.', r.statusCode);
  }

  Future<void> _refreshTokens() async {
    if (_refresh == null) throw IndyApiException('Kein Refresh-Token', 401);
    final r = await _client
        .post(
          Uri.parse('$_base/refresh'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'refresh_token': _refresh}),
        )
        .timeout(_timeout);
    if (r.statusCode != 200) throw IndyApiException('Refresh fehlgeschlagen', 401);
    await _saveTokens(_decodeMap(r));
  }

  /// Token erneuern, sonst mit gespeicherten Zugangsdaten neu anmelden.
  /// Gleichzeitige Aufrufe teilen sich denselben Vorgang (Single-Flight).
  Future<bool>? _reauthRun;
  Future<bool> _reauth() => _reauthRun ??= _doReauth().whenComplete(() => _reauthRun = null);

  Future<bool> _doReauth() async {
    if (_refresh != null) {
      try {
        await _refreshTokens();
        return true;
      } catch (_) {}
    }
    final c = await savedCredentials();
    if (c != null) {
      try {
        await login(c.$1, c.$2, remember: true);
        return true;
      } catch (_) {}
    }
    return false;
  }

  Future<void> _saveTokens(Map<String, dynamic> j) async {
    final a = j['access_token'];
    if (a is! String || a.isEmpty) {
      throw IndyApiException('Unerwartete Antwort vom Server (kein Token).');
    }
    _access = a;
    final rt = j['refresh_token'];
    if (rt is String && rt.isNotEmpty) _refresh = rt;
    await _storage.write(key: 'access', value: _access);
    if (_refresh != null) await _storage.write(key: 'refresh', value: _refresh);
    onTokens?.call(_access, _refresh);
  }

  // ---------- Offline-Zwischenspeicher ----------
  // Jede erfolgreiche Leseanfrage landet als Datei im App-Ordner. Ohne Netz
  // werden die letzten Daten angezeigt (mit Hinweis "Offline").
  static Directory? _ocDir;

  static Future<Directory> _offlineDir() async {
    final d = _ocDir;
    if (d != null) return d;
    final dir = Directory('${(await getApplicationSupportDirectory()).path}/offline');
    if (!await dir.exists()) await dir.create(recursive: true);
    return _ocDir = dir;
  }

  static String _ocName(String path) => base64Url.encode(utf8.encode(path)).replaceAll('=', '');

  Future<void> _offlineWrite(String path, List<int> bytes) async {
    try {
      await File('${(await _offlineDir()).path}/${_ocName(path)}').writeAsBytes(bytes, flush: false);
    } catch (_) {}
  }

  Future<(dynamic, DateTime)?> _offlineRead(String path) async {
    try {
      final f = File('${(await _offlineDir()).path}/${_ocName(path)}');
      if (!await f.exists()) return null;
      return (jsonDecode(utf8.decode(await f.readAsBytes())), await f.lastModified());
    } catch (_) {
      return null;
    }
  }

  static void _markOnline() {
    if (offline.value != null) offline.value = null;
    if (offlineWhy.value != null) offlineWhy.value = null;
  }

  static void _markOffline(DateTime stand) {
    final cur = offline.value;
    if (cur == null || stand.isBefore(cur)) offline.value = stand;
  }

  /// Offline-Speicher loeschen (beim Abmelden).
  static Future<void> clearOffline() async {
    try {
      final d = await _offlineDir();
      if (await d.exists()) await d.delete(recursive: true);
      _ocDir = null;
    } catch (_) {}
    offline.value = null;
  }

  // ---------- Anfragen ----------
  String _detail(http.Response r) {
    try {
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is Map) {
        final d = j['detail'] ?? j['error'] ?? j['message'];
        if (d is String) return d;
        if (d is List) {
          return d.map((e) => e is Map ? '${(e['loc'] as List?)?.last}: ${e['msg']}' : '$e').join('; ');
        }
        if (d != null) return d.toString();
      }
    } catch (_) {}
    return 'Fehler ${r.statusCode}';
  }

  bool _authFail(http.Response r) {
    if (r.statusCode == 401 || r.statusCode == 403) return true;
    return r.statusCode >= 400 && utf8.decode(r.bodyBytes, allowMalformed: true).toLowerCase().contains('token');
  }

  Future<dynamic> _request(String method, String path, {Map<String, dynamic>? body, int encoding = 0}) async {
    Future<http.Response> call() {
      final uri = Uri.parse('$_base$path');
      final h = {'Authorization': 'Bearer $_access', 'Accept': 'application/json'};
      if (method != 'POST') return _client.get(uri, headers: h).timeout(_timeout);
      final strs = {
        for (final e in (body ?? {}).entries)
          if (e.value != null) e.key: '${e.value}',
      };
      switch (encoding) {
        case 1: // Formular-Daten
          h['Content-Type'] = 'application/x-www-form-urlencoded';
          return _client.post(uri, headers: h, body: strs).timeout(_timeout);
        case 2: // nur URL-Parameter
          return _client.post(uri.replace(queryParameters: strs), headers: h).timeout(_timeout);
        case 3: // URL-Parameter + JSON
          h['Content-Type'] = 'application/json';
          return _client
              .post(
                uri.replace(queryParameters: strs),
                headers: h,
                body: jsonEncode(body ?? {}),
              )
              .timeout(_timeout);
        default: // JSON
          h['Content-Type'] = 'application/json';
          return _client.post(uri, headers: h, body: jsonEncode(body ?? {})).timeout(_timeout);
      }
    }

    http.Response r;
    try {
      final used = _access;
      r = await call();
      if (_authFail(r)) {
        if (_access != used) {
          r = await call(); // jemand anderes hat das Token schon erneuert
        } else if (await _reauth()) {
          r = await call();
        }
      }
    } on IndyApiException {
      rethrow;
    } catch (e) {
      final (msg, why) = _netError(e);
      offlineWhy.value = why;
      if (method == 'GET') {
        final c = await _offlineRead(path);
        if (c != null) {
          _markOffline(c.$2);
          return c.$1;
        }
      }
      throw IndyApiException(msg);
    }
    if (_authFail(r)) {
      throw IndyApiException('Sitzung abgelaufen (${_detail(r)}, HTTP ${r.statusCode}). Bitte neu anmelden.', 401);
    }
    if (r.statusCode >= 300) {
      throw IndyApiException('${_detail(r)} (HTTP ${r.statusCode})', r.statusCode);
    }
    _markOnline();
    if (r.bodyBytes.isEmpty) return null;
    final dynamic out;
    try {
      out = jsonDecode(utf8.decode(r.bodyBytes));
    } catch (_) {
      throw IndyApiException('Unerwartete Antwort vom Server.', r.statusCode);
    }
    if (method == 'GET') _offlineWrite(path, r.bodyBytes);
    return out;
  }

  Future<List<dynamic>> _getList(String path) async {
    final r = await _request('GET', path);
    if (r is List) return r;
    throw IndyApiException('Unerwartete Antwort vom Server ($path).');
  }

  Future<Map<String, dynamic>> _getMap(String path) async {
    final r = await _request('GET', path);
    if (r is Map) return r.cast<String, dynamic>();
    throw IndyApiException('Unerwartete Antwort vom Server ($path).');
  }

  // ---------- Lesen ----------
  Future<Map<String, dynamic>> student() async {
    final l = await _getList('/student/');
    if (l.isEmpty || l.first is! Map) throw IndyApiException('Kein Schülerkonto gefunden.');
    return (l.first as Map).cast<String, dynamic>();
  }

  /// Roh-Codes der zuletzt geladenen Tage (zur Kontrolle im Tages-Fenster).
  final rawStatus = <String, int>{};

  Future<Map<String, DayStatus>> dayStatus(String start, String end) async {
    final l = await _getList('/validdays/status/?start_date=$start&end_date=$end');
    final out = <String, DayStatus>{};
    for (final e in l) {
      if (e is! Map) continue;
      final d = e['date'];
      final s = e['status'];
      final code = s is num ? s.toInt() : int.tryParse('$s');
      if (d is String && code != null) {
        out[d] = dayStatusFromInt(code);
        rawStatus[d] = code;
      }
    }
    return out;
  }

  Future<List<Map<String, dynamic>>> validDays(String start, String end) async =>
      (await _getList('/validdays/?start_date=$start&end_date=$end'))
          .whereType<Map>()
          .map((e) => e.cast<String, dynamic>())
          .toList();

  Future<Map<int, List<Map<String, dynamic>>>> entriesForDate(String date) async {
    final m = await _getMap('/entry/date/?indy_date=$date');
    final out = <int, List<Map<String, dynamic>>>{};
    m.forEach((k, v) {
      final h = int.tryParse(k);
      if (h != null && v is List) {
        out[h] = v.whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();
      }
    });
    return out;
  }

  Future<List<Offer>> offers({bool force = false}) async {
    final cached = _offers;
    if (!force && cached != null) return cached;
    final now = DateTime.now();
    // Beide Listen gleichzeitig holen
    final res = await Future.wait([
      _getList('/hour/'),
      _getList('/specialindy/?start_date=${ymd(now)}&end_date=${ymd(now.add(const Duration(days: 365)))}'),
    ]);
    final normal = res[0], special = res[1];
    final all = [
      ...special.whereType<Map>().map((e) => Offer.fromJson(e.cast<String, dynamic>(), special: true)),
      ...normal.whereType<Map>().map((e) => Offer.fromJson(e.cast<String, dynamic>(), special: false)),
    ];
    return _offers = all;
  }

  Future<List<Map<String, dynamic>>> subjects() async =>
      _subjects ??= (await _getList('/subject/active')).whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();

  Future<List<Map<String, dynamic>>> teacherAbsences() async =>
      (await _getList('/teacher/absences/')).whereType<Map>().map((e) => e.cast<String, dynamic>()).toList();

  Future<List<Map<String, dynamic>>> studentCount(String date) async =>
      (await _getList('/studentcount/?indy_date=$date'))
          .whereType<Map>()
          .map((e) => e.cast<String, dynamic>())
          .toList();

  final _occCache = <String, (DateTime, Map<String, int>)>{};

  /// Belegung eines Tages: `Lehrer|Stunde` -> Anzahl bereits eingebuchter Schueler.
  /// Kurz zwischengespeichert; [force] holt immer neu.
  Future<Map<String, int>> occupancy(String date, {bool force = false}) async {
    final c = _occCache[date];
    if (!force && c != null && DateTime.now().difference(c.$1) < const Duration(seconds: 45)) {
      return c.$2;
    }
    final out = <String, int>{};
    for (final r in await studentCount(date)) {
      final h = (r['hour'] as num?)?.toInt() ?? int.tryParse('${r['hour']}');
      if (h == null) continue;
      final n = (r['student_count'] as num?)?.toInt() ?? 0;
      final k = '${r['teacher_id']}|$h';
      out[k] = (out[k] ?? 0) + n;
    }
    _occCache[date] = (DateTime.now(), out);
    return out;
  }

  Future<List<dynamic>> missing() => _getList('/missing/');

  // ---------- Schreiben (echte Eintraege!) ----------
  int _enc = 0; // merkt sich das Format, das der Server akzeptiert
  bool _encOk = false;
  static const _encNames = ['JSON', 'Formular', 'URL-Parameter', 'URL + JSON'];

  /// Zuletzt vom Server akzeptiertes Eintragsformat (null = noch keins gesendet).
  String? get entryFormat => _encOk ? _encNames[_enc] : null;

  /// kind: normal | special | schoolevent | absence. Probiert bei "Field required"
  /// nacheinander JSON, Formular, URL-Parameter, URL+JSON.
  Future<dynamic> postEntry(String kind, Map<String, dynamic> body) async {
    IndyApiException? last;
    for (var i = 0; i < 4; i++) {
      final enc = (_enc + i) % 4;
      try {
        final r = await _request('POST', '/entry/$kind/', body: body, encoding: enc);
        _occCache.clear(); // Belegung hat sich geaendert
        _enc = enc;
        if (!_encOk) {
          _encOk = true;
          await _storage.write(key: 'enc', value: '$enc');
        }
        return r;
      } on IndyApiException catch (e) {
        last = e;
        if (e.status != 422 || !e.message.contains('Field required')) rethrow;
      }
    }
    throw IndyApiException('${last!.message} [JSON, Formular und URL-Parameter probiert]', 422);
  }

  static bool _yes(Object? v) => v == true || v == 1 || v == '1' || v == 'true';

  /// Eintraege eines Tages, bei Fehler ein zweiter Versuch; null wenn beides scheitert.
  Future<Map<int, List<Map<String, dynamic>>>?> _entriesSafe(String date) async {
    for (var i = 0; i < 2; i++) {
      try {
        return await entriesForDate(date);
      } catch (_) {}
    }
    return null;
  }

  /// Statistik fuer das Profil (Schuljahr bis heute). Viele Abfragen: nur selten aufrufen.
  ///
  /// - hours:   eingetragene IndY-Stunden (eine Stunde zaehlt einmal, ohne Abwesenheiten)
  /// - signed:  davon abgezeichnet
  /// - due:     Stunden, die abgezeichnet sein sollten (ohne heute und ohne
  ///            nicht abgezeichnete Stunden, in denen der Lehrer abwesend war)
  /// - pending: heutige, noch nicht abgezeichnete Stunden
  /// - tabsent: nicht abgezeichnet, weil der Lehrer abwesend war
  /// - kvDone:  nicht abgezeichnet, aber der Tag ist vom KV entschuldigt/abgezeichnet (zaehlt nicht als offen)
  /// - failed:  Tage, die nicht geladen werden konnten (dann ist alles unvollstaendig)
  Future<Map<String, dynamic>> computeStats() async {
    final now = DateTime.now();
    final today = ymd(now);
    final y = now.month >= 9 ? now.year : now.year - 1;
    final days = (await validDays(
      '$y-09-01',
      today,
    )).map((e) => '${e['date']}').where((d) => d.isNotEmpty && d != 'null').toSet().toList()..sort();
    // Tage, die der KV entschuldigt oder abgezeichnet hat (Code 5/6): dort fehlt keine Unterschrift mehr
    var kvDays = <String>{};
    try {
      final ds = await dayStatus('$y-09-01', today);
      kvDays = {
        for (final e in ds.entries)
          if (e.value == DayStatus.excused || e.value == DayStatus.kvSigned) e.key,
      };
    } catch (_) {}
    var hours = 0, signed = 0, due = 0, pending = 0, tabsent = 0, failed = 0, kvDone = 0;
    var week = 0, month = 0, specials = 0, events = 0, absences = 0, activeDays = 0;
    var run = 0, longest = 0;
    final teachers = <String, int>{};
    final subjects = <String, int>{};
    final byMonth = <String, int>{};
    final weekday = List<int>.filled(7, 0);
    // Kompaktes Protokoll aller gezaehlten Stunden (fuer Wrapped, Challenges, Export, Prognose)
    final log = <Map<String, dynamic>>[];
    final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
    final monthKey = today.substring(0, 7);
    for (var i = 0; i < days.length; i += 6) {
      final chunk = days.skip(i).take(6).toList();
      final results = await Future.wait(chunk.map(_entriesSafe));
      for (var j = 0; j < chunk.length; j++) {
        final m = results[j];
        if (m == null) {
          failed++;
          continue;
        }
        final isToday = chunk[j] == today;
        final date = DateTime.tryParse(chunk[j]);
        var dayHours = 0;
        for (final hk in m.entries) {
          final list = hk.value;
          if (list.any((e) => '${e['type']}' == 'entryabsence')) absences++;
          final real = list.where((e) => '${e['type']}' != 'entryabsence').toList();
          if (real.isEmpty) continue;
          hours++;
          dayHours++;
          if (date != null) {
            if (!date.isBefore(monday)) week++;
            if (chunk[j].startsWith(monthKey)) month++;
            final mk = chunk[j].substring(0, 7);
            byMonth[mk] = (byMonth[mk] ?? 0) + 1;
            weekday[date.weekday - 1]++;
          }
          if (real.any((e) => '${e['type']}' == 'entryspecial')) specials++;
          if (real.any((e) => '${e['type']}' == 'entryschoolevent')) events++;
          for (final e in real) {
            final sj = '${e['subject'] ?? ''}';
            if (sj.isNotEmpty && sj != 'null' && '${e['type']}' != 'entryschoolevent') {
              subjects[sj] = (subjects[sj] ?? 0) + 1;
              break;
            }
          }
          final isSigned = real.any((e) => _yes(e['signed']));
          final teacherAway = real.any((e) => _yes(e['lehrerAbsenz']));
          final kv = !isSigned && kvDays.contains(chunk[j]);
          if (isSigned) {
            signed++;
            due++;
          } else if (kv) {
            kvDone++; // vom KV erledigt: zaehlt weder als offen noch als faellig
          } else if (isToday) {
            pending++;
          } else if (teacherAway) {
            tabsent++;
          } else {
            due++;
          }
          final tids = <String>{
            for (final e in real)
              if ('${e['type']}' != 'entryschoolevent' && '${e['tid'] ?? ''}'.isNotEmpty && '${e['tid']}' != 'null')
                '${e['tid']}',
          };
          for (final t in tids) {
            teachers[t] = (teachers[t] ?? 0) + 1;
          }
          String? subj;
          for (final e in real) {
            final sj = '${e['subject'] ?? ''}';
            if (sj.isNotEmpty && sj != 'null') {
              subj = sj;
              break;
            }
          }
          final kind = real.any((e) => '${e['type']}' == 'entryschoolevent')
              ? 'e'
              : real.any((e) => '${e['type']}' == 'entryspecial')
              ? 's'
              : 'n';
          // 4.3.0: Taetigkeit fuer die Tabelle in "Meine IndY-Statistik"
          String? act;
          for (final e in real) {
            final x = '${e['activity'] ?? e['description'] ?? ''}';
            if (x.isNotEmpty && x != 'null') {
              act = x;
              break;
            }
          }
          log.add({
            'd': chunk[j],
            'h': hk.key,
            't': tids.toList(),
            if (subj != null) 's': subj,
            if (act != null) 'a': act,
            'g': isSigned ? 1 : (kv ? 4 : (isToday ? 2 : (teacherAway ? 3 : 0))),
            'k': kind,
          });
        }
        // Serie: IndY-Tage in Folge mit mindestens einem Eintrag (heute ohne Eintrag bricht nicht ab)
        if (dayHours > 0) {
          activeDays++;
          run++;
          longest = math.max(longest, run);
        } else if (!isToday) {
          run = 0;
        }
      }
    }
    return {
      'ts': DateTime.now().millisecondsSinceEpoch,
      'v': 6, // 5: vom KV erledigte Tage zaehlen nicht mehr als offen; 6: Taetigkeit im Protokoll
      'hours': hours,
      'signed': signed,
      'due': due,
      'pending': pending,
      'tabsent': tabsent,
      'kvDone': kvDone,
      'failed': failed,
      'teachers': teachers,
      'week': week,
      'month': month,
      'specials': specials,
      'events': events,
      'absences': absences,
      'days': activeDays,
      'streak': longest,
      'curStreak': run,
      'subjects': subjects,
      'byMonth': byMonth,
      'weekday': weekday,
      'log': log,
    };
  }
}
