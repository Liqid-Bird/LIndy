import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart' show PointerEvent;
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// true, solange gescrollt oder gewischt wird: Deko-Animationen (Hintergrund, Auren,
/// Rahmen, Schnee) halten kurz an, damit das Scrollen fluessig bleibt.
final fxPaused = ValueNotifier<bool>(false);

/// 4.2.3 Ruhezustand: true, wenn [FxIdle.after] lang niemand den Bildschirm beruehrt hat. Dann halten alle
/// Deko-Schleifen (Schnee/Regen, Licht im LiquidOS-Hintergrund, Profil-Effekte) an ihrer Stelle an und es wird
/// kein einziges Bild mehr gezeichnet - vorher rechnete z. B. der Schnee 30-mal pro Sekunde die ganze Szene
/// samt Glas neu, auch wenn das Handy nur dalag. Die naechste Beruehrung laesst sie nahtlos weiterlaufen.
final fxIdle = ValueNotifier<bool>(false);

class FxIdle {
  static const after = Duration(seconds: 20);
  static final Stopwatch _sw = Stopwatch()..start();
  static int _last = 0;
  static Timer? _t;

  /// Bei jeder Beruehrung, jedem Scrollen und beim Zurueckkommen in die App (billig: kein Timer je Ereignis).
  static void poke() {
    _last = _sw.elapsedMilliseconds;
    if (fxIdle.value) fxIdle.value = false;
    _t ??= Timer(after, _check);
  }

  static void _check() {
    _t = null;
    final left = after.inMilliseconds - (_sw.elapsedMilliseconds - _last);
    if (left > 0) {
      _t = Timer(Duration(milliseconds: left), _check);
    } else {
      fxIdle.value = true;
    }
  }
}

/// Bilder pro Sekunde fuer Deko-Effekte. Das Handy zeichnet sonst mit 120 Hz,
/// fuer leuchtende Raender und Wolken reichen 24 bis 30 Bilder.
int fxFrameMs(bool quality) => quality ? 33 : 42;

/// Gibt den Wert einer Animation hoechstens alle [minMs] Millisekunden weiter
/// (und gar nicht, solange [fxPaused] gesetzt ist). Fuer CustomPainter(repaint: ...).
class FxThrottle extends ChangeNotifier implements ValueListenable<double> {
  final Animation<double> src;
  int minMs;
  static final Stopwatch _sw = Stopwatch()..start();
  int _last = -100000;
  double _v;

  FxThrottle(this.src, {this.minMs = 33}) : _v = src.value {
    src.addListener(_on);
  }

  void _on() {
    final running = src.isAnimating;
    if (running) {
      if (fxPaused.value) return;
      final now = _sw.elapsedMilliseconds;
      if (now - _last < minMs) return;
      _last = now;
    }
    if (_v == src.value) return;
    _v = src.value;
    notifyListeners();
  }

  @override
  double get value => _v;

  @override
  void dispose() {
    src.removeListener(_on);
    super.dispose();
  }
}

/// Endlos-Schleife fuer Deko-Effekte (Auren, Rahmen, Verlaeufe, Schnee), die nur so oft
/// aufwacht, wie wirklich gezeichnet wird.
///
/// Ein AnimationController mit repeat() weckt die App bei JEDEM Vsync (120, 144 oder 165 Hz).
/// Dann wird jedes Mal die ganze Szene neu gerastert, inklusive aller Glas- und Blur-Flaechen,
/// auch wenn sich nur jedes vierte Bild etwas aendert. Diese Schleife zeichnet ein Bild und
/// schlaeft dann [minMs] ms: gleiches Aussehen, aber die GPU hat dazwischen Ruhe. Das hilft
/// besonders auf Handys mit sehr hoher Bildrate (z. B. Snapdragon 8 Elite) und spart Akku.
///
/// Gleiche Bedienung wie ein AnimationController ([repeat], [stop], [value], [duration],
/// [isAnimating]); der Ticker kommt vom State und pausiert in unsichtbaren Tabs automatisch.
class FxLoop extends ChangeNotifier implements ValueListenable<double> {
  FxLoop({required TickerProvider vsync, required Duration duration, this.minMs = 33, this.ignorePause = false})
    : _period = duration {
    _ticker = vsync.createTicker(_onTick);
    fxIdle.addListener(_idleChanged);
  }

