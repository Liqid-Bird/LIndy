import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart' show PredictiveBackEvent;

import '../settings.dart';
import 'app_icons.dart';
import 'glass.dart';
import '../i18n.dart';

/// Weiches Einblenden von Listeneintraegen (gestaffelt nach Index, nur die ersten 10). Auch im Performance-Modus, dort kuerzer.
/// Laeuft ueber Transitions: kein Neuaufbau des Eintrags pro Bild.
class Appear extends StatefulWidget {
  final int index;
  final Widget child;
  const Appear({super.key, required this.index, required this.child});
  @override
  State<Appear> createState() => _AppearState();
}

class _AppearState extends State<Appear> with SingleTickerProviderStateMixin {
  AnimationController? _c;
  CurvedAnimation? _a;
  CurvedAnimation? _fade;
  double _dist = 22;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c != null) return;
    // im Performance-Modus kuerzer und mit weniger Staffelung (leicht fuer alte Handys)
    final st = SettingsScope.of(context);
    final fx = st.fx;
    final los = st.liquidOs;
    final skin = st.skin;
    // System-Designs: Nothing knapp und mechanisch, One UI mit Samsungs sineOut80, HyperOS weich
    final (base, step) = !los
        ? (fx ? (380, 55) : (240, 30))
        : switch (skin) {
            Skin.nothing => (260, 25),
            Skin.oneui => (450, 40),
            Skin.hyper => (500, 40),
            Skin.ios => (460, 40),
          };
    final c = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: base + (widget.index < (los ? 8 : (fx ? 10 : 6)) ? widget.index * step : 0)),
    );
    // LiquidOS: ruhige iOS-Kurve und nur ein kleiner Weg
    final a = CurvedAnimation(
      parent: c,
      curve: !los
          ? Curves.easeOutCubic
          : switch (skin) {
              Skin.nothing => Curves.easeOutCubic,
              Skin.oneui => const Cubic(0.17, 0.17, 0.2, 1),
              _ => const Cubic(0.22, 1, 0.36, 1),
            },
    );
    _c = c;
    _a = a;
    // 4.0: fester Weg in Pixeln (grosse Kaesten fliegen sonst weit) und schneller sichtbar
    // (Glas ist dadurch frueher wieder echt), dazu ein Hauch Zoom
    _dist = los ? 14 : 22;
    _fade = CurvedAnimation(
      parent: c,
      curve: const Interval(0, 0.55, curve: Curves.easeOut),
    );
    c.forward();
  }

  @override
  void dispose() {
    _fade?.dispose();
    _a?.dispose();
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final a = _a, f = _fade;
    // Gleiche Struktur auch nach dem Ende (bei Deckkraft 1 kostet FadeTransition nichts),
    // sonst wuerde der Eintrag neu aufgebaut.
    if (a == null || f == null) return widget.child;
    return GlassFade(
      opacity: f,
      child: AnimatedBuilder(
        animation: a,
        builder: (_, child) => Transform.translate(
          offset: Offset(0, _dist * (1 - a.value)),
          child: Transform.scale(scale: 0.975 + 0.025 * a.value, child: child),
        ),
        child: widget.child,
      ),
    );
  }
}

/// Gestaffeltes Einblenden (Welle). Im Performance-Modus sofort sichtbar.
class StaggerIn extends StatefulWidget {
  final int delayMs;
  final Offset slide;
  final Widget child;
  const StaggerIn({super.key, required this.delayMs, required this.child, this.slide = Offset.zero});
  @override
  State<StaggerIn> createState() => _StaggerInState();
}

class _StaggerInState extends State<StaggerIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  late final CurvedAnimation _a = CurvedAnimation(parent: _c, curve: Curves.easeOutBack);
  late final CurvedAnimation _f = CurvedAnimation(parent: _c, curve: Curves.easeOut);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (!SettingsScope.of(context).fx) {
      _c.value = 1;
    } else {
      Future.delayed(Duration(milliseconds: widget.delayMs), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _a.dispose();
    _f.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassFade(
      opacity: _f,
      child: SlideTransition(
        position: Tween<Offset>(begin: widget.slide, end: Offset.zero).animate(_a),
        child: ScaleTransition(scale: Tween<double>(begin: 0.8, end: 1).animate(_a), child: widget.child),
      ),
    );
  }
}

