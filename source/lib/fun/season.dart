import 'dart:math' as math;

import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/material.dart';

import '../settings.dart';
import '../ui/fx_clock.dart';
import 'weather.dart';

/// Schneezeit: Dezember bis 6. Jänner.
bool isSnowSeason([DateTime? d]) {
  final n = d ?? DateTime.now();
  return n.month == 12 || (n.month == 1 && n.day <= 6);
}

/// Liegt gerade Schnee auf den Glasplatten? Nur in der Schneezeit, mit Saison-Effekten,
/// nicht im OG-Modus und nur in Ausgewogen/Quality (im Performance-Modus bleibt das Glas schlicht).
/// 3.6.3: Die System-Designs (LiquidOS, One UI, HyperOS, Nothing) zeigen statt Schneehauben und
/// Schneefall dezente Saison-Akzente im Hintergrund (walls.dart / liquid_light.dart).
/// 4.1: auch in den System-Designs (Schalter "Wetter-Effekte"), dort dezenter bzw. bei Nothing in Pixeln;
/// mit "Echtes Wetter" nur, wenn es am Standort gerade schneit.
bool snowCapsOn(AppSettings st) => st.fx && shownWeather(st) == Wx.snow;

/// Stil von Schnee und Regen je Design: 0 klassisch (Standard/OG), 1 dezent, 2 Pixel (Nothing)
int weatherStyle(AppSettings st) => !st.liquidOs ? 0 : (st.skin == Skin.nothing ? 2 : 1);

/// Schneehaube um eine Karte legen, wenn gerade Schnee liegt (System-Designs).
Widget withSnowCap(AppSettings st, double radius, Widget card, {int seed = 0}) {
  if (!snowCapsOn(st)) return card;
  return Stack(
    clipBehavior: Clip.none,
    fit: StackFit.passthrough,
    children: [
      card,
      SnowCap.positioned(radius: radius, seed: seed, style: weatherStyle(st)),
    ],
  );
}

/// Wetter ueber der App: Schnee, Regen oder Nebel (4.1), je Design im eigenen Stil.
/// - Jahreszeit: Schnee von Dezember bis 6. Jaenner; echtes Wetter: was am Standort gerade faellt
/// - im Performance-Modus als sparsame Variante (weniger Teilchen, wenige Bilder pro Sekunde)
class SeasonOverlay extends StatefulWidget {
  const SeasonOverlay({super.key});
  @override
  State<SeasonOverlay> createState() => _SeasonOverlayState();
}

class _SeasonOverlayState extends State<SeasonOverlay> with SingleTickerProviderStateMixin {
  // wacht nur so oft auf, wie gezeichnet wird (statt bei jedem Vsync)
  late final FxLoop _t = FxLoop(vsync: this, duration: const Duration(seconds: 24), ignorePause: true);
  bool _on = false, _light = false, _dark = true;
  Wx _wx = Wx.none;
  int _style = 0;

