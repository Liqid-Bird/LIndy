import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../settings.dart';
import '../ui/fx_clock.dart';

/// Bewegungen fuer Profil-Elemente.
const motionTypes = ['none', 'float', 'pulse', 'swing', 'bounce', 'heartbeat', 'tilt', 'spin', 'shake'];
const motionNames = {
  'none': 'Keine',
  'float': 'Schweben',
  'pulse': 'Pulsieren',
  'swing': 'Wackeln',
  'bounce': 'Hüpfen',
  'heartbeat': 'Herzschlag',
  'tilt': '3D-Kippen',
  'spin': 'Drehen',
  'shake': 'Zittern',
};

/// Laesst [child] dauerhaft in Bewegung; im Performance-Modus steht alles still.
class MotionFx extends StatefulWidget {
  final String type;
  final double speed;
  final Widget child;
  const MotionFx({super.key, required this.type, this.speed = 1, required this.child});
  @override
  State<MotionFx> createState() => _MotionFxState();
}

class _MotionFxState extends State<MotionFx> with SingleTickerProviderStateMixin {
  // Bewegung mit hoechstens 60 Bildern pro Sekunde; wacht nur dann auf (nicht bei jedem Vsync)
  late final FxLoop _t = FxLoop(vsync: this, duration: _dur, minMs: 16);
  FxLoop get _c => _t;
  bool _fx = true;

  Duration get _dur {
    final base = switch (widget.type) {
      'spin' => 8000,
      'float' => 3600,
      'tilt' => 5000,
      'shake' => 900,
      _ => 2400,
    };
    return Duration(milliseconds: (base / widget.speed.clamp(0.25, 3.0)).round());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _fx = SettingsScope.of(context).fx;
    _sync();
  }

  @override
  void didUpdateWidget(MotionFx old) {
    super.didUpdateWidget(old);
    if (old.type != widget.type || old.speed != widget.speed) {
      _c.duration = _dur;
      if (_c.isAnimating) _c.repeat();
    }
    _sync();
  }

  void _sync() {
    final run = _fx && widget.type != 'none';
    if (run && !_c.isAnimating) {
      _c.repeat();
    } else if (!run && _c.isAnimating) {
      _c.stop();
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _t.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == 'none') return widget.child;
    return AnimatedBuilder(
      animation: _t,
      // eigene Ebene: beim Bewegen wird der Inhalt nicht neu gezeichnet
      child: RepaintBoundary(child: widget.child),
      builder: (_, child) {
        final v = _t.value, two = 2 * math.pi;
        switch (widget.type) {
          case 'float':
            return Transform.translate(offset: Offset(0, math.sin(v * two) * 6), child: child);
          case 'pulse':
            return Transform.scale(scale: 1 + 0.05 * math.sin(v * two), child: child);
          case 'swing':
            return Transform.rotate(angle: math.sin(v * two) * 0.1, child: child);
          case 'bounce':
            return Transform.translate(offset: Offset(0, -math.sin(v * math.pi).abs() * 10), child: child);
          case 'heartbeat':
            double beat(double at) => math.exp(-math.pow((v - at) * 16, 2).toDouble());
            return Transform.scale(scale: 1 + 0.08 * math.max(beat(0.15), beat(0.35) * 0.8), child: child);
          case 'tilt':
            final m = Matrix4.identity()
              ..setEntry(3, 2, 0.0012)
              ..rotateY(math.sin(v * two) * 0.35)
              ..rotateX(math.cos(v * two) * 0.15);
            return Transform(transform: m, alignment: Alignment.center, child: child);
          case 'spin':
            return Transform.rotate(angle: v * two, child: child);
          case 'shake':
            return Transform.translate(
              offset: Offset(math.sin(v * two * 6) * 2, math.cos(v * two * 7) * 1.5),
              child: child,
            );
        }
        return child!;
      },
    );
  }
}
