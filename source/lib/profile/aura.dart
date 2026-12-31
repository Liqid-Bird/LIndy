import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../settings.dart';
import '../ui/fx_clock.dart';

/// Leuchtende, animierte Aura um ein Element (hinter dem Element gezeichnet).
/// [rect] ist der Bereich des sichtbaren Inhalts innerhalb der Groesse, [radius] seine Ecken.
class Aura extends StatefulWidget {
  final String type;
  final Color color;
  final double strength;
  final Rect? rect;
  final double radius;
  final Path Function(Rect r)? shape;
  final Widget child;
  const Aura({
    super.key,
    required this.type,
    required this.color,
    this.strength = 1,
    this.rect,
    this.radius = 20,
    this.shape,
    required this.child,
  });

  @override
  State<Aura> createState() => _AuraState();
}

class _AuraState extends State<Aura> with SingleTickerProviderStateMixin {
  // wacht nur so oft auf, wie gezeichnet wird (statt bei jedem Vsync)
  late final FxLoop _t = FxLoop(vsync: this, duration: const Duration(seconds: 6));
  FxLoop get _c => _t;
  bool _fx = true;

  static bool _animated(String t) => t != 'none' && t != 'glow';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final st = SettingsScope.of(context);
    _fx = st.fx;
    _t.minMs = fxFrameMs(st.quality);
    _sync();
  }

  @override
  void didUpdateWidget(Aura old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final run = _fx && _animated(widget.type);
    if (run && !_c.isAnimating) {
      _c.repeat();
    } else if (!run && _c.isAnimating) {
      _c.stop();
      _c.value = 0.15;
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
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            // eigene Ebene: nur die Aura wird neu gezeichnet, nicht das ganze Profil
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _AuraPainter(
                  t: _t,
                  type: widget.type,
                  color: widget.color,
                  strength: widget.strength.clamp(0.2, 2.5).toDouble(),
                  rect: widget.rect,
                  radius: widget.radius,
                  shape: widget.shape,
                ),
              ),
            ),
          ),
        ),
        widget.child,
      ],
    );
  }
}

class _AuraPainter extends CustomPainter {
  final ValueListenable<double> t;
  final String type;
  final Color color;
  final double strength;
  final Rect? rect;
  final double radius;
  final Path Function(Rect r)? shape;
  _AuraPainter({
    required this.t,
    required this.type,
    required this.color,
    required this.strength,
    required this.rect,
    required this.radius,
    this.shape,
  }) : super(repaint: t);

  /// Umriss als Pfad (eigene Form oder abgerundetes Rechteck), um [inflate] vergroessert.
  Path _sp(Rect r, double inflate) {
    final s = shape;
    if (s != null) return s(r.inflate(inflate));
    return Path()..addRSuperellipse(_rr(r, inflate));
  }

  // Umfang als Pfad, fuer Punkte entlang des Randes (Funkeln, Orbit, Feuer)
  Path? _path;
  Rect? _pathFor;
  double _len = 0;
  ui.PathMetric? _metric;

  static const _rainbow = [
    Color(0xFFFF375F),
    Color(0xFFFF9F0A),
    Color(0xFFFFD60A),
    Color(0xFF30D158),
    Color(0xFF64D2FF),
    Color(0xFF5E5CE6),
    Color(0xFFBF5AF2),
    Color(0xFFFF375F),
  ];

  RSuperellipse _rr(Rect r, double inflate) {
    final rad = math.min(radius, math.min(r.width, r.height) / 2) + inflate;
    return RSuperellipse.fromRectAndRadius(r.inflate(inflate), Radius.circular(math.max(0.0, rad)));
  }