  void _sync() {
    final st = SettingsScope.of(context);
    _wx = shownWeather(st);
    _on = _wx != Wx.none;
    _light = !st.fx; // Performance: sparsam
    _style = weatherStyle(st);
    _dark = Theme.of(context).brightness == Brightness.dark;
    // Performance: ~12 Bilder pro Sekunde reichen fuer langsamen Schnee und kosten fast nichts;
    // Nebel zieht so langsam, dass 10 Bilder pro Sekunde immer reichen
    _t.minMs = _wx == Wx.fog ? 100 : (_light ? 80 : 33);
    _t.duration = Duration(seconds: _wx == Wx.rain ? 6 : (_light ? 34 : 24));
    if (_on && !_t.isAnimating) {
      _t.repeat();
    } else if (!_on && _t.isAnimating) {
      _t.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_on) return const SizedBox.shrink();
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(
          painter: switch (_wx) {
            Wx.rain => _RainFall(_t, light: _light, style: _style, dark: _dark),
            Wx.fog => _Fog(_t, dark: _dark),
            _ => _SnowFall(_t, light: _light, style: _style, dark: _dark),
          },
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _SnowFall extends CustomPainter {
  final ValueListenable<double> t;
  final bool light, dark;
  final int style;
  _SnowFall(this.t, {this.light = false, this.style = 0, this.dark = true}) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..isAntiAlias = style != 2;
    final shade = Paint()..color = const Color(0x14000000);
    final v = t.value;
    // System-Designs dezenter: weniger und kleinere Flocken
    final n = style == 0 ? (light ? 22 : 46) : (light ? 12 : 24);
    final big = style == 0 ? 2.6 : 1.3;
    for (var i = 0; i < n; i++) {
      final h1 = ((i * 7919) % 1000) / 1000, h2 = ((i * 104729) % 1000) / 1000, h3 = ((i * 1299709) % 1000) / 1000;
      final speed = light ? 0.5 + h2 * 0.6 : 0.6 + h2 * 0.9;
      final f = (v * speed + h1) % 1;
      var x = size.width * h3 + math.sin((f * 3 + h1) * 2 * math.pi) * 14;
      var y = -10 + (size.height + 20) * f;
      final a = style == 0 ? 0.35 + 0.4 * h2 : 0.22 + 0.33 * h2;
      p.color = Colors.white.withValues(alpha: a);
      if (style == 2) {
        // Nothing: Pixel-Schnee, rastet auf ein 4-px-Raster ein
        x = (x / 4).floorToDouble() * 4;
        y = (y / 4).floorToDouble() * 4;
        final s = h2 > 0.6 ? 4.0 : 2.0;
        if (!dark) canvas.drawRect(Rect.fromLTWH(x + 0.8, y + 0.8, s, s), shade);
        canvas.drawRect(Rect.fromLTWH(x, y, s, s), p);
        continue;
      }
      final r = (style == 0 ? 1.2 : 0.9) + h2 * big;
      // auf hellem Hintergrund ein Hauch Schatten, sonst sind weisse Flocken unsichtbar
      if (!dark) canvas.drawCircle(Offset(x + 0.5, y + 0.8), r + 0.4, shade);
      canvas.drawCircle(Offset(x, y), r, p);
    }
  }

  @override
  bool shouldRepaint(_SnowFall old) => old.light != light || old.style != style || old.dark != dark;
}

/// Regen: feine, schraeg fallende Striche (Nothing: Punktreihen).
class _RainFall extends CustomPainter {
  final ValueListenable<double> t;
  final bool light, dark;
  final int style;
  _RainFall(this.t, {this.light = false, this.style = 0, this.dark = true}) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final base = dark ? Colors.white : const Color(0xFF5B6B80);
    final p = Paint()
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = style != 2;
    final n = style == 0 ? (light ? 26 : 54) : (light ? 16 : 34);
    const slant = 0.18; // leichter Wind
    for (var i = 0; i < n; i++) {
      final h1 = ((i * 7919) % 1000) / 1000, h2 = ((i * 104729) % 1000) / 1000, h3 = ((i * 1299709) % 1000) / 1000;
      final f = (t.value * (0.8 + h2 * 0.6) + h1) % 1;
      final len = 12 + h2 * 12;
      final y = -len + (size.height + 2 * len) * f;
      final x = size.width * (h3 * 1.2 - 0.1) + y * slant * -1 + size.height * slant * 0.5;
      p.color = base.withValues(alpha: (style == 0 ? 0.22 : 0.16) + 0.18 * h2);
      if (style == 2) {
        for (var k = 0; k < 3; k++) {
          final yy = ((y + k * 5) / 4).floorToDouble() * 4;
          canvas.drawRect(Rect.fromLTWH((x / 4).floorToDouble() * 4, yy, 2, 2), p);
        }
        continue;
      }
      canvas.drawLine(Offset(x, y), Offset(x - len * slant, y + len), p);
    }
  }

  @override
  bool shouldRepaint(_RainFall old) => old.light != light || old.style != style || old.dark != dark;
}

/// Nebel: zwei weiche Schleier ziehen langsam unten durchs Bild.
class _Fog extends CustomPainter {
  final ValueListenable<double> t;
  final bool dark;
  _Fog(this.t, {this.dark = true}) : super(repaint: t);

  @override
  void paint(Canvas canvas, Size size) {
    final c = dark ? const Color(0xFFB8C2CC) : Colors.white;
    for (var i = 0; i < 2; i++) {
      final ph = (t.value + i * 0.5) % 1;
      final cx = size.width * (-0.3 + 1.6 * ph);
      final cy = size.height * (0.62 + 0.14 * i);
      final r = size.width * 0.9;
      final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r);
      canvas.drawOval(
        Rect.fromCenter(center: Offset(cx, cy), width: r * 2, height: r * 0.9),
        Paint()
          ..shader = RadialGradient(
            colors: [
              c.withValues(alpha: dark ? 0.10 : 0.22),
              c.withValues(alpha: 0),
            ],
          ).createShader(rect),
      );
    }
  }

