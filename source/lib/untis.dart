import 'dart:convert';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'api/indy_api.dart';
import 'screens/qr_scan_page.dart';
import 'fun/subject_colors.dart';
import 'settings.dart';
import 'ui/ui.dart';
import 'untis_qr.dart';
import 'i18n.dart';

// ===================================================================
//  LUntis: WebUntis-Stundenplan neben den IndY-Angeboten
// ===================================================================

const _ss = FlutterSecureStorage();
const _pwKey = 'untis_pw';
const _qrKey = 'untis_key'; // Schluessel aus dem WebUntis-QR-Code

/// Ein Element einer Stunde (Fach, Lehrer, Raum, Klasse). [org] = urspruenglicher Wert bei Aenderung.
class UntisEl {
  final String name, long;
  final String? org;
  const UntisEl(this.name, this.long, [this.org]);
  bool get changed => org != null && org != name;
  String get label => long.isNotEmpty ? long : name;
  Map<String, dynamic> toJson() => {'n': name, 'l': long, if (org != null) 'o': org};
  static UntisEl fromJson(Map m) => UntisEl('${m['n'] ?? ''}', '${m['l'] ?? ''}', m['o'] as String?);
}

class UntisLesson {
  final String date; // yyyy-mm-dd
  final int start, end; // HHMM
  final List<UntisEl> su, te, ro, kl;
  final String code; // '', 'cancelled', 'irregular'
  final String lstype; // 'ls' Stunde, 'ex' Pruefung, 'oh' Sprechstunde, 'sb' Bereitschaft, 'bs' Pausenaufsicht
  final String info, substText, lstext, activity;
  const UntisLesson({
    required this.date,
    required this.start,
    required this.end,
    this.su = const [],
    this.te = const [],
    this.ro = const [],
    this.kl = const [],
    this.code = '',
    this.lstype = 'ls',
    this.info = '',
    this.substText = '',
    this.lstext = '',
    this.activity = '',
  });

  String get subject => su.isNotEmpty ? su.first.name : (lstext.isNotEmpty ? lstext : '?');
  String get longName => su.isNotEmpty && su.first.long.isNotEmpty ? su.first.long : subject;
  bool get cancelled => code == 'cancelled';
  bool get irregular => code == 'irregular';
  static final _examRe = RegExp(
    r'schularbeit|prüfung|klausur|lernzielkontrolle|\btests?\b|\bsa\b|\blzk\b',
    caseSensitive: false,
  );
  bool get exam => lstype == 'ex' || _examRe.hasMatch('$activity $lstext $info $substText');

  /// "Schularbeit", "Test" oder die Art aus WebUntis.
  String get examLabel {
    final t = '$activity $lstext $info $substText'.toLowerCase();
    if (RegExp(r'schularbeit|\bsa\b').hasMatch(t)) return 'Schularbeit';
    if (RegExp(r'\btests?\b|lernzielkontrolle|\blzk\b').hasMatch(t)) return 'Test';
    final a = activity.trim();
    return a.isNotEmpty && a.toLowerCase() != 'unterricht' ? a : 'Prüfung';
  }

  bool get roomChanged => ro.any((r) => r.changed);
  bool get teacherChanged => te.any((t) => t.changed);
  bool get changed => irregular || roomChanged || teacherChanged;
  bool get hasInfo => info.isNotEmpty || substText.isNotEmpty || (lstext.isNotEmpty && su.isNotEmpty);
  bool get isIndy => '$subject $longName $lstext'.toLowerCase().contains('indy');

  /// Gleiche Stunde (fuer das Zusammenfassen von Doppelstunden)?
  String get mergeKey => [
    code,
    lstype,
    info,
    substText,
    for (final x in [su, te, ro, kl]) x.map((e) => '${e.name}/${e.org}').join(','),
  ].join('|');

  UntisLesson withEnd(int e) => UntisLesson(
    date: date,
    start: start,
    end: e,
    su: su,
    te: te,
    ro: ro,
    kl: kl,
    code: code,
    lstype: lstype,
    info: info,
    substText: substText,
    lstext: lstext,
    activity: activity,
  );

  /// Fach ohne Gruppen-Endung: "ITSI_1" -> "ITSI".
  static String groupBase(String s) => s.replaceFirst(RegExp(r'_[A-Za-z0-9]{1,3}$'), '');

  /// Gehoert zur selben Stunde, nur andere Gruppe/Raum/Klasse/Lehrer?
  bool sameSlot(UntisLesson o) =>
      start == o.start && end == o.end && cancelled == o.cancelled && groupBase(subject) == groupBase(o.subject);

  /// Dieselbe Stunde noch einmal (andere Gruppe, anderer Raum oder Lehrer): zu einer zusammenlegen.
  UntisLesson combine(UntisLesson o) {
    List<UntisEl> u(List<UntisEl> a, List<UntisEl> b) => [
      ...a,
      for (final e in b)
        if (!a.any((x) => x.name == e.name)) e,
    ];
    String txt(String a, String b) => a.isEmpty ? b : (b.isEmpty || b == a ? a : '$a · $b');
    var subj = su;
    if (su.isNotEmpty && o.su.isNotEmpty && su.first.name != o.su.first.name) {
      // Gruppen mit eigener Endung (ITSI_1, ITSI_2): als ein Fach zeigen
      subj = [UntisEl(groupBase(su.first.name), su.first.long)];
    }
    return UntisLesson(
      date: date,
      start: start,
      end: end,
      su: subj,
      te: u(te, o.te),
      ro: u(ro, o.ro),
      kl: u(kl, o.kl),
      code: code == o.code ? code : (code.isNotEmpty ? code : o.code),
      lstype: lstype,
      info: txt(info, o.info),
      substText: txt(substText, o.substText),
      lstext: lstext.isNotEmpty ? lstext : o.lstext,
      activity: activity,
    );
  }

  Map<String, dynamic> toJson() => {
    'd': date,
    's': start,
    'e': end,
    'su': [for (final x in su) x.toJson()],
    'te': [for (final x in te) x.toJson()],
    'ro': [for (final x in ro) x.toJson()],
    'kl': [for (final x in kl) x.toJson()],
    'c': code,
    't': lstype,
    'i': info,
    'st': substText,
    'lt': lstext,
    'a': activity,
  };

  static UntisLesson fromJson(Map m) {
    List<UntisEl> els(Object? l) => [
      for (final x in (l as List? ?? const []))
        if (x is Map) UntisEl.fromJson(x),
    ];
    return UntisLesson(
      date: '${m['d']}',
      start: (m['s'] as num?)?.toInt() ?? 0,
      end: (m['e'] as num?)?.toInt() ?? 0,
      su: els(m['su']),
      te: els(m['te']),
      ro: els(m['ro']),
      kl: els(m['kl']),
      code: '${m['c'] ?? ''}',
      lstype: '${m['t'] ?? 'ls'}',
      info: '${m['i'] ?? ''}',
      substText: '${m['st'] ?? ''}',
      lstext: '${m['lt'] ?? ''}',
      activity: '${m['a'] ?? ''}',
    );
  }
}

