import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart' hide Text;

import '../settings.dart';
import '../ui/fx_clock.dart';
import '../ui/ui.dart';
import 'aura.dart';
import 'profile_model.dart';
import '../i18n.dart';

/// Animierte Rahmen: liegen direkt auf der Kante eines Elements.
const frameTypes = [
  'none',
  'fire',
  'galaxy',
  'neon',
  'rainbow',
  'aurora',
  'electric',
  'gold',
  'ice',
  'lava',
  'plasma',
  'stardust',
  'marching',
  'heartbeat',
];
const frameNames = {
  'none': 'Ohne',
  'fire': 'Feuer',
  'galaxy': 'Galaxie',
  'neon': 'Neon',
  'rainbow': 'Regenbogen',
  'aurora': 'Nordlicht',
  'electric': 'Elektro',
  'gold': 'Gold',
  'ice': 'Eis',
  'lava': 'Lava',
  'plasma': 'Plasma',
  'stardust': 'Sternenstaub',
  'marching': 'Laufende Linie',
  'heartbeat': 'Herzschlag',
};

/// Rahmen, die die gewaehlte Farbe nutzen (die anderen haben feste Farben).
const frameUsesColor = {'neon', 'plasma', 'marching', 'heartbeat', 'electric', 'stardust'};

/// Pseudo-Zufall, stabil fuer gleiche Eingaben.
double _rnd(int a, int b) {
  var x = (a * 73856093) ^ (b * 19349663);
  x = (x ^ (x >> 13)) * 1274126177;
  return ((x ^ (x >> 16)) & 0xFFFF) / 0xFFFF;
}

/// Zeichnet einen animierten Rahmen ueber [child].
class FrameFx extends StatefulWidget {
  final String type;
  final Color color;
  final double width; // Faktor 0.5..2.5
  final double speed; // Faktor 0.25..3
  final Rect? rect;
  final double radius;
  final Path Function(Rect r)? shape; // eigene Form statt abgerundetem Rechteck
  final Widget child;
  const FrameFx({
    super.key,
    required this.type,
    required this.color,
    this.width = 1,
    this.speed = 1,
    this.rect,
    this.radius = 20,
    this.shape,
    required this.child,
  });

  @override
  State<FrameFx> createState() => _FrameFxState();
}

class _FrameFxState extends State<FrameFx> with SingleTickerProviderStateMixin {
  // wacht nur so oft auf, wie gezeichnet wird (statt bei jedem Vsync)
  late final FxLoop _t = FxLoop(vsync: this, duration: _dur);
  FxLoop get _c => _t;
  bool _fx = true;