  @override
  bool shouldRepaint(_Fog old) => old.dark != dark;
}

/// Schneedecke auf der Oberkante einer Glasplatte (statisch, kostet nur einmal Zeichnen).
/// Gehoert in einen Stack ueber der Platte: [SnowCap.positioned] ragt [lift] Pixel ueber die Kante.
/// [radius] = Eckenradius der Platte, damit der Schnee der Rundung folgt.
class SnowCap extends StatelessWidget {
  static const double lift = 14;

  /// Fertig platziert fuer einen Stack mit clipBehavior: Clip.none.
  static Widget positioned({required double radius, int seed = 0, int style = 0}) => Positioned(
    top: -lift,
    left: 0,
    right: 0,
    bottom: 0,
    child: SnowCap(radius: radius, seed: seed, style: style),
  );

  final double radius;
  final int seed;

  /// 0 klassisch, 1 dezent (System-Designs), 2 Pixel (Nothing)
  final int style;
  const SnowCap({super.key, required this.radius, this.seed = 0, this.style = 0});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(painter: _SnowCapPainter(radius, seed, style), size: Size.infinite),
      ),
    );
  }
}

class _SnowCapPainter extends CustomPainter {
  final double radius;
  final int seed, style;
  const _SnowCapPainter(this.radius, this.seed, this.style);

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    // kleine Elemente (Chips, Knoepfe, Hinweise) bleiben ohne Schnee
    if (w < 140 || size.height - SnowCap.lift < 56) return;
    canvas.translate(0, SnowCap.lift); // y = 0 ist jetzt die Oberkante der Platte
    final r = math.min(radius, w / 2);
    final rnd = math.Random(seed * 31 + w.round());
    if (style == 2) return _pixels(canvas, w, r, rnd);
    if (style == 1) return _heaps(canvas, w, r, rnd);
    // Hoehe der Schneedecke: ein paar weiche Huegel, an den Ecken duenner (System-Designs flacher)
    final base = (w / 60).clamp(5.0, 9.0) * (style == 1 ? 0.7 : 1);
    final path = Path();
    // Start links: Schnee folgt der oberen linken Rundung ein Stueck
    final startX = r * 0.32;
    path.moveTo(startX, r * 0.32 + 1);
    // Oberkante der Schneedecke mit Huegeln
    final bumps = math.max(3, (w / 70).round());
    final seg = (w - 2 * startX) / bumps;
    var x = startX;
    for (var i = 0; i < bumps; i++) {
      final hgt = base * (0.75 + rnd.nextDouble() * 0.7);
      path.quadraticBezierTo(x + seg * 0.5, -hgt, x + seg, i == bumps - 1 ? r * 0.32 + 1 : -base * 0.25);
      x += seg;
    }
    // Unterkante: leicht unter der Glas-Oberkante, mit kleinen Tropfnasen
    final drips = <(double, double)>[];
    for (var i = 0; i < (style == 1 ? 1 : math.max(2, (w / 110).round())); i++) {
      drips.add((startX + 20 + rnd.nextDouble() * (w - 2 * startX - 40), 3 + rnd.nextDouble() * 5));
    }
    drips.sort((a, b) => b.$1.compareTo(a.$1));
    final under = 3.0;
    path.lineTo(w - startX, r * 0.32 + under);
    for (final d in drips) {
      path.lineTo(d.$1 + 5, under);
      path.quadraticBezierTo(d.$1, under + d.$2 * 2, d.$1 - 5, under);
    }
    path.lineTo(startX, r * 0.32 + under);
    path.close();

