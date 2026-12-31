import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/cupertino.dart' show CupertinoSliverRefreshControl, RefreshIndicatorMode;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter/physics.dart' show SpringSimulation, SpringDescription;
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart' show LiquidGlassVisibility;

import '../settings.dart';
import 'app_icons.dart';
import 'dot_text.dart';
import 'drop_refresh.dart' show DropPainter;
import 'glass.dart';
import '../fun/season.dart' show snowCapsOn, SnowCap, withSnowCap;
import '../i18n.dart';

// ===================================================================
//  Fenster (Bottom Sheet) und Dialoge
// ===================================================================

/// Unteres Fenster im Glas-Stil mit Griff, optionalem Titel und Ziehen zum Schliessen.
/// 3.6.2: In den System-Designs oeffnet jedes System seine Fenster und Menues anders
/// (Recherche Dez. 2026) – Apple laesst das Glas aus dem getippten Knopf wachsen, HyperOS hebt es
/// weich an und zeichnet den Hintergrund weich, One UI schiebt eine Milchscheibe von unten herein,
/// Nothing blendet kurz und sachlich ein. Knoepfe im Fenster leuchten beim Beruehren.
Future<T?> showGlassSheet<T>(BuildContext context, Widget child, {String? title}) {
  final st = SettingsScope.of(context);
  if (st.liquidOs) {
    return Navigator.of(context).push<T>(
      _SkinSheetRoute<T>(
        skin: Los.skin,
        origin: LastTouch.recent,
        blurBehind: Los.skin == Skin.hyper && !st.simpleGlass,
        capturedThemes: InheritedTheme.capture(from: context, to: Navigator.of(context).context),
        builder: (ctx) => _SheetBody(title: title, child: child),
      ),
    );
  }
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    constraints: const BoxConstraints(maxWidth: 600),
    backgroundColor: Colors.transparent,
    elevation: 0,
    barrierColor: Colors.black.withValues(alpha: 0.38),
    sheetAnimationStyle: AnimationStyle(
      duration: const Duration(milliseconds: 520),
      reverseDuration: const Duration(milliseconds: 280),
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInCubic,
    ),
    builder: (ctx) => _SheetBody(title: title, child: child),
  );
}

