import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart' show CupertinoActivityIndicator;
import 'package:flutter/foundation.dart' show ValueListenable;
import 'package:flutter/gestures.dart' show GestureBinding;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter/physics.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

import '../settings.dart';
import 'anim.dart' show SelectBounce;
import 'fx_clock.dart';
import 'walls.dart';
import 'liquid_light.dart';
import '../fun/season.dart' show snowCapsOn, SnowCap, withSnowCap, weatherStyle;
import '../i18n.dart';

/// Aktuelle Akzentfarbe (wird in main.dart aus den Einstellungen gesetzt).
Color accent = const Color(0xFFFFB300);

/// Akzent der System-Designs (null = eigene Akzentfarbe, wie in LiquidOS).
/// One UI #387AFF (SESL9), HyperOS #3482FF (miuix), Nothing nur Schwarz/Weiss.
Color? skinAccent(Skin k, bool dark) => switch (k) {
  Skin.oneui => dark ? const Color(0xFF598FFF) : const Color(0xFF387AFF),
  Skin.nothing => dark ? Colors.white : Colors.black,
  Skin.hyper => dark ? const Color(0xFF3A8BFF) : const Color(0xFF3482FF),
  Skin.ios => null,
};

/// Nothing: Rot fuer genau ein "laeuft gerade"-Element pro Bildschirm (nie als Flaeche).
const nothingRed = Color(0xFFD71921);

/// Lesbare Schriftfarbe auf einer Akzent-/Statusfarbe.
Color onAccent(Color c) => c.computeLuminance() > 0.45 ? Colors.black : Colors.white;

/// Moderne Designs (LiquidOS, One UI, Nothing, HyperOS): Flaechenfarben und Formen.
/// Leitidee 3.6 (Recherche Dez. 2026): Apple bricht das Licht (Linsenglas nur auf der Bedienebene),
/// HyperOS laesst es leuchten (Soft Light Glass, Glow, Wallpaper-Farbe), One UI filtert es
/// (Milchscheibe nur auf Schwebendem, deckende Karten), Nothing verzichtet darauf (Haarlinien, Punkte).
/// [oled] = echtes Schwarz. Die gerade aktive Optik steht in [skin] (in main.dart gesetzt).
class Los {
  static Skin skin = Skin.ios;
  static bool get ios => skin == Skin.ios;

  /// Gewaehlter Hintergrund (0 = flach), in main.dart gesetzt.
  static int wall = 0;

  static Color bg(bool dark, bool oled) => bgOf(skin, dark, oled);
  static Color card(bool dark, bool oled) => cardOf(skin, dark, oled);

  // Werte: iOS 26 (HIG), One UI SESL9, HyperOS miuix/Recherche, Nothing Website/Extra Dark
  static Color bgOf(Skin k, bool dark, bool oled) => switch (k) {
    Skin.ios => dark ? (oled ? Colors.black : const Color(0xFF0F0F11)) : const Color(0xFFF2F2F7),
    Skin.oneui => dark ? const Color(0xFF010102) : const Color(0xFFF3F3F5),
    Skin.nothing => dark ? Colors.black : const Color(0xFFF2F2F2),
    Skin.hyper => dark ? Colors.black : const Color(0xFFF5F5F7),
  };
  static Color cardOf(Skin k, bool dark, bool oled) => switch (k) {
    Skin.ios => dark ? (oled ? const Color(0xFF151517) : const Color(0xFF1C1C1E)) : Colors.white,
    Skin.oneui => dark ? (oled ? const Color(0xFF111113) : const Color(0xFF17171A)) : const Color(0xFFFCFCFF),
    Skin.nothing => dark ? (oled ? const Color(0xFF0D0D0D) : const Color(0xFF141414)) : Colors.white,
    Skin.hyper => dark ? (oled ? const Color(0xFF161618) : const Color(0xFF1E1E20)) : Colors.white,
  };

  /// Zweite Flaeche (Felder, graue Knoepfe, Suchpille).
  static Color fill(bool dark) => switch (skin) {
    Skin.hyper => dark ? const Color(0xFF2E2E31) : const Color(0xFFEDEDF0),
    Skin.nothing => dark ? const Color(0xFF1C1C1C) : const Color(0xFFE8E8E8),
    Skin.oneui => dark ? const Color(0xFF2A2A2D) : const Color(0xFFE9E9EC),
    _ => dark ? const Color(0x1FFFFFFF) : const Color(0x17000000),
  };

  /// Nothing: 1-px-Haarlinie statt Schatten.
  static Color hairline(bool dark) => dark ? const Color(0xFF2A2A2A) : const Color(0xFFE2E2E2);

  /// Leitfarbe des Hintergrunds (HyperOS toent Glas leicht damit), null = flach.
  static Color? ambient(bool dark) => skin == Skin.hyper ? Walls.ambient(skin, wall, dark) : null;

  /// Hintergruende je System: 0 = flach, danach 6 gezeichnete (je hell und dunkel, siehe walls.dart).
  static List<String> get wallNames => Walls.names(skin);
  static List<String> wallNamesOf(Skin k) => Walls.names(k);

  /// Gewaehlter Hintergrund, auf die Auswahl des Systems begrenzt (die Nummer gilt fuer alle Designs).
  static int wallIndex(int i) => math.min(i, wallNames.length - 1);

  /// Weicher Schatten unter Karten (nur iOS hell; die anderen Systeme sind flach).
  static List<BoxShadow>? cardShadow(bool dark) =>
      dark || !ios ? null : const [BoxShadow(color: Color(0x10000000), blurRadius: 14, offset: Offset(0, 4))];

  /// Rundung grosser Flaechen je System. iOS/One UI 26 (konzentrisch bzw. SESL-Hausradius),
  /// HyperOS 16er-Squircle (grosse Kacheln 22), Nothing weiche Widget-Ecken 20. Kleine Radien bleiben.
  static double r(double radius) => radius <= 12
      ? radius
      : switch (skin) {
          Skin.ios || Skin.oneui => math.min(radius + 6, 26.0),
          Skin.nothing => 20.0,
          Skin.hyper => radius >= 28 ? 22.0 : 16.0,
        };

  /// Karte im Kontext. iOS: ueber einem Hintergrundbild halbdurchsichtiges Material mit feiner
  /// Lichtkante, sonst deckend wie eine gruppierte Liste. HyperOS: Soft-Light-Glas (Blur kommt von
  /// [losFrost]) mit Wallpaper-Toenung. One UI: immer deckend. Nothing: deckend mit Haarlinie.
  static ShapeDecoration cardSurface(BuildContext c, bool dark, bool oled, double radius, {bool shadow = true}) {
    final wall = c.getInheritedWidgetOfExactType<_LosWall>() != null;
    return ShapeDecoration(
      color: wall ? cardMaterial(dark) : card(dark, oled),
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(r(radius)),
        side: skin == Skin.nothing
            ? BorderSide(color: hairline(dark), width: 1)
            : wall
            ? BorderSide(color: cardRim(dark), width: skin == Skin.hyper ? 1 : 0.5)
            : BorderSide.none,
      ),
      // ein Schatten wuerde durch das halbdurchsichtige Material scheinen
      shadows: wall || !shadow ? null : cardShadow(dark),
    );
  }

  /// Halbdurchsichtige Karten ueber dem Hintergrundbild: iOS-Material; HyperOS Soft-Light-Glas
  /// (Flaeche ~60 % plus ~10 % Wallpaper-Farbe). (One UI und Nothing bleiben deckend.)
  static Color cardMaterial(bool dark) => switch (skin) {
    Skin.hyper => _tinted(dark ? const Color(0x5C1B1D24) : const Color(0x94FFFFFF), dark),
    Skin.oneui => card(dark, false),
    // iOS-Material ueber vollflaechigem Bild: etwas dichter als "regular", damit Text ruhig bleibt
    _ => dark ? const Color(0x9E26262A) : const Color(0xB8FFFFFF),
  };

  /// Flaeche mit einem Hauch Wallpaper-Farbe (HyperOS: "Flaechen nehmen die Umgebungsfarbe auf").
  static Color _tinted(Color base, bool dark) {
    final a = ambient(dark);
    if (a == null) return base;
    final mixed = Color.lerp(base.withValues(alpha: 1), a, dark ? 0.16 : 0.10)!;
    return mixed.withValues(alpha: base.a);
  }

  static Color cardRim(bool dark) => switch (skin) {
    Skin.hyper => dark ? const Color(0x2EFFFFFF) : const Color(0xCCFFFFFF),
    _ => dark ? const Color(0x1FFFFFFF) : const Color(0x8CFFFFFF),
  };
  static bool wallOf(BuildContext c) => c.getInheritedWidgetOfExactType<_LosWall>() != null;

  /// HyperOS: Licht von oben ueber der Karte (Soft Light), als Vordergrund ueber dem Inhalt.
  static Decoration? sheen(bool dark, double radius) => skin != Skin.hyper
      ? null
      : ShapeDecoration(
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(r(radius))),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: dark ? 0.07 : 0.22),
              Colors.white.withValues(alpha: 0),
            ],
            stops: const [0, 0.42],
          ),
        );

  /// Karte mit kontinuierlichen Ecken (Superellipse wie bei Apple).
  static ShapeDecoration surface(Color color, double radius, {List<BoxShadow>? shadows}) => ShapeDecoration(
    color: color,
    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(r(radius))),
    shadows: shadows,
  );
}

/// Echtes Liquid Glass fuer LiquidOS (Ausgewogen/Quality) nach dem iOS-Preset: ruhiges
/// Regular-Glas wie bei Apple (Glanz 0,6). Quality bricht etwas staerker und zeigt einen
/// feinen Farbsaum; den kraeftigen Regenbogen hat nur die Lupe der Tab-Leiste.
/// iOS 27: Glas bekommt einen etwas dunkleren Rand und hellere Glanzlichter (Recherche Dez. 2026).
LiquidGlassSettings losGlassSettings(Brightness b, double tint, {required bool quality}) =>
    LiquidGlassSettings.ios27Regular(brightness: b, tintAmount: tint).copyWith(
      refractionAmount: quality ? 80 : 60,
      dispersion: quality ? -0.15 : 0,
      highlight: quality ? 0.8 : 0.7,
      contourStrength: b == Brightness.dark ? 0.9 : 0.52,
    );

/// One UI, Nothing, HyperOS: schwebende Flaechen (Knoepfe, Fenster, Hinweise) ohne Linsenglas.
/// One UI: Milchscheibe mit 80 % Deckkraft (SESL9 #CCFCFCFF / #CC3A3A3D), Blur 30.
/// HyperOS: Soft Light Glass – Blur, Flaeche mit einem Hauch Wallpaper-Farbe und Lichtkante, die
/// oben hell ist und nach unten verlischt. Nothing: deckende Flaeche mit Haarlinie, kein Glas.
Widget skinPanel(bool dark, Widget child, {required double radius, bool oval = false, bool backdrop = false}) {
  final OutlinedBorder shape = oval
      ? const CircleBorder()
      : RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(radius));
  Widget glass(
    double sigma,
    Color fill, {
    Color? rim,
    double rimW = 0.8,
    bool lightEdge = false,
    bool glowTop = false,
    bool dots = false,
  }) => ClipPath(
    clipper: ShapeBorderClipper(shape: shape),
    child: BackdropFilter(
      filter: ui.ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
      child: CustomPaint(
        painter: glowTop || dots ? _PanelLight(dark, glowTop: glowTop, dots: dots) : null,
        foregroundPainter: lightEdge ? _SoftRim(shape, dark) : null,
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: fill,
            shape: rim == null
                ? shape
                : shape.copyWith(
                    side: BorderSide(color: rim, width: rimW),
                  ),
          ),
          child: child,
        ),
      ),
    ),
  );
  switch (Los.skin) {
    case Skin.hyper:
      // Fenster/Menues: Soft Light Glass – deutlich durchscheinender, kraeftig weich, Wallpaper-Farbe,
      // oben ein Lichtschein (das Glas "leuchtet" von der Kante her)
      return glass(
        backdrop ? 44 : 24,
        Los._tinted(
          backdrop
              ? (dark ? const Color(0xB31C1E25) : const Color(0xBFF7F8FB))
              : (dark ? const Color(0x8C1E2026) : const Color(0xADF7F8FB)),
          dark,
        ),
        lightEdge: true,
        glowTop: backdrop,
      );
    case Skin.oneui:
      // Milchscheibe mit 80 % (SESL9) – Fenster und Menues genauso wie schwebende Leisten
      return glass(
        backdrop ? 40 : 30,
        backdrop
            ? (dark ? const Color(0xD92A2A2E) : const Color(0xD9FCFCFF))
            : (dark ? const Color(0xCC3A3A3D) : const Color(0xCCFCFCFF)),
        rim: dark ? const Color(0x1AFFFFFF) : const Color(0x80FFFFFF),
      );
    case Skin.nothing:
      // Nothing OS 5 "Lucent": bewusst schwache Mattierung mit Haarlinie (Fenster), sonst deckend
      if (backdrop) {
        return glass(
          16,
          Los.card(dark, false).withValues(alpha: dark ? 0.86 : 0.88),
          rim: Los.hairline(dark),
          rimW: 1,
          dots: true,
        );
      }
      return DecoratedBox(
        decoration: ShapeDecoration(
          color: Los.card(dark, false),
          shape: shape.copyWith(side: BorderSide(color: Los.hairline(dark))),
        ),
        child: child,
      );
    case Skin.ios:
      return DecoratedBox(
        decoration: ShapeDecoration(color: Los.card(dark, false), shape: shape),
        child: child,
      );
  }
}

