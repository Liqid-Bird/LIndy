import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../settings.dart';
import '../ui/fx_clock.dart';
import '../ui/ui.dart';
import 'aura.dart';
import 'frame.dart';
import 'motion.dart';
import 'profile_model.dart';
import 'shapes.dart';
import '../i18n.dart';

/// Baut den Inhalt eines eingebauten Elements (Name, Ring, ...) in natuerlicher Groesse.
typedef BuiltInBuilder = Widget Function(BuildContext context, PItem item);

/// Breite der Leinwand in Einheiten.
const double kCanvasUnits = 400;

Color? _c(Object? v) => v is num ? Color(v.toInt()) : null;
double _d(Object? v, double f) => v is num ? v.toDouble() : f;

/// Ein Element, fertig gezeichnet in seiner Box (ohne Position).
class PItemView extends StatelessWidget {
  final PItem item;
  final double scale; // Pixel pro Einheit
  final BuiltInBuilder builtIn;
  final bool editing;
  final bool motion; // Bewegung abspielen (im Editor nicht fuer das ausgewaehlte Element)
  const PItemView({
    super.key,
    required this.item,
    required this.scale,
    required this.builtIn,
    this.editing = false,
    this.motion = true,
  });

  @override
  Widget build(BuildContext context) {
    final info = kindInfo[item.kind] ?? kindInfo['text']!;
    final p = item.p;
    final bw = item.w * scale, bh = item.h * scale;
    Widget content;
    Rect? fxRect; // Bereich fuer Aura und Rahmen (null = ganze Box)
    var fxR = _d(p['radius'], info.radius) * scale;
    Path Function(Rect)? fxShape;

    if (info.fill) {
      final clip = '${p['clip'] ?? 'rounded'}';
      final r = math.min(_d(p['radius'], info.radius) * scale, math.min(bw, bh) / 2);
      fxR = r;
      if (clip != 'rounded' && item.kind != 'glass') fxShape = (rect) => shapePath(clip, rect, r);
      content = _fill(context, bw, bh, r, clip);
    } else if (!info.builtIn) {
      content = _textLike(context);
      fxR = item.kind == 'emoji' ? math.min(bw, bh) / 2 : 18 * scale;
    } else {
      // eingebautes Element: natuerliche Groesse, proportional skaliert
      final nat = naturalOf(item);
      final k = math.min(bw / nat.w, bh / nat.h);
      final cw = nat.w * k, ch = nat.h * k;
      fxRect = Rect.fromLTWH((bw - cw) / 2, (bh - ch) / 2, cw, ch);
      fxR = info.radius * k;
      content = FittedBox(
        fit: BoxFit.contain,
        child: SizedBox(width: nat.w, height: nat.h, child: builtIn(context, item)),
      );
    }
    if (p['flip'] == true) {
      content = Transform(transform: Matrix4.diagonal3Values(-1, 1, 1), alignment: Alignment.center, child: content);
    }
    if (editing) content = IgnorePointer(child: content);
    Widget w = SizedBox(width: bw, height: bh, child: content);

    // Schatten unter Flaechen und eingebauten Elementen (Text/Emoji: Schrift-Schatten)
    if (p['shadow'] == true && (info.fill || info.builtIn)) {
      final st = _d(p['shadowS'], 1);
      final rr = fxRect ?? Rect.fromLTWH(0, 0, bw, bh);
      w = Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned.fromRect(
            rect: rr.translate(0, 6 * st * scale),
            child: IgnorePointer(child: CustomPaint(painter: _ShadowPainter(fxShape, fxR, st * scale))),
          ),
          w,
        ],
      );
    }

    final frame = '${p['frame'] ?? 'none'}';
    if (frame != 'none') {
      w = FrameFx(
        type: frame,
        color: _c(p['frameColor']) ?? accent,
        width: _d(p['frameW'], 1) * math.max(0.6, scale),
        speed: _d(p['frameSpeed'], 1),
        rect: fxRect,
        radius: fxR,
        shape: fxShape,
        child: w,
      );
    }
    if (item.aura != 'none') {
      w = Aura(
        type: item.aura,
        color: _c(item.auraColor) ?? accent,
        strength: item.auraStrength,
        rect: fxRect,
        radius: fxR,
        shape: fxShape,
        child: w,
      );
    }
    if (item.rot != 0) w = Transform.rotate(angle: item.rot, child: w);
    final mo = '${p['motion'] ?? 'none'}';
    if (motion && mo != 'none') w = MotionFx(type: mo, speed: _d(p['motionSpeed'], 1), child: w);
    if (item.opacity < 1) w = Opacity(opacity: item.opacity, child: w);
    return w;
  }

  Widget _fill(BuildContext context, double bw, double bh, double r, String clip) {
    final p = item.p;
    final br = BorderRadius.circular(r);
    Widget clipped(Widget child) => clip == 'rounded'
        ? ClipRSuperellipse(borderRadius: br, child: child)
        : ClipPath(clipper: ShapeClipper(clip, r), child: child);
    switch (item.kind) {
      case 'photo':
        final path = p['path'] as String?;
        final dpr = MediaQuery.devicePixelRatioOf(context);
        final placeholder = clipped(
          const ColoredBox(
            color: Colors.black26,
            child: Center(child: Icon(AppIcons.photo, color: Colors.white70)),
          ),
        );
        if (path == null || !File(path).existsSync()) return placeholder;
        Widget img = CroppedImage(
          path: path,
          zoom: _d(p['zoom'], 1),
          ax: _d(p['ax'], 0),
          ay: _d(p['ay'], 0),
          cacheWidth: math.min(2048, (math.max(bw, bh) * dpr * _d(p['zoom'], 1)).round()),
          error: const ColoredBox(color: Colors.black26),
        );
        final m = photoFilterMatrix('${p['filter'] ?? 'none'}');
        if (m != null) img = ColorFiltered(colorFilter: ColorFilter.matrix(m), child: img);
        img = clipped(img);
        if (p['border'] == true) {
          final bc = _c(p['borderColor']) ?? Colors.white;
          img = Stack(
            fit: StackFit.expand,
            children: [
              img,
              IgnorePointer(child: CustomPaint(painter: _OutlinePainter(clip, r, bc, 3.5 * scale))),
            ],
          );
        }
        return img;
      case 'glass':
        final tintC = _c(p['tint']);
        return GlassPanel(
          radius: r,
          padding: EdgeInsets.zero,
          tint: p['milk'] is num ? (p['milk'] as num).toDouble() : null,
          child: tintC == null
              ? const SizedBox.expand()
              : DecoratedBox(
                  decoration: ShapeDecoration(
                    color: tintC.withValues(alpha: 0.28),
                    shape: RoundedSuperellipseBorder(borderRadius: br),
                  ),
                  child: const SizedBox.expand(),
                ),
        );
      default: // Farbflaeche
        final c1 = _c(p['color']) ?? accent;
        final c2 = _c(p['color2']) ?? Color.lerp(c1, Colors.white, 0.45)!;
        final grad = p['grad'] == true;
        final Widget body = grad
            ? _GradientFill(c1: c1, c2: c2, type: '${p['gtype'] ?? 'linear'}', flow: p['flow'] == true)
            : ColoredBox(color: c1);
        return clipped(SizedBox.expand(child: body));
    }
  }

  Widget _textLike(BuildContext context) {
    final p = item.p;
    final shadow = p['shadow'] == true;
    if (item.kind == 'emoji') {
      return FittedBox(
        fit: BoxFit.contain,
        child: Text(
          '${p['e'] ?? '⭐'}',
          style: TextStyle(
            fontSize: 80,
            height: 1.15,
            shadows: shadow ? const [Shadow(color: Colors.black54, blurRadius: 14, offset: Offset(0, 6))] : null,
          ),
        ),
      );
    }
    final on = Theme.of(context).colorScheme.onSurface;
    final color = _c(p['color']) ?? on;
    final align = switch (p['align']) {
      'left' => TextAlign.left,
      'right' => TextAlign.right,
      _ => TextAlign.center,
    };
    final alignment = switch (p['align']) {
      'left' => Alignment.centerLeft,
      'right' => Alignment.centerRight,
      _ => Alignment.center,
    };
    final font = switch (p['font']) {
      'serif' => 'serif',
      'mono' => 'monospace',
      'narrow' => 'sans-serif-condensed',
      _ => null,
    };
    final glow = p['glow'] == true;
    final text = '${p['text'] ?? 'Text'}';
    final base = TextStyle(
      fontSize: 40,
      height: 1.15,
      fontFamily: font,
      fontStyle: p['italic'] == true ? FontStyle.italic : FontStyle.normal,
      fontWeight: p['bold'] == false ? FontWeight.w500 : FontWeight.w800,
      letterSpacing: _d(p['spacing'], -0.5),
    );
    Widget t = Text(
      text,
      textAlign: align,
      style: base.copyWith(
        color: color,
        shadows: [
          if (glow) Shadow(color: color.withValues(alpha: 0.9), blurRadius: 14),
          if (glow) Shadow(color: color.withValues(alpha: 0.6), blurRadius: 28),
          if (shadow) const Shadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 4)),
        ],
      ),
    );
    final c2 = _c(p['tgrad']);
    if (c2 != null) {
      t = ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (b) => LinearGradient(colors: [color, c2]).createShader(b),
        child: t,
      );
    }
    if (p['outline'] == true) {
      t = Stack(
        children: [
          Text(
            text,
            textAlign: align,
            style: base.copyWith(
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 5
                ..strokeJoin = StrokeJoin.round
                ..color = _c(p['outlineColor']) ?? (color.computeLuminance() > 0.5 ? Colors.black : Colors.white),
            ),
          ),
          t,
        ],
      );
    }
    if (p['pill'] == true) {
      t = Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: ShapeDecoration(
          color: _c(p['pillColor']) ?? Colors.black.withValues(alpha: 0.35),
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(40)),
        ),
        child: t,
      );
    }
    return FittedBox(fit: BoxFit.contain, alignment: alignment, child: t);
  }
}