/// Inhalt eines Fensters: Glasflaeche mit Griff, Titel und scrollbarem Inhalt.
class _SheetBody extends StatelessWidget {
  final String? title;
  final Widget child;
  const _SheetBody({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    // Fenster sitzen auf dem Handy unten: HyperOS 12 vom Rand mit 32er Ecken, One UI 10 mit 26,
    // Nothing 28, iOS 40
    final skin = liquidOsOf(context) ? Los.skin : null;
    final side = switch (skin) {
      Skin.hyper => 12.0,
      _ => 10.0,
    };
    final t = title;
    // Konzentrisch: Standard/iOS: Sheet-Ecke = Kapsel-Knopf (29) + Abstand unten (18) -> 47;
    // One UI/HyperOS/Nothing behalten ihre Sheet-Ecke, die Knoepfe darin passen sich an (ConcentricScope).
    const pad = 18.0;
    final radius = switch (skin) {
      null || Skin.ios => 29.0 + pad,
      Skin.hyper => 32.0,
      Skin.oneui => 26.0,
      Skin.nothing => 28.0,
    };
    return Padding(
      padding: EdgeInsets.fromLTRB(side, 0, side, math.max(mq.viewInsets.bottom, mq.padding.bottom) + 10),
      child: GlassPanel(
        radius: radius,
        backdrop: true,
        padding: const EdgeInsets.fromLTRB(20, 10, 20, pad),
        child: ConcentricScope(
          radius: radius,
          pad: pad,
          child: TouchLightZone(
            child: SizedBox(
              width: double.infinity,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: mq.size.height * 0.78),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: skin == Skin.nothing ? 28 : 42,
                      height: skin == Skin.nothing ? 3 : 5,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: ShapeDecoration(
                        color: on.withValues(alpha: 0.28),
                        shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(3)),
                      ),
                    ),
                    if (t != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: SizedBox(
                          width: double.infinity,
                          child: Text(
                            t,
                            style: switch (skin) {
                              null => const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -0.4),
                              Skin.ios => TextStyle(
                                fontFamily: uf('InterDisplay'),
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.2,
                              ),
                              Skin.oneui => TextStyle(
                                fontFamily: uf('SamsungOne'),
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                              ),
                              Skin.hyper => const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                              Skin.nothing => const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w300,
                                letterSpacing: -0.2,
                              ),
                            },
                          ),
                        ),
                      ),
                    Flexible(
                      child: SingleChildScrollView(physics: skinPhysics(), child: child),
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

/// Fenster-Route der System-Designs: eigene Ein- und Ausblendung je System, Ziehen zum Schliessen.
class _SkinSheetRoute<T> extends PopupRoute<T> {
  final Skin skin;
  final Offset? origin;
  final bool blurBehind;
  final CapturedThemes capturedThemes;
  final WidgetBuilder builder;
  _SkinSheetRoute({
    required this.skin,
    required this.origin,
    required this.blurBehind,
    required this.capturedThemes,
    required this.builder,
  });

  @override
  Color? get barrierColor => switch (skin) {
    Skin.ios => const Color(0x33000000), // iOS: 20 % Schleier
    Skin.hyper => const Color(0x26000000), // HyperOS: wenig Schleier, dafuer weich gezeichnet
    Skin.oneui => const Color(0x4D000000), // One UI: 30 % Dim
    Skin.nothing => const Color(0x8C000000), // Nothing: kraeftig abgedunkelt, sachlich
  };
  @override
  bool get barrierDismissible => true;
  @override
  String? get barrierLabel => 'Schliessen';
  @override
  Duration get transitionDuration => Duration(
    milliseconds: switch (skin) {
      Skin.ios => 520,
      Skin.hyper => 440,
      Skin.oneui => 420,
      Skin.nothing => 260,
    },
  );
  @override
  Duration get reverseTransitionDuration => Duration(
    milliseconds: switch (skin) {
      Skin.nothing => 170,
      Skin.ios => 300,
      _ => 260,
    },
  );

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    final mq = MediaQuery.of(context);
    // Material (durchsichtig) liefert Textstil, Auswahl-Farben und Tinte wie beim normalen Bottom Sheet –
    // ohne ihn zeichnet Flutter Text als Fehlerdarstellung (gross, rot, gelb unterstrichen).
    return capturedThemes.wrap(
      Material(
        type: MaterialType.transparency,
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: Padding(
            padding: EdgeInsets.only(top: mq.padding.top + 8),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: _DragToClose(
                  route: this,
                  child: Builder(builder: builder),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final size = MediaQuery.sizeOf(context);
    final reduce = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    Widget sheet;
    if (reduce) {
      sheet = FadeTransition(opacity: animation, child: child);
    } else {
      switch (skin) {
        case Skin.ios:
          // Glas waechst aus dem getippten Knopf (ohne Ueberschwingen, "smooth"), materialisiert dabei
          final o = origin ?? Offset(size.width / 2, size.height);
          final grow = CurvedAnimation(
            parent: animation,
            curve: const Cubic(0.2, 0.9, 0.22, 1),
            reverseCurve: Curves.easeInCubic,
          );
          sheet = AnimatedBuilder(
            animation: grow,
            child: child,
            builder: (context, child) {
              final v = grow.value.clamp(0.0, 1.0);
              return LiquidGlassVisibility(
                visibility: Curves.easeOut.transform((v * 1.6).clamp(0.0, 1.0)),
                child: Opacity(
                  opacity: Curves.easeOut.transform((v * 1.4).clamp(0.0, 1.0)),
                  child: Transform.scale(
                    scale: 0.18 + 0.82 * v,
                    origin: Offset(o.dx - size.width / 2, o.dy - size.height / 2),
                    child: child,
                  ),
                ),
              );
            },
          );
        case Skin.hyper:
          // weich angehoben (Folme, ohne Ueberschwingen), Flaeche bleibt starr
          final c = CurvedAnimation(
            parent: animation,
            curve: const Cubic(0.2, 0.8, 0.2, 1),
            reverseCurve: Curves.easeIn,
          );
          sheet = FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: const Interval(0, 0.6, curve: Curves.easeOut),
            ),
            child: SlideTransition(
              position: Tween(begin: const Offset(0, 0.08), end: Offset.zero).animate(c),
              child: ScaleTransition(
                scale: Tween(begin: 0.94, end: 1.0).animate(c),
                alignment: Alignment.bottomCenter,
                child: child,
              ),
            ),
          );
        case Skin.oneui:
          // Samsung-Kurve (sineOut80), kommt ganz von unten
          sheet = SlideTransition(
            position: Tween(begin: const Offset(0, 1), end: Offset.zero).animate(
              CurvedAnimation(
                parent: animation,
                curve: const Cubic(0.17, 0.17, 0.2, 1),
                reverseCurve: Curves.easeInCubic,
              ),
            ),
            child: child,
          );
        case Skin.nothing:
          // kurz und sachlich: kleiner Versatz und Einblenden
          sheet = FadeTransition(
            opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: SlideTransition(
              position: Tween(
                begin: const Offset(0, 0.04),
                end: Offset.zero,
              ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
              child: child,
            ),
          );
      }
    }
    if (!blurBehind) return sheet;
    // HyperOS: der Hintergrund wird hinter dem Fenster weich (Soft Light), statt nur dunkel
    return Stack(
      fit: StackFit.expand,
      children: [
        IgnorePointer(
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, _) {
              final sg = 14 * animation.value;
              return sg < 0.3
                  ? const SizedBox.expand()
                  : BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: sg, sigmaY: sg),
                      child: const SizedBox.expand(),
                    );
            },
          ),
        ),
        sheet,
      ],
    );
  }
}

/// Fenster nach unten ziehen zum Schliessen (wie beim Bottom Sheet). Scrollbare Inhalte scrollen zuerst.
class _DragToClose extends StatefulWidget {
  final ModalRoute<dynamic> route;
  final Widget child;
  const _DragToClose({required this.route, required this.child});
  @override
  State<_DragToClose> createState() => _DragToCloseState();
}

class _DragToCloseState extends State<_DragToClose> with SingleTickerProviderStateMixin {
  late final _c = AnimationController.unbounded(vsync: this);
  double _h = 1;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _update(DragUpdateDetails d) {
    _c.stop();
    final v = _c.value + d.delta.dy;
    // nach oben nur mit Widerstand
    _c.value = v < 0 ? v / 4 : v;
  }

  void _end(DragEndDetails d) {
    final vy = d.velocity.pixelsPerSecond.dy;
    if (_c.value > _h * 0.28 || vy > 800) {
      Navigator.of(context).maybePop();
      return;
    }
    _c.animateWith(
      SpringSimulation(
        SpringDescription.withDurationAndBounce(duration: const Duration(milliseconds: 350), bounce: 0.15),
        _c.value,
        0,
        vy,
      ),
    );
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) {
      _h = c.maxHeight.isFinite ? math.min(c.maxHeight, 420.0) : 420;
      return GestureDetector(
        onVerticalDragUpdate: _update,
        onVerticalDragEnd: _end,
        onVerticalDragCancel: () => _end(DragEndDetails()),
        child: AnimatedBuilder(
          animation: _c,
          child: widget.child,
          builder: (context, child) => Transform.translate(offset: Offset(0, math.max(_c.value, -12.0)), child: child),
        ),
      );
    },
  );
}

/// Bestaetigung im Glas-Fenster. Gibt true zurueck, wenn bestaetigt wurde.
Future<bool> showGlassConfirm(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Abbrechen',
  bool danger = false,
}) async {
  final r = await showGlassSheet<bool>(
    context,
    Builder(
      builder: (ctx) {
        final ok = GlassButton(label: confirmLabel, danger: danger, onPressed: () => Navigator.pop(ctx, true));
        final no = GlassButton(label: cancelLabel, filled: false, onPressed: () => Navigator.pop(ctx, false));
        // Android-Systeme (Nothing, HyperOS): zwei Knoepfe nebeneinander, Abbrechen links.
        // One UI: Textknoepfe, durch eine feine Linie getrennt (SESL-Dialog)
        final los = liquidOsOf(ctx);
        final row = los && !Los.ios;
        if (los && Los.skin == Skin.oneui) {
          final on = Theme.of(ctx).colorScheme.onSurface;
          Widget text(String l, Color c, bool v) => Expanded(
            child: Pressable(
              scale: 0.96,
              onTap: () => Navigator.pop(ctx, v),
              child: SizedBox(
                height: 48,
                child: Center(
                  child: Text(
                    l,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontFamily: uf('SamsungOne'), fontSize: 17, fontWeight: FontWeight.w600, color: c),
                  ),
                ),
              ),
            ),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(message, style: const TextStyle(fontSize: 15.5, height: 1.4)),
              const SizedBox(height: 16),
              Row(
                children: [
                  text(cancelLabel, on, false),
                  Container(width: 1, height: 20, color: on.withValues(alpha: 0.16)),
                  text(confirmLabel, danger ? const Color(0xFFD93E36) : accent, true),
                ],
              ),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, style: const TextStyle(fontSize: 15.5, height: 1.35)),
            const SizedBox(height: 20),
            if (row)
              Row(
                children: [
                  Expanded(child: no),
                  const SizedBox(width: 12),
                  Expanded(child: ok),
                ],
              )
            else ...[
              ok,
              const SizedBox(height: 10),
              no,
            ],
          ],
        );
      },
    ),
    title: title,
  );
  return r == true;
}