/// Wessen Plan: eine Klasse (1), ein Lehrer (2) oder ein Raum (4).
class UntisTarget {
  final int type, id;
  final String name, long;
  const UntisTarget(this.type, this.id, this.name, [this.long = '']);
  String get key => '$type:$id';
  String get kind => switch (type) {
    1 => 'Klasse',
    2 => 'Lehrer',
    4 => 'Raum',
    _ => 'Plan',
  };
  String get label => long.isNotEmpty && long != name ? '$name · $long' : name;
  Map<String, dynamic> toJson() => {'t': type, 'i': id, 'n': name, 'l': long};
  static UntisTarget? fromJson(Object? o) {
    if (o is! Map) return null;
    final t = (o['t'] as num?)?.toInt(), i = (o['i'] as num?)?.toInt();
    if (t == null || i == null) return null;
    return UntisTarget(t, i, '${o['n'] ?? ''}', '${o['l'] ?? ''}');
  }
}

/// Test, Schularbeit oder Hausuebung (aus WebUntis, aus dem Plan oder selbst eingetragen).
class UntisTask {
  final String id; // 'hw:12', 'ex:5', 'pl:...', 'own:...'
  final String kind; // 'sa', 'test', 'hue'
  final String date; // yyyy-mm-dd, faellig
  final String subject, title, text, teacher, room;
  final int start; // HHMM, 0 = ohne Uhrzeit
  final int end; // HHMM, 0 = unbekannt (dann zaehlt die Stunde, die um [start] beginnt)
  final bool doneRemote;
  const UntisTask({
    required this.id,
    required this.kind,
    required this.date,
    this.subject = '',
    this.title = '',
    this.text = '',
    this.teacher = '',
    this.room = '',
    this.start = 0,
    this.end = 0,
    this.doneRemote = false,
  });
  bool get own => id.startsWith('own:');
  String get kindLabel => switch (kind) {
    'sa' => 'Schularbeit',
    'test' => 'Test',
    _ => 'Hausübung',
  };

  Map<String, dynamic> toJson() => {
    'id': id,
    'k': kind,
    'd': date,
    'su': subject,
    'ti': title,
    'tx': text,
    'te': teacher,
    'ro': room,
    's': start,
    if (end > 0) 'e': end,
    'dr': doneRemote,
  };
  static UntisTask? fromJson(Object? o) {
    if (o is! Map || o['id'] is! String || o['d'] is! String) return null;
    return UntisTask(
      id: o['id'] as String,
      kind: '${o['k'] ?? 'hue'}',
      date: o['d'] as String,
      subject: '${o['su'] ?? ''}',
      title: '${o['ti'] ?? ''}',
      text: '${o['tx'] ?? ''}',
      teacher: '${o['te'] ?? ''}',
      room: '${o['ro'] ?? ''}',
      start: (o['s'] as num?)?.toInt() ?? 0,
      end: (o['e'] as num?)?.toInt() ?? 0,
      doneRemote: o['dr'] == true,
    );
  }
}

/// Ferien, Feiertag oder schulfreier Tag aus WebUntis (getHolidays).
class UntisHoliday {
  final String name, long;
  final DateTime start, end; // jeweils ganzer Tag, einschliesslich
  final bool local; // aus dem eingebauten NOe-Kalender (nicht von der Schule)
  const UntisHoliday(this.name, this.long, this.start, this.end, {this.local = false});

  String get label => long.isNotEmpty ? long : name;
  bool covers(DateTime d) {
    final x = DateTime(d.year, d.month, d.day);
    return !x.isBefore(start) && !x.isAfter(end);
  }

  /// "Ferien" (mehrere Tage), "Schulfrei" (schulautonom) oder "Feiertag".
  String get kind {
    final l = '$name $long'.toLowerCase();
    if (l.contains('ferien') || end.difference(start).inDays >= 2) return 'Ferien';
    if (l.contains('autonom') || l.contains('schulfrei')) return 'Schulfrei';
    return 'Feiertag';
  }

  String get emoji {
    final l = '$name $long'.toLowerCase();
    if (l.contains('weihnacht')) return '🎄';
    if (l.contains('oster')) return '🐣';
    if (l.contains('semester') || l.contains('energie') || l.contains('winter')) return '⛷️';
    if (l.contains('sommer')) return '☀️';
    if (l.contains('herbst')) return '🍂';
    if (l.contains('pfingst')) return '🕊️';
    return kind == 'Ferien' ? '🏖️' : '🎉';
  }

  Map<String, dynamic> toJson() => {'n': name, 'l': long, 's': ymd(start), 'e': ymd(end)};
  static UntisHoliday? fromJson(Object? o) {
    if (o is! Map) return null;
    final s = DateTime.tryParse('${o['s']}'), e = DateTime.tryParse('${o['e']}');
    if (s == null || e == null) return null;
    return UntisHoliday('${o['n'] ?? ''}', '${o['l'] ?? ''}', s, e);
  }
}

/// Ostersonntag (Gauss/Anonymous-Gregorian).
DateTime _easter(int y) {
  final a = y % 19, b = y ~/ 100, c = y % 100, d = b ~/ 4, e = b % 4, f = (b + 8) ~/ 25, g = (b - f + 1) ~/ 3;
  final h = (19 * a + b - d - g + 15) % 30, i = c ~/ 4, k = c % 4;
  final l = (32 + 2 * e + 2 * i - h - k) % 7, m = (a + 11 * h + 22 * l) ~/ 451;
  final x = h + l - 7 * m + 114;
  return DateTime(y, x ~/ 31, x % 31 + 1);
}

/// Schulfreie Tage in Niederoesterreich nach Schulzeitgesetz (Ferien zuerst, dann einzelne Tage).
/// Fuer das Kalenderjahr [y]: Weihnachtsferien beginnen im Dezember von [y].
List<UntisHoliday> noeSchoolDays(int y) {
  DateTime d(int m, int day) => DateTime(y, m, day);
  DateTime add(DateTime x, int n) => DateTime(x.year, x.month, x.day + n);
  final easter = _easter(y);
  var febMon = d(2, 1);
  while (febMon.weekday != DateTime.monday) {
    febMon = add(febMon, 1);
  }
  var summer = d(6, 28);
  while (summer.weekday != DateTime.saturday) {
    summer = add(summer, 1);
  }
  var sepMon = d(9, 1);
  while (sepMon.weekday != DateTime.monday) {
    sepMon = add(sepMon, 1);
  }
  UntisHoliday one(String n, DateTime x) => UntisHoliday(n, '', x, x, local: true);
  UntisHoliday span(String n, DateTime a, DateTime b) => UntisHoliday(n, '', a, b, local: true);
  return [
    span('Weihnachtsferien', d(12, 24), DateTime(y + 1, 1, 6)),
    span('Semesterferien', febMon, add(febMon, 5)),
    span('Osterferien', add(easter, -8), add(easter, 1)),
    span('Pfingstferien', add(easter, 48), add(easter, 50)),
    span('Sommerferien', summer, add(sepMon, -1)),
    span('Herbstferien', d(10, 27), d(10, 31)),
    one('Neujahr', d(1, 1)),
    one('Heilige Drei Könige', d(1, 6)),
    one('Staatsfeiertag', d(5, 1)),
    one('Christi Himmelfahrt', add(easter, 39)),
    one('Fronleichnam', add(easter, 60)),
    one('Mariä Himmelfahrt', d(8, 15)),
    one('Nationalfeiertag', d(10, 26)),
    one('Allerheiligen', d(11, 1)),
    one('Allerseelen', d(11, 2)),
    one('Hl. Leopold (Landespatron)', d(11, 15)),
    one('Mariä Empfängnis', d(12, 8)),
  ];
}