/// Einblenden fuer mehrere Elemente mit einer gemeinsamen Animation (Login).
class Reveal extends StatefulWidget {
  final Animation<double> a;
  final double from;
  final Widget child;
  const Reveal({super.key, required this.a, required this.from, required this.child});
  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  late final CurvedAnimation _t = CurvedAnimation(
    parent: widget.a,
    curve: Interval(widget.from, (widget.from + 0.45).clamp(0.0, 1.0), curve: Curves.easeOutCubic),
  );

  @override
  void dispose() {
    _t.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _t,
    child: SlideTransition(
      position: Tween(begin: const Offset(0, .14), end: Offset.zero).animate(_t),
      child: widget.child,
    ),
  );
}

/// Leichtes Pulsieren beim Antippen (z. B. Kalendertage).
class TapPulse extends StatefulWidget {
  final VoidCallback? onTap;
  final Widget child;
  const TapPulse({super.key, required this.onTap, required this.child});
  @override
  State<TapPulse> createState() => _TapPulseState();
}

class _TapPulseState extends State<TapPulse> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 420));
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.88).chain(CurveTween(curve: Curves.easeOut)), weight: 28),
    TweenSequenceItem(tween: Tween(begin: 0.88, end: 1.0).chain(CurveTween(curve: Curves.elasticOut)), weight: 72),
  ]).animate(_c);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: widget.onTap == null
          ? null
          : () {
              Haptic.select();
              _c.forward(from: 0);
              widget.onTap!();
            },
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}

/// Fehlertext, der wackelt und vibriert, sobald er neu erscheint.
class ShakeError extends StatefulWidget {
  final String? text;
  const ShakeError({super.key, required this.text});
  @override
  State<ShakeError> createState() => _ShakeErrorState();
}

class _ShakeErrorState extends State<ShakeError> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 450));

  void _shake() {
    Haptic.bad();
    _c.forward(from: 0);
  }

  @override
  void initState() {
    super.initState();
    if (widget.text != null) _shake();
  }

  @override
  void didUpdateWidget(ShakeError old) {
    super.didUpdateWidget(old);
    if (widget.text != null && widget.text != old.text) _shake();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = widget.text;
    if (text == null) return const SizedBox.shrink();
    final err = Theme.of(context).colorScheme.error;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) =>
          Transform.translate(offset: Offset(math.sin(_c.value * math.pi * 6) * 9 * (1 - _c.value), 0), child: child),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Icon(AppIcons.warn, size: 16, color: err),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(text, style: TextStyle(color: err, fontSize: 14, height: 1.3)),
            ),
          ],
        ),
      ),
    );
  }
}

/// Zahl, die hochzaehlt.
class CountUp extends StatelessWidget {
  final int value;
  final TextStyle? style;
  final String suffix;
  const CountUp({super.key, required this.value, this.style, this.suffix = ''});
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: value.toDouble()),
    duration: SettingsScope.of(context).fx ? const Duration(milliseconds: 1000) : Duration.zero,
    curve: Curves.easeOutCubic,
    builder: (_, v, __) => Text('${v.round()}$suffix', style: style),
  );
}

/// Glas-Hinweis oben am Bildschirm (ersetzt die Snackbar).
void showToast(BuildContext context, String message, {bool error = false}) {
  final overlay = Overlay.maybeOf(context, rootOverlay: true);
  if (overlay == null) return;
  var removed = false;
  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => _ToastView(
      message: message,
      error: error,
      onDone: () {
        if (removed) return;
        removed = true;
        entry.remove();
      },
    ),
  );
  overlay.insert(entry);
  error ? Haptic.bad() : Haptic.ok();
}

class _ToastView extends StatefulWidget {
  final String message;
  final bool error;
  final VoidCallback onDone;
  const _ToastView({required this.message, required this.error, required this.onDone});
  @override
  State<_ToastView> createState() => _ToastViewState();
}

