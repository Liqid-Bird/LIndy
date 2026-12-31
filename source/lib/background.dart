import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'api/indy_api.dart';
import 'fun/insights.dart';
import 'native.dart';
import 'settings.dart';
import 'version.dart';

/// Ein Platz-frei-Wecker: meldet sich, sobald in dieser Stunde ein Platz frei wird.
class Watch {
  final String date, teacher, label;
  final int hour, limit;
  const Watch(this.date, this.teacher, this.hour, this.limit, this.label);
  String get key => '$date|$teacher|$hour';
  Map<String, dynamic> toJson() => {'date': date, 'teacher': teacher, 'hour': hour, 'limit': limit, 'label': label};
  static Watch? fromJson(Object? o) {
    if (o is! Map) return null;
    final d = o['date'], t = o['teacher'];
    if (d is! String || t is! String) return null;
    return Watch(d, t, (o['hour'] as num?)?.toInt() ?? 0, (o['limit'] as num?)?.toInt() ?? 0, '${o['label'] ?? t}');
  }
}

/// Haelt den Hintergrund-Dienst (Android) auf dem Stand: Tokens, Wecker, Erinnerungen.
class BgSync {
  BgSync._();
  static IndyApi? _api;
  static AppSettings? _st;
  static List<Watch> _watches = [];
  static String _unsignedText = '';
  static Timer? _debounce;

  static List<Watch> get watches => List.unmodifiable(_watches);
  static bool watching(String key) => _watches.any((w) => w.key == key);

  /// Beim Start der Startseite aufrufen.
  static Future<void> init(IndyApi api, AppSettings st) async {
    _api = api;
    _st = st;
    final p = await SharedPreferences.getInstance();
    _unsignedText = p.getString('unsignedText') ?? '';
    try {
      final raw = jsonDecode(p.getString('watches') ?? '[]');
      _watches = (raw as List).map(Watch.fromJson).whereType<Watch>().toList();
    } catch (_) {
      _watches = [];
    }
    IndyApi.onTokens = (a, r) => schedulePush(logout: a == null);
    await resume();
  }

  /// App wieder im Vordergrund: erneuerte Tokens uebernehmen, ausgeloeste Wecker abgleichen.
  static Future<void> resume() async {
    final api = _api;
    if (api == null) return;
    final t = await LindyNative.takeTokens();
    if (t != null) await api.adoptTokens(t.$1, t.$2);
    final s = await LindyNative.bgStatus();
    final nw = s?['watches'];
    if (nw is List) {
      final today = ymd(DateTime.now());
      _watches = nw.map(Watch.fromJson).whereType<Watch>().where((w) => w.date.compareTo(today) >= 0).toList();
      await _saveWatches();
    }
    await push();
  }

  static Future<void> _saveWatches() async {
    final p = await SharedPreferences.getInstance();
    await p.setString('watches', jsonEncode([for (final w in _watches) w.toJson()]));
  }

  static Future<bool> toggleWatch(Watch w) async {
    final on = !watching(w.key);
    if (on) {
      _watches = [..._watches, w];
    } else {
      _watches = _watches.where((x) => x.key != w.key).toList();
    }
    await _saveWatches();
    await push();
    return on;
  }

  /// Text fuer die Freitags-Erinnerung aus der Statistik (offene Unterschriften pro Lehrer).
  static Future<void> updateUnsigned(Map<String, dynamic>? stats, Map<String, String> names) async {
    final open = logOf(stats).where((e) => e.g == 0).toList();
    final by = <String, int>{};
    for (final e in open) {
      for (final t in e.t) {
        by[t] = (by[t] ?? 0) + 1;
      }
    }
    final top = by.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final txt = open.isEmpty
        ? ''
        : '${open.length} ${open.length == 1 ? 'Stunde wartet' : 'Stunden warten'} noch auf eine Unterschrift: '
              '${top.take(4).map((e) => '${e.value}× ${names[e.key]?.isNotEmpty == true ? names[e.key] : e.key}').join(', ')}';
    if (txt == _unsignedText) return;
    _unsignedText = txt;
    final p = await SharedPreferences.getInstance();
    await p.setString('unsignedText', txt);
    schedulePush();
  }

  static void schedulePush({bool logout = false}) {
    _debounce?.cancel();
    if (logout) {
      push(logout: true);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 600), push);
  }

  static Future<void> push({bool logout = false}) async {
    final api = _api, st = _st;
    if (api == null || st == null) return;
    await LindyNative.bgConfig({
      'enabled': !logout,
      'logout': logout,
      'base': IndyApi.base,
      'access': api.accessToken,
      'refresh': api.refreshToken,
      'watches': [for (final w in _watches) w.toJson()],
      'remindTomorrow': st.remindTomorrow,
      'remindHour': st.remindHour,
      'remindUnsigned': st.remindUnsigned,
      'unsignedText': _unsignedText,
      'updateSource': st.updateSource,
      'updatePush': st.updatePush,
      'build': kLindyBuild,
    });
  }
}
