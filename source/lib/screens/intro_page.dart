import 'package:flutter/material.dart' hide Text;

import '../settings.dart';
import '../ui/ui.dart';
import '../ui/walls.dart';
import '../i18n.dart';

// ===================================================================
//  Design-Auswahl und Einfuehrung beim ersten Start
// ===================================================================

/// Auswahl des Designs mit kleiner Vorschau: LiquidOS, Standard, OG Lindy;
/// unter "Mehr Designs" One UI, Nothing und HyperOS.
class DesignPicker extends StatefulWidget {
  const DesignPicker({super.key});

  static const names = ['Standard', 'LiquidOS', 'OG Lindy', 'One UI', 'Nothing', 'HyperOS'];
  static const info = [
    'Alles an: Liquid Glass mit Effekten, Aurora, eigene Bilder, Profil-Editor, Musik und alle Regler.',
    'Wie iOS 27: Schrift wie SF Pro, Glas-Leiste als abgerundetes Quadrat, Papierbögen und Lichtbänder, Licht scheint durchs Glas.',
    'Das Original: nur die Grundfunktionen, einstellbar sind Hintergrund und Glas-Qualität.',
    'Wie Samsung One UI 9: großer Lesebereich oben, alles zum Tippen unten, deckende Karten, Milchglas-Menüs, Glasform mit warmem Kern.',
    'Wie Nothing OS 5: Schwarz-Weiß, Hardware-Motive wie Acryl und Linsen, leichte Mattscheibe, Geist-Schrift und genau ein roter Punkt.',
    'Wie HyperOS 4: Soft Light Glass, das unter dem Finger leuchtet, glühende Glaskapseln und eine schwarze Insel.',
  ];

  @override
  State<DesignPicker> createState() => _DesignPickerState();
}

class _DesignPickerState extends State<DesignPicker> {
  late bool _more = SettingsScope.of(context).uiStyle >= 3;

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final dark = Theme.of(context).brightness == Brightness.dark;