/// HyperOS-Lichtkante: oben hell, nach unten verloschen (1 px), wie das Kantenlicht von Soft Light Glass.
class _SoftRim extends CustomPainter {
  final ShapeBorder shape;
  final bool dark;
  const _SoftRim(this.shape, this.dark);
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final r = (Offset.zero & size).deflate(0.5);
    canvas.drawPath(
      shape.getOuterPath(r),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1
        ..shader = ui.Gradient.linear(
          r.topCenter,
          r.bottomCenter,
          [
            Colors.white.withValues(alpha: dark ? 0.34 : 0.9),
            Colors.white.withValues(alpha: dark ? 0.06 : 0.25),
            Colors.white.withValues(alpha: dark ? 0.02 : 0.1),
          ],
          const [0, 0.5, 1],
        ),
    );
  }

  @override
  bool shouldRepaint(_SoftRim old) => old.dark != dark || old.shape != shape;
}

/// Licht in Fenstern: HyperOS Soft Light (Lichtschein von oben in die Scheibe), Nothing ein feines
/// Punktraster oben in der Mattscheibe (wie die Glyph-Matrix, sehr leise).
class _PanelLight extends CustomPainter {
  final bool dark, glowTop, dots;
  const _PanelLight(this.dark, {this.glowTop = false, this.dots = false});
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    if (glowTop) {
      final c = Offset(size.width * 0.5, -size.width * 0.18);
      final r = size.width * 0.75;
      canvas.drawRect(
        Offset.zero & size,
        Paint()
          ..blendMode = BlendMode.plus
          ..shader = ui.Gradient.radial(c, r, [
            Colors.white.withValues(alpha: dark ? 0.10 : 0.30),
            Colors.white.withValues(alpha: 0),
          ]),
      );
    }
    if (dots) {
      final p = Paint()..color = (dark ? Colors.white : Colors.black).withValues(alpha: dark ? 0.07 : 0.06);
      const pitch = 7.0;
      for (var y = pitch; y < math.min(size.height, 64.0); y += pitch) {
        final f = 1 - y / 64;
        for (var x = pitch; x < size.width; x += pitch) {
          canvas.drawCircle(Offset(x, y), 0.55 + 0.45 * f, p);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_PanelLight old) => old.dark != dark || old.glowTop != glowTop || old.dots != dots;
}

/// Scrollen je System: iOS und HyperOS federn am Rand nach, One UI und Nothing ziehen sich wie
/// Android dehnend (Stretch kommt vom ScrollBehavior in main.dart).
ScrollPhysics skinPhysics({bool always = false}) {
  final ScrollPhysics p = Los.skin == Skin.oneui || Los.skin == Skin.nothing
      ? const ClampingScrollPhysics()
      : const BouncingScrollPhysics();
  return always ? AlwaysScrollableScrollPhysics(parent: p) : p;
}

/// HyperOS ueber einem Hintergrundbild: Karte als echtes Milchglas (Blur 24). Ein BackdropGroup in
/// AppBackground sorgt dafuer, dass alle Karten einer Seite eine einzige Aufnahme teilen.
Widget losFrost(BuildContext context, double radius, Widget child) {
  if (Los.skin != Skin.hyper || !Los.wallOf(context)) return child;
  return ClipRSuperellipse(
    borderRadius: BorderRadius.circular(Los.r(radius)),
    child: BackdropFilter.grouped(filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24), child: child),
  );
}

/// Emojis entfernen (LiquidOS: ruhig und sachlich statt verspielt).
String noEmoji(String s) => s
    .replaceAll(RegExp(r'[\u{1F000}-\u{1FAFF}\u{2600}-\u{26FF}\u{2B50}\u{FE0F}\u{200D}]', unicode: true), '')
    .replaceAll(RegExp(r'\s{2,}'), ' ')
    .trim();

/// Laeuft das LiquidOS-Design? (ohne Abhaengigkeit: fuer Kleinteile wie die Druck-Feder)
bool liquidOsOf(BuildContext c) => c.getInheritedWidgetOfExactType<SettingsScope>()?.notifier?.liquidOs ?? false;

/// Glas-Einstellungen. Im Quality-Modus: tiefere, breitere Brechung am Rand,
/// Farbsaeume (Dispersion) und staerkerer Glanz. Alle Quality-Werte stehen NUR
/// hier, falls das Paket sie anders benennt.
LiquidGlassSettings glassSettings(Brightness b, double tint, {bool quality = false}) {
  final base = LiquidGlassSettings.ios27Regular(brightness: b, tintAmount: tint);
  if (!quality) return base;
  return base.copyWith(refractionHeight: 26, refractionAmount: 90, dispersion: -0.2, highlight: 1.25);
}

/// Erzwingt einfaches Milchglas fuer einen Teilbaum (z. B. verkleinerte Vorschau im
/// Layout-Editor, in der echte Brechung nicht sauber skaliert).
/// Mit [flat] sogar ohne Blur (viele kleine Vorschauen auf einmal, z. B. Vorlagen).
/// Mit [milky] dichtes Milchglas fuer gut lesbare Seiten (Einstellungen).
class GlassForceSimple extends InheritedWidget {
  final bool flat, milky;
  const GlassForceSimple({super.key, this.flat = false, this.milky = false, required super.child});
  static bool of(BuildContext c) => c.getInheritedWidgetOfExactType<GlassForceSimple>() != null;
  static bool flatOf(BuildContext c) => c.getInheritedWidgetOfExactType<GlassForceSimple>()?.flat ?? false;
  static bool milkyOf(BuildContext c) => c.getInheritedWidgetOfExactType<GlassForceSimple>()?.milky ?? false;
  @override
  bool updateShouldNotify(GlassForceSimple old) => old.flat != flat || old.milky != milky;
}

/// Glaskarten in diesem Teilbaum lesen den Hintergrund selbst (kein geteiltes Bild),
/// z. B. im Profil, wo Auren und Rahmen zwischen den Karten liegen und mitgebrochen werden sollen.
class GlassNoShare extends InheritedWidget {
  const GlassNoShare({super.key, required super.child});
  static bool of(BuildContext c) => c.getInheritedWidgetOfExactType<GlassNoShare>() != null;
  @override
  bool updateShouldNotify(GlassNoShare old) => false;
}

/// Ueberblenden, unter dem echtes Liquid Glass nicht schwarz wird.
/// Eine Deckkraft < 1 legt den Teilbaum in eine eigene Ebene; Glas darin sieht als Hintergrund nur diese
/// leere Ebene und erscheint schwarz. Glasflaechen unter [GlassFade] zeigen deshalb waehrend des
/// Ueberblendens Milchglas (ohne Hintergrund-Aufnahme) und werden danach weich zu echtem Glas.
class GlassFade extends StatelessWidget {
  final Animation<double> opacity;
  final Widget child;
  const GlassFade({super.key, required this.opacity, required this.child});

  @override
  Widget build(BuildContext context) {
    final up = context.getInheritedWidgetOfExactType<_FadeScope>()?.anims ?? const <Animation<double>>[];
    return _FadeScope(
      anims: [...up, opacity],
      child: FadeTransition(opacity: opacity, child: child),
    );
  }
}

class _FadeScope extends InheritedWidget {
  final List<Animation<double>> anims;
  const _FadeScope({required this.anims, required super.child});
  @override
  bool updateShouldNotify(_FadeScope old) =>
      old.anims.length != anims.length ||
      [for (var i = 0; i < anims.length; i++) old.anims[i] != anims[i]].any((d) => d);
}

/// Hintergrund einer Glasflaeche: echtes Glas, solange kein [GlassFade] darueber blendet; sonst [flat].
class _FadeSafeGlass extends StatefulWidget {
  final Widget glass, flat;
  const _FadeSafeGlass({required this.glass, required this.flat});
  @override
  State<_FadeSafeGlass> createState() => _FadeSafeGlassState();
}

class _FadeSafeGlassState extends State<_FadeSafeGlass> with SingleTickerProviderStateMixin {
  List<Animation<double>> _anims = const [];
  late final AnimationController _out = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));
  bool _fading = false;

  bool get _now => _anims.any((a) => a.value < 1);

  void _tick() {
    final f = _now;
    if (f == _fading) return;
    setState(() => _fading = f);
    // danach ueber dem echten Glas das Milchglas weich ausblenden (keine Deckkraft auf dem Glas selbst)
    if (!f) _out.forward(from: 0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = context.dependOnInheritedWidgetOfExactType<_FadeScope>()?.anims ?? const <Animation<double>>[];
    for (final a in _anims) {
      a.removeListener(_tick);
    }
    _anims = next;
    for (final a in _anims) {
      a.addListener(_tick);
    }
    _fading = _now;
    _out.value = 1;
  }

  @override
  void dispose() {
    for (final a in _anims) {
      a.removeListener(_tick);
    }
    _out.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_fading) return widget.flat;
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.glass,
        AnimatedBuilder(
          animation: _out,
          builder: (_, c) => _out.value >= 1 ? const SizedBox.shrink() : Opacity(opacity: 1 - _out.value, child: c),
          child: widget.flat,
        ),
      ],
    );
  }
}

/// Lesbare Seite: stark weichgezeichneter, leicht abgedunkelter Hintergrund und Milchglas.
class ReadablePage extends StatelessWidget {
  final Widget child;
  const ReadablePage({super.key, required this.child});
  @override
  Widget build(BuildContext context) =>
      AppBackground(sigma: 34, readable: true, child: GlassForceSimple(flat: true, milky: true, child: child));
}

/// LiquidOS: hinter diesem Teilbaum liegt ein Hintergrundbild (Karten werden halbdurchsichtig).
class _LosWall extends InheritedWidget {
  const _LosWall({required super.child});
  @override
  bool updateShouldNotify(_LosWall old) => false;
}

/// Markiert Glas, das schon innerhalb einer Glasflaeche liegt (kein Glas auf Glas).
class _InGlass extends InheritedWidget {
  const _InGlass({required super.child});
  static bool of(BuildContext c) => c.getInheritedWidgetOfExactType<_InGlass>() != null;
  @override
  bool updateShouldNotify(_InGlass old) => false;
}

/// Haptik-Kurzbefehle (iOS-artiges Feedback).
class Haptic {
  /// LiquidOS: eine Stufe feiner (wie iOS), wird in main.dart gesetzt.
  static bool soft = false;
  static void tap() => soft ? HapticFeedback.selectionClick() : HapticFeedback.lightImpact();
  // Nothing: mechanisch-klickend (kurzer, harter Impuls statt weichem Tick)
  static void select() =>
      soft && Los.skin == Skin.nothing ? HapticFeedback.lightImpact() : HapticFeedback.selectionClick();
  static void ok() => soft ? HapticFeedback.lightImpact() : HapticFeedback.mediumImpact();
  static void bad() => soft ? HapticFeedback.mediumImpact() : HapticFeedback.heavyImpact();
}

// ===================================================================
//  Glasflaeche
// ===================================================================