  Duration get _dur => Duration(milliseconds: (6000 / widget.speed.clamp(0.25, 3.0)).round());

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final st = SettingsScope.of(context);
    _fx = st.fx;
    _t.minMs = fxFrameMs(st.quality);
    _sync();
  }

  @override
  void didUpdateWidget(FrameFx old) {
    super.didUpdateWidget(old);
    if (old.speed != widget.speed) {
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
      _c.value = 0.2;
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
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            // eigene Ebene: nur der Rahmen wird neu gezeichnet
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _FramePainter(
                  t: _t,
                  type: widget.type,
                  color: widget.color,
                  w: widget.width.clamp(0.4, 3.0).toDouble(),
                  rect: widget.rect,
                  radius: widget.radius,
                  shape: widget.shape,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FramePainter extends CustomPainter {
  final ValueListenable<double> t;
  final String type;
  final Color color;
  final double w;
  final Rect? rect;
  final double radius;
  final Path Function(Rect r)? shape;
  _FramePainter({
    required this.t,
    required this.type,
    required this.color,
    required this.w,
    required this.rect,
    required this.radius,
    this.shape,
  }) : super(repaint: t);

  /// Umriss (optional um [inflate] vergroessert).
  Path _outline(Rect r, [double inflate = 0]) {
    final s = shape;
    if (s != null) return s(r.inflate(inflate));
    return Path()..addRSuperellipse(_rr(r).inflate(inflate));
  }

  Rect? _for;
  ui.PathMetric? _m;
  Path? _path;

  static const _galaxy = [
    Color(0xFF6A00FF),
    Color(0xFFFF00C8),
    Color(0xFF2979FF),
    Color(0xFF00E5FF),
    Color(0xFFB388FF),
    Color(0xFF6A00FF),
  ];
  static const _aurora = [Color(0xFF00FFA3), Color(0xFF00C2FF), Color(0xFF7B61FF), Color(0xFF00FFA3)];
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
  static const _gold = [Color(0xFFB8860B), Color(0xFFFFD700), Color(0xFFFFF4C2), Color(0xFFDAA520), Color(0xFFB8860B)];

  RSuperellipse _rr(Rect r) => RSuperellipse.fromRectAndRadius(
    r,
    Radius.circular(math.max(0.0, math.min(radius, math.min(r.width, r.height) / 2))),
  );

  void _ensure(Rect r) {
    if (_for == r && _m != null) return;
    _for = r;
    _path = _outline(r);
    final ms = _path!.computeMetrics().toList();
    _m = ms.isEmpty ? null : ms.first;
  }

  Offset _at(double f) {
    final m = _m;
    if (m == null) return _for?.center ?? Offset.zero;
    return m.getTangentForOffset((f % 1) * m.length)?.position ?? _for!.center;
  }

  /// Teilstueck des Randes [from]..[from+len] (Anteile 0..1, darf ueber 1 laufen).
  Path _seg(double from, double len) {
    final m = _m!;
    final L = m.length;
    final a = (from % 1) * L, b = a + len * L;
    if (b <= L) return m.extractPath(a, b);
    return m.extractPath(a, L)..addPath(m.extractPath(0, b - L), Offset.zero);
  }

  Paint _stroke(double width, {Color? c, Shader? sh, double blur = 0}) {
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;
    if (sh != null) {
      p.shader = sh;
    } else {
      p.color = c ?? color;
    }
    if (blur > 0) p.maskFilter = MaskFilter.blur(BlurStyle.normal, blur);
    return p;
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
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = rect ?? (Offset.zero & size);
    if (r.width < 4 || r.height < 4) return;
    _ensure(r);
    if (_m == null) return;
    final v = t.value;
    final op = _path!;
    final c0 = r.center;
    final big = math.max(r.width, r.height);
    final two = 2 * math.pi;

    switch (type) {
      case 'fire':
        final flick = 0.75 + 0.25 * math.sin(v * two * 11) * math.sin(v * two * 7 + 1);
        final sweep = SweepGradient(
          colors: const [Color(0xFFFF2D00), Color(0xFFFF8A00), Color(0xFFFFD000), Color(0xFFFF5A00), Color(0xFFFF2D00)],
          transform: GradientRotation(v * two),
        ).createShader(r.inflate(10));
        canvas.drawPath(_outline(r, flick * 2 * w), _stroke(9 * w * flick, sh: sweep, blur: 9 * w));
        canvas.drawPath(op, _stroke(3 * w, sh: sweep));
        final n = (12 + big / 14).clamp(12, 40).toInt();
        for (var i = 0; i < n; i++) {
          final base = _at(i / n);
          final dir = base - c0;
          final len = dir.distance == 0 ? 1.0 : dir.distance;
          final out = Offset(dir.dx / len, dir.dy / len);
          final ph = v * two * 6 + i * 2.1;
          final lift = (0.4 + 0.6 * (0.5 + 0.5 * math.sin(ph))) * 12 * w;
          final pos = base + out * lift * 0.6 + Offset(0, -lift * 0.7);
          final col = [const Color(0xFFFF3D00), const Color(0xFFFF9100), const Color(0xFFFFEA00)][i % 3];
          canvas.drawCircle(
            pos,
            (3 + 3 * (0.5 + 0.5 * math.sin(ph * 1.7))) * w,
            Paint()
              ..color = col.withValues(alpha: 0.75)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, 4 * w),
          );
        }
        for (var i = 0; i < 10; i++) {
          final f = (v * 4 + _rnd(i, 3)) % 1;
          final x = r.left + r.width * _rnd(i, 7);
          final y = r.top - f * 30 * w;
          canvas.drawCircle(
            Offset(x + math.sin(f * 8 + i) * 4, y),
            1.6 * w,
            Paint()..color = const Color(0xFFFFD27A).withValues(alpha: (1 - f) * 0.9),
          );
        }
        break;

      case 'galaxy':
        final sh = SweepGradient(colors: _galaxy, transform: GradientRotation(v * two)).createShader(r.inflate(12));
        canvas.drawPath(op, _stroke(10 * w, sh: sh, blur: 11 * w));
        canvas.drawPath(op, _stroke(2.4 * w, sh: sh));
        // Nebel
        for (var i = 0; i < 7; i++) {
          final pos = _at(i / 7 + v * 0.15);
          final col = _galaxy[i % 5];
          canvas.drawCircle(
            pos,
            (10 + 6 * math.sin(v * two * 2 + i)) * w,
            Paint()
              ..color = col.withValues(alpha: 0.35)
              ..maskFilter = MaskFilter.blur(BlurStyle.normal, 12 * w),
          );
        }
        // Sterne
        for (var i = 0; i < 26; i++) {
          final pos = _at(_rnd(i, 1) + v * 0.05) + Offset((_rnd(i, 2) - 0.5) * 16 * w, (_rnd(i, 3) - 0.5) * 16 * w);
          final tw = 0.5 + 0.5 * math.sin(v * two * (3 + (i % 4)) + i * 1.3);
          _star(canvas, pos, (1.2 + 2.6 * tw) * w, Colors.white.withValues(alpha: 0.35 + 0.65 * tw));
        }
        break;

      case 'neon':
        final fl = math.sin(v * two * 23) > 0.94 || math.sin(v * two * 9 + 1) > 0.985 ? 0.4 : 1.0;
        canvas.drawPath(
          op,
          _stroke(
            8 * w,
            c: color.withValues(alpha: 0.9 * fl),
            blur: 8 * w,
          ),
        );
        canvas.drawPath(op, _stroke(2.4 * w, c: Color.lerp(color, Colors.white, 0.7)!.withValues(alpha: fl)));
        break;

      case 'rainbow':
        final sh = SweepGradient(
          colors: _rainbow,
          transform: GradientRotation(v * two * 2),
        ).createShader(r.inflate(12));
        canvas.drawPath(op, _stroke(8 * w, sh: sh, blur: 8 * w));
        canvas.drawPath(op, _stroke(2.6 * w, sh: sh));
        break;

      case 'aurora':
        final a = SweepGradient(colors: _aurora, transform: GradientRotation(v * two)).createShader(r.inflate(14));
        final b = SweepGradient(
          colors: _aurora.reversed.toList(),
          transform: GradientRotation(-v * two * 1.5),
        ).createShader(r.inflate(14));
        canvas.drawPath(_outline(r, 2 * w), _stroke(12 * w, sh: a, blur: 14 * w));
        canvas.drawPath(op, _stroke(6 * w, sh: b, blur: 6 * w));
        canvas.drawPath(op, _stroke(2 * w, sh: a));
        break;

      case 'electric':
        final bucket = (v * 6000 / 80).floor(); // ~12 neue Blitze pro Sekunde
        final m = _m!;
        final steps = math.max(12, (m.length / 9).round());
        for (var bolt = 0; bolt < 2; bolt++) {
          final path = Path();
          for (var i = 0; i <= steps; i++) {
            final f = i / steps;
            final base = _at(f);
            final dir = base - c0;
            final len = dir.distance == 0 ? 1.0 : dir.distance;
            final j = (_rnd(bucket * 7 + bolt, i) - 0.5) * 7 * w;
            final p = base + Offset(dir.dx / len, dir.dy / len) * j;
            i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
          }
          path.close();
          canvas.drawPath(path, _stroke(5 * w, c: color.withValues(alpha: 0.7), blur: 6 * w));
          canvas.drawPath(path, _stroke(1.4 * w, c: Colors.white.withValues(alpha: bolt == 0 ? 1 : 0.6)));
        }
        break;

      case 'gold':
        final sh = LinearGradient(colors: _gold, begin: Alignment.topLeft, end: Alignment.bottomRight).createShader(r);
        canvas.drawPath(op, _stroke(4 * w, sh: sh));
        canvas.drawPath(op, _stroke(7 * w, c: const Color(0xFFFFC400).withValues(alpha: 0.35), blur: 7 * w));
        final shine = _seg(v, 0.16);
        canvas.drawPath(shine, _stroke(6 * w, c: const Color(0xFFFFF8D6).withValues(alpha: 0.9), blur: 5 * w));
        canvas.drawPath(shine, _stroke(2 * w, c: Colors.white));
        for (var i = 0; i < 6; i++) {
          final tw = math.max(0.0, math.sin(v * two * 3 + i * 2.2));
          if (tw > 0.05) _star(canvas, _at(_rnd(i, 9)), (2 + 4 * tw) * w, Colors.white.withValues(alpha: tw));
        }
        break;

      case 'ice':
        final sh = LinearGradient(
          colors: const [Color(0xFFFFFFFF), Color(0xFF8FD3FF), Color(0xFFE0F7FF), Color(0xFF5AB8FF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          transform: GradientRotation(v * two),
        ).createShader(r);
        canvas.drawPath(op, _stroke(8 * w, c: const Color(0xFF8FD3FF).withValues(alpha: 0.55), blur: 9 * w));
        canvas.drawPath(op, _stroke(2.6 * w, sh: sh));
        for (var i = 0; i < 14; i++) {
          final tw = 0.5 + 0.5 * math.sin(v * two * 2 + i * 1.9);
          _star(canvas, _at(_rnd(i, 4)), (1.5 + 3 * tw) * w, const Color(0xFFE8FBFF).withValues(alpha: 0.4 + 0.6 * tw));
        }
        break;

      case 'lava':
        canvas.drawPath(op, _stroke(10 * w, c: const Color(0xFFFF3D00).withValues(alpha: 0.5), blur: 10 * w));
        canvas.drawPath(op, _stroke(5 * w, c: const Color(0xFF7A0A00)));
        for (var i = 0; i < 9; i++) {
          final f = i / 9 + v * 0.35;
          final seg = _seg(f, 0.03 + 0.03 * (0.5 + 0.5 * math.sin(v * two * 2 + i)));
          canvas.drawPath(seg, _stroke(5 * w, c: const Color(0xFFFF9100), blur: 3 * w));
          canvas.drawPath(seg, _stroke(2 * w, c: const Color(0xFFFFEA00)));
        }
        break;

      case 'plasma':
        final hsv = HSVColor.fromColor(color);
        final c2 = hsv.withHue((hsv.hue + 150) % 360).toColor();
        final sh = SweepGradient(
          colors: [color, c2, color, c2, color],
          transform: GradientRotation(v * two * 3),
        ).createShader(r.inflate(12));
        canvas.drawPath(op, _stroke(9 * w, sh: sh, blur: 9 * w));
        canvas.drawPath(op, _stroke(2.4 * w, sh: sh));
        break;

      case 'stardust':
        canvas.drawPath(op, _stroke(1.2 * w, c: color.withValues(alpha: 0.35)));
        for (var k = 0; k < 3; k++) {
          for (var tail = 0; tail < 10; tail++) {
            final pos = _at(v * 2 + k / 3 - tail * 0.01);
            canvas.drawCircle(
              pos,
              (3.6 - tail * 0.3) * w,
              Paint()
                ..color = Color.lerp(color, Colors.white, 0.5)!.withValues(alpha: (1 - tail / 10) * 0.95)
                ..maskFilter = MaskFilter.blur(BlurStyle.normal, (tail == 0 ? 2 : 4) * w),
            );
          }
        }
        for (var i = 0; i < 30; i++) {
          final f = _rnd(i, 5) + v * (0.1 + 0.2 * _rnd(i, 6));
          final pos = _at(f) + Offset((_rnd(i, 8) - 0.5) * 10 * w, (_rnd(i, 9) - 0.5) * 10 * w);
          final tw = 0.5 + 0.5 * math.sin(v * two * 4 + i);
          canvas.drawCircle(pos, 1.1 * w, Paint()..color = Colors.white.withValues(alpha: 0.3 + 0.7 * tw));
        }
        break;

      case 'marching':
        final m = _m!;
        final dash = 10 * w, gap = 7 * w;
        var d = (v * m.length * 0.5) % (dash + gap);
        canvas.drawPath(op, _stroke(5 * w, c: color.withValues(alpha: 0.35), blur: 5 * w));
        final p = _stroke(2.4 * w, c: color);
        d -= dash + gap;
        while (d < m.length) {
          final a = math.max(0.0, d), b = math.min(m.length, d + dash);
          if (b > a) canvas.drawPath(m.extractPath(a, b), p);
          d += dash + gap;
        }
        break;

      case 'heartbeat':
        // zwei schnelle Schlaege, dann Pause
        final ph = (v * 4) % 1;
        double beat(double x, double at) => math.exp(-math.pow((x - at) * 18, 2).toDouble());
        final k = math.max(beat(ph, 0.1), beat(ph, 0.3) * 0.8);
        canvas.drawPath(
          _outline(r, k * 4 * w),
          _stroke(
            (4 + 8 * k) * w,
            c: color.withValues(alpha: 0.4 + 0.5 * k),
            blur: (5 + 10 * k) * w,
          ),
        );
        canvas.drawPath(op, _stroke(2.4 * w, c: Color.lerp(color, Colors.white, 0.3 + 0.4 * k)!));
        break;
    }
  }

  @override
  bool shouldRepaint(_FramePainter old) =>
      old.type != type ||
      old.color != color ||
      old.w != w ||
      old.rect != rect ||
      old.radius != radius ||
      old.shape != shape;
}

// ===================================================================
//  Auswahl mit Live-Vorschau
// ===================================================================

Widget _previewTile({required bool selected, required String label, required Widget fx, required VoidCallback onTap}) {
  return Pressable(
    scale: 0.94,
    onTap: onTap,
    child: SizedBox(
      width: 104,
      height: 92,
      child: Column(
        children: [
          SizedBox(width: 92, height: 60, child: Center(child: fx)),
          const SizedBox(height: 6),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w900 : FontWeight.w600,
              color: selected ? accent : null,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _sample(bool selected) => Container(
  width: 76,
  height: 46,
  decoration: ShapeDecoration(
    color: Colors.black.withValues(alpha: 0.35),
    shape: RoundedSuperellipseBorder(
      borderRadius: BorderRadius.circular(14),
      side: selected ? BorderSide(color: Colors.white, width: 2) : BorderSide.none,
    ),
  ),
);

/// Rahmen auswaehlen (mit animierter Vorschau). Liefert den Typ oder null bei Abbruch.
Future<String?> pickFrame(
  BuildContext context, {
  String current = 'none',
  Color? color,
  String title = 'Rahmen wählen',
}) {
  final col = color ?? accent;
  return showGlassSheet<String>(
    context,
    Builder(
      builder: (ctx) => Wrap(
        alignment: WrapAlignment.center,
        spacing: 6,
        runSpacing: 10,
        children: [
          for (final f in frameTypes)
            _previewTile(
              selected: f == current,
              label: frameNames[f]!,
              onTap: () => Navigator.pop(ctx, f),
              fx: FrameFx(type: f, color: col, radius: 14, child: _sample(f == current)),
            ),
        ],
      ),
    ),
    title: title,
  );
}

/// Aura auswaehlen (mit animierter Vorschau).
Future<String?> pickAura(BuildContext context, {String current = 'none', Color? color}) {
  final col = color ?? accent;
  return showGlassSheet<String>(
    context,
    Builder(
      builder: (ctx) => Wrap(
        alignment: WrapAlignment.center,
        spacing: 6,
        runSpacing: 10,
        children: [
          for (final a in auraTypes)
            _previewTile(
              selected: a == current,
              label: auraNames[a]!,
              onTap: () => Navigator.pop(ctx, a),
              fx: Aura(type: a, color: col, radius: 14, strength: 0.8, child: _sample(a == current)),
            ),
        ],
      ),
    ),
    title: 'Aura wählen',
  );
}
