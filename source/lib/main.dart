import 'dart:async';

import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder, CupertinoScrollBehavior;
import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'api/indy_api.dart';
import 'lock.dart';
import 'native.dart';
import 'ui/fx_clock.dart';
import 'screens/home_shell.dart';
import 'screens/intro_page.dart';
import 'screens/login_screen.dart';
import 'music.dart';
import 'settings.dart';
import 'sun.dart';
import 'widget_sync.dart';
import 'ui/ui.dart';
import 'fun/grades.dart';
import 'fun/subject_colors.dart';
import 'fun/weather.dart';
import 'ui/font_licenses.dart';
import 'websync.dart';
import 'i18n.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  registerFontLicenses();
  LastTouch.install(); // Menues wachsen vom Beruehrpunkt aus (LiquidOS)
  // Nichts davon darf den Start blockieren: bei Fehler/Zeitueberschreitung einfach weiter
  try {
    await LiquidGlass.precache().timeout(const Duration(seconds: 4));
  } catch (_) {}
  final settings = await AppSettings.load();
  await SubjectColors.load(); // Fachfarben vor dem ersten Bild (sonst springen sie kurz)
  await Weather.init(); // letztes echtes Wetter (bis 3 h alt)
  await Grades.load(); // Noten (Noten-Rechner, Noten-Erfolge)
  // Systemfarbe (Material You) fuer die Akzent-Einstellung "System"
  try {
    final sc = await LindyNative.systemColors().timeout(const Duration(seconds: 2));
    if (sc != null) settings.systemAccent = Color(sc.first);
  } catch (_) {}
  runApp(LindyApp(settings: settings));
}

ThemeData _theme(Brightness b, Color seed, int tone, {Skin? skin, String? font}) {
  // Seitenwechsel: iOS/HyperOS schieben (HyperOS ebenfalls ganze Breite, alte Seite weicht aus),
  // One UI gleitet ohne Ueberschwingen mit der SESL-Kurve herein, Nothing ruhig (Einblenden)
  // 4.0: Android-Zurueckgeste mit Vorschau - die Seite folgt in jedem Design dem Finger
  final PageTransitionsBuilder page = BackPreviewTransitions(switch (skin) {
    Skin.oneui => const _OneUiPageTransitions(),
    Skin.nothing => const FadeForwardsPageTransitionsBuilder(),
    _ => const CupertinoPageTransitionsBuilder(),
  });
  var base = ThemeData(
    useMaterial3: true,
    brightness: b,
    // LiquidOS: Inter (sieht SF Pro sehr aehnlich, frei lizenziert), grosse Titel in Inter Display;
    // HyperOS: MiSans; Nothing (NOS 5): Geist; Titel von One UI in SamsungOne, Nothing-Ziffern in Ndot
    // eigene Schrift aus den Einstellungen geht vor
    fontFamily:
        font ??
        switch (skin) {
          Skin.ios => 'Inter',
          Skin.hyper => 'MiSans',
          Skin.nothing => 'Geist',
          _ => null,
        },
    colorScheme: ColorScheme.fromSeed(seedColor: seed, brightness: b),
    scaffoldBackgroundColor: Colors.transparent,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    // iOS-Seitenwechsel (Schieben + Zurueckwischen) auf allen Plattformen
    pageTransitionsTheme: PageTransitionsTheme(builders: {for (final p in TargetPlatform.values) p: page}),
  );
  // LiquidOS: Laufweite wie bei SF (enger als Material, bei grossen Groessen noch enger)
  if (skin == Skin.ios) base = base.copyWith(textTheme: _appleTracking(base.textTheme));
  if (tone == 0) return base;
  // Erzwungene Textfarbe: Menues/Dialoge bekommen passende helle bzw. dunkle
  // Flaechen, damit alles immer lesbar bleibt.
  final text = tone == 1 ? Colors.black : Colors.white;
  final surf = tone == 1 ? const Color(0xFFF7F4EC) : const Color(0xFF1E1B16);
  return base.copyWith(
    canvasColor: surf,
    colorScheme: base.colorScheme.copyWith(
      onSurface: text,
      onSurfaceVariant: text,
      surface: surf,
      surfaceContainerLowest: surf,
      surfaceContainerLow: surf,
      surfaceContainer: surf,
      surfaceContainerHigh: surf,
      surfaceContainerHighest: surf,
      inverseSurface: text,
      onInverseSurface: surf,
    ),
    textTheme: base.textTheme.apply(bodyColor: text, displayColor: text),
    iconTheme: IconThemeData(color: text),
  );
}