    // weicher Schatten unter dem Schnee, dann der Schnee selbst mit leichtem Verlauf
    canvas.drawPath(
      path.shift(const Offset(0, 1.5)),
      Paint()
        ..color = Colors.black.withValues(alpha: 0.12)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5),
    );
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white, const Color(0xFFE6F0FA)],
        ).createShader(Rect.fromLTWH(0, -base * 1.5, w, base * 2.5)),
    );
    // Glitzer
    final g = Paint()..color = Colors.white;
    for (var i = 0; i < (w / (style == 1 ? 60 : 30)).round(); i++) {
      final gx = startX + rnd.nextDouble() * (w - 2 * startX);
      canvas.drawCircle(
        Offset(gx, -base * 0.2 + rnd.nextDouble() * base * 0.6),
        0.6 + rnd.nextDouble() * 0.6,
        g..color = Colors.white.withValues(alpha: 0.6 + rnd.nextDouble() * 0.4),
      );
    }
  }

  /// 4.1.3 System-Designs: statt einer ganzen Schneedecke nur zwei, drei kleine Haufen auf der Kante
  void _heaps(Canvas canvas, double w, double r, math.Random rnd) {
    final a = r * 0.8 + 4, n = w > 260 ? 3 : 2, seg = (w - 2 * a) / n;
    final shadow = Paint()
      ..color = Colors.black.withValues(alpha: 0.10)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5);
    // alle Schatten in EINEN Pfad: ein Blur pro Karte statt je Haufen (Blur ist das Teure daran)
    final shadows = Path();
    final heaps = <(Path, Rect, Offset)>[];
    for (var i = 0; i < n; i++) {
      final hw = math.min(10 + rnd.nextDouble() * 14, seg / 2 - 4); // halbe Breite
      if (hw < 6) continue;
      final h = 3 + rnd.nextDouble() * 3.5; // Hoehe ueber der Kante
      // je ein Haufen pro Abschnitt, ganz auf dem geraden Stueck der Kante
      final cx = a + seg * i + hw + rnd.nextDouble() * (seg - 2 * hw);
      final path = Path()
        ..moveTo(cx - hw, 1)
        ..cubicTo(cx - hw * 0.8, -h * 0.55, cx - hw * 0.5, -h, cx, -h) // runde Kuppe
        ..cubicTo(cx + hw * 0.5, -h, cx + hw * 0.8, -h * 0.55, cx + hw, 1)
        ..close();
      shadows.addPath(path, const Offset(0, 1));
      final gx = cx - hw * 0.25 + rnd.nextDouble() * hw * 0.5;
      heaps.add((path, Rect.fromLTWH(cx - hw, -h, hw * 2, h + 1), Offset(gx, -h * 0.55)));
    }
    if (heaps.isEmpty) return;
    canvas.drawPath(shadows, shadow);
    final glint = Paint()..color = Colors.white;
    for (final (path, box, g) in heaps) {
      canvas.drawPath(
        path,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFE4EDF7)],
          ).createShader(box),
      );
      canvas.drawCircle(g, 0.7, glint); // Glitzer
    }
  }

  /// Nothing: kleine Schneehaufen aus Pixeln (4-px-Raster), zwei, drei pro Karte
  void _pixels(Canvas canvas, double w, double r, math.Random rnd) {
    final p = Paint()..isAntiAlias = false;
    final a = (r * 0.8 / 4).ceilToDouble() * 4, n = w > 260 ? 3 : 2, seg = (w - 2 * a) / n;
    final body = Path(), top = Path();
    for (var i = 0; i < n; i++) {
      final cells = math.min(4 + rnd.nextInt(5), (seg / 4).floor() - 1); // Breite in Pixeln zu 4 px
      if (cells < 3) continue;
      final x0 = ((a + seg * i + rnd.nextDouble() * (seg - cells * 4)) / 4).floorToDouble() * 4;
      final peak = 1 + rnd.nextInt(2);
      for (var c = 0; c < cells; c++) {
        final hgt = 1 + (peak * math.sin((c + 0.5) / cells * math.pi)).round(); // Mitte hoeher
        for (var k = 0; k < hgt; k++) {
          (k == hgt - 1 ? top : body).addRect(Rect.fromLTWH(x0 + c * 4, -4.0 * (k + 1) + 2, 3, 3));
        }
      }
    }
    // alle Pixel in zwei Pfaden (oberste Reihe etwas durchsichtiger) statt einzeln zu zeichnen
    canvas.drawPath(body, p..color = Colors.white.withValues(alpha: 0.95));
    canvas.drawPath(top, p..color = Colors.white.withValues(alpha: 0.75));
  }

  @override
  bool shouldRepaint(_SnowCapPainter old) => old.radius != radius || old.seed != seed || old.style != style;
}