/// Weicher Schatten in Form des Elements.
class _ShadowPainter extends CustomPainter {
  final Path Function(Rect)? shape;
  final double radius, k;
  _ShadowPainter(this.shape, this.radius, this.k);
  @override
  void paint(Canvas canvas, Size size) {
    final r = Offset.zero & size;
    final path =
        shape?.call(r) ?? (Path()..addRSuperellipse(RSuperellipse.fromRectAndRadius(r, Radius.circular(radius))));
    canvas.drawPath(
      path,
      Paint()
        ..color = Colors.black.withValues(alpha: (0.38 * k).clamp(0.0, 0.8))
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 14 * k),
    );
  }

  @override
  bool shouldRepaint(_ShadowPainter old) => old.radius != radius || old.k != k || old.shape != shape;
}

/// Rahmenlinie in Form des Fotos.
class _OutlinePainter extends CustomPainter {
  final String clip;
  final double radius, width;
  final Color color;
  _OutlinePainter(this.clip, this.radius, this.color, this.width);
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      shapePath(clip, (Offset.zero & size).deflate(width / 2), radius),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = width
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_OutlinePainter old) =>
      old.clip != clip || old.radius != radius || old.color != color || old.width != width;
}

/// Farbverlauf, optional fliessend animiert.
class _GradientFill extends StatefulWidget {
  final Color c1, c2;
  final String type; // linear | radial | sweep
  final bool flow;
  const _GradientFill({required this.c1, required this.c2, required this.type, required this.flow});
  @override
  State<_GradientFill> createState() => _GradientFillState();
}

