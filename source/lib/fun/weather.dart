import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../native.dart';
import '../settings.dart';
import 'season.dart' show isSnowSeason;

/// Wetter, das LIndy als Effekt zeigen kann.
enum Wx { none, snow, rain, fog }

/// Echtes Wetter am Standort (Open-Meteo, ohne Schluessel). Der Standort wird auf ~1 km gerundet
/// und nur fuer die Abfrage verwendet, nicht gespeichert.
class Weather {
  static final now = ValueNotifier<Wx>(Wx.none);

  /// Kurzer Stand fuer die Einstellungen ("Gerade: Schnee", "Standort fehlt" ...)
  static final status = ValueNotifier<String?>(null);
  static DateTime? _at;
  static bool _busy = false;

  static const _names = {Wx.none: 'kein Niederschlag', Wx.snow: 'Schnee', Wx.rain: 'Regen', Wx.fog: 'Nebel'};

  /// Letzten Stand laden (bis 3 h alt), damit der Effekt beim Start sofort passt.
  static Future<void> init() async {
    final p = await SharedPreferences.getInstance();
    final at = p.getInt('wxAt');
    if (at == null) return;
    final t = DateTime.fromMillisecondsSinceEpoch(at);
    if (DateTime.now().difference(t) > const Duration(hours: 3)) return;
    _at = t;
    now.value = Wx.values[(p.getInt('wx') ?? 0).clamp(0, Wx.values.length - 1)];
    status.value = 'Gerade: ${_names[now.value]}';
  }

  /// Wetter neu holen (hoechstens alle 30 min, ausser [force]). Aendert sich etwas, wird neu gezeichnet.
  static Future<void> refresh(AppSettings st, {bool force = false}) async {
    if (!st.weatherReal || !weatherOn(st) || _busy) return;
    final at = _at;
    if (!force && at != null && DateTime.now().difference(at) < const Duration(minutes: 30)) return;
    _busy = true;
    try {
      final loc = await LindyNative.location();
      if (loc == null) {
        status.value = 'Standort nicht freigegeben – es gilt die Jahreszeit';
        return;
      }
      String r2(double v) => v.toStringAsFixed(2);
      final r = await http
          .get(
            Uri.parse(
              'https://api.open-meteo.com/v1/forecast?latitude=${r2(loc.$1)}&longitude=${r2(loc.$2)}&current=weather_code',
            ),
          )
          .timeout(const Duration(seconds: 10));
      if (r.statusCode != 200) return;
      final code = ((jsonDecode(r.body) as Map)['current'] as Map)['weather_code'] as num;
      final wx = _map(code.toInt());
      _at = DateTime.now();
      status.value = 'Gerade: ${_names[wx]}';
      final p = await SharedPreferences.getInstance();
      await p.setInt('wx', wx.index);
      await p.setInt('wxAt', _at!.millisecondsSinceEpoch);
      if (wx != now.value) {
        now.value = wx;
        st.poke(); // Schneehauben auf den Karten folgen
      }
    } catch (_) {
      // offline: letzter Stand bleibt
    } finally {
      _busy = false;
    }
  }

  /// WMO-Wettercode -> Effekt
  static Wx _map(int c) {
    if (c == 45 || c == 48) return Wx.fog;
    if ((c >= 71 && c <= 77) || c == 85 || c == 86) return Wx.snow;
    if ((c >= 51 && c <= 67) || (c >= 80 && c <= 82) || c >= 95) return Wx.rain;
    return Wx.none;
  }
}

/// Wetter-Effekte an? Ein Schalter fuer alle Designs (beim ersten Start gefragt, siehe weather_ask.dart).
/// "Jahreszeit im Hintergrund" (seasonFx) ist davon getrennt: nur die Toenung der System-Hintergruende.
bool weatherOn(AppSettings st) => st.weatherFx;

/// Was LIndy gerade zeigt: nach Jahreszeit (Schnee Dez bis 6. Jan) oder echtes Wetter.
Wx shownWeather(AppSettings st) {
  if (!weatherOn(st)) return Wx.none;
  if (st.weatherReal && Weather.status.value != null && !Weather.status.value!.startsWith('Standort')) {
    return Weather.now.value;
  }
  return isSnowSeason() ? Wx.snow : Wx.none;
}
