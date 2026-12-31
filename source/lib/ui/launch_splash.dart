import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart' hide Text;

import 'glass.dart' show accent;
import '../i18n.dart';

// ===================================================================
//  Start-Animation im Apple-Stil
//  1. Das Logo erscheint ruhig und waechst leicht (kein Federn, keine Spielereien).
//  2. Kurzer Halt.
//  3. Die App oeffnet sich aus dem Logo heraus wie unter iOS: ein abgerundetes Fenster waechst
//     vom Logo zum ganzen Bildschirm, das Logo blendet darin aus.
//  Nur beim frischen Start (neuer Prozess), nicht beim Zurueckkehren aus dem Hintergrund.
//  Verwendet das eigene Logo aus den Einstellungen (logoMode 1), sonst das App-Icon;
//  bei "kein Logo" steht der Schriftzug da.
// ===================================================================

class LaunchSplash extends StatefulWidget {
  final bool enabled;
  final int logoMode; // 0 App-Icon, 1 eigenes Bild, 2 kein Logo (Schriftzug)
  final String? logoPath;
  final Widget child;
  const LaunchSplash({super.key, required this.enabled, required this.child, this.logoMode = 0, this.logoPath});

  static bool _ran = false; // pro Prozess genau einmal

  /// true, solange der Splash die App komplett verdeckt: In der Zeit zeichnet die App alle Tabs
  /// einmal unsichtbar vor (Bilder, Glas, Effekte), damit spaeter nichts nachladen muss.
  static final covered = ValueNotifier<bool>(false);
  static final Completer<void> _finished = Completer<void>();

  /// Fertig (oder gar nicht gezeigt): danach duerfen Hinweise/Pop-ups kommen.
  static Future<void> get finished => _finished.future;

  @override
  State<LaunchSplash> createState() => _LaunchSplashState();
}