    // Mini-Vorschau: Hintergrund, Titel, zwei Karten, Leiste – je Design so, wie es aufgebaut ist
    Widget preview(int style) {
      final skin = switch (style) {
        3 => Skin.oneui,
        4 => Skin.nothing,
        5 => Skin.hyper,
        _ => Skin.ios,
      };
      final modern = style == 1 || style >= 3;
      // System-Designs: mit ihrem ersten eigenen (gezeichneten) Hintergrund
      final wall = style == 1 || style >= 3;
      final bg = switch (style) {
        1 || 3 || 4 || 5 => BoxDecoration(color: Los.bgOf(skin, dark, st.oled)),
        2 => const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFC94D), Color(0xFFFF8A3D)],
          ),
        ),
        _ => BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [accent, const Color(0xFF7C4DFF), const Color(0xFF00BCD4)],
          ),
        ),
      };
      final card = !modern
          ? Colors.white.withValues(alpha: 0.42)
          : switch (skin) {
              Skin.hyper => dark ? const Color(0xB31E2026) : const Color(0xBFF7F8FB),
              _ => Los.cardOf(skin, dark, st.oled),
            };
      final ink = modern ? on : Colors.white;
      Widget box(double h) => Container(
        height: h,
        margin: const EdgeInsets.only(bottom: 5),
        decoration: ShapeDecoration(
          color: card,
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(switch (skin) {
              Skin.nothing => 5,
              Skin.hyper => 4,
              _ => 6,
            }),
            side: !modern
                ? BorderSide(color: Colors.white.withValues(alpha: 0.7), width: 0.8)
                : skin == Skin.nothing
                ? BorderSide(color: Los.hairline(dark), width: 0.6)
                : BorderSide.none,
          ),
        ),
      );
      Widget bar(double w, double h, double a, {double r = 3}) => Container(
        height: h,
        width: w,
        decoration: ShapeDecoration(
          color: ink.withValues(alpha: a),
          shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(r)),
        ),
      );
      final title = switch (style) {
        2 => const Text(
          'OG',
          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white),
        ),
        // One UI: Titel sitzt tief, darunter beginnt der Inhalt
        3 => Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 6),
          child: Center(child: bar(34, 7, 0.75)),
        ),
        4 => Padding(
          padding: const EdgeInsets.only(bottom: 5),
          child: SizedBox(height: 9, child: DotText('LIN', size: 9, color: on)),
        ),
        // HyperOS: Titel links, darunter das Suchfeld
        5 => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [bar(28, 7, 0.75), const SizedBox(height: 4), bar(double.infinity, 6, 0.08, r: 3)],
          ),
        ),
        _ => Container(
          height: 7,
          width: 30,
          margin: const EdgeInsets.only(bottom: 5, right: 30),
          decoration: ShapeDecoration(
            color: ink.withValues(alpha: 0.7),
            shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(3)),
          ),
        ),
      };
      final nav = switch (style) {
        // One UI: Milchglas-Pille; HyperOS: Glaspille mit Lichtkante
        3 => Center(child: bar(52, 9, 0.16, r: 5)),
        5 => Center(
          child: Container(
            height: 9,
            width: 50,
            decoration: ShapeDecoration(
              color: Colors.white.withValues(alpha: dark ? 0.16 : 0.6),
              shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(5),
                side: BorderSide(color: Colors.white.withValues(alpha: dark ? 0.3 : 0.9), width: 0.6),
              ),
            ),
          ),
        ),
        // Nothing: flache Leiste mit Haarlinie, ein roter Punkt
        4 => Column(
          children: [
            Container(height: 0.6, color: Los.hairline(dark)),
            const SizedBox(height: 3),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var i = 0; i < 4; i++)
                  Container(
                    width: i == 0 ? 4 : 3,
                    height: i == 0 ? 4 : 3,
                    decoration: BoxDecoration(
                      color: i == 0 ? nothingRed : on.withValues(alpha: 0.45),
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ],
        ),
        _ => Center(child: bar(44, 9, modern ? 0.18 : 0.55, r: 5)),
      };
      final content = Padding(
        padding: const EdgeInsets.fromLTRB(7, 8, 7, 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [title, box(style == 3 ? 12 : 16), if (style != 3) box(12), const Spacer(), nav],
        ),
      );
      return Container(
        height: 84,
        clipBehavior: Clip.antiAlias,
        decoration: bg.copyWith(borderRadius: BorderRadius.circular(16)),
        child: !wall
            ? content
            : Stack(
                fit: StackFit.expand,
                children: [
                  WallView(skin: skin, index: 1, dark: dark, alignment: const Alignment(0, 0.3)),
                  content,
                ],
              ),
      );
    }

    Widget card(int style) {
      final sel = st.uiStyle == style;
      return Pressable(
        scale: 0.96,
        onTap: sel
            ? null
            : () {
                Haptic.select();
                st.update(() => st.uiStyle = style);
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(5),
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(color: sel ? accent : on.withValues(alpha: 0.14), width: sel ? 2.4 : 1),
            ),
          ),
          child: Column(
            children: [
              preview(style),
              const SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (sel) ...[Icon(AppIcons.checkCircle, size: 15, color: accent), const SizedBox(width: 4)],
                  Flexible(
                    child: Text(
                      DesignPicker.names[style],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13.5, fontWeight: sel ? FontWeight.w800 : FontWeight.w600),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
            ],
          ),
        ),
      );
    }

    Widget row(List<int> styles) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, s) in styles.indexed) ...[if (i > 0) const SizedBox(width: 8), Expanded(child: card(s))],
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(const [1, 0, 2]),
        Pressable(
          scale: 0.97,
          onTap: () {
            Haptic.select();
            setState(() => _more = !_more);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _more ? 'Weniger Designs' : 'Mehr Designs',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: accent),
                ),
                const SizedBox(width: 4),
                AnimatedRotation(
                  turns: _more ? 0.5 : 0,
                  duration: const Duration(milliseconds: 260),
                  curve: Curves.easeOutCubic,
                  child: Icon(AppIcons.chevDown, size: 16, color: accent),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: _more
              ? Padding(padding: const EdgeInsets.only(bottom: 12), child: row(const [3, 4, 5]))
              : const SizedBox(width: double.infinity),
        ),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            DesignPicker.info[st.uiStyle],
            key: ValueKey(st.uiStyle),
            style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
          ),
        ),
      ],
    );
  }
}

