import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;

import 'anim.dart';
import 'glass.dart';

/// Pull-to-refresh als Glastropfen: beim Ziehen haengt ein Tropfen am oberen Rand und wird laenger,
/// ab der Schwelle reisst er ab und dreht sich als Ladekreis, am Ende zerplatzt er in kleine Tropfen.
/// Gleiche Bedienung wie RefreshIndicator; funktioniert mit Federn (iOS) und hartem Rand (One UI/Nothing).
class DropRefresh extends StatefulWidget {
  final Future<void> Function() onRefresh;
  final Widget child;
  const DropRefresh({super.key, required this.onRefresh, required this.child});
  @override
  State<DropRefresh> createState() => _DropRefreshState();
}

enum _Phase { idle, pull, busy, pop }

class _DropRefreshState extends State<DropRefresh> with TickerProviderStateMixin {
  static const _trigger = 90.0; // ab hier wird geladen
  double _pull = 0;
  _Phase _phase = _Phase.idle;
  bool _armedHaptic = false;
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
  late final AnimationController _back = AnimationController(vsync: this, duration: const Duration(milliseconds: 260))
    ..addListener(() => setState(() => _pull = _from * (1 - Curves.easeOutCubic.transform(_back.value))));
  late final AnimationController _burst = AnimationController(vsync: this, duration: const Duration(milliseconds: 420))
    ..addListener(() => setState(() {}));
  double _from = 0;

  @override
  void dispose() {
    _spin.dispose();
    _back.dispose();
    _burst.dispose();
    super.dispose();
  }

  void _setPull(double v) {
    final p = v.clamp(0.0, _trigger * 1.6);
    if (p >= _trigger && !_armedHaptic) {
      _armedHaptic = true;
      Haptic.select(); // Tropfen reisst ab
    } else if (p < _trigger) {
      _armedHaptic = false;
    }
    setState(() {
      _pull = p;
      if (_phase == _Phase.idle && p > 0) _phase = _Phase.pull;
    });
  }

  bool _on(ScrollNotification n) {
    if (n.depth != 0 || _phase == _Phase.busy || _phase == _Phase.pop) return false;
    if (n is OverscrollNotification && n.dragDetails != null && n.overscroll < 0 && n.metrics.extentBefore == 0) {
      // harter Rand (Clamping): Ueberzug sammeln
      _back.stop();
      _setPull(_pull - n.overscroll * 0.55);
    } else if (n is ScrollUpdateNotification) {
      if (n.metrics.pixels < 0 && n.dragDetails != null) {
        // Federn (Bouncing): wie weit ueber den Rand gezogen
        _back.stop();
        _setPull(-n.metrics.pixels * 0.9);
      } else if (_pull > 0 && n.dragDetails != null && (n.scrollDelta ?? 0) > 0) {
        _setPull(_pull - (n.scrollDelta ?? 0));
      }
    } else if (n is ScrollEndNotification || (n is UserScrollNotification && n.direction == ScrollDirection.idle)) {
      _release();
    }
    return false;
  }

