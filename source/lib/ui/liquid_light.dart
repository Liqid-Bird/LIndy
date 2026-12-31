import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart' show Ticker;

import 'fx_clock.dart' show fxIdle;

/// LiquidOS (3.6.3): Licht im Hintergrund, das durch das Glas scheint.
///
/// Ein Fragment-Shader (shaders/liquid_light.frag) zeichnet langsam fliessende Lichtseen und feine
/// Kaustik-Linien in den Farben des Hintergrunds. Er wird auf 1/5 der Bildschirmgroesse gerechnet und
/// weich hochgezogen (das Licht ist ohnehin weich) und laeuft mit etwa 30 Bildern pro Sekunde.
/// Liquid Glass (Leiste, Fenster) bricht dieses Licht – es "scheint durchs Glas".
/// Steht die App im Hintergrund oder ist die Seite verdeckt, laeuft nichts (Ticker ruht).
/// [animate] false: ein ruhendes Bild (Bewegung reduzieren).
class LiquidLight extends StatefulWidget {
  final bool dark;
  final Color c1, c2;
  final double amount;

  /// 0 aus, 1 Winter (kuehler, feine Eisfunken).
  final double winter;
  final bool animate;
  const LiquidLight({
    super.key,
    required this.dark,
    required this.c1,
    required this.c2,
    this.amount = 1,
    this.winter = 0,
    this.animate = true,
  });

  @override
  State<LiquidLight> createState() => _LiquidLightState();
}

class _LiquidLightState extends State<LiquidLight> with SingleTickerProviderStateMixin {
  static ui.FragmentProgram? _program;
  static Future<ui.FragmentProgram?>? _loading;
  static bool _failed = false;

  static Future<ui.FragmentProgram?> _load() =>
      _loading ??= ui.FragmentProgram.fromAsset('shaders/liquid_light.frag')
          .then<ui.FragmentProgram?>((p) => _program = p)
          .catchError((Object _) {
            // Shader fehlt oder laesst sich nicht laden: dann eben ohne Licht (kein Absturz)
            _failed = true;
            return null;
          });

  ui.FragmentShader? _shader;
  late final Ticker _ticker = createTicker(_tick);
  final _time = ValueNotifier<double>(0);
  // jeder Start an einer anderen Stelle des Lichts
  final double _offset = (DateTime.now().millisecondsSinceEpoch % 600000) / 1000.0;
  final Stopwatch _sw = Stopwatch()..start();
  Timer? _wake;
  bool _run = false;

  void _idleChanged() {
    if (fxIdle.value || !_run || !mounted) return;
    _sw.start();
    if (!_ticker.isActive) _ticker.start();
  }

  @override
  void initState() {
    super.initState();
    fxIdle.addListener(_idleChanged);
    _time.value = _offset;
    final p = _program;
    if (p != null) {
      _shader = p.fragmentShader();
    } else if (!_failed) {
      _load().then((p) {
        if (!mounted || p == null) return;
        setState(() => _shader = p.fragmentShader());
        _sync();
      });
    }
    _sync();
  }

  // 4.1.5: ein Bild zeichnen, dann ~33 ms schlafen (wie AuroraBackdrop). Der dauernd laufende Ticker
  // weckte die App bei jedem Vsync (120 Hz) und liess jedes Mal die ganze Szene samt Glas neu rastern,
  // obwohl sich das Licht nur 30-mal pro Sekunde aenderte.
  void _tick(Duration _) {
    _ticker.stop();
    if (!_run) return;
    _time.value = _offset + _sw.elapsedMicroseconds / 1e6;
    if (fxIdle.value) {
      _sw.stop(); // Ruhezustand: Licht bleibt stehen, kein weiteres Bild bis zur naechsten Beruehrung
      return;
    }
    _wake?.cancel();
    _wake = Timer(const Duration(milliseconds: 33), () {
      if (mounted && _run && !_ticker.isActive) _ticker.start();
    });
  }

  void _sync() {
    final run = widget.animate && _shader != null;
    if (run && !_run) {
      _run = true;
      if (!_ticker.isActive) _ticker.start();
    } else if (!run && _run) {
      _run = false;
      _wake?.cancel();
      if (_ticker.isActive) _ticker.stop();
    }
  }

  @override
  void didUpdateWidget(LiquidLight old) {
    super.didUpdateWidget(old);
    _sync();
  }

  @override
  void dispose() {
    fxIdle.removeListener(_idleChanged);
    _wake?.cancel();
    _ticker.dispose();
    _shader?.dispose();
    _time.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = _shader;
    if (s == null) return const SizedBox.expand();
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size.infinite,
          painter: _LightPainter(s, _time, widget.dark, widget.c1, widget.c2, widget.amount, widget.winter),
        ),
      ),
    );
  }
}

class _LightPainter extends CustomPainter {
  final ui.FragmentShader shader;
  final ValueListenable<double> time;
  final bool dark;
  final Color c1, c2;
  final double amount, winter;
  _LightPainter(this.shader, this.time, this.dark, this.c1, this.c2, this.amount, this.winter) : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    // klein rechnen (1/5), weich hochziehen: das Licht hat keine harten Kanten
    final w = math.max(16, (size.width / 5).round()), h = math.max(32, (size.height / 5).round());
    shader
      ..setFloat(0, c1.r)
      ..setFloat(1, c1.g)
      ..setFloat(2, c1.b)
      ..setFloat(3, 1)
      ..setFloat(4, c2.r)
      ..setFloat(5, c2.g)
      ..setFloat(6, c2.b)
      ..setFloat(7, 1)
      ..setFloat(8, w.toDouble())
      ..setFloat(9, h.toDouble())
      ..setFloat(10, time.value)
      ..setFloat(11, dark ? 1 : 0)
      ..setFloat(12, amount)
      ..setFloat(13, winter);
    final rec = ui.PictureRecorder();
    Canvas(rec).drawRect(Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()), Paint()..shader = shader);
    final pic = rec.endRecording();
    final img = pic.toImageSync(w, h);
    pic.dispose();
    canvas.drawImageRect(
      img,
      Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
      Offset.zero & size,
      Paint()
        ..filterQuality = FilterQuality.low
        ..blendMode = BlendMode.plus,
    );
    // das Bild bleibt fuer dieses Frame erhalten (der Canvas haelt es); nur unseren Griff freigeben
    img.dispose();
  }

  @override
  bool shouldRepaint(_LightPainter old) =>
      old.shader != shader ||
      old.dark != dark ||
      old.c1 != c1 ||
      old.c2 != c2 ||
      old.amount != amount ||
      old.winter != winter;
}