  Offset _onEdge(Rect r, double f) {
    if (_pathFor != r || _metric == null) {
      _path = _sp(r, 0);
      _pathFor = r;
      final m = _path!.computeMetrics().toList();
      _metric = m.isEmpty ? null : m.first;
      _len = _metric?.length ?? 0;
    }
    final m = _metric;
    if (m == null || _len == 0) return r.center;
    final tan = m.getTangentForOffset((f % 1) * _len);
    return tan?.position ?? r.center;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = rect ?? (Offset.zero & size);
    if (r.isEmpty) return;
    final v = t.value; // 0..1, wiederholt
    final s = strength;
    final big = math.max(r.width, r.height);
    final blurBase = (7 + big * 0.05).clamp(7.0, 22.0) * s;
    final p = Paint()..isAntiAlias = true;

    switch (type) {
      case 'glow':
        p
          ..color = color.withValues(alpha: (0.6 * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase);
        canvas.drawPath(_sp(r, 2), p);
        break;

      case 'pulse':
        final k = 0.5 + 0.5 * math.sin(v * 2 * math.pi * 3); // 3 Atemzuege pro Runde
        p
          ..color = color.withValues(alpha: ((0.3 + 0.45 * k) * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * (0.7 + 0.7 * k));
        canvas.drawPath(_sp(r, 2 + 6 * k * s), p);
        break;

      case 'rainbow':
        final shader = SweepGradient(
          colors: _rainbow,
          transform: GradientRotation(v * 2 * math.pi * 2),
        ).createShader(r.inflate(20));
        p
          ..shader = shader
          ..style = PaintingStyle.stroke
          ..strokeWidth = 7 * s
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 0.9);
        canvas.drawPath(_sp(r, 3), p);
        final core = Paint()
          ..shader = shader
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2 * s;
        canvas.drawPath(_sp(r, 2), core);
        break;

      case 'galaxy':
        final gsh = const SweepGradient(
          colors: [
            Color(0xFF6A00FF),
            Color(0xFFFF00C8),
            Color(0xFF2979FF),
            Color(0xFF00E5FF),
            Color(0xFFB388FF),
            Color(0xFF6A00FF),
          ],
        ).createShader(r.inflate(30));
        canvas.save();
        canvas.translate(r.center.dx, r.center.dy);
        canvas.rotate(v * 2 * math.pi);
        canvas.translate(-r.center.dx, -r.center.dy);
        p
          ..shader = gsh
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 1.2);
        canvas.drawPath(_sp(r, 5 * s), p);
        canvas.restore();
        final n = (12 + big / 25).clamp(12, 30).toInt();
        for (var i = 0; i < n; i++) {
          final h1 = ((i * 7919) % 1000) / 1000, h2 = ((i * 104729) % 1000) / 1000;
          final pos = _onEdge(r.inflate(10 * s), h1 + v * 0.05) + Offset((h2 - 0.5) * 18 * s, (h1 - 0.5) * 18 * s);
          final tw = 0.5 + 0.5 * math.sin(v * 2 * math.pi * (3 + i % 4) + i * 1.7);
          _star(canvas, pos, (1.5 + 3 * tw) * s, Colors.white.withValues(alpha: 0.3 + 0.7 * tw));
        }
        break;

      case 'neon':
        // Neonroehre: breites Leuchten + heller Kern, gelegentliches Flackern
        final fl = math.sin(v * 2 * math.pi * 23) > 0.93 || math.sin(v * 2 * math.pi * 7 + 1) > 0.985 ? 0.45 : 1.0;
        p
          ..color = color.withValues(alpha: (0.85 * fl).clamp(0.0, 1.0))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 9 * s
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 0.8);
        canvas.drawPath(_sp(r, 4), p);
        final core = Paint()
          ..color = Color.lerp(color, Colors.white, 0.65)!.withValues(alpha: fl)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4 * s;
        canvas.drawPath(_sp(r, 4), core);
        break;

      case 'fire':
        final warm = [color, const Color(0xFFFF6A00), const Color(0xFFFFC300)];
        // flackernde Grundglut
        final k = 0.5 + 0.25 * math.sin(v * 2 * math.pi * 9) + 0.25 * math.sin(v * 2 * math.pi * 14 + 2);
        p
          ..color = warm[1].withValues(alpha: ((0.45 + 0.25 * k) * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase);
        canvas.drawPath(_sp(r, 3 + 3 * k), p);
        // Flammenzungen entlang des Randes, nach oben ziehend
        final n = (10 + big / 18).clamp(10, 28).toInt();
        for (var i = 0; i < n; i++) {
          final f = i / n;
          final base = _onEdge(r, f);
          final ph = v * 2 * math.pi * 5 + i * 1.7;
          final lift = (0.5 + 0.5 * math.sin(ph)) * 14 * s;
          final c = warm[i % 3];
          final fp = Paint()
            ..color = c.withValues(alpha: (0.55 * s).clamp(0.0, 1.0))
            ..maskFilter = MaskFilter.blur(BlurStyle.normal, 6 * s);
          canvas.drawCircle(base.translate(0, -lift), (5 + 4 * math.sin(ph * 1.3).abs()) * s, fp);
        }
        // aufsteigende Funken
        for (var i = 0; i < 8; i++) {
          final f = ((v * 3 + i / 8) % 1);
          final x = r.left + r.width * ((i * 0.37 + 0.11) % 1);
          final y = r.bottom - f * (r.height + 40 * s);
          final sp = Paint()..color = const Color(0xFFFFD27A).withValues(alpha: (1 - f) * 0.9);
          canvas.drawCircle(Offset(x + math.sin(f * 9 + i) * 6, y), 1.8 * s, sp);
        }
        break;

      case 'sparkle':
        p
          ..color = color.withValues(alpha: (0.35 * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 0.8);
        canvas.drawPath(_sp(r, 2), p);
        final n = (8 + big / 30).clamp(8, 22).toInt();
        for (var i = 0; i < n; i++) {
          final f = (i / n + v * 0.25) % 1;
          final pos = _onEdge(r.inflate(6 * s), f);
          final tw = 0.5 + 0.5 * math.sin(v * 2 * math.pi * 6 + i * 2.3);
          _star(canvas, pos, (3 + 4 * tw) * s, Color.lerp(color, Colors.white, 0.6)!.withValues(alpha: tw));
        }
        break;

      case 'orbit':
        p
          ..color = color.withValues(alpha: (0.3 * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 0.7);
        canvas.drawPath(_sp(r, 2), p);
        // drei leuchtende Kugeln mit Schweif kreisen um das Element
        for (var k2 = 0; k2 < 3; k2++) {
          for (var tail = 0; tail < 7; tail++) {
            final f = v * 2 + k2 / 3 - tail * 0.012;
            final pos = _onEdge(r.inflate(8 * s), f);
            final a = (1 - tail / 7);
            final op = Paint()
              ..color = Color.lerp(color, Colors.white, 0.4)!.withValues(alpha: a * 0.9)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, (tail == 0 ? 3 : 5) * s);
            canvas.drawCircle(pos, (5 - tail * 0.5) * s, op);
          }
        }
        break;

      case 'snow':
        // kuehles Leuchten und Schneeflocken, die um das Element rieseln
        p
          ..color = Color.lerp(color, const Color(0xFFDFF4FF), 0.6)!.withValues(alpha: (0.4 * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase);
        canvas.drawPath(_sp(r, 3), p);
        final area = r.inflate(18 * s);
        final n = (14 + big / 14).clamp(14, 40).toInt();
        for (var i = 0; i < n; i++) {
          final h1 = ((i * 7919) % 1000) / 1000, h2 = ((i * 104729) % 1000) / 1000;
          final f = (v * (1 + h2) + h1) % 1;
          final x = area.left + area.width * h1 + math.sin(f * 2 * math.pi * 2 + i) * 6 * s;
          final y = area.top + area.height * f;
          final fp = Paint()..color = Colors.white.withValues(alpha: (0.9 * math.sin(f * math.pi)).clamp(0.0, 1.0));
          canvas.drawCircle(Offset(x, y), (1.2 + 2.2 * h2) * s, fp);
        }
        break;

      case 'blossom':
        // Bluetenblaetter, die sanft vorbeischweben
        p
          ..color = color.withValues(alpha: (0.35 * s).clamp(0.0, 1.0))
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, blurBase * 0.9);
        canvas.drawPath(_sp(r, 3), p);
        final area2 = r.inflate(20 * s);
        final n2 = (10 + big / 20).clamp(10, 26).toInt();
        for (var i = 0; i < n2; i++) {
          final h1 = ((i * 7919) % 1000) / 1000, h2 = ((i * 104729) % 1000) / 1000;
          final f = (v * (0.6 + h2) + h1) % 1;
          final x = area2.left + area2.width * ((h1 + f * 0.3) % 1);
          final y = area2.top + area2.height * f;
          final pc = Color.lerp(const Color(0xFFFFB7D5), Colors.white, h2 * 0.5)!;
          final pp = Paint()..color = pc.withValues(alpha: (0.95 * math.sin(f * math.pi)).clamp(0.0, 1.0));
          canvas.save();
          canvas.translate(x, y);
          canvas.rotate(f * 2 * math.pi * (h2 > 0.5 ? 1 : -1) + i);
          canvas.drawOval(Rect.fromCenter(center: Offset.zero, width: 7 * s, height: 4 * s), pp);
          canvas.restore();
        }
        break;
    }
  }

  void _star(Canvas c, Offset o, double r, Color col) {
    final path = Path()
      ..moveTo(o.dx, o.dy - r)
      ..quadraticBezierTo(o.dx, o.dy, o.dx + r, o.dy)
      ..quadraticBezierTo(o.dx, o.dy, o.dx, o.dy + r)
      ..quadraticBezierTo(o.dx, o.dy, o.dx - r, o.dy)
      ..quadraticBezierTo(o.dx, o.dy, o.dx, o.dy - r)
      ..close();
    c.drawPath(path, Paint()..color = col);
    c.drawCircle(
      o,
      r * 0.9,
      Paint()
        ..color = col.withValues(alpha: col.a * 0.35)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, r),
    );
  }

  @override
  bool shouldRepaint(_AuraPainter old) =>
      old.type != type ||
      old.color != color ||
      old.strength != strength ||
      old.rect != rect ||
      old.radius != radius ||
      old.shape != shape;
}
