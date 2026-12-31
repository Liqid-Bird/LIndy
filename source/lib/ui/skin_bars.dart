import 'dart:async' show scheduleMicrotask;
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/physics.dart';

import '../settings.dart';
import 'anim.dart' show SelectBounce;
import 'glass.dart';
import '../i18n.dart';

/// Tab-Leisten der System-Designs (3.6). Gleiche Tabs, gleiche Gesten – aber jede Leiste macht
/// mit dem Licht etwas anderes (Recherche Dez. 2026):
/// - One UI: Milchscheibe (80 %), 56 hoch, 4er-Schatten; Auswahl = 10-%-Graupille, nie farbig, gleitet
///   ohne Ueberschwingen
/// - HyperOS: Soft-Light-Glaspille mit Wallpaper-Toenung und Lichtkante; nur Symbole; unter dem Finger
///   leuchtet es mit, und wer ueber die Leiste zieht, zieht eine Lichtspur bis zum Tab
/// - Nothing: kein Glas – flache Leiste ueber die ganze Breite mit Haarlinie, Linien-Symbole,
///   Mono-Versalien und genau ein roter Punkt ueber dem aktiven Tab
/// Die Suche sitzt bei allen dreien oben in der Kopfzeile (siehe ScreenHeader).
class SkinNavBar extends StatelessWidget {
  final Skin skin;
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  const SkinNavBar({super.key, required this.skin, required this.index, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) => switch (skin) {
    Skin.nothing => _NothingBar(index: index, items: items, onChanged: onChanged),
    Skin.hyper => _HyperBar(index: index, items: items, onChanged: onChanged),
    _ => _OneUiBar(index: index, items: items, onChanged: onChanged),
  };
}

void _pick(int i, int index, ValueChanged<int> onChanged) {
  if (i == index) return;
  Haptic.select();
  onChanged(i);
}

// =====================================================================================================
// One UI 8.5/9
// =====================================================================================================

class _OneUiBar extends StatelessWidget {
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  const _OneUiBar({required this.index, required this.items, required this.onChanged});