class _ToastViewState extends State<_ToastView> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
    reverseDuration: const Duration(milliseconds: 260),
  );
  late final CurvedAnimation _slide = CurvedAnimation(
    parent: _c,
    curve: Curves.easeOutBack,
    reverseCurve: Curves.easeIn,
  );
  late final CurvedAnimation _fade = CurvedAnimation(parent: _c, curve: Curves.easeOut);

  @override
  void initState() {
    super.initState();
    _c.forward();
    Future.delayed(Duration(milliseconds: widget.error ? 4200 : 2600), () async {
      if (!mounted) return;
      await _c.reverse();
      widget.onDone();
    });
  }

  @override
  void dispose() {
    _slide.dispose();
    _fade.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final err = widget.error;
    final col = err ? const Color(0xFFFF6B6B) : accent;
    return Positioned.fill(
      child: IgnorePointer(
        child: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: FadeTransition(
                opacity: _fade,
                child: SlideTransition(
                  position: Tween<Offset>(begin: const Offset(0, -1.4), end: Offset.zero).animate(_slide),
                  child: Material(
                    type: MaterialType.transparency,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: GlassPanel(
                        radius: 28,
                        tint: 0.2,
                        backdrop: true, // schwebt ueber dem Inhalt: Glas, keine Karte
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(err ? AppIcons.warn : AppIcons.checkCircle, color: col, size: 22),
                            const SizedBox(width: 10),
                            Flexible(
                              child: Text(
                                widget.message,
                                maxLines: 4,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, height: 1.25),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

/// Android-Zurueckgeste mit Vorschau (Android 14+): Waehrend der Daumen vom Rand wischt, laeuft der
/// Seitenwechsel des jeweiligen Designs rueckwaerts mit - man sieht die vorige Seite schon.
/// Loslassen schliesst die Seite, Zurueckziehen bricht ab. Das Aussehen bleibt das des Designs.
class BackPreviewTransitions extends PageTransitionsBuilder {
  final PageTransitionsBuilder inner;
  const BackPreviewTransitions(this.inner);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => _BackPreview(route: route, child: inner.buildTransitions(route, context, animation, secondaryAnimation, child));
}

class _BackPreview extends StatefulWidget {
  final PageRoute<dynamic> route;
  final Widget child;
  const _BackPreview({required this.route, required this.child});
  @override
  State<_BackPreview> createState() => _BackPreviewState();
}

class _BackPreviewState extends State<_BackPreview> with WidgetsBindingObserver {
  bool _active = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  bool get _can => widget.route.isCurrent && widget.route.popGestureEnabled;

  @override
  bool handleStartBackGesture(PredictiveBackEvent e) {
    _active = _can;
    if (!_active) return false;
    widget.route.handleStartBackGesture(progress: 1 - e.progress);
    return true;
  }

  @override
  void handleUpdateBackGestureProgress(PredictiveBackEvent e) {
    if (_active) widget.route.handleUpdateBackGestureProgress(progress: 1 - e.progress);
  }

  @override
  void handleCancelBackGesture() {
    if (_active) widget.route.handleCancelBackGesture();
    _active = false;
  }

  @override
  void handleCommitBackGesture() {
    if (_active) {
      Haptic.select();
      widget.route.handleCommitBackGesture();
    }
    _active = false;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Symbol huepft kurz, wenn es ausgewaehlt wird (wie die Symbol-Animation in iOS 26).
/// Im Performance-Modus ohne Huepfer.
class SelectBounce extends StatefulWidget {
  final bool selected;
  final Widget child;
  const SelectBounce({super.key, required this.selected, required this.child});
  @override
  State<SelectBounce> createState() => _SelectBounceState();
}

class _SelectBounceState extends State<SelectBounce> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 460));
  late final Animation<double> _s = _c.drive(
    TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.2).chain(CurveTween(curve: Curves.easeOut)), weight: 32),
      TweenSequenceItem(tween: Tween(begin: 1.2, end: 0.94).chain(CurveTween(curve: Curves.easeInOut)), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 0.94, end: 1.0).chain(CurveTween(curve: Curves.easeOut)), weight: 38),
    ]),
  );

  @override
  void didUpdateWidget(SelectBounce old) {
    super.didUpdateWidget(old);
    if (!old.selected && widget.selected && SettingsScope.of(context).fx) _c.forward(from: 0);
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ScaleTransition(scale: _s, child: widget.child);
}