  bool _asleep = false; // im Ruhezustand angehalten

  void _idleChanged() {
    if (fxIdle.value || !_asleep || !_running || _disposed) return;
    _asleep = false;
    _sw.start(); // Phase laeuft dort weiter, wo sie stand
    _arm(0);
  }

  late final Ticker _ticker;
  Duration _period;
  int minMs;

  /// laeuft auch beim Scrollen weiter (Schnee: beim Scrollen wird ohnehin jedes Bild neu gezeichnet,
  /// der Schnee kostet dann fast nichts extra)
  final bool ignorePause;
  final Stopwatch _sw = Stopwatch();
  double _base = 0, _v = 0;
  Timer? _wake;
  bool _running = false, _disposed = false;

  bool get isAnimating => _running;

  @override
  double get value => _v;

  set value(double v) {
    _base = v;
    _sw
      ..stop()
      ..reset();
    if (_running) _sw.start();
    _set(v);
  }

  set duration(Duration d) {
    if (d == _period) return;
    _base = _v; // Phase beibehalten
    _sw.reset();
    _period = d;
  }

  /// Startet die Schleife (an der aktuellen Stelle weiter).
  void repeat() {
    if (_disposed) return;
    _base = _v;
    _sw
      ..reset()
      ..start();
    _running = true;
    _arm(0);
  }

  void stop() {
    _running = false;
    _asleep = false;
    _wake?.cancel();
    if (_ticker.isActive) _ticker.stop();
    _sw.stop();
  }

  void _arm(int ms) {
    _wake?.cancel();
    if (ms <= 0) {
      if (!_ticker.isActive) _ticker.start();
      return;
    }
    _wake = Timer(Duration(milliseconds: ms), () {
      if (_running && !_disposed && !_ticker.isActive) _ticker.start();
    });
  }

  void _onTick(Duration _) {
    // genau ein Bild, dann schlafen statt bei jedem Vsync aufzuwachen
    _ticker.stop();
    if (!_running) return;
    if (ignorePause || !fxPaused.value) {
      final p = _period.inMicroseconds;
      _set(p <= 0 ? _v : (_base + _sw.elapsedMicroseconds / p) % 1.0);
    }
    if (fxIdle.value) {
      // Ruhezustand: kein naechstes Bild planen, bis wieder jemand den Bildschirm beruehrt
      _asleep = true;
      _sw.stop();
      return;
    }
    _arm(minMs);
  }

  void _set(double v) {
    if (v == _v) return;
    _v = v;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_disposed) return; // darf doppelt aufgerufen werden
    _disposed = true;
    _running = false;
    fxIdle.removeListener(_idleChanged);
    _wake?.cancel();
    _ticker.dispose();
    super.dispose();
  }
}

/// Setzt [fxPaused], solange irgendwo in der App gescrollt wird (plus kurz danach).
class FxScrollPause extends StatefulWidget {
  final Widget child;
  const FxScrollPause({super.key, required this.child});
  @override
  State<FxScrollPause> createState() => _FxScrollPauseState();
}

class _FxScrollPauseState extends State<FxScrollPause> with WidgetsBindingObserver {
  Timer? _resume;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    FxIdle.poke(); // Ruhezustand-Zaehler ab dem Start
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) FxIdle.poke();
  }

  void _touch(PointerEvent _) => FxIdle.poke();

  void _arm(int ms) {
    _resume?.cancel();
    _resume = Timer(Duration(milliseconds: ms), () => fxPaused.value = false);
  }

  bool _on(ScrollNotification n) {
    FxIdle.poke();
    if (n is ScrollStartNotification || n is ScrollUpdateNotification) {
      if (!fxPaused.value) fxPaused.value = true;
      _arm(1200); // Sicherheitsnetz, falls kein Ende gemeldet wird
    } else if (n is ScrollEndNotification) {
      _arm(250);
    }
    return false;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _resume?.cancel();
    fxPaused.value = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: _touch,
    onPointerMove: _touch,
    onPointerSignal: _touch,
    child: NotificationListener<ScrollNotification>(onNotification: _on, child: widget.child),
  );
}