class _LaunchSplashState extends State<LaunchSplash> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300));
  // haelt den Zustand der App fest, wenn der Splash am Ende aus dem Baum verschwindet
  final GlobalKey _appKey = GlobalKey();
  bool _show = false;
  bool _started = false;

  // iOS-artige Kurve fuers Oeffnen (schnell los, weich auslaufen, kein Ueberschwingen)
  static const Curve _ios = Cubic(0.32, 0.72, 0.0, 1.0);

  @override
  void initState() {
    super.initState();
    _show = widget.enabled && !LaunchSplash._ran;
    LaunchSplash._ran = true;
    LaunchSplash.covered.value = _show;
    if (!_show) _finish();
  }

  // einmal bestimmen (nicht in jedem Animationsbild die Datei pruefen) und verkleinert dekodieren
  late final ImageProvider? _logo = _pickLogo();
  ImageProvider? _pickLogo() {
    if (widget.logoMode == 2) return null;
    final p = widget.logoPath;
    if (widget.logoMode == 1 && p != null && File(p).existsSync()) {
      return ResizeImage(FileImage(File(p)), width: 512, allowUpscaling: false);
    }
    return const AssetImage('assets/app_icon.png');
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_show) return;
    // Systemeinstellung "Animationen entfernen": sofort weiter
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.stop();
      setState(() => _show = false);
      _finish();
      return;
    }
    if (_started) return;
    _started = true;
    // erst das Logo laden, damit es nicht mitten in der Animation aufploppt (hoechstens kurz warten)
    final img = _logo;
    final ready = img == null
        ? Future<void>.value()
        : precacheImage(img, context).timeout(const Duration(milliseconds: 450), onTimeout: () {});
    ready.catchError((_) {}).whenComplete(() {
      if (!mounted) return;
      _c.forward().whenComplete(_done);
    });
    // Sicherheitsnetz: was auch passiert, nach 4 s ist die App da
    Future<void>.delayed(const Duration(seconds: 4), _done);
  }

  void _done() {
    if (mounted && _show) setState(() => _show = false);
    _finish();
  }

  void _finish() {
    _uncover();
    if (!LaunchSplash._finished.isCompleted) LaunchSplash._finished.complete();
  }

  void _uncover() {
    if (LaunchSplash.covered.value) {
      // nicht mitten im Build umschalten
      WidgetsBinding.instance.addPostFrameCallback((_) => LaunchSplash.covered.value = false);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _finish();
    super.dispose();
  }

  /// Abschnitt [a, b] der Zeitleiste auf 0..1 abbilden.
  static double _seg(double t, double a, double b, [Curve c = Curves.linear]) =>
      c.transform(((t - a) / (b - a)).clamp(0.0, 1.0));

  Widget _logoWidget(Color fg) {
    final img = _logo;
    if (img == null) {
      return FittedBox(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Text(
            'LIndy',
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.w700, letterSpacing: -0.5, color: fg),
          ),
        ),
      );
    }
    return Image(
      image: img,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (_, __, ___) => DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color.lerp(accent, Colors.white, 0.25)!, accent],
          ),
        ),
        child: const Center(
          child: Text(
            'L',
            style: TextStyle(fontSize: 60, fontWeight: FontWeight.w800, color: Colors.white),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final app = KeyedSubtree(key: _appKey, child: widget.child);
    if (!_show) return app;
    final dark = MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    final bg = dark ? Colors.black : const Color(0xFFF5F5F7);
    final fg = dark ? Colors.white : const Color(0xFF1D1D1F);
    final hasImage = _logo != null;
    const logoSize = 112.0, logoR = 26.0;

    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth, h = box.maxHeight;
        return AnimatedBuilder(
          animation: _c,
          child: app,
          builder: (context, appChild) {
            final t = _c.value;
            // 1) Logo erscheint ruhig (leicht wachsend, ohne Federn), 2) kurz stehen, 3) App oeffnet sich daraus
            final appear = _seg(t, 0.0, 0.32, Curves.easeOutCubic);
            final open = _seg(t, 0.45, 1.0, _ios);
            final opening = t >= 0.45;
            if (opening) _uncover();
            final logoOut = _seg(t, 0.45, 0.62, Curves.easeOut);

            final center = Offset(w / 2, h / 2 - 16);
            final logoRect = Rect.fromCenter(center: center, width: logoSize, height: logoSize);
            final win = Rect.lerp(logoRect, Offset.zero & Size(w, h), open)!;
            final r = logoR * (1 - open); // Ecken werden mit dem Fenster flacher
            final s = win.width / w; // App wird von Fensterbreite auf Bildschirmbreite skaliert

            return Stack(
              fit: StackFit.expand,
              children: [
                ColoredBox(color: bg),
                // die App: vorher bildschirmfuellend unter einer Abdeckung (zeichnet sich dabei vor),
                // dann waechst sie im abgerundeten Fenster aus dem Logo
                Positioned.fill(
                  child: ClipRRect(
                    clipper: _WinClip(opening ? win : Offset.zero & Size(w, h), opening ? r : 0),
                    child: Transform(
                      transform: opening
                          ? (Matrix4.identity()
                              ..translateByDouble(win.left, win.center.dy - h * s / 2, 0, 1)
                              ..scaleByDouble(s, s, 1, 1))
                          : Matrix4.identity(),
                      child: appChild,
                    ),
                  ),
                ),
                if (!opening) ColoredBox(color: bg),
                // Logo (sitzt im Fenster und blendet beim Oeffnen darin aus)
                Positioned.fromRect(
                  rect: win,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: (appear * (1 - logoOut)).clamp(0.0, 1.0),
                      child: Transform.scale(
                        scale: 0.86 + 0.14 * appear,
                        child: hasImage
                            ? DecoratedBox(
                                decoration: ShapeDecoration(
                                  shadows: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: dark ? 0.5 : 0.16),
                                      blurRadius: 30,
                                      offset: const Offset(0, 12),
                                    ),
                                  ],
                                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(r)),
                                ),
                                child: ClipRSuperellipse(
                                  borderRadius: BorderRadius.circular(r),
                                  child: _logoWidget(fg),
                                ),
                              )
                            : _logoWidget(fg),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _WinClip extends CustomClipper<RRect> {
  final Rect rect;
  final double r;
  const _WinClip(this.rect, this.r);

  @override
  RRect getClip(Size size) => RRect.fromRectAndRadius(rect, Radius.circular(r));

  @override
  bool shouldReclip(_WinClip old) => old.rect != rect || old.r != r;
}