  Future<void> _release() async {
    if (_phase != _Phase.pull) return;
    if (_pull < _trigger) {
      _from = _pull;
      _back.forward(from: 0).whenComplete(() {
        if (mounted && _phase == _Phase.pull) setState(() => _phase = _Phase.idle);
      });
      return;
    }
    setState(() {
      _phase = _Phase.busy;
      _pull = _trigger * 0.72;
    });
    _spin.repeat();
    try {
      await widget.onRefresh();
    } catch (_) {}
    if (!mounted) return;
    _spin.stop();
    setState(() => _phase = _Phase.pop);
    Haptic.ok(); // fertig: Tropfen zerplatzt
    await _burst.forward(from: 0);
    if (!mounted) return;
    setState(() {
      _phase = _Phase.idle;
      _pull = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final show = _phase != _Phase.idle && (_pull > 0 || _phase == _Phase.pop);
    return NotificationListener<ScrollNotification>(
      onNotification: _on,
      child: Stack(
        children: [
          widget.child,
          if (show)
            Positioned(
              top: MediaQuery.paddingOf(context).top,
              left: 0,
              right: 0,
              height: _trigger * 1.7,
              child: IgnorePointer(
                child: AnimatedBuilder(
                  animation: _spin,
                  builder: (_, _) => CustomPaint(
                    painter: DropPainter(
                      pull: _pull / _trigger,
                      busy: _phase == _Phase.busy,
                      burst: _phase == _Phase.pop ? _burst.value : 0,
                      spin: _spin.value,
                      color: accent,
                      on: on,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Zeichnet den Tropfen: [pull] 0..1.6 (1 = Schwelle), [burst] 0..1 zerplatzen.
class DropPainter extends CustomPainter {
  final double pull, burst, spin;
  final bool busy;
  final Color color, on;
  DropPainter({
    required this.pull,
    required this.busy,
    required this.burst,
    required this.spin,
    required this.color,
    required this.on,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final p = pull.clamp(0.0, 1.6);
    final r = 7 + 11 * p.clamp(0.0, 1.0); // Tropfen waechst bis zur Schwelle
    final detached = busy || burst > 0 || p >= 1;
    final cy = detached ? 34.0 + r * 0.4 : 8 + p * 34 + r;
    final center = Offset(cx, cy);

    if (burst > 0) {
      // zerplatzen: Tropfen blaeht kurz auf und verschwindet, kleine Tropfen fliegen weg
      final t = Curves.easeOutCubic.transform(burst);
      final a = (1 - t).clamp(0.0, 1.0);
      canvas.drawCircle(center, r * (1 + 0.6 * t), Paint()..color = color.withValues(alpha: 0.55 * a));
      for (var i = 0; i < 8; i++) {
        final ang = i / 8 * math.pi * 2 + 0.3;
        final d = r + 26 * t;
        canvas.drawCircle(
          center + Offset(math.cos(ang), math.sin(ang)) * d,
          3.2 * (1 - t * 0.7),
          Paint()..color = color.withValues(alpha: 0.8 * a),
        );
      }
      return;
    }

    final body = Path();
    if (!detached) {
      // Hals: vom oberen Rand zum Tropfen, wird beim Ziehen duenner
      final neck = (r * 0.9) * (1 - p * 0.75) + 1.5;
      body
        ..moveTo(cx - r * 1.4, 0)
        ..cubicTo(cx - neck, 6 + p * 8, cx - neck, cy - r * 0.9, cx - r * 0.98, cy - r * 0.25)
        ..arcToPoint(Offset(cx + r * 0.98, cy - r * 0.25), radius: Radius.circular(r), largeArc: true, clockwise: false)
        ..cubicTo(cx + neck, cy - r * 0.9, cx + neck, 6 + p * 8, cx + r * 1.4, 0)
        ..close();
    } else {
      body.addOval(Rect.fromCircle(center: center, radius: r));
    }
    // Glas-Tropfen: Akzent, oben heller, mit Glanzpunkt und weichem Schatten
    canvas.drawShadow(body, Colors.black.withValues(alpha: 0.5), 4, true);
    canvas.drawPath(
      body,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.55), color.withValues(alpha: 0.92)],
        ).createShader(Rect.fromLTWH(cx - r * 1.4, 0, r * 2.8, cy + r)),
    );
    canvas.drawPath(
      body,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..color = Colors.white.withValues(alpha: 0.45),
    );
    canvas.drawOval(
      Rect.fromCenter(center: center + Offset(-r * 0.32, -r * 0.38), width: r * 0.7, height: r * 0.42),
      Paint()..color = Colors.white.withValues(alpha: 0.55),
    );
    if (busy) {
      // Ladekreis im Tropfen
      final arc = Rect.fromCircle(center: center, radius: r * 0.55);
      canvas.drawArc(
        arc,
        spin * math.pi * 2,
        math.pi * 1.3,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round
          ..color = onAccent(color),
      );
    }
  }

  @override
  bool shouldRepaint(DropPainter o) =>
      o.pull != pull || o.busy != busy || o.burst != burst || o.spin != spin || o.color != color;
}