/// Eine Schule aus der WebUntis-Schulsuche.
class UntisSchool {
  final String name, address, server, login;
  const UntisSchool(this.name, this.address, this.server, this.login);
}

class UntisException implements Exception {
  final String message;
  UntisException(this.message);
  @override
  String toString() => message;
}

/// Kleiner WebUntis-Client (JSON-RPC, wie die offizielle Web-Oberflaeche).
class Untis {
  Untis._();
  static final instance = Untis._();

  String? _session;
  int _pType = 5, _pId = 0, _klasse = 0;
  // Wochentag (1 = Sonntag ... 7 = Samstag, wie WebUntis) -> Stundenraster
  Map<int, List<(String, int, int)>>? _grid;
  final _weeks = <String, (DateTime, Map<String, List<UntisLesson>>)>{};

  /// true, wenn die letzte Woche aus dem Zwischenspeicher kam (kein Netz).
  bool fromCache = false;

  static bool configured(AppSettings st) =>
      st.untisServer.trim().isNotEmpty && st.untisSchool.trim().isNotEmpty && st.untisUser.trim().isNotEmpty;

  static Future<void> savePassword(String pw) => _ss.write(key: _pwKey, value: pw);
  static Future<String?> password() => _ss.read(key: _pwKey);
  static Future<void> saveQrKey(String k) => _ss.write(key: _qrKey, value: k);
  static Future<String?> qrKey() => _ss.read(key: _qrKey);

  /// Angemeldet ueber den QR-Code (statt Passwort)?
  static Future<bool> usesQr() async => ((await qrKey()) ?? '').isNotEmpty;

  /// Mit dem Text eines WebUntis-QR-Codes anmelden. Klappt es nicht, bleibt der alte Zugang.
  Future<void> connectQr(AppSettings st, String raw) async {
    final q = UntisQr.parse(raw);
    if (q == null) {
      throw UntisException('Das ist kein WebUntis-QR-Code. Du findest ihn in WebUntis unter Profil → Freigaben.');
    }
    final old = (st.untisServer, st.untisSchool, st.untisUser);
    final oldKey = await qrKey();
    st.update(() {
      st.untisServer = q.server;
      st.untisSchool = q.school;
      st.untisUser = q.user;
    });
    await saveQrKey(q.key);
    reset();
    try {
      await login(st);
    } catch (_) {
      st.update(() {
        st.untisServer = old.$1;
        st.untisSchool = old.$2;
        st.untisUser = old.$3;
      });
      await saveQrKey(oldKey ?? '');
      reset();
      rethrow;
    }
  }

  void reset() {
    _session = null;
    _grid = null;
    _weeks.clear();
    _elements.clear();
    _holidays = null;
  }

  List<UntisHoliday>? _holidays;
  List<UntisHoliday>? _qrHolidays; // aus der QR-Anmeldung (masterData)
  DateTime? _holAt;

  /// Wie viele Ferien/Feiertage WebUntis geliefert hat (oder warum nicht). Fuer die Optionen.
  String holidayInfo = 'noch nicht geladen';

  /// Ferien und Feiertage: zuerst die der Schule aus WebUntis (auch schulautonome Tage),
  /// dazu der niederoesterreichische Kalender, falls WebUntis etwas nicht (oder gar nichts) liefert.
  Future<List<UntisHoliday>> holidays(AppSettings st) async {
    final y = DateTime.now().year;
    final builtIn = [for (var x = y - 1; x <= y + 1; x++) ...noeSchoolDays(x)];
    // Ferien vor einzelnen Feiertagen (Ostermontag liegt in den Osterferien)
    builtIn.sort((a, b) => (b.end.difference(b.start).inDays).compareTo(a.end.difference(a.start).inDays));
    final school = await _schoolHolidays(st);
    return [...school, ...builtIn];
  }

  Future<List<UntisHoliday>> _schoolHolidays(AppSettings st) async {
    final c = _holidays, at = _holAt;
    if (c != null && at != null && DateTime.now().difference(at) < const Duration(hours: 12)) return c;
    final p = await SharedPreferences.getInstance();
    try {
      final res = await _rpc(st, 'getHolidays', {});
      final out = <UntisHoliday>[];
      if (res is List) {
        for (final h in res) {
          if (h is! Map || h['startDate'] is! num || h['endDate'] is! num) continue;
          out.add(
            UntisHoliday(
              '${h['name'] ?? ''}'.trim(),
              '${h['longName'] ?? ''}'.trim(),
              DateTime.parse(_fromInt((h['startDate'] as num).toInt())),
              DateTime.parse(_fromInt((h['endDate'] as num).toInt())),
            ),
          );
        }
      }
      final qr = _qrHolidays;
      if (out.isEmpty && qr != null) out.addAll(qr);
      _holidays = out;
      _holAt = DateTime.now();
      holidayInfo = out.isEmpty
          ? 'WebUntis liefert keine Ferien – es gilt der NÖ-Kalender'
          : 'WebUntis: ${out.length} Einträge + NÖ-Kalender';
      await p.setString('untisHolidays', jsonEncode([for (final h in out) h.toJson()]));
      return out;
    } catch (e) {
      holidayInfo = 'WebUntis-Ferien nicht abrufbar – es gilt der NÖ-Kalender';
      final qr = _qrHolidays;
      if (qr != null) return _holidays = qr;
      if (c != null) return c;
      try {
        final raw = jsonDecode(p.getString('untisHolidays') ?? '[]') as List;
        return _holidays = raw.map(UntisHoliday.fromJson).whereType<UntisHoliday>().toList();
      } catch (_) {
        return const [];
      }
    }
  }

  final _elements = <int, List<UntisTarget>>{};