// ===================================================================
//  Layout
// ===================================================================

/// Inhalt auf angenehme Breite begrenzen (Querformat).
class Constrained extends StatelessWidget {
  final double maxWidth;
  final Widget child;
  const Constrained({super.key, this.maxWidth = 760, required this.child});
  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );
}

/// Kopfzeile fuer Unterseiten: Zurueck-Knopf, grosser Titel, optional Zusatz rechts.
class ScreenHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final Widget? trailing;
  const ScreenHeader({super.key, required this.title, this.subtitle, this.onBack, this.trailing});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final sub = subtitle;
    final tr = trailing;
    final st = SettingsScope.of(context);
    // LiquidOS & Co.: grosser Titel wie im jeweiligen System
    final big = st.liquidOs;
    final skin = big ? st.skin : Skin.ios;
    final back = onBack == null
        ? null
        : Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GlassIconButton(icon: AppIcons.chevLeft, onTap: onBack),
          );
    final muted = on.withValues(alpha: 0.55);

    switch (skin) {
      case Skin.hyper:
        // HyperOS: grosser Titel links, halbfett
        return Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  if (back != null) back,
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: back == null ? 12 : 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (sub != null)
                            Text(
                              sub,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 14, color: muted),
                            ),
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w600,
                              height: 1.2,
                              letterSpacing: -0.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (tr != null) tr,
                ],
              ),
            ],
          ),
        );
      case Skin.nothing:
        // Nothing: Titel in Punktmatrix, Zusatz in Monospace-Grossbuchstaben darueber
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 14, 8),
          child: Row(
            children: [
              if (back != null) back,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (sub != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Text(
                          sub.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontFamily: uf('GeistMono'), fontSize: 12, letterSpacing: 0.8, color: muted),
                        ),
                      ),
                    SizedBox(height: 30, child: DotText(title, size: 30)),
                  ],
                ),
              ),
              if (tr != null) ...[const SizedBox(width: 8), tr],
            ],
          ),
        );
      case Skin.oneui:
        // One UI: oben der Lesebereich (grosser Titel mittig, unten im Bereich), darunter die
        // Werkzeugzeile mit Zurueck links und Aktionen rechts – alles Tippbare in Daumennaehe.
        // Nur in scrollbaren Seiten und ab 580 Hoehe (sonst nur die Werkzeugzeile).
        final size = MediaQuery.sizeOf(context);
        final ext = Scrollable.maybeOf(context) != null && size.height >= 580 && size.height > size.width;
        final area = ext ? size.height * oneUiAppBarShare(size.height) - MediaQuery.paddingOf(context).top - 56 : 0.0;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (ext)
              SizedBox(
                height: math.max(area, 96),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 0, 24, 14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: uf('SamsungOne'),
                            fontSize: sub == null ? 34 : 30,
                            fontWeight: FontWeight.w600,
                            height: 1.1,
                          ),
                        ),
                        if (sub != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              sub,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 15, color: muted),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            SizedBox(
              height: 56,
              child: Padding(
                padding: EdgeInsets.fromLTRB(back == null ? 24 : 8, 0, 8, 0),
                child: Row(
                  children: [
                    if (back != null) back,
                    Expanded(
                      child: ext
                          ? const SizedBox.shrink()
                          : Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontFamily: uf('SamsungOne'), fontSize: 19, fontWeight: FontWeight.w600),
                            ),
                    ),
                    if (tr != null) tr,
                  ],
                ),
              ),
            ),
          ],
        );
      case Skin.ios:
        break;
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(big ? 18 : 14, 8, 14, 6),
      child: Row(
        children: [
          if (back != null) back,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // LiquidOS: Zusatz klein und grau ueber dem grossen Titel (wie "Heute" im App Store)
                if (big && sub != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 1),
                    child: Text(
                      sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.1,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0x99EBEBF5)
                            : const Color(0x993C3C43),
                      ),
                    ),
                  ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  // Large Title: 34 fett in Inter Display (Gegenstueck zu SF Pro Display)
                  style: big
                      ? TextStyle(
                          fontFamily: uf('InterDisplay'),
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          letterSpacing: -0.3,
                          height: 1.15,
                        )
                      : const TextStyle(fontSize: 27, fontWeight: FontWeight.w800, letterSpacing: -0.6),
                ),
                if (!big && sub != null) Text(sub, style: TextStyle(fontSize: 13.5, color: on.withValues(alpha: 0.65))),
              ],
            ),
          ),
          if (tr != null) tr,
        ],
      ),
    );
  }
}

/// One UI: Anteil der erweiterten App-Leiste an der Bildschirmhoehe (Samsung-Tabelle, inkl. Statusleiste).
double oneUiAppBarShare(double h) {
  const steps = [
    (545, .59),
    (580, .51),
    (616, .48),
    (655, .44),
    (700, .41),
    (750, .38),
    (780, .36),
    (830, .34),
    (960, .32),
    (1200, .29),
    (1400, .25),
    (1690, .22),
  ];
  for (final (lim, p) in steps) {
    if (h < lim) return p;
  }
  return .20;
}

/// Pull-to-refresh mit Glas-Blase (als Sliver).
Widget glassRefresh(Future<void> Function() onRefresh) => CupertinoSliverRefreshControl(
  onRefresh: onRefresh,
  builder: (ctx, mode, pulled, trigger, extent) {
    // gleicher Glastropfen wie DropRefresh
    final busy = mode == RefreshIndicatorMode.refresh || mode == RefreshIndicatorMode.armed;
    return _SliverDrop(
      pull: pulled / trigger,
      busy: busy,
      burst: mode == RefreshIndicatorMode.done ? (1 - pulled / trigger).clamp(0.0, 1.0) : 0,
    );
  },
);

class _SliverDrop extends StatefulWidget {
  final double pull, burst;
  final bool busy;
  const _SliverDrop({required this.pull, required this.busy, required this.burst});
  @override
  State<_SliverDrop> createState() => _SliverDropState();
}

class _SliverDropState extends State<_SliverDrop> with SingleTickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));

  @override
  void didUpdateWidget(_SliverDrop old) {
    super.didUpdateWidget(old);
    if (widget.busy && !_spin.isAnimating) _spin.repeat();
    if (!widget.busy && _spin.isAnimating) _spin.stop();
  }

  @override
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _spin,
    builder: (_, _) => CustomPaint(
      size: Size.infinite,
      painter: DropPainter(
        pull: widget.pull,
        busy: widget.busy,
        burst: widget.burst,
        spin: _spin.value,
        color: accent,
        on: Theme.of(context).colorScheme.onSurface,
      ),
    ),
  );
}

// ===================================================================
//  Karten und Zellen (leichtes Milchglas, ohne Brechung -> ideal fuer Listen)
// ===================================================================

