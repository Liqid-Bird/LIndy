import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import 'fun/grades.dart';
import 'settings.dart';

// ===================================================================
//  Sync mit LIndy Web (4.2.5)
//  Noten, SA-Gewicht, eigene Aufgaben, erledigte Hausuebungen und Stamm-Woche liegen zusaetzlich
//  verschluesselt am Schulserver (api.php store_get/store_put, gleiches IndY-Konto). So sind App und
//  Web gleich. Erster Abgleich: beide Staende zusammenfuehren. Danach gewinnt pro Bereich der neueste.
// ===================================================================

class WebSync {
  WebSync._();

  static const base = 'https://lindy.projects2025.sz-ybbs.ac.at/';
  static const _ss = FlutterSecureStorage();
  static const areas = ['grades', 'saw', 'tasks', 'done', 'plan'];

  static AppSettings? _st;
  static Timer? _timer;
  static bool _busy = false, _again = false;
  static final Map<String, String> _cookies = {};

  /// Kurzer Stand fuer die Einstellungen ("Abgeglichen um 11:45", Fehlertext ...).
  static final status = ValueNotifier<String>('');

  /// Wird hochgezaehlt, wenn Daten vom Server uebernommen wurden (Heute laedt dann neu).
  static final pulled = ValueNotifier<int>(0);

  static void init(AppSettings st) => _st = st;

  static Future<bool> isOn() async => (await SharedPreferences.getInstance()).getBool('sync_on') ?? true;

  static Future<void> setOn(bool on) async {
    await (await SharedPreferences.getInstance()).setBool('sync_on', on);
    if (on) schedule(const Duration(milliseconds: 300));
  }