/// LiquidOS: Hintergrund (Grau oder Bild im iOS-Stil) und Glas-Stufe.
/// Performance = klassischer Apple-Look vor Liquid Glass, Ausgewogen/Quality = echtes Liquid Glass.
class LosLookPicker extends StatelessWidget {
  const LosLookPicker({super.key});

  static const glassNames = ['Performance', 'Ausgewogen', 'Quality'];
  static const glassInfo = [
    'Performance: der klassische Apple-Look vor Liquid Glass. Milchglas, spart Leistung, für ältere Handys.',
    'Ausgewogen: echtes Liquid Glass wie bei iOS, klar und ruhig.',
    'Quality: stärkere Brechung und feiner Farbsaum am Glasrand, 120 Hz.',
  ];

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget label(String t) => Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(
        t,
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: -0.23, color: on),
      ),
    );
    Widget thumb(int i) {
      final sel = Los.wallIndex(st.losBg) == i;
      return Pressable(
        scale: 0.95,
        onTap: sel
            ? null
            : () {
                Haptic.select();
                st.update(() => st.losBg = i);
              },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.all(3),
          decoration: ShapeDecoration(
            shape: RoundedSuperellipseBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: sel ? accent : on.withValues(alpha: 0.12), width: sel ? 2.2 : 1),
            ),
          ),
          child: Column(
            children: [
              ClipRSuperellipse(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 96,
                  width: double.infinity,
                  child: i == 0
                      ? ColoredBox(
                          color: Los.bg(dark, st.oled),
                          child: Los.skin == Skin.nothing
                              ? CustomPaint(
                                  painter: DotGridPainter(dark ? const Color(0x33FFFFFF) : const Color(0x26000000)),
                                )
                              : null,
                        )
                      // Ausschnitt mit den Formen (die sitzen unter der Mitte)
                      : WallView(skin: st.skin, index: i, dark: dark, alignment: const Alignment(0, 0.35)),
                ),
              ),
              const SizedBox(height: 5),
              Text(
                Los.wallNames[i],
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.5, fontWeight: sel ? FontWeight.w700 : FontWeight.w500),
              ),
              const SizedBox(height: 2),
            ],
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        label('Hintergrund'),
        // bis zu 7 Hintergruende: in Reihen zu 4
        for (var r = 0; r < Los.wallNames.length; r += 4) ...[
          if (r > 0) const SizedBox(height: 8),
          Row(
            children: [
              for (var i = r; i < r + 4; i++) ...[
                if (i > r) const SizedBox(width: 8),
                Expanded(child: i < Los.wallNames.length ? thumb(i) : const SizedBox.shrink()),
              ],
            ],
          ),
        ],
        // Glas-Stufen gibt es nur in LiquidOS
        if (st.ios) ...[
          const SizedBox(height: 18),
          label('Glas'),
          GlassSegments(
            labels: glassNames,
            index: st.glassMode,
            onChanged: (i) {
              Haptic.select();
              st.update(() => st.glassMode = i);
            },
          ),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              glassInfo[st.glassMode],
              key: ValueKey(st.glassMode),
              style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.65)),
            ),
          ),
        ],
      ],
    );
  }
}