/// Leichte Glaskarte fuer Listen: halbtransparent, mit Lichtkante und Schatten.
/// Ohne Brechung (Ausgewogen/Performance); im Quality-Modus echtes Glas.
class FrostCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? tint;

  /// Echtes Liquid Glass im Quality-Modus (fuer wenige, ruhige Flaechen wie Einstellungs-Gruppen).
  /// Listenkarten bleiben leicht, damit das Scrollen fluessig ist.
  final bool glass;
  const FrostCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 24,
    this.tint,
    this.glass = false,
  });

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final tc = tint;
    if (st.liquidOs) {
      // LiquidOS: Karte wie eine iOS-Liste (ueber Hintergrundbild halbdurchsichtiges Material)
      final dark = Theme.of(context).brightness == Brightness.dark;
      final card = Container(
        padding: padding,
        decoration: tc != null
            ? Los.surface(tc, radius, shadows: insideGlass(context) ? null : Los.cardShadow(dark))
            : Los.cardSurface(context, dark, st.oled, radius, shadow: !insideGlass(context)),
        // HyperOS: Licht faellt von oben auf die Karte (Soft Light)
        foregroundDecoration: tc == null && !insideGlass(context) ? Los.sheen(dark, radius) : null,
        // markiert "liegt auf einer Karte": Knoepfe darin werden ruhig statt Glas
        child: InCard(child: child),
      );
      if (tc != null || insideGlass(context)) return card;
      final framed = losFrost(context, radius, card);
      // 4.1: Wetter-Effekte – Schneehaufen auch auf den Karten der System-Designs
      return GlassForceSimple.milkyOf(context) ? framed : withSnowCap(st, radius, framed, seed: radius.round() + 7);
    }
    if (glass && st.quality && !insideGlass(context) && !GlassForceSimple.of(context)) {
      return GlassPanel(radius: radius, padding: padding, color: tc, child: child);
    }
    final light = st.glassBrightness(Theme.of(context).brightness) == Brightness.light;
    final top = (light ? 0.58 : 0.17) + 0.1 * st.tint;
    final bot = (light ? 0.38 : 0.07) + 0.08 * st.tint;
    // Lesbare Seiten (Einstellungen): dichtes Milchglas
    final milky = GlassForceSimple.milkyOf(context);
    const darkMilk = Color(0xFF1E1E26);
    // Winter: Schnee auf der Karte (nicht auf farbigen Karten und nicht in den Einstellungen)
    final snow = snowCapsOn(st) && tc == null && !milky && !insideGlass(context);
    final card = Container(
      padding: padding,
      decoration: ShapeDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: tc != null
              ? [tc.withValues(alpha: 0.95), tc.withValues(alpha: 0.78)]
              : milky
              ? (light
                    ? [Colors.white.withValues(alpha: 0.82), Colors.white.withValues(alpha: 0.7)]
                    : [darkMilk.withValues(alpha: 0.78), darkMilk.withValues(alpha: 0.66)])
              : [Colors.white.withValues(alpha: top), Colors.white.withValues(alpha: bot)],
        ),
        shadows: [
          BoxShadow(
            color: Colors.black.withValues(alpha: light ? 0.06 : 0.24),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(radius),
          side: BorderSide(color: Colors.white.withValues(alpha: light ? 0.75 : 0.16)),
        ),
      ),
      child: child,
    );
    if (!snow) return card;
    return Stack(
      clipBehavior: Clip.none,
      fit: StackFit.passthrough,
      children: [
        card,
        SnowCap.positioned(radius: radius, seed: radius.round() + 7),
      ],
    );
  }
}

/// Belegung eines Angebots: Balken und "7 / 12". Gruen = frei, Orange = fast voll, Rot = voll.
/// [count] null = noch unbekannt, [limit] 0 = Plaetze unbekannt.
class OccupancyBar extends StatelessWidget {
  final int? count;
  final int limit;
  final String? label;
  final Color? textColor;
  const OccupancyBar({super.key, required this.count, required this.limit, this.label, this.textColor});

  static const green = Color(0xFF30D158);
  static const orange = Color(0xFFFF9F0A);
  static const red = Color(0xFFFF453A);

  static Color colorFor(int count, int limit) {
    if (limit <= 0) return green;
    final r = count / limit;
    return r >= 1 ? red : (r >= 0.7 ? orange : green);
  }

  @override
  Widget build(BuildContext context) {
    final fg = textColor ?? Theme.of(context).colorScheme.onSurface;
    final n = count;
    final style = TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: fg.withValues(alpha: 0.85));
    final suffix = label == null ? '' : ' · $label';
    if (n == null && limit <= 0) return const SizedBox.shrink();
    if (n == null) return Text('max. $limit Plätze$suffix', style: style);
    if (limit <= 0) return Text('$n eingebucht$suffix', style: style);
    final c = colorFor(n, limit);
    final full = n >= limit;
    final frac = (n / limit).clamp(0.0, 1.0);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 74,
          height: 7,
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: fg.withValues(alpha: 0.2),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
            ),
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: frac),
              duration: const Duration(milliseconds: 650),
              curve: Curves.easeOutCubic,
              builder: (_, v, __) => Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: v == 0 ? 0.0 : (v < 0.06 ? 0.06 : v),
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      color: c,
                      shadows: [BoxShadow(color: c.withValues(alpha: 0.5), blurRadius: 6)],
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(full ? '$n / $limit · voll$suffix' : '$n / $limit$suffix', style: style),
      ],
    );
  }
}

/// Haarlinie zwischen Zellen.
class Hairline extends StatelessWidget {
  final double indent;
  const Hairline({super.key, this.indent = 0});
  @override
  Widget build(BuildContext context) => Container(
    height: 0.7,
    margin: EdgeInsets.only(left: indent),
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.12),
  );
}

