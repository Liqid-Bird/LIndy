import 'dart:ui' show Color, PlatformDispatcher, Brightness;

import 'package:flutter/material.dart' show ThemeMode;

import 'settings.dart';

/// Designs der Homescreen-Widgets (4.0): die sechs App-Designs oder ein eigenes.
const widgetDesignNames = ['Standard', 'LiquidOS', 'OG Lindy', 'One UI', 'Nothing', 'HyperOS', 'Eigenes'];

/// Aussehen eines Widgets. [glass] = Klarglas (Standard, OG), sonst eine Flaeche mit Verlauf.
class WidgetLook {
  final bool glass, dots;
  final Color bg, bg2, edge, fg;
  final double radius;
  final int shine, glow; // 0..255
  final Color? badge; // statt Akzent (Nothing: einfarbig)
  final double? tint;
  final int? level;
  const WidgetLook({
    this.glass = false,
    this.dots = false,
    this.bg = const Color(0x00000000),
    Color? bg2,
    this.edge = const Color(0x00000000),
    this.fg = const Color(0xFFFFFFFF),
    this.radius = 24,
    this.shine = 0,
    this.glow = 0,
    this.badge,
    this.tint,
    this.level,
  }) : bg2 = bg2 ?? bg;

  static String _hex(Color c) => '#${c.toARGB32().toRadixString(16).padLeft(8, '0')}';

  Map<String, dynamic> toJson() => {
    'glass': glass,
    'bg': _hex(bg),
    'bg2': _hex(bg2),
    'edge': _hex(edge),
    'fg': _hex(fg),
    'r': radius,
    'shine': shine,
    'glow': glow,
    'dots': dots,
    if (tint != null) 'tint': tint,
    if (level != null) 'level': level,
  };
}

/// Hell oder dunkel wie die App (System = Handy-Einstellung)
bool widgetDark(AppSettings st) => switch (st.themeMode) {
  ThemeMode.light => false,
  ThemeMode.dark => true,
  _ => PlatformDispatcher.instance.platformBrightness == Brightness.dark,
};

WidgetLook widgetLook(AppSettings st, [bool? isDark]) {
  final dark = isDark ?? widgetDark(st);
  return switch (st.widgetDesign) {
    // LiquidOS: Milchscheibe wie iOS-Widgets, feine Lichtkante
    1 =>
      dark
          ? const WidgetLook(
              bg: Color(0xB81C1C1E),
              bg2: Color(0xB8121214),
              edge: Color(0x33FFFFFF),
              shine: 26,
              radius: 22,
            )
          : const WidgetLook(
              bg: Color(0xCCFFFFFF),
              bg2: Color(0xBDF2F3F8),
              edge: Color(0x80FFFFFF),
              shine: 60,
              radius: 22,
              fg: Color(0xFF1C1C1E),
            ),
    // OG: das Original, dunkleres Klarglas ohne Lichtstreif
    2 => const WidgetLook(glass: true, radius: 20, tint: 0.6, level: 0),
    // One UI: deckend, grosse Ecken, ohne Kante
    3 =>
      dark
          ? const WidgetLook(bg: Color(0xF51E1E22), radius: 26, fg: Color(0xFFF2F2F2))
          : const WidgetLook(bg: Color(0xF7FCFCFC), radius: 26, fg: Color(0xFF111111)),
    // Nothing: Schwarz/Weiss mit Punktraster, Plaketten einfarbig
    4 =>
      dark
          ? const WidgetLook(
              bg: Color(0xFF000000),
              edge: Color(0x2EFFFFFF),
              dots: true,
              badge: Color(0xFFFFFFFF),
              fg: Color(0xFFFFFFFF),
            )
          : const WidgetLook(
              bg: Color(0xFFFFFFFF),
              edge: Color(0x1F000000),
              dots: true,
              badge: Color(0xFF000000),
              fg: Color(0xFF000000),
            ),
    // HyperOS: Soft Light Glass, leuchtet von innen in der Akzentfarbe
    5 =>
      dark
          ? const WidgetLook(
              bg: Color(0xD126272B),
              bg2: Color(0xD118191C),
              edge: Color(0x2EFFFFFF),
              shine: 30,
              glow: 70,
              radius: 28,
            )
          : const WidgetLook(
              bg: Color(0xE6FFFFFF),
              bg2: Color(0xDCEFF2F9),
              edge: Color(0x99FFFFFF),
              shine: 80,
              glow: 60,
              radius: 28,
              fg: Color(0xFF15161A),
            ),
    // Eigenes: Farbe, Deckkraft, Ecken, Kante, Glanz
    6 => () {
      final c = Color(st.widgetBg);
      final a = st.widgetOpacity.clamp(0.1, 1.0);
      final bg = c.withValues(alpha: a);
      final bg2 = Color.lerp(c, const Color(0xFF000000), 0.12)!.withValues(alpha: a);
      // Schrift: bei eher deckender Flaeche passend zur Farbe, sonst Weiss (Hintergrundbild scheint durch)
      final light = c.computeLuminance() > 0.45;
      return WidgetLook(
        bg: bg,
        bg2: bg2,
        edge: st.widgetEdge ? (light ? const Color(0x24000000) : const Color(0x59FFFFFF)) : const Color(0x00000000),
        shine: st.widgetShine ? 70 : 0,
        radius: st.widgetRadius,
        fg: a >= 0.45 && light ? const Color(0xFF111111) : const Color(0xFFFFFFFF),
      );
    }(),
    _ => const WidgetLook(glass: true),
  };
}