/// Feine Lichtkante, wie bei Liquid Glass: hell oben links, dezent unten rechts.
class _RimPainter extends CustomPainter {
  final double radius, strength;
  const _RimPainter(this.radius, this.strength);
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rr = RSuperellipse.fromRectAndRadius(Offset.zero & size, Radius.circular(radius)).deflate(0.75);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..shader = ui.Gradient.linear(
        Offset.zero,
        Offset(size.width, size.height),
        [
          Colors.white.withValues(alpha: 0.8 * strength),
          Colors.white.withValues(alpha: 0),
          Colors.white.withValues(alpha: 0),
          Colors.white.withValues(alpha: 0.4 * strength),
        ],
        const [0, 0.38, 0.62, 1],
      );
    canvas.drawRSuperellipse(rr, p);
  }

  @override
  bool shouldRepaint(_RimPainter old) => old.radius != radius || old.strength != strength;
}

/// Glasflaeche. Im Performance-Modus ein einfacher Blur statt Brechung.
/// [color] legt eine Farbe (z. B. Akzent) ueber das Glas, die Brechung bleibt am Rand sichtbar.
class GlassPanel extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final double? tint;
  final Color? color;

  /// Im Performance-Modus trotzdem den Hintergrund weichzeichnen (z. B. Sheets).
  /// Sonst gibt es dort nur Milchglas ohne Blur: das spart auf aelteren Handys am meisten.
  final bool backdrop;

  /// Echte Kreis-/Ovalform statt abgerundetem Rechteck (z. B. Tab-Blase).
  final bool oval;
  const GlassPanel({
    super.key,
    required this.child,
    this.radius = 28,
    this.padding = const EdgeInsets.all(16),
    this.tint,
    this.color,
    this.backdrop = false,
    this.oval = false,
  });

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final b = st.glassBrightness(Theme.of(context).brightness);
    final t = tint ?? st.tint;
    final fillColor = color;
    final simple = st.simpleGlass || GlassForceSimple.of(context);
    final los = st.liquidOs;
    if (los) {
      final dark = Theme.of(context).brightness == Brightness.dark;
      // LiquidOS: Inhaltsflaechen sind ruhige, deckende Karten; Glas bleibt fuer Leiste,
      // Sheets, Hinweise und Knoepfe (die haben kein Innenpolster, eine Farbe oder sind oval).
      if (fillColor == null && !oval && !backdrop && padding != EdgeInsets.zero && !insideGlass(context)) {
        final card = losFrost(
          context,
          radius,
          Container(
            decoration: Los.cardSurface(context, dark, st.oled, radius),
            foregroundDecoration: Los.sheen(dark, radius),
            child: _InGlass(
              child: Padding(padding: padding, child: child),
            ),
          ),
        );
        // 4.1: Wetter-Effekte – Schneehaufen auch auf den Karten der System-Designs
        return GlassForceSimple.milkyOf(context) ? card : withSnowCap(st, radius, card, seed: radius.round());
      }
      final shape = oval ? null : BorderRadius.circular(radius);
      final inner = Stack(
        fit: StackFit.passthrough,
        children: [
          if (fillColor != null) Positioned.fill(child: ColoredBox(color: fillColor.withValues(alpha: 0.85))),
          Padding(padding: padding, child: child),
        ],
      );
      if (!Los.ios)
        return skinPanel(
          dark,
          _InGlass(child: inner),
          radius: radius,
          oval: oval,
          backdrop: backdrop,
        );
      if (simple) {
        // Performance in LiquidOS: der klassische Apple-Look vor Liquid Glass (Milchglas-Material)
        final mat = DecoratedBox(
          decoration: ShapeDecoration(
            color: dark ? const Color(0xFF1C1C1E).withValues(alpha: 0.82) : Colors.white.withValues(alpha: 0.8),
            shape: oval
                ? CircleBorder(
                    side: BorderSide(color: (dark ? Colors.white : Colors.black).withValues(alpha: 0.08), width: 0.6),
                  )
                : RoundedSuperellipseBorder(
                    borderRadius: shape ?? BorderRadius.zero,
                    side: BorderSide(color: (dark ? Colors.white : Colors.black).withValues(alpha: 0.08), width: 0.6),
                  ),
          ),
          child: inner,
        );
        if (GlassForceSimple.flatOf(context) && !backdrop) return mat;
        final blur = BackdropFilter(filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24), child: mat);
        return oval ? ClipOval(child: blur) : ClipRSuperellipse(borderRadius: shape!, child: blur);
      }
      // Ausgewogen/Quality: echtes Liquid Glass mit Brechung und Regenbogen-Rand
      final lb = dark ? Brightness.dark : Brightness.light;
      return LiquidGlassLayer(
        settings: losGlassSettings(lb, backdrop ? 0.6 : (tint ?? 0.18), quality: st.quality),
        defaultAppearance: LiquidGlassAppearance.ios27Regular(brightness: lb),
        child: LiquidGlass(
          shape: oval ? const LiquidOval() : LiquidRoundedSuperellipse(borderRadius: radius),
          child: _InGlass(child: inner),
        ),
      );
    }
    // Winter: Schnee liegt auf grossen Glasplatten (nicht auf Tab-Blase, Sheets, farbigem Glas)
    final snow = snowCapsOn(st) && !oval && !backdrop && fillColor == null && !insideGlass(context);
    Widget capped(Widget w) => !snow
        ? w
        : Stack(
            clipBehavior: Clip.none,
            fit: StackFit.passthrough,
            children: [
              w,
              SnowCap.positioned(radius: radius, seed: radius.round(), style: weatherStyle(st)),
            ],
          );

    Widget body() => Stack(
      fit: StackFit.passthrough,
      children: [
        if (fillColor != null)
          Positioned.fill(
            child: DecoratedBox(
              decoration: ShapeDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color.lerp(fillColor, Colors.white, 0.2)!.withValues(alpha: 0.92),
                    fillColor.withValues(alpha: 0.82),
                  ],
                ),
                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(radius)),
              ),
            ),
          ),
        Padding(padding: padding, child: child),
        Positioned.fill(
          child: IgnorePointer(
            child: CustomPaint(painter: _RimPainter(radius, simple ? 0.9 : (st.quality ? 0.65 : 0.5))),
          ),
        ),
      ],
    );

    if (simple) {
      final light = b == Brightness.light;
      final base = light ? Colors.white : Colors.black;
      // ohne Blur etwas dichter, damit Text auf unruhigem Hintergrund lesbar bleibt
      final flat = GlassForceSimple.flatOf(context) || (st.simpleGlass && !backdrop);
      final milky = GlassForceSimple.milkyOf(context);
      final a = milky ? (light ? 0.62 : 0.5) + 0.2 * t : (flat ? 0.3 : 0.2) + 0.35 * t;
      final frosted = DecoratedBox(
        decoration: ShapeDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              base.withValues(alpha: a + 0.08),
              base.withValues(alpha: a - 0.04),
            ],
          ),
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(radius)),
        ),
        child: body(),
      );
      if (flat) return capped(frosted);
      return capped(
        ClipRSuperellipse(
          borderRadius: BorderRadius.circular(radius),
          child: BackdropFilter(filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18), child: frosted),
        ),
      );
    }
    // Glas als Hintergrund, Inhalt darueber: so kann das Glas beim Ueberblenden (GlassFade) gegen
    // Milchglas getauscht werden, ohne dass der Inhalt neu aufgebaut wird
    final light = b == Brightness.light;
    final base = light ? Colors.white : Colors.black;
    final a = 0.3 + 0.35 * t;
    // Inhaltskarten einer Seite liegen nebeneinander ueber demselben Hintergrund: sie teilen sich eine
    // Hintergrund-Aufnahme (BackdropGroup aus AppBackground), statt dass jede Karte pro Bild den ganzen
    // Bildschirm kopiert. Gleiches Aussehen; schwebende Flaechen (backdrop), Knoepfe und Ovale lesen weiter
    // selbst, damit sie die Karten darunter brechen.
    final share =
        !oval &&
        !backdrop &&
        fillColor == null &&
        padding != EdgeInsets.zero &&
        BackdropGroup.of(context) != null &&
        !GlassNoShare.of(context);
    return capped(
      Stack(
        fit: StackFit.passthrough,
        children: [
          Positioned.fill(
            child: _FadeSafeGlass(
              glass: LiquidGlassLayer(
                settings: glassSettings(b, t, quality: st.quality),
                defaultAppearance: LiquidGlassAppearance.ios27Regular(brightness: b),
                useBackdropGroup: share,
                child: LiquidGlass(
                  shape: oval ? const LiquidOval() : LiquidRoundedSuperellipse(borderRadius: radius),
                  child: const SizedBox.expand(),
                ),
              ),
              flat: DecoratedBox(
                // gleiche Squircle-Form wie das Glas, damit beim Tausch keine Ecke springt
                decoration: ShapeDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      base.withValues(alpha: a + 0.08),
                      base.withValues(alpha: a - 0.04),
                    ],
                  ),
                  shape: oval
                      ? const CircleBorder()
                      : RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(radius)),
                ),
              ),
            ),
          ),
          // wie zuvor im Glas: Inhalt auf die Glasform zugeschnitten
          oval
              ? ClipOval(child: _InGlass(child: body()))
              : ClipRSuperellipse(
                  borderRadius: BorderRadius.circular(radius),
                  child: _InGlass(child: body()),
                ),
        ],
      ),
    );
  }
}

/// Kleine Glas-Elemente: echte Brechung nur im Quality-Modus, sonst Milchglas ohne Blur.
Widget _maybeFlat(BuildContext context, Widget child) =>
    SettingsScope.of(context).quality ? child : GlassForceSimple(flat: true, child: child);

/// Fuer andere Dateien: liegt dieser Kontext schon in einer Glasflaeche (oder LiquidOS-Karte)?
bool insideGlass(BuildContext c) => _InGlass.of(c);

/// LiquidOS: markiert Inhalt auf einer Karte. Knoepfe darin werden ruhige Flaechen statt Glas,
/// verschachtelte Karten bekommen keinen zweiten Schatten.
/// Konzentrische Ecken: Elemente nahe der Ecke eines Behaelters bekommen
/// innen = aussen - Abstand (sonst wirkt der Spalt an der Ecke dicker als an den Seiten).
double concentric(double outer, double pad, {double min = 8}) => math.max(outer - pad, min);

/// Ecke und Innenabstand des umgebenden Behaelters (z. B. Sheet), fuer konzentrische Knoepfe darin.
class ConcentricScope extends InheritedWidget {
  final double radius, pad;
  const ConcentricScope({super.key, required this.radius, required this.pad, required super.child});
  static ConcentricScope? of(BuildContext c) => c.getInheritedWidgetOfExactType<ConcentricScope>();
  @override
  bool updateShouldNotify(ConcentricScope old) => old.radius != radius || old.pad != pad;
}

class InCard extends StatelessWidget {
  final Widget child;
  const InCard({super.key, required this.child});
  @override
  Widget build(BuildContext context) => _InGlass(child: child);
}

// ===================================================================
//  Druck-Feder und Buttons
// ===================================================================

/// Letzter Beruehrpunkt auf dem Schirm (global). Menues der System-Designs wachsen von dort aus.
class LastTouch {
  static Offset? _at;
  static DateTime _when = DateTime(2000);
  static bool _on = false;

  /// Einmal beim Start: hoert allen Fingern zu, ohne Gesten zu stoeren.
  static void install() {
    if (_on) return;
    _on = true;
    GestureBinding.instance.pointerRouter.addGlobalRoute((e) {
      if (e is PointerDownEvent) {
        _at = e.position;
        _when = DateTime.now();
      }
    });
  }

  /// Punkt der letzten Beruehrung, wenn sie gerade eben war (sonst null).
  static Offset? get recent => DateTime.now().difference(_when).inMilliseconds < 1500 ? _at : null;
}

/// Markiert eine Bedienflaeche aus Glas (Sheets, Menues, Leisten): Knoepfe darin leuchten beim Beruehren.
/// Inhalte wie Karten und Listen leuchten nicht (dort waere Licht nur Unruhe).
class TouchLightZone extends InheritedWidget {
  final bool on;
  const TouchLightZone({super.key, this.on = true, required super.child});
  static bool of(BuildContext c) => c.getInheritedWidgetOfExactType<TouchLightZone>()?.on ?? false;
  @override
  bool updateShouldNotify(TouchLightZone old) => old.on != on;
}