/// Zeile wie in iOS-Einstellungen: bunte Icon-Kachel, Titel, Untertitel, rechts Wert/Schalter/Pfeil.
class GlassCell extends StatelessWidget {
  final IconData? icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool chevron;
  const GlassCell({
    super.key,
    required this.title,
    this.icon,
    this.iconColor,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.chevron = false,
  });

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final ic = iconColor ?? accent;
    final sub = subtitle;
    final tr = trailing;
    final data = icon;
    final los = liquidOsOf(context);
    final skin = los ? Los.skin : Skin.ios;
    // Zeilenhoehe je System: iOS >= 52, HyperOS/Nothing >= 56, One UI >= 58,5
    final pad = switch (skin) {
      Skin.ios => 11.0,
      Skin.oneui => 15.0,
      _ => 13.0,
    };
    // Symbol je System: iOS farbige Kachel (Squircle 29, Ecke 7), One UI farbiger Kreis, HyperOS
    // "2.5D"-Squircle mit Oberlicht, Nothing nur die Linie ohne Flaeche
    final Widget? leading = data == null
        ? null
        : skin == Skin.nothing && los
        ? Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Icon(data, size: 22, color: on),
          )
        : !los
        ? Container(
            width: 34,
            height: 34,
            margin: const EdgeInsets.only(right: 13),
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.lerp(ic, Colors.white, 0.18)!, ic],
              ),
              shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
            ),
            child: Icon(data, size: 19, color: onAccent(ic)),
          )
        : Container(
            width: switch (skin) {
              Skin.oneui => 34.0,
              Skin.hyper => 32.0,
              _ => 29.0,
            },
            height: switch (skin) {
              Skin.oneui => 34.0,
              Skin.hyper => 32.0,
              _ => 29.0,
            },
            margin: const EdgeInsets.only(right: 14),
            decoration: ShapeDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: skin == Skin.hyper ? [Color.lerp(ic, Colors.white, 0.3)!, ic] : [ic, ic],
              ),
              shape: skin == Skin.oneui
                  ? const CircleBorder()
                  : RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(skin == Skin.hyper ? 10 : 7)),
              shadows: skin == Skin.hyper
                  ? [BoxShadow(color: ic.withValues(alpha: 0.3), blurRadius: 6, offset: const Offset(0, 2))]
                  : null,
            ),
            child: Icon(data, size: skin == Skin.ios ? 17 : 18, color: onAccent(ic)),
          );
    return Pressable(
      scale: 0.985,
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: pad),
        child: Row(
          children: [
            if (leading != null) leading,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: !los
                        ? const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)
                        : switch (skin) {
                            Skin.ios => const TextStyle(fontSize: 17, fontWeight: FontWeight.w400, letterSpacing: -0.4),
                            Skin.oneui => const TextStyle(fontSize: 17, fontWeight: FontWeight.w400),
                            Skin.hyper => const TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                            Skin.nothing => const TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
                          },
                  ),
                  if (sub != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 1),
                      child: Text(
                        sub,
                        style: TextStyle(
                          fontSize: los ? (skin == Skin.ios ? 13.5 : 14) : 12.5,
                          height: 1.25,
                          color: on.withValues(alpha: los ? 0.58 : 0.66),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (tr != null) ...[const SizedBox(width: 10), tr],
            if (chevron)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: Icon(AppIcons.chevRight, size: 16, color: on.withValues(alpha: 0.4)),
              ),
          ],
        ),
      ),
    );
  }
}

/// Abschnitts-Ueberschrift der modernen Designs (Nothing zusaetzlich in Grossbuchstaben).
TextStyle sectionStyle(Skin skin, Color on, bool dark) => switch (skin) {
  // iOS 26: 17 pt semibold in normaler Schreibung
  Skin.ios => TextStyle(fontSize: 17, fontWeight: FontWeight.w600, letterSpacing: -0.43, color: on),
  // One UI: kleiner grauer Untertitel
  Skin.oneui => TextStyle(
    fontFamily: uf('SamsungOne'),
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: dark ? const Color(0xFFB7B7BB) : const Color(0xFF636368),
  ),
  // HyperOS: kleiner Titel in Blaugrau ueber der Gruppe
  Skin.hyper => TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: dark ? const Color(0xFF7D8399) : const Color(0xFF8C93B0),
  ),
  // Nothing: Mono-Versalien (Geist Mono), weit gesperrt
  Skin.nothing => TextStyle(
    fontFamily: uf('GeistMono'),
    fontSize: 11.5,
    letterSpacing: 1.1,
    color: dark ? const Color(0xFF8A8A8E) : const Color(0xFF585A5A),
  ),
};

/// Gruppe aus Zellen mit Ueberschrift (Grossbuchstaben) und Fusszeile.
class CellGroup extends StatelessWidget {
  final String? header, footer;
  final List<Widget> children;
  const CellGroup({super.key, this.header, this.footer, required this.children});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final h = header;
    final f = footer;
    final los = liquidOsOf(context);
    final skin = los ? Los.skin : Skin.ios;
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (h != null)
            Padding(
              padding: EdgeInsets.fromLTRB(
                skin == Skin.hyper ? 26 : (skin == Skin.nothing ? 16 : 20),
                0,
                20,
                los ? 7 : 8,
              ),
              child: Text(
                !los || skin == Skin.nothing ? h.toUpperCase() : h,
                style: !los
                    ? TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.9,
                        color: on.withValues(alpha: 0.62),
                      )
                    : sectionStyle(skin, on, dark),
              ),
            ),
          FrostCard(
            radius: 26,
            glass: true,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  // Trennlinie ab dem Text (iOS/Nothing/One UI); HyperOS ohne Linien
                  if (i > 0 && skin != Skin.hyper)
                    Hairline(indent: !los ? 0 : (skin == Skin.ios ? 44 : (skin == Skin.oneui ? 48 : 38))),
                  children[i],
                ],
              ],
            ),
          ),
          if (f != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
              child: Text(f, style: TextStyle(fontSize: 12.5, height: 1.3, color: on.withValues(alpha: 0.6))),
            ),
        ],
      ),
    );
  }
}

// ===================================================================
//  Bedienelemente
// ===================================================================

/// Glas-Schalter mit gleitendem Akzent-Indikator (statt SegmentedButton).
class GlassSegments extends StatelessWidget {
  final List<String> labels;
  final int index;
  final ValueChanged<int> onChanged;
  final double height;
  const GlassSegments({
    super.key,
    required this.labels,
    required this.index,
    required this.onChanged,
    this.height = 44,
  });