  /// Ein Bereich wurde in der App geaendert: merken und bald hochladen.
  static Future<void> touch(String area) async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('sync_m_$area', DateTime.now().millisecondsSinceEpoch);
    schedule(const Duration(seconds: 3));
  }

  static void schedule([Duration d = const Duration(seconds: 2)]) {
    _timer?.cancel();
    _timer = Timer(d, run);
  }

  /// Abgleichen (nie zweimal gleichzeitig). Fehler landen nur im Status, die App laeuft weiter.
  static Future<void> run() async {
    if (_busy) {
      _again = true;
      return;
    }
    _busy = true;
    try {
      if (await isOn()) await _sync();
    } on _SyncError catch (e) {
      status.value = e.msg;
    } catch (_) {
      status.value = 'LIndy Web gerade nicht erreichbar';
    } finally {
      _busy = false;
      if (_again) {
        _again = false;
        schedule();
      }
    }
  }

  /// Beim Abmelden: Sitzung und Abgleich-Stand vergessen (naechstes Konto beginnt frisch).
  static Future<void> reset() async {
    _timer?.cancel();
    _cookies.clear();
    await _ss.delete(key: 'sync_cookie');
    await _ss.delete(key: 'sync_u');
    await _ss.delete(key: 'sync_p');
    final p = await SharedPreferences.getInstance();
    for (final k in p.getKeys().where((k) => k.startsWith('sync_') && k != 'sync_on').toList()) {
      await p.remove(k);
    }
    status.value = '';
  }

  /// Zugangsdaten nur fuer den Sync (wenn beim Anmelden "merken" aus war).
  static Future<void> savePassword(String user, String pw) async {
    await _ss.write(key: 'sync_u', value: user);
    await _ss.write(key: 'sync_p', value: pw);
    schedule(const Duration(milliseconds: 200));
  }

  static Future<bool> hasCredentials() async => (await _creds()) != null;

  static Future<(String, String)?> _creds() async {
    final u = await _ss.read(key: 'sync_u') ?? await _ss.read(key: 'cred_u');
    final p = await _ss.read(key: 'sync_p') ?? await _ss.read(key: 'cred_p');
    return u != null && p != null && u.isNotEmpty && p.isNotEmpty ? (u, p) : null;
  }

  // ---------------------------------------------------------------- HTTP

  static Future<dynamic> _req(String action, Map<String, Object?> body) async {
    if (_cookies.isEmpty) {
      final raw = await _ss.read(key: 'sync_cookie');
      if (raw != null) {
        try {
          _cookies.addAll((jsonDecode(raw) as Map).cast<String, String>());
        } catch (_) {}
      }
    }
    final http.Response r;
    try {
      r = await http
          .post(
            Uri.parse('${base}api.php?a=$action'),
            headers: {
              'Content-Type': 'application/json',
              'X-Lindy': '1',
              if (_cookies.isNotEmpty) 'Cookie': _cookies.entries.map((e) => '${e.key}=${e.value}').join('; '),
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 25));
    } catch (_) {
      throw _SyncError('LIndy Web gerade nicht erreichbar');
    }
    // Sitzungs-Cookie merken (http fasst mehrere Set-Cookie mit Komma zusammen)
    final sc = r.headers['set-cookie'];
    if (sc != null) {
      for (final m in RegExp(r'(?:^|[,;]\s*)(lindy|lindy_k)=([^;,\s]*)').allMatches(sc)) {
        final v = m.group(2)!;
        if (v.isEmpty || v == 'deleted') {
          _cookies.remove(m.group(1));
        } else {
          _cookies[m.group(1)!] = v;
        }
      }
      await _ss.write(key: 'sync_cookie', value: jsonEncode(_cookies));
    }
    Map<String, dynamic> j;
    try {
      j = (jsonDecode(utf8.decode(r.bodyBytes)) as Map).cast<String, dynamic>();
    } catch (_) {
      throw _SyncError('LIndy Web antwortet unerwartet (HTTP ${r.statusCode})');
    }
    if (j['ok'] != true) {
      if (j['code'] == 'login') throw _NeedLogin();
      throw _SyncError('${j['error'] ?? 'Fehler'}');
    }
    return j['data'];
  }

  static Future<void> _login() async {
    final c = await _creds();
    if (c == null) throw _SyncError('Passwort für den Sync fehlt');
    try {
      await _req('login', {'user': c.$1, 'pass': c.$2});
    } on _NeedLogin {
      throw _SyncError('Anmeldung bei LIndy Web ging nicht');
    }
  }

  static Future<Map<String, dynamic>> _get() async {
    dynamic d;
    try {
      d = await _req('store_get', {});
    } on _NeedLogin {
      _cookies.clear();
      await _login();
      d = await _req('store_get', {});
    }
    final data = d is Map ? d['data'] : null;
    return data is Map ? data.cast<String, dynamic>() : <String, dynamic>{};
  }

  // ---------------------------------------------------------------- Abgleich

  static Future<void> _sync() async {
    final p = await SharedPreferences.getInstance();
    final remote = await _get();
    final stamps = (remote['_t'] is Map) ? (remote['_t'] as Map).cast<String, dynamic>() : <String, dynamic>{};
    final first = !(p.getBool('sync_first') ?? false);
    final now = DateTime.now().millisecondsSinceEpoch;
    final push = <String, Object?>{};
    var gotNew = false;
    for (final a in areas) {
      final local = _local(p, a);
      final srv = remote[a];
      final st = (stamps[a] as num?)?.toInt() ?? 0;
      if (first) {
        // erster Abgleich: nichts geht verloren, beide Staende zusammen
        final merged = _merge(a, local, srv);
        if (!_same(merged, local)) {
          await _write(p, a, merged);
          gotNew = true;
        }
        if (merged != null && !_same(merged, srv)) push[a] = merged;
        await p.setInt('sync_s_$a', st);
        await p.setInt('sync_at_$a', now);
        continue;
      }
      final known = p.getInt('sync_s_$a') ?? 0; // Server-Stand beim letzten Abgleich
      final mod = p.getInt('sync_m_$a') ?? 0; // letzte Aenderung in der App
      final at = p.getInt('sync_at_$a') ?? 0; // letzter Abgleich dieses Bereichs
      final dirty = mod > at;
      if (st > known && (!dirty || st >= mod)) {
        // am Server neuer (z. B. im Web geaendert): uebernehmen
        if (!_same(srv, local)) {
          await _write(p, a, srv);
          gotNew = true;
        }
        await p.setInt('sync_s_$a', st);
        await p.setInt('sync_at_$a', now);
      } else if (dirty) {
        push[a] = local;
      }
    }
    if (push.isNotEmpty) {
      final r = await _req('store_put', {'set': push});
      final t = r is Map && r['t'] is Map ? (r['t'] as Map).cast<String, dynamic>() : <String, dynamic>{};
      for (final a in push.keys) {
        await p.setInt('sync_s_$a', (t[a] as num?)?.toInt() ?? now);
        await p.setInt('sync_at_$a', DateTime.now().millisecondsSinceEpoch);
      }
    }
    if (first) await p.setBool('sync_first', true);
    if (gotNew) pulled.value++;
    final n = DateTime.now();
    status.value = 'Abgeglichen um ${n.hour}:${n.minute.toString().padLeft(2, '0')}';
  }

  /// Stand eines Bereichs in der App (JSON-faehig, null = nichts da).
  static Object? _local(SharedPreferences p, String a) {
    Object? dec(String? s) {
      if (s == null) return null;
      try {
        return jsonDecode(s);
      } catch (_) {
        return null;
      }
    }

    return switch (a) {
      'grades' => dec(p.getString('grades_v1')),
      'saw' => p.getInt('grades_sa_weight'),
      'tasks' => dec(p.getString('myTasks')),
      'done' => p.getStringList('taskDone'),
      'plan' => dec(_st?.weekPlan ?? p.getString('weekPlan')),
      _ => null,
    };
  }

  static Future<void> _write(SharedPreferences p, String a, Object? v) async {
    switch (a) {
      case 'grades':
        await p.setString('grades_v1', jsonEncode(v is List ? v : const []));
        await Grades.reload();
      case 'saw':
        await p.setInt('grades_sa_weight', v is num ? v.toInt().clamp(1, 3) : 2);
        await Grades.reload();
      case 'tasks':
        await p.setString('myTasks', jsonEncode(v is List ? v : const []));
      case 'done':
        await p.setStringList('taskDone', v is List ? [for (final x in v) '$x'] : const []);
      case 'plan':
        final st = _st;
        final s = v is List && v.isNotEmpty ? jsonEncode(v) : null;
        if (st != null) {
          st.update(() => st.weekPlan = s);
        } else {
          s == null ? await p.remove('weekPlan') : await p.setString('weekPlan', s);
        }
    }
  }

  /// Erster Abgleich: App- und Server-Stand vereinigen.
  static Object? _merge(String a, Object? local, Object? srv) {
    if (local == null) return srv;
    if (srv == null) return local;
    List<Map<String, dynamic>> maps(Object? l) => l is List
        ? [
            for (final x in l)
              if (x is Map) x.cast<String, dynamic>(),
          ]
        : <Map<String, dynamic>>[];
    switch (a) {
      case 'grades':
        final out = maps(local).map((s) => Map<String, dynamic>.from(s)).toList();
        for (final s in maps(srv)) {
          final name = '${s['n']}'.toLowerCase();
          final i = out.indexWhere((x) => '${x['n']}'.toLowerCase() == name);
          if (i < 0) {
            out.add(s);
            continue;
          }
          final gl = maps(out[i]['g']);
          final keys = gl.map((g) => '${g['v']}|${g['k']}|${g['d']}|${g['x'] ?? ''}').toSet();
          for (final g in maps(s['g'])) {
            if (keys.add('${g['v']}|${g['k']}|${g['d']}|${g['x'] ?? ''}')) gl.add(g);
          }
          gl.sort((x, y) => '${x['d']}'.compareTo('${y['d']}'));
          out[i] = {...out[i], 'g': gl};
        }
        return out;
      case 'tasks':
        final out = maps(local);
        final ids = out.map((t) => '${t['id']}').toSet();
        for (final t in maps(srv)) {
          if (ids.add('${t['id']}')) out.add(t);
        }
        return out;
      case 'done':
        return {
          ...(local as List).map((x) => '$x'),
          ...(srv is List ? srv.map((x) => '$x') : const <String>[]),
        }.toList();
      case 'plan':
        final out = maps(local);
        final keys = out.map((s) => '${s['d']}|${s['h']}').toSet();
        for (final s in maps(srv)) {
          if (keys.add('${s['d']}|${s['h']}')) out.add(s);
        }
        return out;
      default:
        return local; // SA-Gewicht: der App-Wert bleibt
    }
  }

  static bool _same(Object? a, Object? b) => jsonEncode(a) == jsonEncode(b);
}

class _NeedLogin implements Exception {}

class _SyncError implements Exception {
  final String msg;
  _SyncError(this.msg);
}