  static const _curve = Cubic(0.22, 0.25, 0, 1);

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final on = Theme.of(context).colorScheme.onSurface;
    final bottom = MediaQuery.paddingOf(context).bottom;
    // gewaehlter Tab: 10 % Schwarz bzw. 10 % Weiss, kein farbiger Indikator (SESL9)
    final sel = dark ? const Color(0x1FFFFFFF) : const Color(0x14000000);
    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, 8 + bottom),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: DecoratedBox(
            decoration: const ShapeDecoration(
              shape: StadiumBorder(),
              shadows: [BoxShadow(color: Color(0x1F000000), blurRadius: 10, offset: Offset(0, 4))],
            ),
            child: skinPanel(
              dark,
              SizedBox(
                height: 56,
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: LayoutBuilder(
                    builder: (context, c) {
                      final w = c.maxWidth / items.length;
                      return ScrubTabs(
                        index: index,
                        count: items.length,
                        onChanged: onChanged,
                        builder: (index) => Stack(
                          children: [
                            AnimatedPositioned(
                              duration: const Duration(milliseconds: 350),
                              curve: _curve,
                              left: w * index,
                              top: 0,
                              bottom: 0,
                              width: w,
                              child: DecoratedBox(
                                decoration: ShapeDecoration(color: sel, shape: const StadiumBorder()),
                              ),
                            ),
                            Row(
                              children: [
                                for (var i = 0; i < items.length; i++)
                                  Expanded(
                                    child: Semantics(
                                      button: true,
                                      selected: i == index,
                                      label: items[i].$3,
                                      child: Pressable(
                                        scale: 0.94,
                                        haptic: false,
                                        glow: true,
                                        glowRadius: 24,
                                        onTap: () => _pick(i, index, onChanged),
                                        child: Column(
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            SelectBounce(
                                              selected: i == index,
                                              child: Icon(
                                                i == index ? items[i].$2 : items[i].$1,
                                                size: 22,
                                                color: i == index ? on : on.withValues(alpha: 0.72),
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              items[i].$3,
                                              maxLines: 1,
                                              overflow: TextOverflow.fade,
                                              softWrap: false,
                                              style: TextStyle(
                                                fontFamily: uf('SamsungOne'),
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                                color: i == index ? on : on.withValues(alpha: 0.65),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
              radius: 28,
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================================================================
// HyperOS 4 – Soft Light Glass
// =====================================================================================================

class _HyperBar extends StatefulWidget {
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  const _HyperBar({required this.index, required this.items, required this.onChanged});
  @override
  State<_HyperBar> createState() => _HyperBarState();
}

class _HyperBarState extends State<_HyperBar> with TickerProviderStateMixin {
  // Folme-Feder: Antwort 0,35 s, Daempfung 0,85 – ein Hauch Schwung, kein Wackeln
  static final _spring = SpringDescription.withDampingRatio(mass: 1, stiffness: 322, ratio: 0.85);
  late final _pos = AnimationController.unbounded(vsync: this, value: widget.index.toDouble());
  late final _light = AnimationController(vsync: this, duration: const Duration(milliseconds: 180));
  final _finger = ValueNotifier<double>(0);
  double _slot = 1;
  int _hover = -1;
  bool _dragging = false;

  @override
  void didUpdateWidget(_HyperBar old) {
    super.didUpdateWidget(old);
    if (widget.items.length != old.items.length) {
      _pos.value = widget.index.toDouble();
    } else if (widget.index != old.index) {
      _go(widget.index);
    }
  }

  @override
  void dispose() {
    _pos.dispose();
    _light.dispose();
    _finger.dispose();
    super.dispose();
  }

  void _go(int i) => _pos.animateWith(SpringSimulation(_spring, _pos.value, i.toDouble(), _pos.velocity));

  int _at(double x) => (x / _slot).floor().clamp(0, widget.items.length - 1);

  void _down(double x) {
    _finger.value = x;
    _hover = _at(x);
    _light.duration = const Duration(milliseconds: 120);
    _light.forward();
  }

  void _move(double x) {
    _finger.value = x;
    final h = _at(x);
    if (h != _hover) {
      _hover = h;
      Haptic.select();
      _go(h); // Glaspille gleitet mit dem Finger mit
    }
  }

  void _fade() {
    _light.duration = const Duration(milliseconds: 480);
    _light.reverse();
  }

  void _up() {
    _dragging = false;
    _fade();
    final i = _hover;
    _hover = -1;
    if (i >= 0) {
      _go(i);
      _pick(i, widget.index, widget.onChanged);
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final on = Theme.of(context).colorScheme.onSurface;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final n = widget.items.length;
    return Padding(
      padding: EdgeInsets.fromLTRB(28, 0, 28, bottom > 0 ? 10 + bottom : 20),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: DecoratedBox(
            decoration: const ShapeDecoration(
              shape: StadiumBorder(),
              shadows: [BoxShadow(color: Color(0x1A000000), blurRadius: 24, offset: Offset(0, 8))],
            ),
            child: skinPanel(
              dark,
              SizedBox(
                height: 62,
                child: LayoutBuilder(
                  builder: (context, c) {
                    const pad = 7.0;
                    _slot = (c.maxWidth - pad * 2) / n;
                    double local(Offset p) => p.dx - pad;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapDown: (d) => _down(local(d.localPosition)),
                      onTapUp: (_) => _up(),
                      // Abbruch durch Ziehen: das Ziehen uebernimmt (gleich danach); sonst nur Licht aus
                      onTapCancel: () => scheduleMicrotask(() {
                        if (!_dragging && mounted) {
                          _hover = -1;
                          _fade();
                        }
                      }),
                      onHorizontalDragStart: (d) {
                        _dragging = true;
                        _down(local(d.localPosition));
                      },
                      onHorizontalDragUpdate: (d) => _move(local(d.localPosition)),
                      onHorizontalDragEnd: (_) => _up(),
                      onHorizontalDragCancel: _up,
                      child: Padding(
                        padding: const EdgeInsets.all(pad),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            // Auswahl: helle Lichtkapsel, gleitet per Feder
                            AnimatedBuilder(
                              animation: _pos,
                              builder: (_, __) => Positioned(
                                left: _pos.value * _slot + 2,
                                top: 0,
                                bottom: 0,
                                width: _slot - 4,
                                child: DecoratedBox(
                                  decoration: ShapeDecoration(
                                    shape: const StadiumBorder(),
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: dark
                                          ? [const Color(0x2EFFFFFF), const Color(0x14FFFFFF)]
                                          : [const Color(0xF2FFFFFF), const Color(0xB3FFFFFF)],
                                    ),
                                    shadows: [
                                      BoxShadow(color: accent.withValues(alpha: dark ? 0.28 : 0.18), blurRadius: 14),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            // Lichtfluss unter dem Finger
                            Positioned.fill(
                              child: IgnorePointer(child: CustomPaint(painter: _LightFlow(_light, _finger, dark))),
                            ),
                            AnimatedBuilder(
                              animation: _pos,
                              builder: (_, __) => Row(
                                children: [
                                  for (var i = 0; i < n; i++)
                                    Expanded(
                                      child: Semantics(
                                        button: true,
                                        selected: i == widget.index,
                                        label: widget.items[i].$3,
                                        onTap: () => _pick(i, widget.index, widget.onChanged),
                                        excludeSemantics: true,
                                        child: _icon(i, on),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              radius: 31,
            ),
          ),
        ),
      ),
    );
  }

  Widget _icon(int i, Color on) {
    final near = (1 - (_pos.value - i).abs()).clamp(0.0, 1.0);
    final it = widget.items[i];
    return Center(
      child: Transform.scale(
        scale: 1 + 0.06 * near,
        child: Icon(near > 0.5 ? it.$2 : it.$1, size: 26, color: Color.lerp(on.withValues(alpha: 0.6), accent, near)),
      ),
    );
  }
}

/// Weiches Licht, das dem Finger ueber die Leiste folgt (HyperOS: "Ziehen erzeugt einen Lichtfluss").
class _LightFlow extends CustomPainter {
  final Animation<double> v;
  final ValueNotifier<double> x;
  final bool dark;
  _LightFlow(this.v, this.x, this.dark) : super(repaint: Listenable.merge([v, x]));
  @override
  void paint(Canvas canvas, Size size) {
    final t = v.value;
    if (t <= 0.01) return;
    final c = Offset(x.value.clamp(0.0, size.width), size.height / 2);
    final r = math.max(size.height * 1.4, 70.0);
    canvas.save();
    canvas.clipRRect(RRect.fromRectAndRadius((Offset.zero & size).inflate(7), Radius.circular(size.height / 2 + 7)));
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..blendMode = BlendMode.plus
        ..shader = ui.Gradient.radial(
          c,
          r,
          [
            Colors.white.withValues(alpha: (dark ? 0.22 : 0.4) * t),
            accent.withValues(alpha: (dark ? 0.12 : 0.08) * t),
            Colors.white.withValues(alpha: 0),
          ],
          const [0, 0.4, 1],
        ),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_LightFlow old) => old.dark != dark || old.v != v || old.x != x;
}

// =====================================================================================================
// Nothing OS
// =====================================================================================================

class _NothingBar extends StatelessWidget {
  final int index;
  final List<(IconData, IconData, String)> items;
  final ValueChanged<int> onChanged;
  const _NothingBar({required this.index, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final on = Theme.of(context).colorScheme.onSurface;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final st = SettingsScope.of(context);
    // Nothing OS 5 "Lucent": leichte Mattscheibe ueber dem Hintergrund (bewusst schwach), Haarlinie oben
    return ClipRect(
      child: BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Los.bg(dark, st.oled).withValues(alpha: dark ? 0.78 : 0.80),
            border: Border(top: BorderSide(color: Los.hairline(dark))),
          ),
          child: Padding(
            padding: EdgeInsets.only(bottom: bottom),
            child: SizedBox(
              height: 60,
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
                          // LED-Punkte leuchten um den Finger (Glyph-Licht)
                          child: Pressable(
                            scale: 0.96,
                            haptic: false,
                            glow: true,
                            glowRadius: 0,
                            onTap: () => _pick(i, index, onChanged),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // roter Punkt: das eine "laeuft gerade"-Element dieser Leiste
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 160),
                                  curve: Curves.easeOutCubic,
                                  width: 4,
                                  height: 4,
                                  margin: const EdgeInsets.only(bottom: 4),
                                  decoration: BoxDecoration(
                                    color: i == index ? nothingRed : nothingRed.withValues(alpha: 0),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                SelectBounce(
                                  selected: i == index,
                                  child: Icon(
                                    items[i].$1,
                                    size: 22,
                                    color: on.withValues(alpha: i == index ? 1 : 0.42),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  items[i].$3.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.fade,
                                  softWrap: false,
                                  style: TextStyle(
                                    fontFamily: uf('GeistMono'),
                                    fontSize: 9.5,
                                    letterSpacing: 0.9,
                                    color: on.withValues(alpha: i == index ? 1 : 0.42),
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
