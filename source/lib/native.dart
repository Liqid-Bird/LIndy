import 'dart:convert';
import 'dart:io' show Platform;

import 'package:flutter/services.dart';

import 'i18n.dart';

/// Bruecke zum Android-Teil (LindyNative.kt). Auf anderen Plattformen passiert nichts.
class LindyNative {
  LindyNative._();
  static const _ch = MethodChannel('lindy/native');

  /// Nicht Android (nur Testbuilds): Widgets, Wecker, Mitteilungen und APK-Updates gibt es dort nicht.
  static final bool ios = Platform.isIOS;

  static Future<T?> _call<T>(String m, [Object? args]) async {
    try {
      return await _ch.invokeMethod<T>(m, args);
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }

  /// Systemfarben (Material You, ab Android 12): Akzent, hell, zweiter, dritter Akzent, dunkel.
  static Future<List<int>?> systemColors() async {
    final l = await _call<List<dynamic>>('systemColors');
    if (l == null || l.isEmpty) return null;
    return [for (final v in l) (v as int) & 0xFFFFFFFF];
  }

  /// Bildwiederholrate begrenzen: 0 = Standard (bis 120 Hz), 60 = ruhige 60 Hz.
  static Future<void> setRefresh(int hz) => _call<bool>('setRefresh', {'hz': hz});

  static Future<bool> notifyAllowed() async => ios || (await _call<bool>('notifyAllowed') ?? false);
  static Future<bool> requestNotify() async => await _call<bool>('requestNotify') ?? false;
  static Future<void> testNotify() => _call<bool>('testNotify');

  /// Bildschirm anlassen (Vollbild-Countdown).
  static Future<void> keepScreenOn(bool on) => _call<bool>('keepOn', on);

  /// Pausen-Countdown als dauerhafte Benachrichtigung / Live-Update (Samsung Now Bar).
  static Future<void> pauseSet(Map<String, dynamic> cfg) => _call<bool>('pauseSet', jsonEncode(trJson(cfg)));

  /// Darf LIndy Live-Updates (Now Bar, Status-Chip) zeigen? null = Android zu alt.
  static Future<bool?> liveAllowed() => _call<bool>('liveAllowed');
  static Future<void> openLiveSettings() => _call<bool>('openLiveSettings');

  /// Link im Browser bzw. in der passenden App oeffnen.
  static Future<bool> openUrl(String url) async => await _call<bool>('openUrl', url) ?? false;

  /// Datei (aus cache/anhaenge) mit einer passenden App oeffnen
  static Future<bool> openFile(String path, String mime) async =>
      await _call<bool>('openFile', {'path': path, 'mime': mime}) ?? false;

  /// Video (Flutter-Asset) im Vollbild mit Ton abspielen; kommt zurueck, wenn es fertig ist.
  // NFC Handy an Handy (Teilen): 0 = kein NFC, 1 = aus, 2 = an
  static Future<int> nfcState() async => await _call<int>('nfcState') ?? 0;
  static Future<void> nfcSettings() => _call<bool>('nfcSettings');
  static Future<void> nfcSend(String text) => _call<bool>('nfcSend', text);
  static Future<void> nfcSendStop() => _call<bool>('nfcSendStop');
  static Future<int> nfcSent() async => await _call<int>('nfcSent') ?? 0;

  /// Wartet, bis das andere Handy dranhaelt; null = abgebrochen.
  static Future<String?> nfcReceive() => _call<String>('nfcReceive');
  static Future<void> nfcReceiveStop() => _call<bool>('nfcReceiveStop');

  static Future<bool> playVideo(String asset) async => await _call<bool>('playVideo', asset) ?? false;

  /// Ist LIndy von der Akku-Optimierung ausgenommen? (dann kommen Pushs puenktlich)
  static Future<bool> batteryFree() async => await _call<bool>('batteryFree') ?? true;
  static Future<void> requestBatteryFree() => _call<bool>('requestBatteryFree');

  /// Grober Standort (Breite, Laenge) fuer das Wetter, null ohne Freigabe oder ohne Fix.
  static Future<(double, double)?> location() async {
    final l = await _call<List<dynamic>>('location');
    if (l == null || l.length < 2) return null;
    return ((l[0] as num).toDouble(), (l[1] as num).toDouble());
  }

  /// Fragt nach dem groben Standort (Systemdialog). Ergebnis kommt beim Zurueckkehren in die App.
  static Future<bool> requestLocation() async => await _call<bool>('requestLocation') ?? false;

  /// Energiesparmodus des Handys an?
  static Future<bool> powerSave() async => await _call<bool>('powerSave') ?? false;

  /// Tagesuebersicht: Ein/Aus, Uhrzeit (Minuten ab Mitternacht) und vorgerechnete Tage.
  static Future<void> briefSet(Map<String, dynamic> cfg) => _call<bool>('briefSet', jsonEncode(trJson(cfg)));
  static Future<void> briefTest() => _call<bool>('briefTest');

  static Future<void> bgConfig(Map<String, dynamic> cfg) => _call<bool>('bgConfig', jsonEncode(cfg));
  static Future<void> bgRunNow() => _call<bool>('bgRunNow');

  /// Tokens, die der Hintergrund-Dienst erneuert hat (null = keine neuen).
  static Future<(String, String?)?> takeTokens() async {
    final s = await _call<String>('bgTakeTokens');
    if (s == null) return null;
    final m = jsonDecode(s);
    if (m is! Map || m['access'] is! String) return null;
    return (m['access'] as String, m['refresh'] as String?);
  }

  static Future<Map<String, dynamic>?> bgStatus() async {
    final s = await _call<String>('bgStatus');
    if (s == null) return null;
    final m = jsonDecode(s);
    return m is Map ? m.cast<String, dynamic>() : null;
  }

  static Future<bool> biometricAvailable() async => await _call<bool>('biometricAvailable') ?? false;

  /// Was das Handy zum Entsperren kann.
  static Future<LockCaps> lockCaps() async {
    final s = await _call<String>('lockCaps');
    if (s == null) return const LockCaps();
    final m = jsonDecode(s);
    if (m is! Map) return const LockCaps();
    return LockCaps(
      fingerprint: m['fingerprint'] == true,
      face: m['face'] == true,
      iris: m['iris'] == true,
      bio: m['bio'] == true,
      device: m['device'] == true,
    );
  }

  /// [mode] 'bio' = nur Fingerabdruck/Gesicht, 'device' = wie das Entsperren des Handys.
  static Future<bool> authenticate(String reason, {String mode = 'device'}) async =>
      await _call<bool>('authenticate', {'reason': reason, 'mode': mode}) ?? false;

  static Future<bool> canInstall() async => await _call<bool>('canInstall') ?? false;
  static Future<void> openInstallSettings() => _call<bool>('openInstallSettings');

  /// APK installieren (Android fragt zur Bestaetigung). "ok" oder Fehlertext.
  static Future<String> installApk(String path) async =>
      await _call<String>('installApk', {'path': path}) ?? 'Installieren geht nur auf Android.';
}

/// Entsperr-Moeglichkeiten des Handys.
class LockCaps {
  final bool fingerprint, face, iris, bio, device;
  const LockCaps({
    this.fingerprint = false,
    this.face = false,
    this.iris = false,
    this.bio = false,
    this.device = false,
  });

  /// z. B. "Fingerabdruck oder Gesicht"
  String get bioName {
    final l = [if (fingerprint) 'Fingerabdruck', if (face) 'Gesicht', if (iris) 'Iris'];
    if (l.isEmpty) return 'Biometrie';
    if (l.length == 1) return l.first;
    return '${l.sublist(0, l.length - 1).join(', ')} oder ${l.last}';
  }
}