  /// Alle Klassen (1), Lehrer (2) oder Raeume (4) der Schule.
  Future<List<UntisTarget>> elements(AppSettings st, int type) async {
    final c = _elements[type];
    if (c != null) return c;
    final Object? res;
    try {
      res = await _rpc(st, switch (type) {
        1 => 'getKlassen',
        2 => 'getTeachers',
        _ => 'getRooms',
      }, {});
    } on UntisException catch (e) {
      if (e.message.contains('nicht') && e.message.contains('Schüler')) {
        throw UntisException(switch (type) {
          2 => 'Deine Schule zeigt Schülern keine Lehrer-Pläne.',
          4 => 'Deine Schule zeigt Schülern keine Raum-Pläne.',
          _ => 'Deine Schule zeigt Schülern keine Klassen-Pläne.',
        });
      }
      rethrow;
    }
    final out = <UntisTarget>[];
    if (res is List) {
      for (final e in res) {
        if (e is! Map) continue;
        final id = (e['id'] as num?)?.toInt();
        if (id == null || e['active'] == false) continue;
        final long = type == 2
            ? '${e['foreName'] ?? ''} ${e['longName'] ?? ''}'.trim()
            : '${e['longName'] ?? ''}'.trim();
        out.add(UntisTarget(type, id, '${e['name'] ?? ''}', long));
      }
    }
    out.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    return _elements[type] = out;
  }

  static String _host(String s) {
    var h = s.trim();
    h = h.replaceFirst(RegExp(r'^https?://'), '');
    final i = h.indexOf('/');
    return i < 0 ? h : h.substring(0, i);
  }