  @override
  Widget build(BuildContext context) {
    final n = labels.length;
    final on = Theme.of(context).colorScheme.onSurface;
    // LiquidOS: neutraler Schieber wie bei iOS (weiss bzw. grau), sonst Akzent mit Leuchten
    final los = liquidOsOf(context);
    final skin = los ? Los.skin : Skin.ios;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // Nothing: invertierte Kapsel; One UI/HyperOS: Flaeche in Kartenfarbe; iOS: weiss/grau
    final thumb = !los
        ? accent
        : switch (skin) {
            Skin.ios => dark ? const Color(0xFF636366) : Colors.white,
            Skin.nothing => on,
            Skin.oneui => dark ? const Color(0xFF3A3A3D) : const Color(0xFFFCFCFF),
            Skin.hyper => dark ? const Color(0xFF505050) : Colors.white,
          };
    final sel = !los ? onAccent(accent) : (skin == Skin.nothing ? Los.bg(dark, false) : on);
    // HyperOS: Reiter mit 12er-Ecken statt Kapsel
    final outer = skin == Skin.hyper ? 12.0 : height / 2;
    final innerR = skin == Skin.hyper ? 9.0 : (height - 6) / 2;
    return Container(
      height: height,
      padding: const EdgeInsets.all(3),
      decoration: ShapeDecoration(
        color: skin == Skin.nothing
            ? Colors.transparent
            : (skin == Skin.hyper ? Los.fill(dark) : on.withValues(alpha: 0.08)),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(outer),
          side: BorderSide(color: on.withValues(alpha: skin == Skin.nothing ? 0.22 : 0.07)),
        ),
      ),
      child: LayoutBuilder(
        builder: (context, cons) {
          final w = cons.maxWidth / n;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                left: w * index,
                top: 0,
                bottom: 0,
                width: w,
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [los ? thumb : Color.lerp(accent, Colors.white, 0.18)!, thumb],
                    ),
                    shadows: [
                      if (los && skin != Skin.nothing)
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.12),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        )
                      else if (!los)
                        BoxShadow(color: accent.withValues(alpha: 0.38), blurRadius: 12, offset: const Offset(0, 3)),
                    ],
                    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(innerR)),
                  ),
                ),
              ),
              Positioned.fill(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (var i = 0; i < n; i++)
                      Expanded(
                        child: Pressable(
                          scale: 0.96,
                          onTap: i == index ? null : () => onChanged(i),
                          child: Center(
                            child: AnimatedDefaultTextStyle(
                              duration: const Duration(milliseconds: 220),
                              style: skin == Skin.nothing && los
                                  ? TextStyle(
                                      fontFamily: uf('GeistMono'),
                                      fontSize: 12,
                                      letterSpacing: 0.6,
                                      color: i == index ? sel : on,
                                    )
                                  : TextStyle(
                                      fontSize: skin == Skin.oneui && los ? 14.5 : 13.5,
                                      fontWeight: i == index ? FontWeight.w800 : FontWeight.w600,
                                      color: i == index
                                          ? sel
                                          : on.withValues(alpha: skin == Skin.oneui && los ? 0.6 : 1),
                                    ),
                              child: Text(
                                skin == Skin.nothing && los ? labels[i].toUpperCase() : labels[i],
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Schalter in Akzentfarbe. Je System eigene Form (gleiche Bedienung):
/// LiquidOS iOS 26 (breite Spur, Kapsel-Knopf, der sich beim Druecken streckt), One UI SESL (klein,
/// Knopf mit Rand), HyperOS (breite Pille, federnder Knopf), Nothing (aus = nur Rand, an = invertiert).
class GlassSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const GlassSwitch({super.key, required this.value, required this.onChanged});
  @override
  State<GlassSwitch> createState() => _GlassSwitchState();
}

class _GlassSwitchState extends State<GlassSwitch> {
  bool _press = false;

  void _toggle() => widget.onChanged(!widget.value);

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final value = widget.value;
    if (liquidOsOf(context)) return Los.ios ? _ios(on) : _skinSwitch(context, on);
    return Pressable(
      scale: 0.93,
      onTap: _toggle,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
        width: 54,
        height: 32,
        padding: const EdgeInsets.all(3),
        decoration: ShapeDecoration(
          color: value ? accent : on.withValues(alpha: 0.22),
          shadows: value
              ? [BoxShadow(color: accent.withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 2))]
              : null,
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 360),
          curve: Curves.easeOutBack,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.28), blurRadius: 4, offset: const Offset(0, 2)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// iOS 26: Spur 62 x 28, Knopf als liegende Kapsel 38 x 24; beim Druecken streckt er sich und
  /// wird hell-glasig (Glas nur waehrend der Bedienung).
  Widget _ios(Color on) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final value = widget.value;
    const bounce = Cubic(0.34, 1.36, 0.64, 1); // sanftes Nachfedern wie die iOS-Feder
    return Semantics(
      toggled: value,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _press = true),
        onTapCancel: () => setState(() => _press = false),
        onTapUp: (_) => setState(() => _press = false),
        onTap: () {
          Haptic.tap();
          _toggle();
        },
        child: SizedBox(
          width: 70,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              width: 62,
              height: 28,
              padding: const EdgeInsets.all(2),
              decoration: ShapeDecoration(
                color: value ? accent : (dark ? const Color(0x52787880) : const Color(0x29787880)),
                shape: const StadiumBorder(),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 420),
                curve: bounce,
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  width: _press ? 46 : 38,
                  height: 24,
                  decoration: ShapeDecoration(
                    shape: StadiumBorder(
                      side: _press ? BorderSide(color: Colors.white.withValues(alpha: 0.9), width: 1) : BorderSide.none,
                    ),
                    color: _press ? Colors.white.withValues(alpha: 0.72) : Colors.white,
                    shadows: const [BoxShadow(color: Color(0x26000000), blurRadius: 6, offset: Offset(0, 2))],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Schalter der System-Designs: One UI 40 x 22 (Knopf mit Rand, wenn aus), HyperOS 50 x 28 mit
  /// federndem Knopf, Nothing aus = nur Rand, an = invertierte Kapsel.
  Widget _skinSwitch(BuildContext context, Color on) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final value = widget.value;
    final skin = Los.skin;
    final (w, h, knob) = switch (skin) {
      Skin.oneui => (40.0, 22.0, 18.0),
      Skin.hyper => (50.0, 28.0, 22.0),
      _ => (52.0, 30.0, 22.0),
    };
    final nothingOff = skin == Skin.nothing && !value;
    final track = value
        ? accent
        : switch (skin) {
            Skin.oneui => dark ? const Color(0xFF636368) : const Color(0xFFA3A3A7),
            Skin.hyper => dark ? const Color(0xFF3A3A3D) : const Color(0xFFE5E5EA),
            _ => Colors.transparent,
          };
    final thumb = skin == Skin.nothing
        ? (value ? Los.bg(dark, false) : (dark ? const Color(0xFF8A8A8E) : const Color(0xFF585A5A)))
        : (skin == Skin.oneui ? const Color(0xFFFCFCFF) : Colors.white);
    return Semantics(
      toggled: value,
      child: Pressable(
        scale: 0.95,
        onTap: _toggle,
        child: SizedBox(
          width: w + 12,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: Duration(milliseconds: skin == Skin.nothing ? 140 : 300),
              curve: skin == Skin.oneui ? const Cubic(0.22, 0.25, 0, 1) : Curves.easeOutCubic,
              width: w,
              height: h,
              padding: EdgeInsets.all((h - (nothingOff ? 14 : knob)) / 2),
              decoration: ShapeDecoration(
                color: track,
                shape: StadiumBorder(
                  side: nothingOff
                      ? BorderSide(color: dark ? const Color(0xFF8A8A8E) : const Color(0xFF585A5A), width: 1.5)
                      : BorderSide.none,
                ),
              ),
              child: AnimatedAlign(
                duration: Duration(milliseconds: skin == Skin.nothing ? 140 : (skin == Skin.hyper ? 460 : 300)),
                // HyperOS: Knopf federt (Folme), sonst ohne Ueberschwingen
                curve: skin == Skin.hyper ? const Cubic(0.3, 1.45, 0.6, 1) : const Cubic(0.22, 0.25, 0, 1),
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 140),
                  width: nothingOff ? 14 : knob,
                  height: nothingOff ? 14 : knob,
                  decoration: BoxDecoration(
                    color: thumb,
                    shape: BoxShape.circle,
                    // One UI: Knopf hat aus einen feinen Rand (SESL #8C8C8C)
                    border: skin == Skin.oneui && !value ? Border.all(color: const Color(0xFF8C8C8C), width: 1) : null,
                    boxShadow: skin == Skin.hyper
                        ? const [BoxShadow(color: Color(0x2E000000), blurRadius: 4, offset: Offset(0, 1.5))]
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Auswahl-Chip (Stunden, Datum, Filter).
class GlassChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color? color;
  const GlassChip({super.key, required this.label, this.selected = false, this.onTap, this.icon, this.color});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final c = color ?? accent;
    final fg = selected ? onAccent(c) : on;
    final data = icon;
    final los = liquidOsOf(context);
    final skin = los ? Los.skin : Skin.ios;
    return Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Pressable(
        scale: 0.93,
        onTap: onTap,
        glowRadius: skin == Skin.hyper ? 12 : 18,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          // Chips je System: Nothing nur Rand + Mono-Grossbuchstaben, HyperOS 12er-Ecken, One UI
          // ohne Rand (graue Kapsel), sonst wie bisher
          decoration: ShapeDecoration(
            color: selected ? c : (skin == Skin.nothing ? Colors.transparent : on.withValues(alpha: 0.09)),
            shadows: selected && !los
                ? [BoxShadow(color: c.withValues(alpha: 0.38), blurRadius: 12, offset: const Offset(0, 3))]
                : null,
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(skin == Skin.hyper ? 12 : 18),
              side: skin == Skin.oneui && !selected
                  ? BorderSide.none
                  : BorderSide(color: selected ? c : on.withValues(alpha: skin == Skin.nothing ? 0.35 : 0.12)),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (data != null) ...[Icon(data, size: 15, color: fg), const SizedBox(width: 6)],
              Text(
                skin == Skin.nothing ? label.toUpperCase() : label,
                style: skin == Skin.nothing
                    ? TextStyle(fontFamily: uf('GeistMono'), fontSize: 12.5, letterSpacing: 0.6, color: fg)
                    : TextStyle(
                        fontFamily: skin == Skin.oneui ? uf('SamsungOne') : null,
                        fontSize: 14,
                        fontWeight: skin == Skin.hyper ? FontWeight.w500 : FontWeight.w700,
                        color: fg,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kleines Etikett mit Farbe.
class StateChip extends StatelessWidget {
  final String label;
  final Color color;
  const StateChip({super.key, required this.label, required this.color});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
    decoration: ShapeDecoration(
      color: color.withValues(alpha: 0.26),
      shape: RoundedSuperellipseBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: color.withValues(alpha: 0.85)),
      ),
    ),
    child: Text(label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700)),
  );
}

/// Textfeld im Glas-Stil mit Fokus-Rahmen in Akzentfarbe.
class GlassField extends StatefulWidget {
  final TextEditingController? controller;
  final String hint;
  final IconData? icon;
  final bool obscure, autocorrect;
  final TextInputAction? action;
  final TextInputType? keyboard;
  final ValueChanged<String>? onChanged, onSubmitted;
  final Widget? suffix;
  final Iterable<String>? autofillHints;
  final int maxLines;
  final bool autofocus;
  const GlassField({
    super.key,
    required this.hint,
    this.controller,
    this.icon,
    this.obscure = false,
    this.autocorrect = true,
    this.action,
    this.keyboard,
    this.onChanged,
    this.onSubmitted,
    this.suffix,
    this.autofillHints,
    this.maxLines = 1,
    this.autofocus = false,
  });
  @override
  State<GlassField> createState() => _GlassFieldState();
}

class _GlassFieldState extends State<GlassField> {
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final f = _focus.hasFocus;
    final data = widget.icon;
    final suf = widget.suffix;
    final los = liquidOsOf(context);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: ShapeDecoration(
        color: los && Los.skin == Skin.nothing
            ? Colors.transparent
            : on.withValues(alpha: los ? (f ? 0.09 : 0.065) : (f ? 0.12 : 0.08)),
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(
            !los ? 18 : (Los.skin == Skin.hyper ? 16 : (widget.maxLines > 1 ? 20 : 26)),
          ),
          side: los
              ? BorderSide(
                  color: f
                      ? accent.withValues(alpha: 0.7)
                      : (Los.skin == Skin.nothing ? on.withValues(alpha: 0.25) : Colors.transparent),
                  width: 1.2,
                )
              : BorderSide(color: f ? accent : on.withValues(alpha: 0.1), width: f ? 1.6 : 1),
        ),
      ),
      child: Row(
        crossAxisAlignment: widget.maxLines > 1 ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          if (data != null)
            Padding(
              padding: EdgeInsets.only(right: 10, top: widget.maxLines > 1 ? 16 : 0),
              child: Icon(data, size: 19, color: f && !los ? accent : on.withValues(alpha: 0.5)),
            ),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focus,
              obscureText: widget.obscure,
              autocorrect: widget.autocorrect,
              autofocus: widget.autofocus,
              enableSuggestions: widget.autocorrect,
              textInputAction: widget.action,
              keyboardType: widget.keyboard,
              autofillHints: widget.autofillHints,
              onChanged: widget.onChanged,
              onSubmitted: widget.onSubmitted,
              minLines: 1,
              maxLines: widget.maxLines,
              cursorColor: accent,
              style: const TextStyle(fontSize: 16.5),
              decoration: InputDecoration(
                hintText: tr(widget.hint),
                hintStyle: TextStyle(color: on.withValues(alpha: 0.5)),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
          if (suf != null) suf,
        ],
      ),
    );
  }
}

/// Feld, das beim Antippen eine Auswahl oeffnet.
class SelectField extends StatelessWidget {
  final String hint;
  final String? value;
  final VoidCallback onTap;
  final IconData? icon;
  const SelectField({super.key, required this.hint, required this.value, required this.onTap, this.icon});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final v = value;
    final data = icon;
    return Pressable(
      onTap: onTap,
      scale: 0.98,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: ShapeDecoration(
          color: on.withValues(alpha: 0.08),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: on.withValues(alpha: v == null ? 0.1 : 0.2)),
          ),
        ),
        child: Row(
          children: [
            if (data != null) ...[Icon(data, size: 19, color: on.withValues(alpha: 0.55)), const SizedBox(width: 10)],
            Expanded(
              child: Text(
                v ?? hint,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: v == null ? FontWeight.w400 : FontWeight.w600,
                  color: v == null ? on.withValues(alpha: 0.5) : null,
                ),
              ),
            ),
            Icon(AppIcons.chevDown, size: 16, color: on.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }
}

/// Schieberegler in Akzentfarbe. Je System: iOS duenne Spur mit Kapsel-Knopf, One UI dicker
/// Quick-Panel-Regler, HyperOS "mit Fluessigkeit gefuellte" Glaspille ohne Knopf, Nothing feine Linie
/// mit kleinem Punkt.
class GlassSlider extends StatelessWidget {
  final double value, min, max;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeEnd;
  const GlassSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.onChangeEnd,
    this.min = 0,
    this.max = 1,
  });
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final skin = liquidOsOf(context) ? Los.skin : null;
    if (skin == Skin.hyper)
      return _HyperSlider(value: value, min: min, max: max, onChanged: onChanged, onChangeEnd: onChangeEnd);
    final SliderThemeData data = switch (skin) {
      Skin.ios => SliderTheme.of(context).copyWith(
        trackHeight: 6,
        activeTrackColor: accent,
        inactiveTrackColor: on.withValues(alpha: 0.14),
        thumbColor: Colors.white,
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: const _CapsuleThumb(),
      ),
      Skin.oneui => SliderTheme.of(context).copyWith(
        trackHeight: 13,
        activeTrackColor: accent,
        inactiveTrackColor: dark ? const Color(0xFF3A3A3D) : const Color(0xFFDCDCE0),
        thumbColor: const Color(0xFFFCFCFF),
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 9, elevation: 2, pressedElevation: 3),
        trackShape: const RoundedRectSliderTrackShape(),
      ),
      Skin.nothing => SliderTheme.of(context).copyWith(
        trackHeight: 2,
        activeTrackColor: on,
        inactiveTrackColor: Los.hairline(dark),
        thumbColor: on,
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7, elevation: 0, pressedElevation: 0),
      ),
      _ => SliderTheme.of(context).copyWith(
        trackHeight: 6,
        activeTrackColor: accent,
        inactiveTrackColor: on.withValues(alpha: 0.18),
        thumbColor: Colors.white,
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12, elevation: 3, pressedElevation: 6),
      ),
    };
    return SliderTheme(
      data: data,
      child: Slider(value: value.clamp(min, max), min: min, max: max, onChanged: onChanged, onChangeEnd: onChangeEnd),
    );
  }
}

/// iOS 26: Knopf als weisse, liegende Kapsel.
class _CapsuleThumb extends SliderComponentShape {
  const _CapsuleThumb();
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) => const Size(38, 24);
  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final c = context.canvas;
    final w = 38 + 8 * activationAnimation.value;
    final r = RRect.fromRectAndRadius(Rect.fromCenter(center: center, width: w, height: 24), const Radius.circular(12));
    c.drawRRect(
      r.shift(const Offset(0, 1.5)),
      Paint()
        ..color = const Color(0x2E000000)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );
    c.drawRRect(r, Paint()..color = Color.lerp(Colors.white, const Color(0xFFEFEFF4), activationAnimation.value)!);
  }
}