class _GradientFillState extends State<_GradientFill> with SingleTickerProviderStateMixin {
  // wacht nur so oft auf, wie gezeichnet wird (statt bei jedem Vsync)
  late final FxLoop _t = FxLoop(vsync: this, duration: const Duration(seconds: 6));
  FxLoop get _c => _t;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _t.minMs = fxFrameMs(SettingsScope.of(context).quality);
    _sync();
  }

  @override
  void didUpdateWidget(_GradientFill old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    final run = widget.flow && SettingsScope.of(context).fx;
    if (run && !_c.isAnimating) {
      _c.repeat();
    } else if (!run && _c.isAnimating) {
      _c.stop();
    }
  }

  @override
  void dispose() {
    _t.dispose();
    _c.dispose();
    super.dispose();
  }

  Gradient _g(double v) {
    final c1 = widget.c1, c2 = widget.c2;
    final rot = GradientRotation(v * 2 * math.pi);
    switch (widget.type) {
      case 'radial':
        return RadialGradient(
          center: Alignment(math.sin(v * 2 * math.pi) * 0.5, math.cos(v * 2 * math.pi) * 0.5),
          radius: 1.1,
          colors: [c1, c2],
        );
      case 'sweep':
        return SweepGradient(colors: [c1, c2, c1], transform: rot);
      default:
        return LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [c1, c2], transform: rot);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.flow) return DecoratedBox(decoration: BoxDecoration(gradient: _g(0)));
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: _t,
        builder: (_, __) => DecoratedBox(decoration: BoxDecoration(gradient: _g(_t.value))),
      ),
    );
  }
}