  /// WebUntis-Schulsuche (wie in der Untis-App).
  static Future<List<UntisSchool>> searchSchools(String q) async {
    final query = q.trim();
    if (query.length < 3) return const [];
    final http.Response r;
    try {
      r = await http
          .post(
            Uri.parse('https://mobile.webuntis.com/ms/schoolquery2'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': 'lindy',
              'method': 'searchSchool',
              'params': [
                {'search': query},
              ],
              'jsonrpc': '2.0',
            }),
          )
          .timeout(const Duration(seconds: 15));
    } catch (_) {
      throw UntisException('Schulsuche nicht erreichbar.');
    }
    final j = jsonDecode(utf8.decode(r.bodyBytes));
    if (j is Map && j['error'] is Map) throw UntisException('Zu viele Treffer, bitte genauer suchen.');
    final list = (j is Map && j['result'] is Map) ? ((j['result'] as Map)['schools'] as List? ?? const []) : const [];
    return [
      for (final x in list)
        if (x is Map)
          UntisSchool(
            '${x['displayName'] ?? x['loginName'] ?? ''}',
            '${x['address'] ?? ''}',
            '${x['server'] ?? ''}',
            '${x['loginName'] ?? ''}',
          ),
    ];
  }

  bool _colorsLoaded = false;

  /// Fachfarben aus WebUntis (einmal pro Start, im Hintergrund)
  Future<void> _loadColors(AppSettings st) async {
    if (_colorsLoaded) return;
    _colorsLoaded = true;
    try {
      final r = await _rpc(st, 'getSubjects', {});
      if (r is List) await SubjectColors.fromUntis(r);
    } catch (_) {
      _colorsLoaded = false; // naechstes Mal wieder versuchen
    }
  }

  Future<dynamic> _rpc(AppSettings st, String method, Map<String, dynamic> params, {bool auth = true}) async {
    if (auth && _session == null) await login(st);
    final uri = Uri.https(_host(st.untisServer), '/WebUntis/jsonrpc.do', {'school': st.untisSchool.trim()});
    final headers = {'Content-Type': 'application/json'};
    if (auth && _session != null) headers['Cookie'] = _cookie(st);
    final http.Response r;
    try {
      r = await http
          .post(
            uri,
            headers: headers,
            body: jsonEncode({'id': 'lindy', 'method': method, 'params': params, 'jsonrpc': '2.0'}),
          )
          .timeout(const Duration(seconds: 15));
    } catch (_) {
      throw UntisException('WebUntis nicht erreichbar. Stimmt der Server?');
    }
    if (r.statusCode == 404) throw UntisException('Server oder Schule nicht gefunden.');
    if (r.statusCode >= 300) throw UntisException('WebUntis-Fehler (HTTP ${r.statusCode}).');
    final Object? j;
    try {
      j = jsonDecode(utf8.decode(r.bodyBytes));
    } catch (_) {
      throw UntisException('Unerwartete Antwort von WebUntis.');
    }
    if (j is! Map) throw UntisException('Unerwartete Antwort von WebUntis.');
    final err = j['error'];
    if (err is Map) {
      final code = (err['code'] as num?)?.toInt() ?? 0;
      if (auth && code == -8520 && _session != null) {
        // Sitzung abgelaufen: einmal neu anmelden
        _session = null;
        return _rpc(st, method, params);
      }
      throw UntisException(switch (code) {
        -8504 => 'Benutzername oder Passwort stimmt nicht.',
        -8500 => 'Diese Schule gibt es auf dem Server nicht.',
        -8509 || -8501 => 'Deine Schule erlaubt diesen Zugang für Schüler nicht.',
        _ => '${err['message'] ?? 'WebUntis-Fehler'} ($code)',
      });
    }
    return j['result'];
  }

  /// Sitzungs-Cookie wie in der Untis-App (Sitzung + Schule).
  String _cookie(AppSettings st) =>
      'JSESSIONID=$_session; schoolname=${Uri.encodeComponent('_${base64.encode(utf8.encode(st.untisSchool.trim()))}')}';

  static int _typeOf(Object? t) {
    if (t is num) return t.toInt();
    return switch ('$t'.toUpperCase()) {
      'CLASS' || 'KLASSE' => 1,
      'TEACHER' => 2,
      'SUBJECT' => 3,
      'ROOM' => 4,
      _ => 5,
    };
  }

  /// Anmeldung mit dem Schluessel aus dem QR-Code (Einmal-Code wie die Untis-App).
  Future<void> _loginQr(AppSettings st, String secret) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final uri = Uri.https(_host(st.untisServer), '/WebUntis/jsonrpc_intern.do', {
      'm': 'getUserData2017',
      'school': st.untisSchool.trim(),
      'v': 'i2.2',
    });
    final http.Response r;
    try {
      r = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'id': 'lindy',
              'method': 'getUserData2017',
              'params': [
                {
                  'auth': {'clientTime': now, 'user': st.untisUser.trim(), 'otp': untisOtp(secret, now)},
                },
              ],
              'jsonrpc': '2.0',
            }),
          )
          .timeout(const Duration(seconds: 20));
    } catch (_) {
      throw UntisException('WebUntis nicht erreichbar. Bist du online?');
    }
    if (r.statusCode == 404) throw UntisException('Server oder Schule nicht gefunden.');
    if (r.statusCode >= 300) throw UntisException('WebUntis-Fehler (HTTP ${r.statusCode}).');
    final Object? j;
    try {
      j = jsonDecode(utf8.decode(r.bodyBytes));
    } catch (_) {
      throw UntisException('Unerwartete Antwort von WebUntis.');
    }
    if (j is! Map) throw UntisException('Unerwartete Antwort von WebUntis.');
    final err = j['error'];
    if (err is Map) {
      final code = (err['code'] as num?)?.toInt() ?? 0;
      throw UntisException(switch (code) {
        -8500 => 'Diese Schule gibt es auf dem Server nicht.',
        -8504 =>
          'Der QR-Code gilt nicht mehr. Lass ihn in WebUntis neu anzeigen und scanne nochmal. '
              'Stimmt die Uhrzeit am Handy?',
        _ => 'QR-Anmeldung fehlgeschlagen: ${err['message'] ?? 'unbekannt'} ($code). Stimmt die Uhrzeit am Handy?',
      });
    }
    final sid = RegExp(r'JSESSIONID=([^;,\s]+)').firstMatch(r.headers['set-cookie'] ?? '')?.group(1);
    if (sid == null) throw UntisException('WebUntis hat keine Sitzung geschickt. Bitte später nochmal versuchen.');
    _session = sid;
    _pId = 0;
    _pType = 5;
    _klasse = 0;
    final res = j['result'];
    final user = res is Map ? res['userData'] : null;
    if (user is Map) {
      _pId = (user['elemId'] as num?)?.toInt() ?? 0;
      _pType = _typeOf(user['elemType']);
      final kl = user['klassenIds'];
      if (kl is List && kl.isNotEmpty && kl.first is num) _klasse = (kl.first as num).toInt();
    }
    // Die Untis-App bekommt die Ferien gleich mit (masterData.holidays, Datum als "2026-12-24")
    final md = res is Map ? res['masterData'] : null;
    final hs = md is Map ? md['holidays'] : null;
    if (hs is List) {
      final out = <UntisHoliday>[];
      for (final h in hs) {
        if (h is! Map) continue;
        final a = DateTime.tryParse('${h['startDate'] ?? ''}'), b = DateTime.tryParse('${h['endDate'] ?? ''}');
        if (a == null || b == null) continue;
        out.add(
          UntisHoliday(
            '${h['name'] ?? ''}'.trim(),
            '${h['longName'] ?? ''}'.trim(),
            DateTime(a.year, a.month, a.day),
            DateTime(b.year, b.month, b.day),
          ),
        );
      }
      if (out.isNotEmpty) _qrHolidays = out;
    }
    if (_pId == 0) await _appConfig(st);
  }

  /// Ersatzweg zur eigenen Person, falls getUserData2017 sie nicht mitschickt.
  Future<void> _appConfig(AppSettings st) async {
    try {
      final r = await http
          .get(Uri.https(_host(st.untisServer), '/WebUntis/api/app/config'), headers: {'Cookie': _cookie(st)})
          .timeout(const Duration(seconds: 15));
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      final data = j is Map ? j['data'] : null;
      if (data is! Map) return;
      final lsc = data['loginServiceConfig'];
      final u = lsc is Map ? lsc['user'] : null;
      if (u is! Map) return;
      final pid = (u['personId'] as num?)?.toInt() ?? 0;
      if (pid == 0) return;
      _pId = pid;
      for (final src in [u['persons'], data['persons']]) {
        if (src is! List) continue;
        for (final p in src) {
          if (p is Map && (p['id'] as num?)?.toInt() == pid) {
            _pType = _typeOf(p['type']);
            return;
          }
        }
      }
    } catch (_) {
      // ohne Person: Klassenplan bzw. Fehlermeldung spaeter
    }
  }

  Future<void> login(AppSettings st) async {
    final key = await qrKey();
    if (key != null && key.isNotEmpty) return _loginQr(st, key);
    final pw = await password();
    if (pw == null || pw.isEmpty) throw UntisException('Bitte das WebUntis-Passwort eintragen.');
    final res = await _rpc(st, 'authenticate', {
      'user': st.untisUser.trim(),
      'password': pw,
      'client': 'LIndy',
    }, auth: false);
    if (res is! Map || res['sessionId'] is! String) throw UntisException('Anmeldung bei WebUntis fehlgeschlagen.');
    _session = res['sessionId'] as String;
    _pType = (res['personType'] as num?)?.toInt() ?? 5;
    _pId = (res['personId'] as num?)?.toInt() ?? 0;
    _klasse = (res['klasseId'] as num?)?.toInt() ?? 0;
  }

  static int _ymdInt(DateTime d) => d.year * 10000 + d.month * 100 + d.day;
  static String _fromInt(int v) =>
      '${v ~/ 10000}-${(v ~/ 100 % 100).toString().padLeft(2, '0')}-${(v % 100).toString().padLeft(2, '0')}';

  /// Stundenraster: Wochentag (1 = Sonntag ... 7 = Samstag) -> (Name, Beginn, Ende).
  Future<Map<int, List<(String, int, int)>>> timegrid(AppSettings st) async {
    final g = _grid;
    if (g != null) return g;
    final p = await SharedPreferences.getInstance();
    try {
      final res = await _rpc(st, 'getTimegridUnits', {});
      final out = <int, List<(String, int, int)>>{};
      if (res is List) {
        for (final d in res) {
          if (d is! Map) continue;
          final day = (d['day'] as num?)?.toInt() ?? 0;
          out[day] = [
            for (final u in (d['timeUnits'] as List? ?? const []))
              if (u is Map)
                ('${u['name'] ?? ''}', (u['startTime'] as num?)?.toInt() ?? 0, (u['endTime'] as num?)?.toInt() ?? 0),
          ];
        }
      }
      await p.setString(
        'untisGrid',
        jsonEncode({
          for (final e in out.entries)
            '${e.key}': [
              for (final u in e.value) [u.$1, u.$2, u.$3],
            ],
        }),
      );
      return _grid = out;
    } on UntisException {
      // offline: letztes Raster
      final c = p.getString('untisGrid');
      if (c == null) rethrow;
      final m = jsonDecode(c) as Map;
      return _grid = {
        for (final e in m.entries)
          int.parse('${e.key}'): [
            for (final u in e.value as List) ('${u[0]}', (u[1] as num).toInt(), (u[2] as num).toInt()),
          ],
      };
    }
  }

  static List<UntisEl> _els(Object? l) => [
    for (final e in (l as List? ?? const []))
      if (e is Map)
        UntisEl(
          '${e['name'] ?? ''}',
          '${e['longname'] ?? ''}',
          e['orgname'] != null ? '${e['orgname']}' : (e['orgid'] != null ? '' : null),
        ),
  ];

  /// Letzter gespeicherter Stand einer Woche, ohne Netz (Offline zuerst: sofort anzeigen,
  /// danach leise neu laden). Leer, wenn noch nie geladen.
  static Future<Map<String, List<UntisLesson>>> cachedWeek(DateTime monday) async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString('untisWeek:${ymd(monday)}');
      if (raw == null) return const {};
      final m = jsonDecode(raw) as Map;
      return {
        for (final e in m.entries)
          '${e.key}': [
            for (final x in e.value as List)
              if (x is Map) UntisLesson.fromJson(x),
          ],
      };
    } catch (_) {
      return const {};
    }
  }

  /// Gespeichertes Stundenraster (ohne Netz), null wenn noch nie geladen.
  Future<Map<int, List<(String, int, int)>>?> cachedGrid() async {
    final g = _grid;
    if (g != null) return g;
    try {
      final c = (await SharedPreferences.getInstance()).getString('untisGrid');
      if (c == null) return null;
      final m = jsonDecode(c) as Map;
      return {
        for (final e in m.entries)
          int.parse('${e.key}'): [
            for (final u in e.value as List) ('${u[0]}', (u[1] as num).toInt(), (u[2] as num).toInt()),
          ],
      };
    } catch (_) {
      return null;
    }
  }

  /// Gespeicherte Tests und Hausuebungen zwischen [from] und [to] (ohne Netz).
  static Future<List<UntisTask>> cachedTasks(DateTime from, DateTime to) async {
    final a = ymd(from), z = ymd(to);
    try {
      final raw = jsonDecode((await SharedPreferences.getInstance()).getString('untisTasks') ?? '[]') as List;
      return raw
          .map(UntisTask.fromJson)
          .whereType<UntisTask>()
          .where((t) => t.date.compareTo(a) >= 0 && t.date.compareTo(z) <= 0)
          .toList();
    } catch (_) {
      return const [];
    }
  }

  /// "Stand 07:42" (mit Datum, wenn nicht von heute).
  static String standText(DateTime t) {
    final n = DateTime.now();
    final hm = '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    return n.year == t.year && n.month == t.month && n.day == t.day ? 'Stand $hm' : 'Stand ${t.day}.${t.month}. $hm';
  }

  /// Wann der eigene Plan zuletzt frisch von WebUntis kam ("Stand 07:42").
  static Future<DateTime?> lastSync() async {
    final ms = (await SharedPreferences.getInstance()).getInt('untisAt');
    return ms == null ? null : DateTime.fromMillisecondsSinceEpoch(ms);
  }

  /// Stundenplan einer Woche (ab Montag), 30 Minuten zwischengespeichert, offline aus dem Speicher.
  Future<Map<String, List<UntisLesson>>> week(
    AppSettings st,
    DateTime monday, {
    bool force = false,
    UntisTarget? target,
  }) async {
    final key = target == null ? ymd(monday) : '${target.key}@${ymd(monday)}';
    final c = _weeks[key];
    if (!force && c != null && DateTime.now().difference(c.$1) < const Duration(minutes: 30)) return c.$2;
    final p = await SharedPreferences.getInstance();
    try {
      if (_session == null) await login(st);
      final useClass = _pId == 0; // manche Konten haben keine Person, dann den Klassenplan
      const fields = ['name', 'longname'];
      final res = await _rpc(st, 'getTimetable', {
        'options': {
          'element': target != null
              ? {'id': target.id, 'type': target.type}
              : {'id': useClass ? _klasse : _pId, 'type': useClass ? 1 : _pType},
          'startDate': _ymdInt(monday),
          'endDate': _ymdInt(monday.add(const Duration(days: 6))),
          'showSubstText': true,
          'showInfo': true,
          'showLsText': true,
          'subjectFields': fields,
          'teacherFields': fields,
          'roomFields': fields,
          'klasseFields': fields,
        },
      });
      final out = <String, List<UntisLesson>>{};
      if (res is List) {
        for (final l in res) {
          if (l is! Map) continue;
          final d = _fromInt((l['date'] as num?)?.toInt() ?? 0);
          (out[d] ??= []).add(
            UntisLesson(
              date: d,
              start: (l['startTime'] as num?)?.toInt() ?? 0,
              end: (l['endTime'] as num?)?.toInt() ?? 0,
              su: _els(l['su']),
              te: _els(l['te']),
              ro: _els(l['ro']),
              kl: _els(l['kl']),
              code: '${l['code'] ?? ''}',
              lstype: '${l['lstype'] ?? 'ls'}',
              info: '${l['info'] ?? ''}'.trim(),
              substText: '${l['substText'] ?? ''}'.trim(),
              lstext: '${l['lstext'] ?? ''}'.trim(),
              activity: '${l['activityType'] ?? ''}',
            ),
          );
        }
      }
      for (final v in out.values) {
        v.sort((a, b) => a.start != b.start ? a.start.compareTo(b.start) : a.subject.compareTo(b.subject));
      }
      _weeks[key] = (DateTime.now(), out);
      fromCache = false;
      if (target != null) return out; // fremde Plaene nur im Speicher
      _loadColors(st);
      await p.setString(
        'untisWeek:$key',
        jsonEncode({
          for (final e in out.entries) e.key: [for (final l in e.value) l.toJson()],
        }),
      );
      await p.setInt('untisAt', DateTime.now().millisecondsSinceEpoch);
      return out;
    } on UntisException {
      if (target != null) rethrow;
      final cached = p.getString('untisWeek:$key');
      if (cached == null) rethrow;
      final m = jsonDecode(cached) as Map;
      fromCache = true;
      return {
        for (final e in m.entries)
          '${e.key}': [
            for (final x in e.value as List)
              if (x is Map) UntisLesson.fromJson(x),
          ],
      };
    }
  }

  // ---------------- Pruefungen & Hausuebungen (REST wie die Web-Oberflaeche) ----------------

  Future<String?> _jwt(AppSettings st) async {
    try {
      final r = await http
          .get(Uri.https(_host(st.untisServer), '/WebUntis/api/token/new'), headers: {'Cookie': _cookie(st)})
          .timeout(const Duration(seconds: 15));
      final t = r.body.trim();
      return r.statusCode == 200 && t.isNotEmpty && !t.startsWith('<') ? t : null;
    } catch (_) {
      return null;
    }
  }

  Future<Object?> _restGet(AppSettings st, String path, Map<String, String> q) async {
    if (_session == null) await login(st);
    Future<http.Response> go(String? token) => http
        .get(
          Uri.https(_host(st.untisServer), path, q),
          headers: {
            'Cookie': _cookie(st),
            'Accept': 'application/json',
            if (token != null) 'Authorization': 'Bearer $token',
          },
        )
        .timeout(const Duration(seconds: 20));
    try {
      var r = await go(null);
      if (r.statusCode == 401 || r.statusCode == 403) r = await go(await _jwt(st));
      if (r.statusCode == 401 || r.statusCode == 403) {
        // Sitzung abgelaufen: neu anmelden
        _session = null;
        await login(st);
        r = await go(await _jwt(st));
      }
      if (r.statusCode >= 300) throw UntisException('WebUntis-Fehler (HTTP ${r.statusCode}).');
      return jsonDecode(utf8.decode(r.bodyBytes));
    } on UntisException {
      rethrow;
    } on FormatException {
      throw UntisException('Unerwartete Antwort von WebUntis.');
    } catch (_) {
      throw UntisException('WebUntis nicht erreichbar.');
    }
  }

  Future<List<UntisTask>> _exams(AppSettings st, DateTime from, DateTime to) async {
    if (_session == null) await login(st);
    final j = await _restGet(st, '/WebUntis/api/exams', {
      'startDate': '${_ymdInt(from)}',
      'endDate': '${_ymdInt(to)}',
      'klasseId': '${_klasse > 0 ? _klasse : -1}',
      'withGrades': 'true',
    });
    final data = j is Map ? j['data'] : null;
    final list = data is Map ? data['exams'] : null;
    if (list is! List) return const [];
    return [
      for (final e in list)
        if (e is Map && e['examDate'] is num) _examTask(e),
    ];
  }

  static UntisTask _examTask(Map e) {
    String join(Object? l) => l is List ? l.map((x) => x is Map ? '${x['name'] ?? ''}' : '$x').join(', ') : '';
    final type = '${e['examType'] ?? ''}'.trim(), name = '${e['name'] ?? ''}'.trim();
    final sa = RegExp(r'schularbeit|\bsa\b', caseSensitive: false).hasMatch('$type $name');
    final text = '${e['text'] ?? ''}'.trim();
    return UntisTask(
      id: 'ex:${e['id']}',
      kind: sa ? 'sa' : 'test',
      date: _fromInt((e['examDate'] as num).toInt()),
      subject: '${e['subject'] ?? ''}',
      title: type.isNotEmpty ? type : (sa ? 'Schularbeit' : 'Test'),
      text: [if (name.isNotEmpty && name != type) name, if (text.isNotEmpty) text].join(' · '),
      teacher: join(e['teachers']),
      room: join(e['rooms']),
      start: (e['startTime'] as num?)?.toInt() ?? 0,
      end: (e['endTime'] as num?)?.toInt() ?? 0,
    );
  }

  Future<List<UntisTask>> _homeworks(AppSettings st, DateTime from, DateTime to) async {
    final j = await _restGet(st, '/WebUntis/api/homeworks/lessons', {
      'startDate': '${_ymdInt(from)}',
      'endDate': '${_ymdInt(to)}',
    });
    final data = j is Map ? j['data'] : null;
    if (data is! Map) return const [];
    final subjects = <int, String>{};
    for (final l in (data['lessons'] as List? ?? const [])) {
      if (l is Map) subjects[(l['id'] as num?)?.toInt() ?? -1] = '${l['subject'] ?? ''}';
    }
    final teachers = <int, String>{};
    for (final t in (data['teachers'] as List? ?? const [])) {
      if (t is Map) teachers[(t['id'] as num?)?.toInt() ?? -1] = '${t['name'] ?? ''}';
    }
    final byHw = <int, int>{};
    for (final r in (data['records'] as List? ?? const [])) {
      if (r is Map) byHw[(r['homeworkId'] as num?)?.toInt() ?? -1] = (r['teacherId'] as num?)?.toInt() ?? -1;
    }
    return [
      for (final h in (data['homeworks'] as List? ?? const []))
        if (h is Map && (h['dueDate'] is num || h['date'] is num))
          UntisTask(
            id: 'hw:${h['id']}',
            kind: 'hue',
            date: _fromInt(((h['dueDate'] ?? h['date']) as num).toInt()),
            subject: subjects[(h['lessonId'] as num?)?.toInt() ?? -1] ?? '',
            title: 'Hausübung',
            text: ['${h['text'] ?? ''}'.trim(), '${h['remark'] ?? ''}'.trim()].where((t) => t.isNotEmpty).join(' · '),
            teacher: teachers[byHw[(h['id'] as num?)?.toInt() ?? -1] ?? -1] ?? '',
            doneRemote: h['completed'] == true,
          ),
    ];
  }

  /// Tests, Schularbeiten und Hausuebungen, die zwischen [from] und [to] faellig sind.
  /// Liefert auch einen Hinweis, wenn eine Quelle nicht ging. Offline: letzter Stand.
  Future<(List<UntisTask>, String?)> tasks(AppSettings st, DateTime from, DateTime to) async {
    final a = ymd(from), z = ymd(to);
    bool inRange(String d) => d.compareTo(a) >= 0 && d.compareTo(z) <= 0;
    final out = <UntisTask>[];
    String? err;
    var ok = false;
    try {
      out.addAll((await _exams(st, from, to)).where((t) => inRange(t.date)));
      ok = true;
    } catch (e) {
      err = 'Prüfungen: $e';
    }
    try {
      // auch Hausuebungen, die schon frueher aufgegeben wurden
      out.addAll((await _homeworks(st, from.subtract(const Duration(days: 21)), to)).where((t) => inRange(t.date)));
      ok = true;
    } catch (e) {
      err ??= 'Hausübungen: $e';
    }
    // Pruefungen, die nur im Stundenplan stehen
    var m = DateTime(from.year, from.month, from.day - (from.weekday - 1));
    while (!m.isAfter(to)) {
      try {
        final w = await week(st, m);
        for (final e in w.entries) {
          if (!inRange(e.key)) continue;
          for (final l in e.value) {
            if (!l.exam || l.cancelled) continue;
            final dup = out.any(
              (t) => t.kind != 'hue' && t.date == e.key && t.subject.toLowerCase() == l.subject.toLowerCase(),
            );
            if (dup) continue;
            out.add(
              UntisTask(
                id: 'pl:${e.key}|${l.start}|${l.subject}',
                kind: l.examLabel == 'Schularbeit' ? 'sa' : 'test',
                date: e.key,
                subject: l.subject,
                title: l.examLabel,
                text: [l.lstext, l.info].where((t) => t.isNotEmpty).join(' · '),
                teacher: l.te.map((t) => t.name).join(', '),
                room: l.ro.map((r) => r.name).join(', '),
                start: l.start,
                end: l.end,
              ),
            );
          }
        }
        ok = true;
      } catch (_) {}
      m = DateTime(m.year, m.month, m.day + 7);
    }
    out.sort((x, y) => x.date != y.date ? x.date.compareTo(y.date) : x.start.compareTo(y.start));
    final p = await SharedPreferences.getInstance();
    if (ok) {
      await p.setString('untisTasks', jsonEncode([for (final t in out) t.toJson()]));
      return (out, err);
    }
    try {
      final raw = jsonDecode(p.getString('untisTasks') ?? '[]') as List;
      return (raw.map(UntisTask.fromJson).whereType<UntisTask>().where((t) => inRange(t.date)).toList(), err);
    } catch (_) {
      return (out, err);
    }
  }

  /// Uhrzeit der n-ten Stunde an einem Tag (aus dem WebUntis-Raster).
  Future<(int, int)?> slotTime(AppSettings st, DateTime date, int hour) async {
    final g = await timegrid(st);
    final units = g[date.weekday % 7 + 1] ?? const [];
    for (final u in units) {
      if (u.$1 == '$hour') return (u.$2, u.$3);
    }
    if (hour >= 1 && hour <= units.length) return (units[hour - 1].$2, units[hour - 1].$3);
    return null;
  }

  /// Was steht im Stundenplan zur IndY-Stunde [hour] an [date]?
  /// (true, null) = frei bzw. IndY laut Plan; (false, "Mathe") = Kollision; null = unbekannt.
  Future<(bool, String?)?> check(AppSettings st, DateTime date, int hour) async {
    final t = await slotTime(st, date, hour);
    if (t == null) return null;
    final mon = DateTime(date.year, date.month, date.day - (date.weekday - 1));
    final w = await week(st, mon);
    final lessons = (w[ymd(date)] ?? const <UntisLesson>[])
        .where((l) => !l.cancelled && l.start < t.$2 && l.end > t.$1)
        .toList();
    if (lessons.isEmpty) return (true, null);
    if (lessons.any((l) => l.isIndy)) return (true, 'IndY');
    return (false, lessons.first.longName);
  }
}