/// HyperOS 4: Regler als Glaspille, die bis zum Wert mit Licht/Fluessigkeit gefuellt ist (kein Knopf).
class _HyperSlider extends StatelessWidget {
  final double value, min, max;
  final ValueChanged<double> onChanged;
  final ValueChanged<double>? onChangeEnd;
  const _HyperSlider({
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.onChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        double at(double dx) => (min + (dx / w).clamp(0.0, 1.0) * (max - min));
        final f = max > min ? ((value - min) / (max - min)).clamp(0.0, 1.0) : 0.0;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => onChanged(at(d.localPosition.dx)),
          onTapUp: (d) => onChangeEnd?.call(at(d.localPosition.dx)),
          onHorizontalDragUpdate: (d) => onChanged(at(d.localPosition.dx)),
          onHorizontalDragEnd: (_) => onChangeEnd?.call(value),
          child: SizedBox(
            height: 44,
            child: Center(
              child: Container(
                height: 30,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  color: dark ? const Color(0xFF2E2E31) : const Color(0xFFE6E7EC),
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Colors.white.withValues(alpha: dark ? 0.08 : 0.7)),
                  ),
                ),
                child: Stack(
                  children: [
                    FractionallySizedBox(
                      widthFactor: f,
                      heightFactor: 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color.lerp(accent, Colors.white, 0.28)!, accent],
                          ),
                        ),
                      ),
                    ),
                    // Oberlicht ueber der ganzen Pille
                    Positioned.fill(
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.center,
                              colors: [
                                Colors.white.withValues(alpha: dark ? 0.12 : 0.35),
                                Colors.white.withValues(alpha: 0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ===================================================================
//  Grafik
// ===================================================================

class _RingPainter extends CustomPainter {
  final double v, stroke;
  final Color color, track;
  const _RingPainter(this.v, this.stroke, this.color, this.track);
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = (size.shortestSide - stroke) / 2;
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = track,
    );
    if (v <= 0) return;
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r),
      -math.pi / 2,
      2 * math.pi * v,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.v != v || old.color != color || old.track != track || old.stroke != stroke;
}

/// Ring, der sich animiert fuellt (0..1) mit beliebigem Inhalt in der Mitte.
class RingProgress extends StatelessWidget {
  final double value, size, stroke;
  final Widget? child;
  final Color? color;
  const RingProgress({super.key, required this.value, this.size = 96, this.stroke = 10, this.child, this.color});
  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final fx = SettingsScope.of(context).fx;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
      duration: fx ? const Duration(milliseconds: 1200) : Duration.zero,
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
          painter: _RingPainter(v, stroke, color ?? accent, on.withValues(alpha: 0.13)),
          child: Center(child: child),
        ),
      ),
    );
  }
}