/// Feder-Druckeffekt mit Haptik: eindruecken, beim Loslassen federn.
/// [glow]: Glas leuchtet am Finger (null = nur innerhalb einer [TouchLightZone]).
/// [glowRadius]: Ecke der Flaeche fuer das Leuchten (null = Kapsel bei kleinen Knoepfen, sonst Kartenecke).
class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double scale;
  final bool haptic;
  final bool? glow;
  final double? glowRadius;
  const Pressable({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.scale = 0.95,
    this.haptic = true,
    this.glow,
    this.glowRadius,
  });
  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> with TickerProviderStateMixin {
  bool _down = false;
  // LiquidOS: Feder statt Kurve – Druck folgt schnell (interaktiv), Loslassen federt leicht nach
  // und behaelt den Schwung, auch wenn mitten in der Bewegung wieder gedrueckt wird.
  static final _in = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 200), bounce: 0.2);
  static final _out = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 400), bounce: 0.3);
  late final _s = AnimationController.unbounded(vsync: this, value: 1);
  // Leuchten unter dem Finger (nur auf Glas): Tippen leuchtet auf, Ziehen nimmt das Licht mit
  late final _g = AnimationController(vsync: this, duration: const Duration(milliseconds: 140));
  final _at = ValueNotifier<Offset>(Offset.zero);

  @override
  void dispose() {
    _s.dispose();
    _g.dispose();
    _at.dispose();
    super.dispose();
  }

  bool get _glow {
    if (!(widget.glow ?? TouchLightZone.of(context))) return false;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) return false;
    final st = context.getInheritedWidgetOfExactType<SettingsScope>()?.notifier;
    return st != null && !st.ogMode;
  }

  void _set(bool v) {
    if (_down == v || !mounted) return;
    if (_glow) {
      if (v) {
        _g.duration = const Duration(milliseconds: 140);
        _g.forward();
      } else {
        _g.duration = Duration(milliseconds: Los.skin == Skin.nothing && liquidOsOf(context) ? 260 : 460);
        _g.reverse();
      }
    }
    if (liquidOsOf(context)) {
      _down = v;
      // iOS federt beim Loslassen nach; HyperOS (Folme, Daempfung 0,88) mit einem Hauch Schwung;
      // One UI "Recoil" ohne Ueberschwingen (100 ms rein, 350 ms raus); Nothing kurz und hart
      final spring = switch (Los.skin) {
        Skin.ios => v ? _in : _out,
        Skin.nothing => SpringDescription.withDampingRatio(mass: 1, stiffness: v ? 2742 : 1755),
        Skin.oneui => SpringDescription.withDampingRatio(mass: 1, stiffness: v ? 3948 : 322),
        Skin.hyper => SpringDescription.withDampingRatio(mass: 1, stiffness: v ? 1755 : 438.6, ratio: 0.88),
      };
      _s.animateWith(SpringSimulation(spring, _s.value, v ? widget.scale : 1, _s.velocity));
      return;
    }
    setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final on = widget.onTap != null || widget.onLongPress != null;
    final los = liquidOsOf(context);
    final glow = on && _glow;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // gleichbleibender Baum (sonst ginge der Zustand des Inhalts verloren, wenn das Leuchten wechselt)
    final Widget child = CustomPaint(
      foregroundPainter: glow
          ? _TouchLight(_g, _at, dark, los ? Los.skin : Skin.ios, widget.glowRadius, Los.ambient(dark))
          : null,
      child: widget.child,
    );
    return Listener(
      onPointerDown: glow ? (e) => _at.value = e.localPosition : null,
      onPointerMove: glow ? (e) => _at.value = e.localPosition : null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: on ? (_) => _set(true) : null,
        onTapCancel: () => _set(false),
        onTapUp: (_) => _set(false),
        onLongPress: widget.onLongPress == null
            ? null
            : () {
                _set(false);
                Haptic.ok();
                widget.onLongPress!();
              },
        onTap: widget.onTap == null
            ? null
            : () {
                if (widget.haptic) Haptic.tap();
                widget.onTap!();
              },
        child: los
            ? ScaleTransition(scale: _s, child: child)
            : AnimatedScale(
                scale: _down ? widget.scale : 1,
                duration: _down ? const Duration(milliseconds: 90) : const Duration(milliseconds: 520),
                curve: _down ? Curves.easeOut : Curves.elasticOut,
                child: child,
              ),
      ),
    );
  }
}

/// Glas leuchtet am Beruehrpunkt, je System anders (Recherche Dez. 2026):
/// - Apple: Licht "von innen" – ein Fleck unter dem Finger, der sich ueber die Flaeche ausbreitet,
///   dazu faengt die Kante nahe am Finger Licht.
/// - HyperOS: weiches Licht folgt dem Finger und nimmt die Farbe des Hintergrunds an; die Flaeche bleibt starr.
/// - One UI: ruhige "Aura" – die ganze Flaeche hellt kaum merklich auf, Licht sammelt sich am Finger.
/// - Nothing: eigene Idee im Markenstil – LED-Punkte gehen um den Finger herum an (Glyph-Licht).
/// Immer nur innerhalb der Form (Kapsel bei kleinen Knoepfen, sonst die Ecke der Flaeche).
class _TouchLight extends CustomPainter {
  final Animation<double> v;
  final ValueListenable<Offset> at;
  final bool dark;
  final Skin skin;
  final double? radius;
  final Color? tint;
  _TouchLight(this.v, this.at, this.dark, this.skin, this.radius, this.tint)
    : super(repaint: Listenable.merge([v, at]));