String fmtTime(int hhmm) => '${hhmm ~/ 100}:${(hhmm % 100).toString().padLeft(2, '0')}';

// ===================================================================
//  Einstellungs-Seite
// ===================================================================

class UntisPage extends StatefulWidget {
  const UntisPage({super.key});
  @override
  State<UntisPage> createState() => _UntisPageState();
}

class _UntisPageState extends State<UntisPage> {
  late final AppSettings _st = SettingsScope.of(context);
  late final _server = TextEditingController(text: _st.untisServer);
  late final _school = TextEditingController(text: _st.untisSchool);
  late final _user = TextEditingController(text: _st.untisUser);
  final _pw = TextEditingController();
  bool _busy = false;
  String? _result;
  bool _ok = false;
  bool _qr = false;

  @override
  void initState() {
    super.initState();
    Untis.usesQr().then((v) {
      if (mounted) setState(() => _qr = v);
    });
  }

  Future<void> _fromQr(String raw) async {
    setState(() => _result = null);
    try {
      await Untis.instance.connectQr(_st, raw);
      _server.text = _st.untisServer;
      _school.text = _st.untisSchool;
      _user.text = _st.untisUser;
      _pw.clear();
      _qr = true;
      _ok = true;
      _result = 'Verbunden über den QR-Code!';
      Haptic.ok();
    } catch (e) {
      _ok = false;
      _result = '$e';
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _server.dispose();
    _school.dispose();
    _user.dispose();
    _pw.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _result = null;
    });
    _st.update(() {
      _st.untisServer = _server.text.trim();
      _st.untisSchool = _school.text.trim();
      _st.untisUser = _user.text.trim();
    });
    if (_pw.text.isNotEmpty) {
      // Passwort eingegeben: ab jetzt mit Passwort statt QR-Code
      await Untis.savePassword(_pw.text);
      await Untis.saveQrKey('');
      _qr = false;
    }
    Untis.instance.reset();
    try {
      final n = DateTime.now();
      final mon = DateTime(n.year, n.month, n.day - (n.weekday - 1));
      final w = await Untis.instance.week(_st, mon, force: true);
      final count = w.values.fold<int>(0, (a, l) => a + l.length);
      _ok = true;
      _result = 'Verbunden! Diese Woche stehen $count Stunden in deinem Stundenplan.';
    } catch (e) {
      _ok = false;
      _result = '$e';
    }
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _remove() async {
    _st.update(() {
      _st.untisServer = '';
      _st.untisSchool = '';
      _st.untisUser = '';
    });
    await Untis.savePassword('');
    await Untis.saveQrKey('');
    _qr = false;
    Untis.instance.reset();
    _server.clear();
    _school.clear();
    _user.clear();
    _pw.clear();
    if (mounted) setState(() => _result = null);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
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
    return Scaffold(
      body: ReadablePage(
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(title: 'Untis', subtitle: 'WebUntis-Stundenplan', onBack: () => Navigator.pop(context)),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                  children: [
                    FrostCard(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'Mit deinem WebUntis-Login zeigt die Stundenliste bei jedem IndY-Angebot, ob es in eine '
                        'Freistunde passt oder mit einer anderen Stunde kollidiert. Die Daten bleiben auf deinem Handy, '
                        'das Passwort liegt verschlüsselt im sicheren Speicher.\n\n'
                        'Server und Schule findest du in WebUntis im Browser: in der Adresse steht z. B. '
                        '„neilo.webuntis.com" und „?school=sz-ybbs".',
                        style: TextStyle(fontSize: 13.5, height: 1.35, color: on.withValues(alpha: 0.85)),
                      ),
                    ),
                    label('Am schnellsten: QR-Code'),
                    FrostCard(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _qr
                                ? 'Du bist über den QR-Code angemeldet, ein Passwort ist nicht nötig.'
                                : 'WebUntis im Browser öffnen → Profil → Freigaben → bei „Zugriff über Untis Mobile“ '
                                      'auf „Anzeigen“. Den QR-Code scannen oder einen Screenshot davon hochladen. '
                                      'Klappt auch, wenn sich deine Schule mit Microsoft oder IServ anmeldet.',
                            style: TextStyle(fontSize: 13.5, height: 1.35, color: on.withValues(alpha: 0.85)),
                          ),
                          const SizedBox(height: 12),
                          QrLoginButtons(onCode: _fromQr),
                        ],
                      ),
                    ),
                    label('Oder von Hand: Server'),
                    GlassField(controller: _server, hint: 'z. B. neilo.webuntis.com'),
                    label('Schule'),
                    GlassField(controller: _school, hint: 'Schulname wie in der WebUntis-Adresse'),
                    label('Benutzername'),
                    GlassField(controller: _user, hint: 'dein WebUntis-Benutzer'),
                    label('Passwort'),
                    GlassField(
                      controller: _pw,
                      hint: _qr ? 'nicht nötig, du nutzt den QR-Code' : 'leer lassen = gespeichertes behalten',
                      obscure: true,
                    ),
                    const SizedBox(height: 18),
                    GlassButton(
                      label: 'Speichern und testen',
                      icon: AppIcons.school,
                      loading: _busy,
                      onPressed: _busy ? null : _save,
                    ),
                    if (_result != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        _result!,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: _ok ? const Color(0xFF30D158) : const Color(0xFFFF453A),
                        ),
                      ),
                    ],
                    if (Untis.configured(_st)) ...[
                      const SizedBox(height: 18),
                      GlassButton(label: 'Verbindung entfernen', filled: false, danger: true, onPressed: _remove),
                    ],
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
