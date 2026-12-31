import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/widgets.dart';

import 'settings.dart';

/// Hintergrundmusik: Schleife, pausiert wenn die App im Hintergrund ist.
class MusicController with WidgetsBindingObserver {
  /// Kurz stumm (z. B. waehrend ein Video laeuft).
  static final hush = ValueNotifier<bool>(false);

  final AppSettings s;
  final AudioPlayer _p = AudioPlayer();
  String? _loaded;
  bool _foreground = true;

  MusicController(this.s) {
    WidgetsBinding.instance.addObserver(this);
    s.addListener(_sync);
    hush.addListener(_sync);
    _p.setReleaseMode(ReleaseMode.loop);
    _sync();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _foreground = state == AppLifecycleState.resumed;
    _sync();
  }

  Future<void> _sync() async {
    try {
      if (!(s.musicOn && _foreground) || hush.value) {
        await _p.pause();
        return;
      }
      final custom = s.musicMode == 1 && s.musicPath != null;
      final key = custom ? s.musicPath! : 'asset';
      await _p.setVolume(s.musicVolume);
      if (_loaded != key) {
        _loaded = key;
        await _p.play(custom ? DeviceFileSource(key) : AssetSource('music/bg_music.mp3'));
      } else if (_p.state != PlayerState.playing) {
        await _p.resume();
      }
    } catch (_) {}
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    s.removeListener(_sync);
    hush.removeListener(_sync);
    _p.dispose();
  }
}
