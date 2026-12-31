import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../native.dart';
import '../music.dart';

/// Zaehlt schnelle Taps (innerhalb von 2 Sekunden); beim fuenften geht's los.
class TapCounter {
  int _n = 0;
  DateTime _last = DateTime(2000);

  /// true beim [count]-ten Tap in Folge.
  bool tap({int count = 5}) {
    final now = DateTime.now();
    _n = now.difference(_last) < const Duration(milliseconds: 2000) ? _n + 1 : 1;
    _last = now;
    if (_n >= count) {
      _n = 0;
      return true;
    }
    return false;
  }
}

/// Spielt das Video im Vollbild in voller Laenge ab und schliesst danach von selbst.
/// 3.6: ueber Androids eigenen Player (LindyNative) statt video_player – die App braucht dafuer
/// keine Video-Bibliothek mehr (ExoPlayer faellt weg, die App wird kleiner). Ablauf wie vorher.
Future<void> openP5(BuildContext context, {String asset = 'assets/fx/p5.mp4'}) async {
  HapticFeedback.heavyImpact();
  MusicController.hush.value = true;
  try {
    await LindyNative.playVideo(asset);
  } finally {
    MusicController.hush.value = false;
  }
}