/// Design-Auswahl und (bei LiquidOS) Hintergrund und Glas.
class LookPicker extends StatelessWidget {
  const LookPicker({super.key});
  @override
  Widget build(BuildContext context) {
    final los = SettingsScope.of(context).liquidOs;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const DesignPicker(),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: los
              ? const Padding(padding: EdgeInsets.only(top: 20), child: LosLookPicker())
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

/// Runde Kachel mit Icon (wie in den Einstellungen).
Widget _tileIcon(IconData icon, Color color) => Container(
  width: 40,
  height: 40,
  decoration: ShapeDecoration(
    color: color,
    shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(11)),
  ),
  child: Icon(icon, size: 22, color: Colors.white),
);

/// Das neue App-Icon (voruebergehend).
Widget _appIcon(double size) => ClipRSuperellipse(
  borderRadius: BorderRadius.circular(size * 0.23),
  child: Image.asset('assets/app_icon.png', width: size, height: size, fit: BoxFit.cover, cacheWidth: 360),
);

// ===================================================================
//  Einfuehrung beim ersten Start (3 Seiten, vor der Anmeldung)
// ===================================================================

class IntroPage extends StatefulWidget {
  final VoidCallback onDone;
  const IntroPage({super.key, required this.onDone});
  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final _pc = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  void _next() {
    if (_page >= 2) {
      Haptic.ok();
      widget.onDone();
      return;
    }
    _pc.nextPage(duration: const Duration(milliseconds: 420), curve: Curves.easeOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    Widget page({required Widget top, required String title, required String text, Widget? extra}) => Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Constrained(
          maxWidth: 480,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              top,
              const SizedBox(height: 28),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -0.8),
              ),
              const SizedBox(height: 12),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.4, color: on.withValues(alpha: 0.75)),
              ),
              if (extra != null) ...[const SizedBox(height: 22), extra],
            ],
          ),
        ),
      ),
    );

    return Scaffold(
      body: AppBackground(
        sigma: 0,
        child: SafeArea(
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: AnimatedOpacity(
                  opacity: _page < 2 ? 1 : 0,
                  duration: const Duration(milliseconds: 200),
                  child: TextButton(
                    onPressed: _page < 2 ? widget.onDone : null,
                    child: Text('Überspringen', style: TextStyle(color: on.withValues(alpha: 0.6))),
                  ),
                ),
              ),
              Expanded(
                child: PageView(
                  controller: _pc,
                  onPageChanged: (i) {
                    Haptic.select();
                    setState(() => _page = i);
                  },
                  children: [
                    page(
                      top: _appIcon(132),
                      title: 'Willkommen bei LIndy',
                      text:
                          'IndY und dein Stundenplan in einer App: eintragen, abzeichnen lassen, '
                          'Pausen-Countdown, Tests und Hausübungen.',
                    ),
                    page(
                      top: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _tileIcon(AppIcons.today, const Color(0xFFFF9F0A)),
                          const SizedBox(width: 14),
                          _tileIcon(AppIcons.music, const Color(0xFFFF375F)),
                          const SizedBox(width: 14),
                          _tileIcon(AppIcons.widgets, const Color(0xFF30D158)),
                        ],
                      ),
                      title: 'Heute, Musik & Widgets',
                      text:
                          '„Heute“ zeigt nur, was heute zählt. Dazu gibt es Hintergrundmusik in jedem Design '
                          'und Widgets für den Homescreen.',
                    ),
                    page(
                      top: _tileIcon(AppIcons.palette, const Color(0xFFFF375F)),
                      title: 'Dein Look',
                      text: 'Wähle ein Design. Du kannst es jederzeit in den Einstellungen ändern.',
                      extra: const LookPicker(),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 6, 24, 18),
                child: Constrained(
                  maxWidth: 480,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (var i = 0; i < 3; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              width: i == _page ? 22 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: ShapeDecoration(
                                color: i == _page ? accent : on.withValues(alpha: 0.25),
                                shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(4)),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GlassButton(
                        label: _page < 2 ? 'Weiter' : 'Los geht\'s',
                        icon: _page < 2 ? AppIcons.chevRight : AppIcons.check,
                        onPressed: _next,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