  @override
  void paint(Canvas canvas, Size size) {
    final t = v.value;
    if (t <= 0.01 || size.isEmpty) return;
    final r = math.min(radius ?? (size.shortestSide <= 64 ? size.shortestSide / 2 : Los.r(16)), size.shortestSide / 2);
    final rr = RSuperellipse.fromRectAndRadius(Offset.zero & size, Radius.circular(r));
    final c = at.value;
    Paint light(Offset o, double rad, List<Color> cs, List<double> st) => Paint()
      ..blendMode = BlendMode.plus
      ..shader = ui.Gradient.radial(o, rad, cs, st);
    canvas.save();
    canvas.clipRSuperellipse(rr);
    switch (skin) {
      case Skin.ios:
        final rad = math.max(size.longestSide * 0.62, 72.0) * (0.55 + 0.6 * t);
        canvas.drawCircle(
          c,
          rad,
          light(
            c,
            rad,
            [
              Colors.white.withValues(alpha: (dark ? 0.20 : 0.30) * t),
              Colors.white.withValues(alpha: (dark ? 0.07 : 0.10) * t),
              Colors.white.withValues(alpha: 0),
            ],
            const [0, 0.5, 1],
          ),
        );
        // Kante faengt das Licht nahe am Finger
        canvas.drawRSuperellipse(
          rr.deflate(0.75),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..blendMode = BlendMode.plus
            ..shader = ui.Gradient.radial(c, math.max(64.0, size.shortestSide * 1.1), [
              Colors.white.withValues(alpha: (dark ? 0.55 : 0.8) * t),
              Colors.white.withValues(alpha: 0),
            ]),
        );
      case Skin.hyper:
        final rad = math.max(84.0, size.shortestSide * 0.95);
        final tc = tint == null ? Colors.white : Color.lerp(Colors.white, tint, 0.55)!;
        canvas.drawCircle(
          c,
          rad,
          light(
            c,
            rad,
            [
              Colors.white.withValues(alpha: (dark ? 0.18 : 0.28) * t),
              tc.withValues(alpha: (dark ? 0.08 : 0.12) * t),
              tc.withValues(alpha: 0),
            ],
            const [0, 0.45, 1],
          ),
        );
      case Skin.oneui:
        canvas.drawRect(
          Offset.zero & size,
          Paint()..color = (dark ? Colors.white : Colors.black).withValues(alpha: (dark ? 0.05 : 0.035) * t),
        );
        final rad = math.max(size.longestSide * 0.7, 90.0);
        canvas.drawCircle(
          c,
          rad,
          light(
            c,
            rad,
            [Colors.white.withValues(alpha: (dark ? 0.12 : 0.16) * t), Colors.white.withValues(alpha: 0)],
            const [0, 1],
          ),
        );
      case Skin.nothing:
        const pitch = 6.0, reach = 46.0;
        final ink = dark ? Colors.white : Colors.black;
        final dot = Paint();
        final x0 = ((c.dx - reach) / pitch).floor() * pitch, y0 = ((c.dy - reach) / pitch).floor() * pitch;
        for (var y = y0; y <= c.dy + reach; y += pitch) {
          for (var x = x0; x <= c.dx + reach; x += pitch) {
            final d = (Offset(x, y) - c).distance;
            if (d > reach) continue;
            final f = math.pow(1 - d / reach, 1.4).toDouble() * t;
            if (f < 0.03) continue;
            dot.color = ink.withValues(alpha: (dark ? 0.75 : 0.45) * f);
            canvas.drawCircle(Offset(x, y), 0.6 + 0.7 * f, dot);
          }
        }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_TouchLight old) =>
      old.v != v || old.at != at || old.dark != dark || old.skin != skin || old.radius != radius || old.tint != tint;
}

/// Drehender Ladeindikator im iOS-Stil.
class GlassSpinner extends StatelessWidget {
  final double radius;
  final Color? color;
  const GlassSpinner({super.key, this.radius = 13, this.color});
  @override
  Widget build(BuildContext context) =>
      CupertinoActivityIndicator(radius: radius, color: color ?? Theme.of(context).colorScheme.onSurface);
}

/// Grosser Glas-Knopf. [filled] faerbt ihn mit der Akzentfarbe (oder Rot bei [danger]),
/// sonst bleibt er klares Glas.
class GlassButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool loading, filled, danger;
  final double height;
  const GlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.filled = true,
    this.danger = false,
    this.height = 58,
  });

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final base = danger ? const Color(0xFFE5484D) : accent;
    final fg = filled || danger ? onAccent(base) : on;
    final tinted = filled || danger;
    // LiquidOS: ungefaerbte Knoepfe als ruhige graue Flaeche (wie iOS), sonst Glas
    // LiquidOS: gefaerbt = deckende Kapsel (wie iOS "prominent"), sonst ruhige graue Flaeche
    final dark = Theme.of(context).brightness == Brightness.dark;
    // HyperOS: 16er-Ecken und graue Zweitknoepfe; Nothing: Kapsel, Zweitknopf nur mit Rand
    final skin = Los.skin;
    // One UI/HyperOS/Nothing: im Sheet konzentrisch zur Sheet-Ecke (Standard/iOS: Sheet passt sich der Kapsel an)
    final cs = ConcentricScope.of(context);
    final double? conc = st.liquidOs && skin != Skin.ios && cs != null ? concentric(cs.radius, cs.pad) : null;
    final fg2 = skin == Skin.hyper ? (dark ? const Color(0xFFD9D9D9) : const Color(0xFF303030)) : on;
    final fgx = tinted ? fg : fg2;
    Widget shell(Widget inner) => st.liquidOs
        ? DecoratedBox(
            decoration: ShapeDecoration(
              color: tinted
                  ? base
                  : switch (skin) {
                      Skin.hyper => Los.fill(dark),
                      Skin.nothing => Colors.transparent,
                      _ => on.withValues(alpha: 0.09),
                    },
              shape: conc != null
                  ? RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(conc),
                      side: skin == Skin.nothing && !tinted
                          ? BorderSide(color: on.withValues(alpha: 0.35))
                          : BorderSide.none,
                    )
                  : skin == Skin.hyper || skin == Skin.oneui
                  ? RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(skin == Skin.hyper ? 16 : 18))
                  : StadiumBorder(
                      side: skin == Skin.nothing && !tinted
                          ? BorderSide(color: on.withValues(alpha: 0.35))
                          : BorderSide.none,
                    ),
            ),
            child: inner,
          )
        : GlassPanel(
            radius: height / 2,
            padding: EdgeInsets.zero,
            tint: tinted ? 0.1 : 0.15,
            color: tinted ? base : null,
            child: inner,
          );
    return Opacity(
      opacity: onPressed == null && !loading ? 0.45 : 1,
      child: Pressable(
        glow: true,
        glowRadius: !st.liquidOs
            ? height / 2
            : conc ??
                  switch (skin) {
                    Skin.hyper => 16.0,
                    Skin.oneui => 18.0,
                    _ => height / 2,
                  },
        scale: 0.965,
        onTap: loading ? null : onPressed,
        child: SizedBox(
          height: height,
          width: double.infinity,
          child: shell(
            Stack(
              fit: StackFit.expand,
              alignment: Alignment.center,
              children: [
                if (loading && st.fx) Positioned.fill(child: _Shine(radius: height / 2)),
                Center(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutBack,
                    transitionBuilder: (c, a) => ScaleTransition(
                      scale: a,
                      child: FadeTransition(opacity: a, child: c),
                    ),
                    child: loading
                        ? GlassSpinner(key: const ValueKey('load'), color: fgx)
                        : Row(
                            key: const ValueKey('text'),
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (icon != null) ...[Icon(icon, size: 20, color: fgx), const SizedBox(width: 9)],
                              Flexible(
                                child: Text(
                                  st.liquidOs && skin == Skin.nothing ? label.toUpperCase() : label,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: !st.liquidOs
                                      ? TextStyle(
                                          color: fg,
                                          fontSize: 16.5,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.1,
                                        )
                                      : switch (skin) {
                                          // Nothing: Beschriftung in Monospace, Grossbuchstaben
                                          Skin.nothing => TextStyle(
                                            color: fgx,
                                            fontFamily: uf('GeistMono'),
                                            fontSize: 14,
                                            letterSpacing: 1.2,
                                          ),
                                          Skin.hyper => TextStyle(
                                            color: fgx,
                                            fontSize: 17,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          Skin.oneui => TextStyle(
                                            color: fgx,
                                            fontFamily: uf('SamsungOne'),
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Skin.ios => TextStyle(
                                            color: fgx,
                                            fontSize: 17,
                                            fontWeight: FontWeight.w600,
                                            letterSpacing: -0.2,
                                          ),
                                        },
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Lichtstreifen, der waehrend des Ladens ueber den Button laeuft.
class _Shine extends StatefulWidget {
  final double radius;
  const _Shine({required this.radius});
  @override
  State<_Shine> createState() => _ShineState();
}

class _ShineState extends State<_Shine> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))
    ..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ClipRSuperellipse(
    borderRadius: BorderRadius.circular(widget.radius),
    child: AnimatedBuilder(
      animation: _c,
      builder: (_, __) => Align(
        alignment: Alignment(-1.6 + 3.2 * _c.value, 0),
        child: FractionallySizedBox(
          widthFactor: 0.25,
          heightFactor: 1,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.white.withValues(alpha: 0),
                  Colors.white.withValues(alpha: 0.45),
                  Colors.white.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Kleiner runder Glas-Knopf (Pfeile, Einstellungen ...).
class GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color? iconColor;
  const GlassIconButton({super.key, required this.icon, required this.onTap, this.size = 46, this.iconColor});
  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onTap == null ? 0.45 : 1,
    child: Pressable(
      // leuchtet auf der Bedienebene und in Menues, nicht als kleiner Knopf in einer Inhaltskarte
      glow: TouchLightZone.of(context) || !insideGlass(context),
      glowRadius: size / 2,
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: liquidOsOf(context) && insideGlass(context)
            // LiquidOS in einer Karte: ruhiger grauer Kreis (Glas gehoert auf die Bedienebene)
            ? DecoratedBox(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.07),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(icon, size: size * 0.44, color: iconColor ?? Theme.of(context).colorScheme.onSurface),
                ),
              )
            : liquidOsOf(context) && !Los.ios
            ? _skinIconButton(context, icon, size, iconColor)
            : liquidOsOf(context)
            // LiquidOS: Glas-Kreis (Performance: klassisches Milchglas) mit Symbol in Textfarbe, wie iOS 26
            ? GlassPanel(
                radius: size / 2,
                oval: true,
                padding: EdgeInsets.zero,
                tint: 0.22,
                child: Center(
                  child: Icon(icon, size: size * 0.44, color: iconColor ?? Theme.of(context).colorScheme.onSurface),
                ),
              )
            : _maybeFlat(
                context,
                GlassPanel(
                  radius: size / 2,
                  padding: EdgeInsets.zero,
                  tint: 0.15,
                  child: Center(
                    child: Icon(icon, size: size * 0.46, color: iconColor),
                  ),
                ),
              ),
      ),
    ),
  );
}

/// Nothing: Punktraster (Durchmesser 1,5, Abstand 20).
class DotGridPainter extends CustomPainter {
  final Color color;
  const DotGridPainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color;
    for (var y = 10.0; y < size.height; y += 20) {
      for (var x = 10.0; x < size.width; x += 20) {
        canvas.drawCircle(Offset(x, y), 0.75, p);
      }
    }
  }

  @override
  bool shouldRepaint(DotGridPainter old) => old.color != color;
}

/// Runde Knoepfe der anderen Systeme: One UI = Milchglas-Kreis (schwebender Zurueck-Knopf 8.5),
/// Nothing = schwarzer Kreis mit weissem Symbol, HyperOS = Soft-Light-Glas.
Widget _skinIconButton(BuildContext context, IconData icon, double size, Color? color) {
  final on = Theme.of(context).colorScheme.onSurface;
  final dark = Theme.of(context).brightness == Brightness.dark;
  Widget circle(Color bg, Color fg) => DecoratedBox(
    decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
    child: Center(
      child: Icon(icon, size: size * 0.46, color: color ?? fg),
    ),
  );
  return switch (Los.skin) {
    // Nothing: Widget-Kreis, schwarz mit weissem Symbol (dunkel: Anthrazit)
    Skin.nothing => dark ? circle(const Color(0xFF1C1C1C), Colors.white) : circle(Colors.black, Colors.white),
    // One UI 8.5: schwebender Milchglas-Kreis; HyperOS: Soft-Light-Glas mit Lichtkante
    _ => skinPanel(
      dark,
      Center(
        child: Icon(icon, size: size * 0.46, color: color ?? on),
      ),
      radius: size / 2,
      oval: true,
    ),
  };
}

// ===================================================================
//  Hintergruende
// ===================================================================
/// Haelt die fertigen Farbverlaeufe der Aurora: sie aendern sich nur mit Groesse,
/// Akzentfarbe, Hell/Dunkel und Qualitaet, nicht mit der Zeit.
class _AuroraCache {
  Size? _size;
  Color? _accent;
  bool? _dark, _quality;
  Paint base = Paint();
  List<Paint> blobs = const [];
  List<Paint> orbs = const [];

  void ensure(Size s, Color accent, bool dark, bool quality) {
    if (_size == s && _accent == accent && _dark == dark && _quality == quality) return;
    _size = s;
    _accent = accent;
    _dark = dark;
    _quality = quality;
    final rect = Offset.zero & s;
    final bg1 = dark
        ? Color.lerp(const Color(0xFF07070B), accent, 0.10)!
        : Color.lerp(const Color(0xFFFFFFFF), accent, 0.10)!;
    final bg2 = dark
        ? Color.lerp(const Color(0xFF14111B), accent, 0.20)!
        : Color.lerp(const Color(0xFFF6F2FF), accent, 0.24)!;
    base = Paint()..shader = ui.Gradient.linear(rect.topLeft, rect.bottomRight, [bg1, bg2]);

    final hsv = HSVColor.fromColor(accent);
    final big = math.max(s.width, s.height);
    blobs = [
      for (final b in _AuroraPainter._blobs)
        () {
          final hue = ((hsv.hue + b[8]) % 360 + 360) % 360;
          final col = hsv
              .withHue(hue)
              .withSaturation(hsv.saturation.clamp(0.55, 1.0))
              .withValue(dark ? hsv.value.clamp(0.7, 1.0) : 1.0)
              .toColor();
          final a = (dark ? 0.55 : 0.5) * b[9];
          return Paint()
            ..shader = ui.Gradient.radial(Offset.zero, big * b[7] * 0.62, [
              col.withValues(alpha: a),
              col.withValues(alpha: 0),
            ]);
        }(),
    ];
    orbs = quality
        ? [
            for (final o in _AuroraPainter._orbs)
              () {
                final col = hsv
                    .withHue(((hsv.hue + o[8]) % 360 + 360) % 360)
                    .withSaturation(0.55)
                    .withValue(1)
                    .toColor();
                return Paint()
                  ..shader = ui.Gradient.radial(
                    Offset.zero,
                    s.width * o[7],
                    [
                      col.withValues(alpha: dark ? 0.75 : 0.6),
                      col.withValues(alpha: dark ? 0.5 : 0.4),
                      col.withValues(alpha: 0),
                    ],
                    const [0, 0.62, 1],
                  );
              }(),
          ]
        : const [];
  }
}

class _AuroraPainter extends CustomPainter {
  final ValueListenable<double> time;
  final Color accent;
  final bool dark, quality;
  final _AuroraCache cache;
  _AuroraPainter(this.time, this.accent, this.dark, this.quality, this.cache) : super(repaint: time);

  // Kleine, scharfe Lichtpunkte (Bokeh): geben der Brechung im Quality-Modus Kanten zum Verbiegen.
  // Mittelpunkt (x, y), Wanderweite, Tempo, Phase, Radius (Anteil der Breite), Farbversatz
  static const _orbs = <List<double>>[
    [0.22, 0.20, 0.10, 0.06, 0.21, 0.17, 0.4, 0.035, 20],
    [0.74, 0.14, 0.08, 0.07, 0.17, 0.23, 1.9, 0.050, -30],
    [0.50, 0.38, 0.12, 0.05, 0.14, 0.19, 3.1, 0.028, 60],
    [0.86, 0.55, 0.06, 0.09, 0.19, 0.15, 5.0, 0.042, 0],
    [0.12, 0.62, 0.09, 0.07, 0.16, 0.22, 2.6, 0.032, 120],
    [0.62, 0.78, 0.10, 0.06, 0.20, 0.16, 4.4, 0.046, -60],
    [0.30, 0.92, 0.08, 0.04, 0.13, 0.20, 0.9, 0.030, 40],
  ];

  // Mittelpunkt (x, y), Wanderweite (ax, ay), Tempo (wx, wy), Phase, Radius, Farbversatz, Staerke
  static const _blobs = <List<double>>[
    [0.15, 0.12, 0.18, 0.10, 0.11, 0.07, 0.0, 0.70, 0, 1.0],
    [0.88, 0.40, 0.14, 0.12, 0.08, 0.10, 2.1, 0.80, 38, 0.9],
    [0.20, 0.85, 0.16, 0.10, 0.09, 0.06, 4.2, 0.75, -42, 0.9],
    [0.80, 0.95, 0.12, 0.08, 0.07, 0.09, 1.0, 0.60, 170, 0.55],
    [0.55, 0.50, 0.10, 0.10, 0.06, 0.05, 3.3, 0.50, 18, 0.45],
  ];

  @override
  void paint(Canvas canvas, Size s) {
    if (s.isEmpty) return;
    cache.ensure(s, accent, dark, quality);
    canvas.drawRect(Offset.zero & s, cache.base);
    final t = time.value;
    final big = math.max(s.width, s.height);
    for (var i = 0; i < _blobs.length; i++) {
      final b = _blobs[i];
      final cx = s.width * (b[0] + b[2] * math.sin(t * b[4] + b[6]));
      final cy = s.height * (b[1] + b[3] * math.cos(t * b[5] + b[6] * 0.7));
      // Der Verlauf liegt im Ursprung und wird nur verschoben: keine neuen Shader pro Bild.
      canvas.save();
      canvas.translate(cx, cy);
      canvas.drawCircle(Offset.zero, big * b[7] * 0.62, cache.blobs[i]);
      canvas.restore();
    }
    if (quality) {
      for (var i = 0; i < _orbs.length; i++) {
        final o = _orbs[i];
        final cx = s.width * (o[0] + o[2] * math.sin(t * o[4] + o[6]));
        final cy = s.height * (o[1] + o[3] * math.cos(t * o[5] + o[6]));
        canvas.save();
        canvas.translate(cx, cy);
        canvas.drawCircle(Offset.zero, s.width * o[7], cache.orbs[i]);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_AuroraPainter old) => old.accent != accent || old.dark != dark || old.quality != quality;
}

/// Wandernde Farbwolken in der Akzentfarbe: gibt dem Glas etwas zum Brechen.
/// Laeuft mit ~20 Bildern pro Sekunde (Quality: 30) und steht im Performance-Modus still.
class AuroraBackdrop extends StatefulWidget {
  const AuroraBackdrop({super.key});
  @override
  State<AuroraBackdrop> createState() => _AuroraBackdropState();
}

/// Gemeinsame Uhr: jede Seite zeigt die Wolken an derselben Stelle, dadurch gibt es
/// beim Seitenwechsel keinen Sprung im Hintergrund.
final Stopwatch _auroraClock = Stopwatch()..start();

class _AuroraBackdropState extends State<AuroraBackdrop> with SingleTickerProviderStateMixin {
  final _t = ValueNotifier<double>(_auroraClock.elapsedMilliseconds / 1000.0);
  final _cache = _AuroraCache();
  late final Ticker _tick = createTicker(_onTick);
  Timer? _wake;
  bool _run = false;

  int _minMs = 48;

  // Ein Bild zeichnen, dann bis zum naechsten schlafen. Ein dauernd laufender Ticker wuerde
  // die App bei jedem Vsync (120/144/165 Hz) wecken und jedes Mal alle Glasflaechen neu
  // rastern, obwohl sich die Wolken nur alle 50-66 ms bewegen.
  void _onTick(Duration d) {
    _tick.stop();
    if (!_run) return;
    if (!fxPaused.value) _t.value = _auroraClock.elapsedMilliseconds / 1000.0; // beim Scrollen kurz still
    _wake?.cancel();
    _wake = Timer(Duration(milliseconds: _minMs), () {
      if (mounted && _run && !_tick.isActive) _tick.start();
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final st = SettingsScope.of(context);
    final run = st.fx && st.aurora;
    // Die Wolken wandern < 1 px pro Bild: 30 bzw. 20 Bilder/s sehen identisch aus wie 120,
    // sparen aber jedes zweite Neuzeichnen aller Glasflaechen im Leerlauf.
    // 20 bzw. 15 Bilder/s: die Wolken sind weich genug, dass man den Unterschied nicht sieht
    _minMs = st.quality ? 50 : 66;
    if (run && !_run) {
      _run = true;
      if (!_tick.isActive) _tick.start();
    } else if (!run && _run) {
      _run = false;
      _wake?.cancel();
      if (_tick.isActive) _tick.stop();
    }
    if (!run) _t.value = 0; // stehendes Bild: auf allen Seiten gleich
  }

  @override
  void dispose() {
    _wake?.cancel();
    _tick.dispose();
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final st = SettingsScope.of(context);
    return RepaintBoundary(
      child: CustomPaint(size: Size.infinite, painter: _AuroraPainter(_t, st.accent, dark, st.quality, _cache)),
    );
  }
}

/// App-Hintergrund: eigenes Foto/GIF (unscharf wenn sigma > 0) oder die Aurora.
class AppBackground extends StatelessWidget {
  final double sigma;
  final Widget child;

  /// Lesbare Seite: immer stark weichgezeichnet und leicht abgedunkelt (fest, keine Einstellung).
  final bool readable;
  const AppBackground({super.key, required this.sigma, required this.child, this.readable = false});

  static bool _animated(String p) {
    final l = p.toLowerCase();
    return l.endsWith('.gif') || l.endsWith('.webp');
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;
    // LiquidOS: Hintergrundbild im iOS-Stil (oder ruhiges Grau). Lesbare Seiten wie die
    // Einstellungen bleiben grau wie bei iOS; echtes Schwarz (OLED) geht im Dunkeln vor.
    if (st.liquidOs) {
      final w = Los.wallIndex(st.losBg);
      // 3.6.2: der Hintergrund fuellt immer den ganzen Schirm. Lese-Seiten (Einstellungen) zeigen ihn
      // weichgezeichnet und ruhig hinter deckenden Karten statt grau; echtes Schwarz (OLED) geht vor.
      final img = w > 0 && !(dark && st.oled);
      final glassCards = img && !readable && (st.skin == Skin.hyper || st.skin == Skin.ios);
      // 3.6.3: dezenter Saison-Akzent im Bild (statt Schneefall) und bei LiquidOS fliessendes Licht
      final season = st.seasonFx ? Walls.seasonOf() : Season.none;
      final light = img && !readable && st.skin == Skin.ios && st.fx;
      final amb = Walls.ambient(st.skin, w, dark) ?? const Color(0xFF6FA8FF);
      return Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: Los.bg(dark, st.oled)),
          // Nothing ohne Bild: feines Punktraster (Markenzeichen), auf Lese-Seiten nicht
          if (st.skin == Skin.nothing && !readable && !img)
            RepaintBoundary(
              child: CustomPaint(painter: DotGridPainter(dark ? const Color(0x14FFFFFF) : const Color(0x0F000000))),
            ),
          // gezeichneter Hintergrund (walls.dart): einmal gerendert, danach ein fertiges Bild
          if (img)
            RepaintBoundary(
              child: WallView(skin: st.skin, index: w, dark: dark, soft: readable, season: season),
            ),
          // Licht im Bild, das durch Leiste und Fenster (Liquid Glass) scheint
          if (light)
            LiquidLight(
              dark: dark,
              c1: amb,
              c2: HSLColor.fromColor(amb)
                  .withHue((HSLColor.fromColor(amb).hue + 25) % 360)
                  .withLightness(0.62)
                  .toColor(),
              amount: st.quality ? 1 : 0.75,
              winter: season == Season.winter ? 1 : 0,
              animate: !(MediaQuery.maybeDisableAnimationsOf(context) ?? false),
            ),
          if (img && readable)
            IgnorePointer(
              child: ColoredBox(color: Los.bg(dark, false).withValues(alpha: dark ? 0.52 : 0.58)),
            ),
          // LiquidOS: Inhaltskarten als Material ueber dem Bild; HyperOS: Soft-Light-Glas (alle Karten der
          // Seite teilen eine Hintergrund-Aufnahme). One UI und Nothing bleiben deckend.
          if (glassCards) _LosWall(child: st.skin == Skin.hyper ? BackdropGroup(child: child) : child) else child,
        ],
      );
    }
    final path = st.bgPath;
    Widget layer;
    if (path == null && dark && st.oled) {
      layer = const ColoredBox(color: Colors.black); // echtes Schwarz (OLED)
    } else if (path == null) {
      layer = const AuroraBackdrop();
    } else if (_animated(path)) {
      layer = RepaintBoundary(
        child: _LivePhoto(path: path, sigma: sigma, dark: dark, zoom: st.bgZoom, ax: st.bgAx, ay: st.bgAy),
      );
    } else {
      layer = RepaintBoundary(
        child: _BakedPhoto(
          path: path,
          sharp: sigma <= 0.1,
          blur: readable ? math.max(st.bgBlur, 34.0) : st.bgBlur,
          dark: dark,
          zoom: st.bgZoom,
          ax: st.bgAx,
          ay: st.bgAy,
        ),
      );
    }
    return Stack(
      fit: StackFit.expand,
      children: [
        layer,
        // Lesbare Seiten: ruhiger Schleier ueber dem Hintergrund
        if (readable)
          IgnorePointer(
            child: ColoredBox(
              color: dark
                  ? Colors.black.withValues(alpha: path == null ? 0.18 : 0.3)
                  : Colors.white.withValues(alpha: path == null ? 0.12 : 0.22),
            ),
          ),
        // eine gemeinsame Hintergrund-Aufnahme fuer alle Glaskarten der Seite (siehe GlassPanel)
        BackdropGroup(child: child),
      ],
    );
  }
}

/// Bild bildfuellend mit Ausschnitt: [zoom] >= 1 vergroessert, [ax]/[ay] (-1..1) waehlen,
/// welcher Teil sichtbar ist (wie Alignment). Gleiche Rechnung wie im Ausschnitt-Editor.
class CroppedImage extends StatelessWidget {
  final String path;
  final double zoom, ax, ay;
  final int? cacheWidth;
  final Widget? error;
  const CroppedImage({
    super.key,
    required this.path,
    this.zoom = 1,
    this.ax = 0,
    this.ay = 0,
    this.cacheWidth,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    final a = Alignment(ax, ay);
    return ClipRect(
      child: Transform.scale(
        scale: zoom,
        alignment: a,
        child: Image.file(
          File(path),
          fit: BoxFit.cover,
          alignment: a,
          width: double.infinity,
          height: double.infinity,
          cacheWidth: cacheWidth,
          gaplessPlayback: true,
          errorBuilder: (_, __, ___) => error ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}

/// Animierte Bilder (GIF/WebP): live, mit Blur pro Bild.
class _LivePhoto extends StatelessWidget {
  final String path;
  final double sigma;
  final bool dark;
  final double zoom, ax, ay;
  const _LivePhoto({
    required this.path,
    required this.sigma,
    required this.dark,
    required this.zoom,
    required this.ax,
    required this.ay,
  });

  @override
  Widget build(BuildContext context) {
    // nur Groesse/Pixeldichte abonnieren (nicht Tastatur & Co.)
    final cw = math.min(
      1600,
      (MediaQuery.sizeOf(context).longestSide * MediaQuery.devicePixelRatioOf(context) * 0.6).round(),
    );
    return TweenAnimationBuilder<double>(
      tween: Tween(end: sigma),
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
      builder: (_, s, __) {
        Widget img = CroppedImage(
          path: path,
          zoom: zoom,
          ax: ax,
          ay: ay,
          cacheWidth: (cw * zoom).round(),
          error: const AuroraBackdrop(),
        );
        if (s > 0.1) {
          img = ImageFiltered(
            imageFilter: ui.ImageFilter.blur(sigmaX: s, sigmaY: s, tileMode: TileMode.mirror),
            child: img,
          );
        }
        return Stack(
          fit: StackFit.expand,
          children: [
            img,
            ColoredBox(color: (dark ? Colors.black : Colors.white).withValues(alpha: 0.3 * (s / 20).clamp(0.0, 1.0))),
          ],
        );
      },
    );
  }
}

/// Standbild: wird EINMAL scharf und einmal unscharf in ein fertiges Bild gerechnet
/// (nur neu bei anderer Groesse/Staerke). Pro Bild kostet es dann nur ein Textur-Rechteck
/// statt eines Vollbild-Blurs; der Wechsel scharf/unscharf blendet weich ueber.
class _BakedPhoto extends StatefulWidget {
  final String path;
  final bool sharp; // gerade scharf anzeigen (Profil)
  final double blur; // Staerke der unscharfen Variante
  final bool dark;
  final double zoom, ax, ay; // Ausschnitt
  const _BakedPhoto({
    required this.path,
    required this.sharp,
    required this.blur,
    required this.dark,
    this.zoom = 1,
    this.ax = 0,
    this.ay = 0,
  });
  @override
  State<_BakedPhoto> createState() => _BakedPhotoState();
}

/// Fertig gerechnete Hintergruende, geteilt zwischen allen Seiten: eine neu geoeffnete
/// Seite zeigt das Bild sofort, statt es waehrend der Animation neu zu rechnen.
/// Haelt eigene Handles (clone), jede Seite bekommt ihr eigenes.
class _BakeCache {
  static final _m = <String, ui.Image>{};

  static ui.Image? take(String k) {
    final i = _m.remove(k);
    if (i == null) return null;
    _m[k] = i; // zuletzt benutzt nach hinten
    return i.clone();
  }

  static void put(String k, ui.Image img) {
    // Bilder eines alten (entfernten/ersetzten) Hintergrunds sofort freigeben
    final path = k.split('|')[1];
    _m.removeWhere((key, v) {
      final drop = key.split('|')[1] != path;
      if (drop) v.dispose();
      return drop;
    });
    _m.remove(k)?.dispose();
    _m[k] = img.clone();
    while (_m.length > 4) {
      _m.remove(_m.keys.first)?.dispose();
    }
  }
}

class _BakedPhotoState extends State<_BakedPhoto> {
  ui.Image? _sharpImg, _blurImg;
  String? _sharpKey, _blurKey; // wofuer die Bilder gerechnet sind
  bool _failed = false;
  Timer? _debounce;
  int _gen = 0;
  Size _size = Size.zero;
  double _dpr = 1;
  String? _pendingKey; // Ziel der laufenden/geplanten Berechnung

  bool get _needBlur => widget.blur > 0.1;
  // Die scharfe Fassung (Profil-Tab) wird kurz nach dem Start im Hintergrund mitgerechnet,
  // damit das Profil sofort scharf da ist und nicht erst beim Wechseln rechnen muss.
  bool _warmSharp = false;
  Timer? _warmTimer;
  bool get _needSharp => widget.sharp || !_needBlur || _warmSharp;

  // Aufloesungen: scharf = volle Aufloesung (max. 2800 px), unscharf = halbe
  // (der Blur verdeckt den Unterschied, spart 75 % Speicher und Rechenzeit).
  double get _kSharp => math.min(_dpr, 2800 / math.max(1, _size.longestSide));
  double get _kBlur => math.min(_dpr * 0.5, _kSharp);

  String get _crop => '${widget.zoom}|${widget.ax}|${widget.ay}';
  String get _wantSharp => 'S|${widget.path}|$_size|$_dpr|$_crop';
  String get _wantBlur => 'B|${widget.path}|$_size|$_dpr|${widget.blur}|$_crop';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final size = MediaQuery.sizeOf(context), dpr = MediaQuery.devicePixelRatioOf(context);
    final changed = size != _size || dpr != _dpr;
    _size = size;
    _dpr = dpr;
    if (changed) _request();
  }

  @override
  void didUpdateWidget(_BakedPhoto old) {
    super.didUpdateWidget(old);
    _request();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _warmTimer?.cancel();
    _gen++;
    _sharpImg?.dispose();
    _blurImg?.dispose();
    super.dispose();
  }

  bool get _upToDate =>
      (!_needSharp || (_sharpImg != null && _sharpKey == _wantSharp)) &&
      (!_needBlur || (_blurImg != null && _blurKey == _wantBlur));

  void _setSharp(ui.Image? i, String? k) {
    final old = _sharpImg;
    _sharpImg = i;
    _sharpKey = k;
    if (old != null && old != i) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  void _setBlur(ui.Image? i, String? k) {
    final old = _blurImg;
    _blurImg = i;
    _blurKey = k;
    if (old != null && old != i) WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  /// Wird nur aus didChangeDependencies/didUpdateWidget gerufen: danach wird ohnehin gebaut.
  void _request() {
    if (_size.isEmpty || _upToDate) return;
    // Schon fertig im gemeinsamen Speicher? Dann sofort, ohne Rechnen.
    if (_needSharp && _sharpKey != _wantSharp) {
      final i = _BakeCache.take(_wantSharp);
      if (i != null) _setSharp(i, _wantSharp);
    }
    if (_needBlur && _blurKey != _wantBlur) {
      final i = _BakeCache.take(_wantBlur);
      if (i != null) _setBlur(i, _wantBlur);
    }
    if (_upToDate) {
      _failed = false;
      return;
    }
    final key = '${_needSharp ? _wantSharp : ''}#${_needBlur ? _wantBlur : ''}';
    if (key == _pendingKey) return;
    _pendingKey = key;
    _debounce?.cancel();
    final first = _sharpImg == null && _blurImg == null;
    _debounce = Timer(first ? Duration.zero : const Duration(milliseconds: 220), _bake);
  }

  Future<void> _bake() async {
    final gen = ++_gen;
    final path = widget.path, size = _size, blur = widget.blur;
    final sKey = _wantSharp, bKey = _wantBlur;
    final needSharp = _needSharp && _sharpKey != sKey;
    final needBlur = _needBlur && _blurKey != bKey;
    final kSharp = _kSharp, kBlur = _kBlur;
    final zoom = widget.zoom, ax = widget.ax, ay = widget.ay;
    ui.Image? src;
    try {
      final bytes = await File(path).readAsBytes();
      final buf = await ui.ImmutableBuffer.fromUint8List(bytes);
      final desc = await ui.ImageDescriptor.encoded(buf);
      final k = needSharp ? kSharp : kBlur;
      final cover = math.max(size.width * k / desc.width, size.height * k / desc.height) * zoom;
      final codec = cover < 1
          ? await desc.instantiateCodec(targetWidth: math.max(1, (desc.width * cover).ceil()))
          : await desc.instantiateCodec();
      src = (await codec.getNextFrame()).image;
      codec.dispose();
      desc.dispose();
      buf.dispose();
      if (gen != _gen || !mounted) return;

      ui.Image? newSharp, newBlur;
      if (needSharp) newSharp = await _render(src, size, kSharp, 0, zoom, ax, ay);
      if (needBlur && gen == _gen && mounted) {
        newBlur = await _render(src, size, kBlur, blur, zoom, ax, ay);
      }
      if (gen != _gen || !mounted) {
        newSharp?.dispose();
        newBlur?.dispose();
        return;
      }
      if (newSharp != null) _BakeCache.put(sKey, newSharp);
      if (newBlur != null) _BakeCache.put(bKey, newBlur);
      _pendingKey = null;
      setState(() {
        _failed = false;
        if (newSharp != null) _setSharp(newSharp, sKey);
        if (newBlur != null) _setBlur(newBlur, bKey);
      });
      if (!_warmSharp && _warmTimer == null) {
        _warmTimer = Timer(const Duration(milliseconds: 2500), () {
          if (!mounted) return;
          _warmSharp = true;
          _request();
        });
      }
    } catch (_) {
      _pendingKey = null;
      if (mounted && gen == _gen) setState(() => _failed = true);
    } finally {
      src?.dispose();
    }
  }

  /// Zeichnet das Bild bildfuellend (cover) in die Zielgroesse, optional geblurrt.
  Future<ui.Image> _render(ui.Image src, Size size, double k, double sigma, double zoom, double ax, double ay) async {
    final tw = math.max(1, (size.width * k).round());
    final th = math.max(1, (size.height * k).round());
    final bounds = Rect.fromLTWH(0, 0, tw.toDouble(), th.toDouble());
    final rec = ui.PictureRecorder();
    final canvas = Canvas(rec, bounds);
    final sc = math.max(tw / src.width, th / src.height) * zoom;
    final w = src.width * sc, h = src.height * sc;
    // Ausschnitt wie Alignment: -1 = linker/oberer Rand, 1 = rechter/unterer Rand
    final dst = Rect.fromLTWH((tw - w) * (ax + 1) / 2, (th - h) * (ay + 1) / 2, w, h);
    final blurred = sigma > 0.1;
    if (blurred) {
      final sg = sigma * k;
      canvas.saveLayer(
        bounds,
        Paint()..imageFilter = ui.ImageFilter.blur(sigmaX: sg, sigmaY: sg, tileMode: TileMode.mirror),
      );
    }
    canvas.drawImageRect(
      src,
      Rect.fromLTWH(0, 0, src.width.toDouble(), src.height.toDouble()),
      dst,
      Paint()..filterQuality = FilterQuality.medium,
    );
    if (blurred) canvas.restore();
    final pic = rec.endRecording();
    final out = await pic.toImage(tw, th);
    pic.dispose();
    return out;
  }

  @override
  Widget build(BuildContext context) {
    if (_failed) {
      return _LivePhoto(
        path: widget.path,
        sigma: widget.sharp ? 0 : widget.blur,
        dark: widget.dark,
        zoom: widget.zoom,
        ax: widget.ax,
        ay: widget.ay,
      );
    }
    final eff = widget.sharp ? 0.0 : widget.blur;
    final sharpImg = _sharpImg, blurImg = _needBlur ? _blurImg : null;
    // Waehrend ein neues Bild gerechnet wird, bleibt das alte stehen (kein Aufblitzen).
    Widget raw(ui.Image i) => SizedBox.expand(
      child: RawImage(image: i, fit: BoxFit.cover, filterQuality: FilterQuality.medium),
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: widget.dark ? const Color(0xFF0B0B10) : const Color(0xFFF4F2F8)),
        if (blurImg != null) raw(blurImg),
        AnimatedOpacity(
          opacity: sharpImg != null && (widget.sharp || blurImg == null) ? 1 : 0,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
          child: sharpImg != null ? raw(sharpImg) : const SizedBox.expand(),
        ),
        TweenAnimationBuilder<double>(
          tween: Tween(end: eff),
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeOutCubic,
          builder: (_, s, __) => ColoredBox(
            color: (widget.dark ? Colors.black : Colors.white).withValues(alpha: 0.3 * (s / 20).clamp(0.0, 1.0)),
          ),
        ),
      ],
    );
  }
}

// ===================================================================
//  Tab-Leiste
// ===================================================================

/// Tab-Leiste aus echtem Liquid Glass (liquid_glass_renderer). Ruhige Auswahl-Flaeche; beim Antippen
/// oder Ziehen schwillt die Leiste leicht an und ueber der Auswahl erscheint eine klare Glas-Lupe, die
/// dem Finger folgt und per Feder auf dem Tab einrastet. Die Akzentfarbe ist genau auf die Auswahl
/// zugeschnitten und gleitet mit. Unter 60 px Hoehe (beim Scrollen) verschwinden die Beschriftungen.
/// [corner] = null: Kapsel wie iOS 26 (Standard-Design); sonst ein abgerundetes Quadrat mit
/// konzentrischen Innenformen (LiquidOS 3.6.1).
/// Vorbild: das Beispiel `IosBottomBar`/`LoupeTabBar` aus liquid_glass_renderer.
/// Liquid Glass leuchtet beim Beruehren von innen (GlassGlow des Pakets), nur wenn [on].
Widget _glowIf(bool on, bool dark, Widget child) => on
    ? GlassGlow(
        glowColor: Colors.white.withValues(alpha: dark ? 0.16 : 0.26),
        glowRadius: 1.5,
        hitTestBehavior: HitTestBehavior.translucent,
        child: child,
      )
    : child;

class LosTabBar extends StatefulWidget {
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  final double height;
  final double? corner;
  const LosTabBar({
    super.key,
    required this.index,
    required this.items,
    required this.onChanged,
    this.height = 62,
    this.corner,
  });
  @override
  State<LosTabBar> createState() => _LosTabBarState();
}

class _LosTabBarState extends State<LosTabBar> with TickerProviderStateMixin {
  // Abstaende wie iOS 26: 9 pt seitlich zur ersten/letzten Kachel, 4 pt oben/unten
  static const _padH = 9.0, _padV = 4.0;
  static const _shadows = [BoxShadow(color: Color(0x1F000000), blurRadius: 24, offset: Offset(0, 8))];
  // klare Lupe: kein Frost, Brechung und Farbsaum nur im schmalen Rand; zeigt die Leiste 10 % kleiner
  static const _loupe = LiquidGlassSettings(
    refractionHeight: 15,
    refractionAmount: 10,
    refractionFitsShape: false,
    dispersion: -0.3,
    frost: 0,
    contourStrength: 0.3,
    backdropShrink: 0.1,
  );
  // Federn wie SwiftUI (gleiche Formel): Tippen snappy, Loslassen nach dem Ziehen bouncy
  // (uebernimmt den Schwung), Anschwellen/Lupe smooth ohne Nachschwingen
  static final _snappy = SpringDescription.withDurationAndBounce(
    duration: const Duration(milliseconds: 400),
    bounce: 0.15,
  );
  static final _bouncy = SpringDescription.withDurationAndBounce(
    duration: const Duration(milliseconds: 400),
    bounce: 0.3,
  );
  static final _smooth = SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 300));

  late final _pos = AnimationController.unbounded(vsync: this, value: widget.index.toDouble())..addListener(_tick);
  late final _press = AnimationController.unbounded(vsync: this);
  late final _sel2 = Listenable.merge([_pos, _press]);
  late int _sel = widget.index, _target = widget.index, _hover = widget.index;
  bool _held = false, _dragged = false;
  double _pressTo = 0, _finger = 0, _slot = 1, _w = 0;

  int get _last => widget.items.length - 1;
  double get _p => _press.value.clamp(0.0, 1.0);

  /// Rundung der Auswahl/Lupe: Kapsel oder konzentrisch zur Leiste (Leistenradius minus Rand).
  double _round(Rect r) {
    final c = widget.corner;
    return c == null ? r.shortestSide / 2 : math.min(r.shortestSide / 2, c - _padV + 2);
  }

  @override
  void didUpdateWidget(LosTabBar old) {
    super.didUpdateWidget(old);
    if (widget.items.length != old.items.length) {
      // Tabs dazu/weg: ohne Federn umsetzen
      _sel = _target = _hover = widget.index;
      _pos.value = widget.index.toDouble();
    } else if (widget.index != _sel) {
      _sel = widget.index;
      if (!_held) _moveTo(_sel);
    }
  }

  @override
  void dispose() {
    _pos.dispose();
    _press.dispose();
    super.dispose();
  }

  static void _spring(AnimationController c, SpringDescription s, double to, [double? v]) =>
      c.animateWith(SpringSimulation(s, c.value, to, v ?? c.velocity));

  /// Lupe bleibt, solange der Finger liegt oder die Auswahl noch unterwegs ist.
  void _tick() {
    final want = _held || (_pos.value - _target).abs() > 0.15 * math.max(_last, 1) ? 1.0 : 0.0;
    if (want == _pressTo) return;
    _pressTo = want;
    _spring(_press, _smooth, want);
  }

  /// Tab-Position unter dem Finger (das Anschwellen um die Mitte herausgerechnet).
  double _at(Offset local) {
    final x = _w / 2 + (local.dx - _w / 2) / (1 + 0.042 * _p);
    return (x - _padH) / _slot - 0.5;
  }

  void _moveTo(int t, [double? v]) {
    _target = t;
    _spring(_pos, v == null ? _snappy : _bouncy, t.toDouble(), v);
    _tick();
  }

  void _release(int t, [double? v]) {
    _held = _dragged = false;
    _hover = t;
    _moveTo(t, v);
    if (t != _sel) {
      _sel = t;
      widget.onChanged(t);
    }
  }

  void _down(Offset p) {
    _held = true;
    _dragged = false;
    _finger = _at(p);
    _spring(_pos, _snappy, _finger.clamp(0.0, _last.toDouble()));
    _tick();
  }

  void _drag(Offset p) {
    if (!_held) return;
    _dragged = true;
    _finger = _at(p);
    _pos.stop();
    // folgt dem Finger direkt, am Rand ein wenig Gummi
    final f = _finger;
    _pos.value = f < 0 ? f / 6 : (f > _last ? _last + (f - _last) / 6 : f);
    final r = f.round().clamp(0, _last);
    if (r != _hover) {
      _hover = r;
      Haptic.select();
    }
  }

  void _end(DragEndDetails d) {
    if (!_held) return;
    final v = d.velocity.pixelsPerSecond.dx / _slot;
    var t = _finger.round().clamp(0, _last);
    // Schwung traegt weiter (0,3 s vorausgedacht)
    if (v.abs() > 0.5 * math.max(_last, 1)) t = (_finger + v * 0.3).round().clamp(0, _last);
    Haptic.tap();
    _release(t, v);
  }

  /// Auswahlflaeche in Zeilen-Koordinaten: ruhig = Kachel + 4 pt, mit Lupe groesser
  /// und beim schnellen Gleiten etwas in die Laenge gezogen.
  Rect _rect(Size s) {
    final p = _p;
    final slot = s.width / widget.items.length;
    final v = _pos.velocity.abs();
    final sx = 1 + math.min(0.16, v * 0.03), sy = 1 - math.min(0.08, v * 0.015);
    return Rect.fromCenter(
      center: Offset((_pos.value + 0.5) * slot, s.height / 2),
      width: (slot + 8.3 + 20 * p) * sx,
      height: (s.height + 19 * p) * sy,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final lb = dark ? Brightness.dark : Brightness.light;
    final on = Theme.of(context).colorScheme.onSurface;
    final h = widget.height;
    final st = SettingsScope.of(context);
    // Leiste und Lupe lesen den Hintergrund einmal und nur so gross wie die Leiste (statt je einmal
    // den ganzen Bildschirm); die Lupe bricht trotzdem die Leiste darunter, gleiches Aussehen
    return LiquidGlassCapture(
      child: LiquidGlassLayer(
        // Standard-Design: immer die volle Glas-Qualitaet (nur diese eine Glasflaeche)
        settings: losGlassSettings(lb, 0.3, quality: st.quality || !st.liquidOs).copyWith(refractionFitsShape: false),
        defaultAppearance: LiquidGlassAppearance.ios27Regular(brightness: lb),
        child: LayoutBuilder(
          builder: (context, c) {
            _w = c.maxWidth;
            _slot = (_w - _padH * 2) / widget.items.length;
            final rows = Size(_w - _padH * 2, h - _padV * 2);
            final bar = LiquidGlass(
              shape: LiquidRoundedSuperellipse(borderRadius: widget.corner ?? h / 2),
              // 4.1.1: in der Form clippen – das Leuchten waechst beim Loslassen auf das 10-Fache und
              // wurde sonst ausserhalb der Leiste an der Kante der Hintergrund-Aufnahme als Kasten abgeschnitten
              clipBehavior: Clip.antiAlias,
              shadows: _shadows,
              // Glas leuchtet am Finger von innen (Paket-eigenes Leuchten, liegt in der Glasflaeche); OG bleibt wie es war
              child: _glowIf(
                !st.ogMode,
                dark,
                SizedBox(
                  width: _w,
                  height: h,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: _padH, vertical: _padV),
                    child: RepaintBoundary(child: _rows(rows, on, dark)),
                  ),
                ),
              ),
            );
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) {
                Haptic.tap();
                _release(_at(d.localPosition).round().clamp(0, _last));
              },
              onHorizontalDragDown: (d) => _down(d.localPosition),
              onHorizontalDragStart: (d) => _drag(d.localPosition),
              onHorizontalDragUpdate: (d) => _drag(d.localPosition),
              onHorizontalDragEnd: _end,
              onHorizontalDragCancel: () {
                if (_held) _release(_dragged ? _finger.round().clamp(0, _last) : _sel);
              },
              child: AnimatedBuilder(
                animation: _press,
                builder: (_, child) => Transform.scale(scale: 1 + 0.042 * _p, child: child),
                child: Stack(clipBehavior: Clip.none, children: [bar, _loupeLayer(rows)]),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _rows(Size size, Color on, bool dark) {
    final labels = ((widget.height - 54) / 6).clamp(0.0, 1.0);
    Widget row(Color c, bool active) => Row(
      children: [
        for (var i = 0; i <= _last; i++)
          Expanded(
            child: active
                ? _item(i, c, labels, true)
                : Semantics(
                    button: true,
                    selected: i == _sel,
                    label: widget.items[i].$3,
                    onTap: () => _release(i),
                    excludeSemantics: true,
                    child: _item(i, c, labels, false),
                  ),
          ),
      ],
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        // ruhige Auswahl-Kapsel (verblasst, sobald die Lupe da ist)
        CustomPaint(
          painter: _PlatterPainter(
            _rect,
            _round,
            () => 1 - _p,
            dark ? const Color(0x24FFFFFF) : const Color(0x14000000),
            _sel2,
          ),
        ),
        ClipPath(
          clipper: _SelClipper(_rect, _round, _sel2, inverse: true),
          child: row(on.withValues(alpha: 0.88), false),
        ),
        // Akzent nur innerhalb der Auswahl; unter der Lupe vergroessert (gleicht deren Verkleinerung aus)
        IgnorePointer(
          child: ExcludeSemantics(
            child: ClipPath(
              clipper: _SelClipper(_rect, _round, _sel2),
              child: AnimatedBuilder(
                animation: _sel2,
                builder: (_, child) => Transform.scale(
                  scale: 1 + 0.2 * _p,
                  alignment: Alignment.topLeft,
                  origin: _rect(size).center,
                  child: child,
                ),
                child: row(accent, true),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _item(int i, Color c, double labels, bool active) {
    final it = widget.items[i];
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SelectBounce(
          selected: active,
          child: Icon(active ? it.$2 : it.$1, size: 24, color: c),
        ),
        if (labels > 0.02)
          Opacity(
            opacity: labels,
            child: Padding(
              padding: const EdgeInsets.only(top: 3),
              // bei vielen Tabs (bis zu sechs) wird die Beschriftung kleiner statt ueber den Nachbarn zu laufen
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  it.$3,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, letterSpacing: 0.1, color: c),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _loupeLayer(Size rows) => Positioned.fill(
    child: IgnorePointer(
      child: AnimatedBuilder(
        animation: _sel2,
        builder: (_, __) {
          final p = _p;
          // in Ruhe gar keine Glasebene (spart eine Backdrop-Kopie)
          if (p < 0.005) return const SizedBox.shrink();
          final r = _rect(rows).shift(const Offset(_padH, _padV));
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned.fromRect(
                rect: r,
                child: CustomPaint(
                  painter: _LoupeShadow(p, _round(r)),
                  child: LiquidGlass.withOwnLayer(
                    settings: _loupe,
                    appearance: LiquidGlassAppearance(visibility: p),
                    shape: LiquidRoundedSuperellipse(borderRadius: _round(r)),
                    child: const SizedBox.expand(),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}

/// Auswahl-Form (Superellipse) als Clip; [inverse] = alles ausser der Auswahl.
class _SelClipper extends CustomClipper<Path> {
  final Rect Function(Size) rect;
  final double Function(Rect) round;
  final bool inverse;
  _SelClipper(this.rect, this.round, Listenable l, {this.inverse = false}) : super(reclip: l);
  @override
  Path getClip(Size size) {
    final r = rect(size).inflate(2);
    final p = Path()..addRSuperellipse(RSuperellipse.fromRectAndRadius(r, Radius.circular(round(r))));
    if (!inverse) return p;
    return p
      ..addRect((Offset.zero & size).inflate(24))
      ..fillType = PathFillType.evenOdd;
  }

  @override
  bool shouldReclip(_SelClipper old) => old.inverse != inverse;
}

class _PlatterPainter extends CustomPainter {
  final Rect Function(Size) rect;
  final double Function(Rect) round;
  final double Function() opacity;
  final Color color;
  _PlatterPainter(this.rect, this.round, this.opacity, this.color, Listenable l) : super(repaint: l);
  @override
  void paint(Canvas canvas, Size size) {
    final o = opacity().clamp(0.0, 1.0);
    if (o == 0) return;
    final r = rect(size);
    canvas.drawRSuperellipse(
      RSuperellipse.fromRectAndRadius(r, Radius.circular(round(r))),
      Paint()..color = color.withValues(alpha: color.a * o),
    );
  }

  @override
  bool shouldRepaint(_PlatterPainter old) => old.color != color;
}

/// Weicher Schatten der Lupe, nur aussen gemalt (innen bleibt sie so hell wie die Leiste).
class _LoupeShadow extends CustomPainter {
  final double v, radius;
  const _LoupeShadow(this.v, this.radius);
  @override
  void paint(Canvas canvas, Size size) {
    final rr = RSuperellipse.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(math.min(radius, size.shortestSide / 2)),
    );
    canvas
      ..save()
      ..clipPath(
        Path()
          ..addRect(rr.outerRect.inflate(60))
          ..addRSuperellipse(rr)
          ..fillType = PathFillType.evenOdd,
      )
      ..drawRSuperellipse(
        rr,
        Paint()
          ..color = Color.fromRGBO(0, 0, 0, 0.1 * v)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 15),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(_LoupeShadow old) => old.v != v || old.radius != radius;
}

/// LiquidOS im Performance-Modus: der klassische Apple-Look vor Liquid Glass. Leiste ueber die
/// ganze Breite, Milchglas mit feiner Linie oben, Auswahl nur ueber die Farbe.
/// Ueber die Tab-Leiste streichen: die Auswahl folgt dem Finger (Tab fuer Tab, mit Haptik),
/// beim Loslassen wird gewechselt. [builder] bekommt den gerade angezeigten Tab.
class ScrubTabs extends StatefulWidget {
  final int index, count;
  final ValueChanged<int> onChanged;
  final Widget Function(int shown) builder;
  const ScrubTabs({
    super.key,
    required this.index,
    required this.count,
    required this.onChanged,
    required this.builder,
  });
  @override
  State<ScrubTabs> createState() => _ScrubTabsState();
}

class _ScrubTabsState extends State<ScrubTabs> {
  int? _shown;
  double _w = 1;

  void _at(double x) {
    final i = (x / (_w / widget.count)).floor().clamp(0, widget.count - 1);
    if (i == _shown) return;
    Haptic.select();
    setState(() => _shown = i);
  }

  void _end() {
    final i = _shown;
    setState(() => _shown = null);
    if (i != null && i != widget.index) widget.onChanged(i);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      _w = c.maxWidth;
      return GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragStart: (d) => _at(d.localPosition.dx),
        onHorizontalDragUpdate: (d) => _at(d.localPosition.dx),
        onHorizontalDragEnd: (_) => _end(),
        onHorizontalDragCancel: () => setState(() => _shown = null),
        child: widget.builder(_shown ?? widget.index),
      );
    },
  );
}

class ClassicTabBar extends StatelessWidget {
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  const ClassicTabBar({super.key, required this.index, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final on = Theme.of(context).colorScheme.onSurface;
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: (dark ? const Color(0xFF161618) : const Color(0xFFF9F9F9)).withValues(alpha: 0.86),
            border: Border(top: BorderSide(color: on.withValues(alpha: 0.14), width: 0.5)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 50,
              child: ScrubTabs(
                index: index,
                count: items.length,
                onChanged: onChanged,
                builder: (index) => Row(
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: Semantics(
                          button: true,
                          selected: i == index,
                          label: items[i].$3,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              if (i == index) return;
                              Haptic.select();
                              onChanged(i);
                            },
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SelectBounce(
                                  selected: i == index,
                                  child: Icon(
                                    i == index ? items[i].$2 : items[i].$1,
                                    size: 25,
                                    color: i == index ? accent : on.withValues(alpha: 0.45),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  items[i].$3,
                                  maxLines: 1,
                                  overflow: TextOverflow.fade,
                                  softWrap: false,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: i == index ? accent : on.withValues(alpha: 0.45),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