/// Die Profil-Leinwand im normalen Modus.
class ProfileCanvas extends StatelessWidget {
  final PLayout layout;
  final double width; // Pixel
  final double minHeight; // Einheiten
  final BuiltInBuilder builtIn;
  const ProfileCanvas({
    super.key,
    required this.layout,
    required this.width,
    required this.builtIn,
    this.minHeight = 0,
  });

  @override
  Widget build(BuildContext context) {
    final s = width / kCanvasUnits;
    final h = math.max(layout.contentHeight(), minHeight);
    // Auren und Rahmen liegen zwischen den Karten: hier liest jede Glaskarte den Hintergrund selbst
    return GlassNoShare(
      child: SizedBox(
        width: width,
        height: h * s,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            for (final it in layout.items)
              Positioned(
                key: ValueKey(it.id),
                left: it.x * s,
                top: it.y * s,
                width: it.w * s,
                height: it.h * s,
                child: PItemView(item: it, scale: s, builtIn: builtIn),
              ),
          ],
        ),
      ),
    );
  }
}

/// Eigener Profil-Hintergrund (Bild oder Verlauf); leer bei "wie App".
class ProfileBackdrop extends StatelessWidget {
  final PLayout layout;
  const ProfileBackdrop({super.key, required this.layout});

  @override
  Widget build(BuildContext context) {
    final path = layout.bgPath;
    switch (layout.bgMode) {
      case 'image':
        if (path == null || !File(path).existsSync()) return const SizedBox.shrink();
        final longest = MediaQuery.sizeOf(context).longestSide, dpr = MediaQuery.devicePixelRatioOf(context);
        return Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: Colors.black),
            CroppedImage(
              path: path,
              zoom: layout.bgZoom,
              ax: layout.bgAx,
              ay: layout.bgAy,
              cacheWidth: math.min(3000, (longest * dpr * layout.bgZoom).round()),
            ),
            if (layout.bgDim > 0) ColoredBox(color: Colors.black.withValues(alpha: layout.bgDim)),
          ],
        );
      case 'gradient':
        return DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(layout.bgC1), Color(layout.bgC2)],
            ),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }
}