/// Regenbogen-Leiste zur Wahl eines eigenen Farbtons.
class HueSlider extends StatelessWidget {
  final double hue;
  final ValueChanged<double> onChanged;
  const HueSlider({super.key, required this.hue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, cons) {
        final w = cons.maxWidth;
        void setX(double dx) => onChanged(math.min(360.0, math.max(0.0, dx / w * 360)));
        final x = math.min(w - 32, math.max(0.0, hue / 360 * w - 16));
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => setX(d.localPosition.dx),
          onHorizontalDragStart: (d) => setX(d.localPosition.dx),
          onHorizontalDragUpdate: (d) => setX(d.localPosition.dx),
          child: SizedBox(
            height: 38,
            child: Stack(
              children: [
                Positioned.fill(
                  top: 9,
                  bottom: 9,
                  child: DecoratedBox(
                    decoration: ShapeDecoration(
                      gradient: LinearGradient(
                        colors: [
                          for (var h = 0; h <= 360; h += 30) HSVColor.fromAHSV(1, h.toDouble(), 0.85, 1).toColor(),
                        ],
                      ),
                      shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                ),
                Positioned(
                  left: x,
                  top: 3,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: HSVColor.fromAHSV(1, hue, 0.85, 1).toColor(),
                      border: Border.all(color: Colors.white, width: 3),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
