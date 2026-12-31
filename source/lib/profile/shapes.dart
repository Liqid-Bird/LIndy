import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Formen fuer Fotos und Farbflaechen.
const clipShapes = ['rounded', 'circle', 'squircle', 'hexagon', 'diamond', 'star', 'heart'];
const clipNames = {
  'rounded': 'Abgerundet',
  'circle': 'Kreis',
  'squircle': 'Squircle',
  'hexagon': 'Sechseck',
  'diamond': 'Raute',
  'star': 'Stern',
  'heart': 'Herz',
};

/// Umriss einer Form in [r]. [radius] gilt fuer "abgerundet".
Path shapePath(String kind, Rect r, double radius) {
  switch (kind) {
    case 'circle':
      return Path()..addOval(r);
    case 'squircle':
      return Path()
        ..addRSuperellipse(RSuperellipse.fromRectAndRadius(r, Radius.circular(math.min(r.width, r.height) * 0.32)));
    case 'hexagon':
      final p = Path();
      for (var i = 0; i < 6; i++) {
        final a = math.pi / 3 * i - math.pi / 2;
        final pt = Offset(r.center.dx + r.width / 2 * math.cos(a), r.center.dy + r.height / 2 * math.sin(a));
        i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
      }
      return p..close();
    case 'diamond':
      return Path()
        ..moveTo(r.center.dx, r.top)
        ..lineTo(r.right, r.center.dy)
        ..lineTo(r.center.dx, r.bottom)
        ..lineTo(r.left, r.center.dy)
        ..close();
    case 'star':
      final p = Path();
      for (var i = 0; i < 10; i++) {
        final a = math.pi / 5 * i - math.pi / 2;
        final k = i.isEven ? 1.0 : 0.45;
        final pt = Offset(r.center.dx + r.width / 2 * k * math.cos(a), r.center.dy + r.height / 2 * k * math.sin(a));
        i == 0 ? p.moveTo(pt.dx, pt.dy) : p.lineTo(pt.dx, pt.dy);
      }
      return p..close();
    case 'heart':
      final w = r.width, h = r.height, x = r.left, y = r.top;
      return Path()
        ..moveTo(x + w / 2, y + h * 0.95)
        ..cubicTo(x - w * 0.1, y + h * 0.55, x + w * 0.05, y - h * 0.05, x + w / 2, y + h * 0.25)
        ..cubicTo(x + w * 0.95, y - h * 0.05, x + w * 1.1, y + h * 0.55, x + w / 2, y + h * 0.95)
        ..close();
    default:
      return Path()..addRSuperellipse(
        RSuperellipse.fromRectAndRadius(
          r,
          Radius.circular(math.max(0.0, math.min(radius, math.min(r.width, r.height) / 2))),
        ),
      );
  }
}

/// Clipper fuer [shapePath].
class ShapeClipper extends CustomClipper<Path> {
  final String kind;
  final double radius;
  const ShapeClipper(this.kind, this.radius);
  @override
  Path getClip(Size size) => shapePath(kind, Offset.zero & size, radius);
  @override
  bool shouldReclip(ShapeClipper old) => old.kind != kind || old.radius != radius;
}

/// Farbfilter fuer Fotos.
const photoFilters = ['none', 'bw', 'sepia', 'cool', 'warm', 'vivid', 'fade', 'contrast', 'invert'];
const photoFilterNames = {
  'none': 'Original',
  'bw': 'Schwarzweiß',
  'sepia': 'Sepia',
  'cool': 'Kühl',
  'warm': 'Warm',
  'vivid': 'Kräftig',
  'fade': 'Verblasst',
  'contrast': 'Kontrast',
  'invert': 'Negativ',
};

List<double>? photoFilterMatrix(String f) => switch (f) {
  'bw' => const [
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0.2126,
    0.7152,
    0.0722,
    0,
    0,
    0,
    0,
    0,
    1,
    0,
  ],
  'sepia' => const [0.393, 0.769, 0.189, 0, 0, 0.349, 0.686, 0.168, 0, 0, 0.272, 0.534, 0.131, 0, 0, 0, 0, 0, 1, 0],
  'cool' => const [0.9, 0, 0, 0, 0, 0, 1.0, 0, 0, 8, 0, 0, 1.15, 0, 24, 0, 0, 0, 1, 0],
  'warm' => const [1.15, 0, 0, 0, 18, 0, 1.02, 0, 0, 6, 0, 0, 0.85, 0, 0, 0, 0, 0, 1, 0],
  'vivid' => const [1.35, -0.2, -0.15, 0, 0, -0.15, 1.3, -0.15, 0, 0, -0.15, -0.2, 1.35, 0, 0, 0, 0, 0, 1, 0],
  'fade' => const [0.8, 0.1, 0.1, 0, 30, 0.1, 0.8, 0.1, 0, 30, 0.1, 0.1, 0.8, 0, 30, 0, 0, 0, 1, 0],
  'contrast' => const [1.4, 0, 0, 0, -50, 0, 1.4, 0, 0, -50, 0, 0, 1.4, 0, -50, 0, 0, 0, 1, 0],
  'invert' => const [-1, 0, 0, 0, 255, 0, -1, 0, 0, 255, 0, 0, -1, 0, 255, 0, 0, 0, 1, 0],
  _ => null,
};