/// Apple-Laufweite fuer Inter: Material setzt Text gesperrt (+0,25), SF Pro eng (17 pt: −0,43).
TextTheme _appleTracking(TextTheme t) {
  TextStyle? ls(TextStyle? s, double v) => s?.copyWith(letterSpacing: v);
  return t.copyWith(
    displayLarge: ls(t.displayLarge, -1.0),
    displayMedium: ls(t.displayMedium, -0.8),
    displaySmall: ls(t.displaySmall, -0.6),
    headlineLarge: ls(t.headlineLarge, -0.6),
    headlineMedium: ls(t.headlineMedium, -0.5),
    headlineSmall: ls(t.headlineSmall, -0.4),
    titleLarge: ls(t.titleLarge, -0.4),
    titleMedium: ls(t.titleMedium, -0.3),
    titleSmall: ls(t.titleSmall, -0.2),
    bodyLarge: ls(t.bodyLarge, -0.3),
    bodyMedium: ls(t.bodyMedium, -0.2),
    bodySmall: ls(t.bodySmall, -0.05),
    labelLarge: ls(t.labelLarge, -0.1),
    labelMedium: ls(t.labelMedium, 0),
    labelSmall: ls(t.labelSmall, 0.1),
  );
}

/// One UI: neue Seite gleitet von rechts herein, die alte weicht ein Stueck aus und wird abgedunkelt.
/// Kurven aus SESL9 (oeffnen 0.22/0.5/0/1, schliessen 0.22/0.25/0/1), kein Ueberschwingen.
class _OneUiPageTransitions extends PageTransitionsBuilder {
  const _OneUiPageTransitions();
  static const _open = Cubic(0.22, 0.5, 0, 1);
  static const _close = Cubic(0.22, 0.25, 0, 1);
  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final inA = CurvedAnimation(parent: animation, curve: _open, reverseCurve: _close.flipped);
    final outA = CurvedAnimation(parent: secondaryAnimation, curve: _open, reverseCurve: _close.flipped);
    // Abdunkeln als leichte Ebene darueber (billiger als ein Farbfilter auf der ganzen Seite)
    return SlideTransition(
      position: Tween(begin: Offset.zero, end: const Offset(-0.22, 0)).animate(outA),
      child: Stack(
        fit: StackFit.passthrough,
        children: [
          SlideTransition(
            position: Tween(begin: const Offset(1, 0), end: Offset.zero).animate(inA),
            child: child,
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: FadeTransition(
                opacity: outA,
                child: const ColoredBox(color: Color(0x2E000000)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LindyApp extends StatefulWidget {
  final AppSettings settings;
  const LindyApp({super.key, required this.settings});
  @override
  State<LindyApp> createState() => _LindyAppState();
}

enum _Session { checking, loggedOut, loggedIn }

class _LindyAppState extends State<LindyApp> with WidgetsBindingObserver {
  final _api = IndyApi();
  final _nav = GlobalKey<NavigatorState>();
  MusicController? _music;
  _Session _session = _Session.checking;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _music = MusicController(widget.settings);
    WebSync.init(widget.settings);
    _checkSession();
    WidgetsBinding.instance.addPostFrameCallback((_) => Future.delayed(const Duration(milliseconds: 700), _askMusic));
    _checkPower();
    _scheduleSun();
    Weather.refresh(widget.settings);
    // Energiesparmodus wird meist ueber die Schnelleinstellungen umgeschaltet: alle 90 s nachsehen
    _powerT = Timer.periodic(const Duration(seconds: 90), (_) {
      if (WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed) _checkPower();
    });
  }

  Timer? _sunT, _powerT;

  /// Auto schonen: Energiesparmodus abfragen, bei Aenderung neu zeichnen
  Future<void> _checkPower() async {
    final s = widget.settings;
    final on = await LindyNative.powerSave();
    if (on != s.powerSaving && mounted) s.update(() => s.powerSaving = on);
  }

  /// "Sonne": beim naechsten Sonnenauf-/-untergang neu zeichnen
  void _scheduleSun() {
    _sunT?.cancel();
    final wait = nextSunChange().difference(DateTime.now()) + const Duration(seconds: 5);
    _sunT = Timer(wait, () {
      if (widget.settings.sunTheme) widget.settings.poke();
      _scheduleSun();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _sunT?.cancel();
    _powerT?.cancel();
    _music?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Einstellungen sofort sichern, wenn die App den Vordergrund verlaesst.
    if (state != AppLifecycleState.resumed) {
      widget.settings.flush();
      return;
    }
    _checkPower();
    if (_session == _Session.loggedIn) WebSync.schedule(const Duration(seconds: 1)); // Aenderungen aus dem Web holen
    Weather.refresh(widget.settings); // hoechstens alle 30 min, nach der Standort-Freigabe sofort
    // Timer laufen im Hintergrund nicht verlaesslich: Sonne beim Zurueckkommen neu pruefen
    if (widget.settings.sunTheme) widget.settings.poke();
    _scheduleSun();
  }

  /// Einmal (in jedem Design): Hinweis auf die Hintergrundmusik (standardmaessig aus).
  void _askMusic() {
    if (!mounted) return;
    final s = widget.settings;
    final ctx = _nav.currentState?.overlay?.context;
    if (s.musicAsked || ctx == null) return;
    showDialog<void>(
      context: ctx,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.42),
      builder: (c) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: GlassPanel(
            radius: 36,
            padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color.lerp(accent, Colors.white, 0.25)!, accent],
                      ),
                      boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.45), blurRadius: 22)],
                    ),
                    child: Icon(AppIcons.music, size: 30, color: onAccent(accent)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Hintergrundmusik',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -0.4),
                ),
                const SizedBox(height: 8),
                const Text(
                  'LIndy hat optionale Hintergrundmusik. Sie ist standardmäßig aus. '
                  'Du kannst sie jetzt einschalten oder später in den Einstellungen '
                  'ändern (Lautstärke, eigene Musik).',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.35),
                ),
                const SizedBox(height: 20),
                GlassButton(
                  label: 'Musik einschalten',
                  icon: AppIcons.music,
                  onPressed: () {
                    s.update(() {
                      s.musicAsked = true;
                      s.musicOn = true;
                    });
                    Navigator.pop(c);
                  },
                ),
                const SizedBox(height: 10),
                GlassButton(
                  label: 'Nein danke',
                  filled: false,
                  onPressed: () {
                    s.update(() => s.musicAsked = true);
                    Navigator.pop(c);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  int? _hz;

  /// Bildrate nur bei Aenderung an Android weitergeben.
  void _applyRefresh(int hz) {
    if (_hz == hz) return;
    _hz = hz;
    LindyNative.setRefresh(hz);
  }

  Future<void> _checkSession() async {
    var next = _Session.loggedOut;
    try {
      if (await _api.restoreSession()) {
        try {
          await _api.student();
          next = _Session.loggedIn;
        } on IndyApiException catch (e) {
          // 401 = Sitzung ungueltig; alles andere (z. B. kein Netz) = trotzdem rein
          next = e.status == 401 ? _Session.loggedOut : _Session.loggedIn;
        }
      }
    } catch (_) {
      next = _Session.loggedOut;
    }
    if (mounted) setState(() => _session = next);
    if (next == _Session.loggedIn) WebSync.schedule(); // Noten usw. mit LIndy Web abgleichen
  }

  Future<void> _logout() async {
    await _api.logout();
    WidgetSync.clear();
    await WebSync.reset();
    try {
      // Statistik gehoert zum alten Konto
      (await SharedPreferences.getInstance()).remove('stats');
    } catch (_) {}
    if (mounted) setState(() => _session = _Session.loggedOut);
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.settings;
    return SettingsScope(
      settings: s,
      child: ListenableBuilder(
        listenable: s,
        builder: (_, __) {
          accent = s.accent;
          Los.skin = s.liquidOs ? s.skin : Skin.ios;
          Los.wall = s.liquidOs ? Los.wallIndex(s.losBg) : 0;
          Haptic.soft = s.liquidOs; // LiquidOS: feinere Vibration wie iOS
          _applyRefresh(s.refreshHz);
          appLang = s.lang; // 4.3.0: Sprache fuer tr() und Text
          return I18nScope(
            lang: s.lang,
            child: MaterialApp(
              title: 'LIndy',
              navigatorKey: _nav,
              debugShowCheckedModeBanner: false,
              // One UI/Nothing: Android-Dehnen am Rand; sonst federn wie iOS
              scrollBehavior: s.liquidOs && (s.skin == Skin.oneui || s.skin == Skin.nothing)
                  ? const MaterialScrollBehavior()
                  : const CupertinoScrollBehavior(),
              theme: _theme(
                Brightness.light,
                s.liquidOs ? skinAccent(s.skin, false) ?? accent : accent,
                s.tone,
                skin: s.liquidOs ? s.skin : null,
                font: s.fontFamily,
              ),
              darkTheme: _theme(
                Brightness.dark,
                s.liquidOs ? skinAccent(s.skin, true) ?? accent : accent,
                s.tone,
                skin: s.liquidOs ? s.skin : null,
                font: s.fontFamily,
              ),
              themeMode: s.themeMode,
              builder: (context, child) {
                final b = Theme.of(context).brightness;
                // One UI, Nothing, HyperOS: Systemfarbe statt eigener Akzentfarbe (Nothing: Schwarz/Weiss,
                // Rot nur fuer "laeuft gerade")
                if (s.liquidOs) accent = skinAccent(s.skin, b == Brightness.dark) ?? s.accent;
                final darkIcons = s.tone == 1 ? true : (s.tone == 2 ? false : b == Brightness.light);
                final ic = darkIcons ? Brightness.dark : Brightness.light;
                return AnnotatedRegion<SystemUiOverlayStyle>(
                  value: SystemUiOverlayStyle(
                    statusBarColor: Colors.transparent,
                    systemNavigationBarColor: Colors.transparent,
                    systemNavigationBarDividerColor: Colors.transparent,
                    statusBarIconBrightness: ic,
                    systemNavigationBarIconBrightness: ic,
                    systemNavigationBarContrastEnforced: false,
                  ),
                  // Start-Animation nur beim frischen Start (nicht beim Zurueckkehren aus dem Hintergrund)
                  child: LaunchSplash(
                    enabled: s.launchAnim,
                    logoMode: s.logoMode,
                    logoPath: s.logoPath,
                    // Feste Schriftgroesse wie vor 3.0: die System-Schriftgroesse (bis 130 %) liess auf manchen
                    // Handys Texte ineinanderlaufen, weil viele Karten/Zeilen feste Hoehen haben.
                    // shortcut: keine Systemskalierung; erst wieder erlauben, wenn alle festen Hoehen flexibel sind
                    child: MediaQuery.withNoTextScaling(
                      child: FxScrollPause(
                        child: LockGate(settings: s, onForgot: _logout, child: child ?? const SizedBox.shrink()),
                      ),
                    ),
                  ),
                );
              },
              home: AnimatedSwitcher(
                duration: const Duration(milliseconds: 650),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeIn,
                transitionBuilder: (c, a) => GlassFade(
                  opacity: a,
                  child: ScaleTransition(scale: Tween<double>(begin: 1.04, end: 1).animate(a), child: c),
                ),
                child: KeyedSubtree(
                  key: ValueKey<Object>(_session == _Session.loggedOut && !s.introSeen ? 'intro' : _session),
                  child: switch (_session) {
                    _Session.checking => Scaffold(
                      body: AppBackground(
                        sigma: s.bgBlur,
                        child: const Center(child: GlassSpinner(radius: 16)),
                      ),
                    ),
                    // erster Start: kurze Einfuehrung (3 Seiten), dann die Anmeldung
                    _Session.loggedOut when !s.introSeen => IntroPage(onDone: () => s.update(() => s.introSeen = true)),
                    _Session.loggedOut => LoginScreen(
                      api: _api,
                      onLoggedIn: () {
                        setState(() => _session = _Session.loggedIn);
                        WebSync.schedule();
                      },
                    ),
                    _Session.loggedIn => HomeShell(api: _api, onLogout: _logout),
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
