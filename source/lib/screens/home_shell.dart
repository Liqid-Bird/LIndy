import '../mail/gmail.dart' show kMailEnabled;

import 'dart:async';
import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/rendering.dart';

import '../ui/fx_clock.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../api/indy_api.dart';
import '../background.dart';
import '../changelog.dart';
import '../daybrief.dart';
import '../pause_live.dart';
import '../fun/insights.dart';
import '../fun/weather_ask.dart';
import '../fun/season.dart';
import '../profile/profile_canvas.dart';
import '../settings.dart';
import '../update.dart';
import '../widget_sync.dart';
import '../ui/ui.dart';
import 'calendar_page.dart';
import '../share/entry_share.dart';
import 'mail_page.dart';
import 'overview_page.dart';
import 'new_entry_page.dart';
import 'profile_page.dart';
import 'settings_page.dart' show SettingsPage, settingsSectionPage;
import 'start_page.dart';
import 'untis_page.dart';
import '../i18n.dart';

class HomeShell extends StatefulWidget {
  final IndyApi api;
  final VoidCallback onLogout;
  const HomeShell({super.key, required this.api, required this.onLogout});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with WidgetsBindingObserver {
  // Reihenfolge: Heute | LUntis | Indy (Kalender) | Uebersicht | E-Mail | Profil.
  // 4.2.4: Die Uebersicht erscheint nur neben Indy, solange Indy oder sie selbst offen ist.
  // Die App startet im Heute-Tab (intern 'start'); ist er in den Einstellungen aus, in LUntis.
  String? _tab; // null = Start-Tab der App
  // 4.3.0: Reihenfolge und Sichtbarkeit aus "Tabs anpassen" (st.tabConfig): immer, versteckt oder nur,
  // solange ein bestimmter anderer Tab offen ist (Standard: Uebersicht nur neben Indy, wie 4.2.4).
  List<String> _ids(AppSettings st, String? cur) => [
    for (final (id, w) in st.tabConfig())
      if (id != 'mail' || kMailEnabled)
        if (w == 'show' || (w != 'hide' && (id == cur || w == cur))) id,
  ];
  String _current(AppSettings st) {
    final t = _tab ?? (st.showStart ? 'start' : 'untis');
    final ids = _ids(st, t);
    if (ids.contains(t)) return t;
    // versteckt: Uebersicht -> Indy (Angebote gibt es dort auch), sonst Untis bzw. der erste sichtbare Tab
    for (final f in [if (t == 'overview') 'indy', 'untis', 'start', 'indy']) {
      if (ids.contains(f)) return f;
    }
    return ids.first;
  }

  /// Wird nach jedem neuen Eintrag hochgezaehlt, damit der Kalender neu laedt.
  final _changed = ValueNotifier<int>(0);

  /// LiquidOS: Tab-Leiste beim Runterscrollen schmal (nur Symbole), beim Hochscrollen wieder voll.
  bool _compact = false;

  double _scrollAcc = 0; // gesammelter Weg in eine Richtung (gegen Flackern)

  bool _onScroll(ScrollNotification n) {
    final m = n.metrics;
    if (m.axis != Axis.vertical) return false;
    var c = _compact;
    if (n is ScrollUpdateNotification && n.dragDetails != null && !m.outOfRange) {
      // nur echte Finger-Bewegungen innerhalb der Liste (kein Gummiband am Rand):
      // ein Stueck runter = schmal, ein Stueck hoch = voll
      final d = n.scrollDelta ?? 0;
      if ((d > 0) != (_scrollAcc > 0)) _scrollAcc = 0;
      _scrollAcc += d;
      if (_scrollAcc > 40 && m.pixels > 60) c = true;
      if (_scrollAcc < -28) c = false;
    }
    if (m.pixels <= 0) c = false;
    if (c != _compact) setState(() => _compact = c);
    return false;
  }

  /// 4.1.5: Die progressive Unschaerfe oben (8 Blur-Streifen, bei jedem Bild neu gerechnet) braucht es
  /// nur, wenn auf dem aktiven Tab wirklich Inhalt unter der Statusleiste liegt. Ganz oben liegt dort nur
  /// der Hintergrund. Gemerkt wird je Tab, welche senkrechten Listen gerade nicht ganz oben stehen.
  final _barTick = ValueNotifier<int>(0);
  final _scrolledLists = <String, Set<BuildContext>>{};

  void _trackBar(String tab, ScrollNotification n) {
    final c = n.context;
    if (n.metrics.axis != Axis.vertical || c == null) return;
    final set = _scrolledLists.putIfAbsent(tab, () => <BuildContext>{});
    final changed = n.metrics.pixels > 0.5 ? set.add(c) : set.remove(c);
    if (changed) _barTick.value++;
  }

  bool _underBar(String tab) {
    final set = _scrolledLists[tab];
    if (set == null) return false;
    set.removeWhere((c) => !c.mounted);
    return set.isNotEmpty;
  }

  /// Solange die App offen ist: alle 10 Minuten nach einer neuen Version schauen.
  Timer? _updTimer;
  static const _items = <String, (IconData, IconData, String)>{
    'start': (AppIcons.today, AppIcons.today, 'Heute'),
    'untis': (AppIcons.week, AppIcons.week, 'Untis'),
    'overview': (AppIcons.list, AppIcons.list, 'Übersicht'),
    'indy': (AppIcons.calendar, AppIcons.calendar, 'Indy'),
    'mail': (AppIcons.mail, AppIcons.mailFill, 'E-Mail'),
    'profile': (AppIcons.profile, AppIcons.profileFill, 'Profil'),
  };
  late final Map<String, Widget> _pages = {
    'start': StartPage(
      api: widget.api,
      onOpenUntis: () => setState(() => _tab = 'untis'),
      onAction: _runAction,
      changed: _changed,
    ),
    'untis': UntisTab(api: widget.api, changed: _changed),
    'overview': OverviewPage(api: widget.api, changed: _changed),
    'indy': CalendarPage(api: widget.api, changed: _changed),
    'profile': ProfilePage(api: widget.api, onLogout: widget.onLogout),
  };

  /// Der E-Mail-Tab braucht zusaetzlich, ob er sichtbar ist (meldet sich erst dann bei Google an).
  Widget _page(String id, String tab) => id == 'mail' ? MailPage(active: tab == 'mail') : _pages[id]!;

  /// Ziel aus Widget/Benachrichtigung: Name ('tab:untis') oder alte Nummer (0 Uebersicht, 1 Kalender, 2 Profil).
  static String? _tabFrom(String a) => switch (a.substring(4)) {
    'start' || 'home' => 'start',
    'untis' => 'untis',
    'mail' || 'web' => 'mail', // 3.6.5: E-Mail ersetzt den Web-Tab
    // 3.6.4: Uebersicht wieder als eigener Tab (ausgeschaltet -> Indy-Tab, siehe _current)
    'overview' || '0' => 'overview',
    'indy' || 'calendar' || '1' => 'indy',
    'profile' || '2' => 'profile',
    _ => null,
  };

  AppSettings? _st;

  /// Am letzten Schultag (bzw. danach im Sommer) einmal pro Schuljahr: Wrapped ist da.
  Future<void> _wrappedHint() async {
    if (!wrappedAvailable() || !mounted) return;
    final p = await SharedPreferences.getInstance();
    final season = seasonLabel();
    if (p.getString('wrappedShown') == season || !mounted) return;
    await p.setString('wrappedShown', season);
    if (!mounted) return;
    final go = await showGlassConfirm(
      context,
      title: 'Schuljahr geschafft! 🎉',
      message:
          'Dein IndY Wrapped $season ist da: deine Stunden, Lieblingslehrer, Rekorde und mehr. '
          'Du findest es bis Ende August auch im Profil.',
      confirmLabel: 'Ansehen',
      cancelLabel: 'Später',
    );
    if (go && mounted) _showWrapped();
  }

  void _showWrapped() {
    if (!wrappedAvailable()) return;
    setState(() => _tab = 'profile');
    wrappedRequest.value++;
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _changed.addListener(_syncWidgets);
    // Wurde die App ueber ein Widget geoeffnet?
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      _widgetAction();
      final st = SettingsScope.of(context);
      BgSync.init(widget.api, st);
      DayBrief.api = widget.api;
      DayBrief.refresh(st);
      PauseLive.refresh(st);
      // erst nach der Start-Animation, nacheinander, damit sich die Fenster nicht ueberlagern
      await LaunchSplash.finished;
      if (!mounted) return;
      await _perfHint();
      if (!mounted) return;
      await showWhatsNewIfUpdated(context);
      if (!mounted) return;
      await askWeatherIfNeeded(context);
      if (!mounted) return;
      await _wrappedHint();
      await Future.delayed(const Duration(seconds: 2));
      if (mounted) checkForUpdate(context, st);
      _updTimer = Timer.periodic(const Duration(minutes: 10), (_) {
        final s = _st;
        final fg = WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
        if (mounted && s != null && fg) checkForUpdate(context, s);
      });
    });
  }

  /// Einmaliger Hinweis: die App laeuft im Performance-Modus (fuer aeltere Handys).
  Future<void> _perfHint() async {
    final st = SettingsScope.of(context);
    if (!st.perfHint) return;
    st.perfHint = false;
    if (st.plain) return; // LiquidOS/OG: kein Hinweis-Fenster, Glas & Tempo steht oben in den Einstellungen
    await Future.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    final quality = await showGlassConfirm(
      context,
      title: 'Performance-Modus aktiv',
      message:
          'LIndy startet im Performance-Modus, damit die App auch auf älteren Handys flüssig läuft: '
          'einfaches Milchglas, nur leichte Animationen.\n\n'
          'Auf neueren Handys kannst du auf Quality umschalten, dann gibt es echtes Liquid Glass mit voller '
          'Brechung. Das geht jederzeit unter Einstellungen → Liquid Glass.',
      confirmLabel: 'Quality einschalten',
      cancelLabel: 'Performance behalten',
    );
    if (quality && mounted) {
      st.update(() => st.glassMode = 2);
      showToast(context, 'Quality-Modus an');
    }
  }

  bool _actionBusy = false;

  /// Reagiert auf angetippte Homescreen-Widgets.
  Future<void> _widgetAction() async {
    if (_actionBusy) return;
    _actionBusy = true;
    try {
      final a = await WidgetSync.takeAction();
      if (a == null || !mounted) return;
      await _runAction(a);
    } finally {
      _actionBusy = false;
    }
  }

  /// App-Aktion aus Widget, Benachrichtigung oder Universal-Suche:
  /// 'tab:untis', 'new_entry', 'pause_full', 'settings', 'settings:widgets', 'update', 'changed' ...
  Future<void> _runAction(String a) async {
    if (!mounted) return;
    if (a.startsWith('tab:')) {
      final t = _tabFrom(a);
      Navigator.of(context).popUntil((r) => r.isFirst);
      if (t != null) setState(() => _tab = t);
    } else if (a == 'wrapped') {
      Navigator.of(context).popUntil((r) => r.isFirst);
      _showWrapped();
    } else if (a == 'update') {
      Navigator.of(context).popUntil((r) => r.isFirst);
      final st = _st;
      if (st != null) await checkForUpdate(context, st, manual: true);
    } else if (a == 'new_entry') {
      DateTime? d;
      try {
        d = await WidgetSync.entryDay(widget.api);
      } catch (_) {}
      if (!mounted) return;
      if (d == null) {
        showToast(context, 'Kein IndY-Tag in den nächsten 7 Tagen.', error: true);
        return;
      }
      final date = d;
      Navigator.of(context)
          .push<String>(
            MaterialPageRoute(
              builder: (_) => NewEntryPage(api: widget.api, date: date),
            ),
          )
          .then((msg) {
            if (msg != null && mounted) {
              showToast(context, msg);
              _changed.value++;
            }
          });
    } else if (a.startsWith('link:')) {
      // geteilter IndY-Eintrag (Link von der Teilen-Seite)
      final e = SharedEntry.parse(a.substring(5));
      await LaunchSplash.finished;
      if (!mounted) return;
      Navigator.of(context).popUntil((r) => r.isFirst);
      if (e == null) {
        showToast(context, 'Dieser Link ist ungültig oder unvollständig.', error: true);
        return;
      }
      if (await showReceiveEntry(context, widget.api, e) && mounted) {
        showToast(context, 'Eingetragen: ${e.first.dayText}');
        _changed.value++;
      }
    } else if (a == 'changed') {
      _changed.value++; // z. B. aus einem Fenster eingetragen: Kalender neu laden
    } else if (a == 'pause_full') {
      Navigator.of(context).popUntil((r) => r.isFirst);
      await openPauseFull(context);
    } else if (a == 'settings' || a.startsWith('settings:')) {
      final page = a.startsWith('settings:') ? settingsSectionPage(a.substring(9), widget.api) : null;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => page ?? SettingsPage(api: widget.api, onLogout: widget.onLogout),
        ),
      );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_st == null) {
      _st = SettingsScope.of(context);
      _st!.addListener(_restyle);
      _syncWidgets();
    }
  }

  void _syncWidgets() {
    final st = _st;
    if (st != null) WidgetSync.refresh(widget.api, st, force: true);
  }

  void _restyle() {
    final st = _st;
    if (st != null) WidgetSync.restyle(st);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    _widgetAction();
    BgSync.resume();
    final st = _st;
    if (st != null) {
      WidgetSync.refresh(widget.api, st);
      // Tagesuebersicht fuer die naechsten Tage neu rechnen (hoechstens alle 20 Minuten)
      DayBrief.refresh(st);
      PauseLive.refresh(st);
      // neue Version? (hoechstens alle 10 Minuten)
      checkForUpdate(context, st);
    }
  }

  @override
  void dispose() {
    _updTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _st?.removeListener(_restyle);
    _changed.removeListener(_syncWidgets);
    _changed.dispose();
    _barTick.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final land = MediaQuery.orientationOf(context) == Orientation.landscape;
    final tab = _current(st);
    final ids = _ids(st, tab);
    final index = ids.indexOf(tab);
    final los = st.liquidOs;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final items = [for (final id in ids) _items[id]!];
    void select(int i) => setState(() {
      _tab = ids[i];
      _compact = false;
    });
    return Scaffold(
      extendBody: true,
      body: AppBackground(
        // Hintergrund ist nur im Profil-Tab scharf
        sigma: tab == 'profile' ? 0 : st.bgBlur,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Eigener Profil-Hintergrund (aus dem Profil-Editor): im Profil-Tab, oder ueberall,
            // wenn der Look fuer die ganze App gilt (dann in den anderen Tabs etwas abgedunkelt)
            IgnorePointer(
              child: AnimatedOpacity(
                opacity: tab == 'profile' || st.lookGlobal ? 1 : 0,
                duration: const Duration(milliseconds: 350),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ProfileBackdrop(layout: st.profileLayout),
                    if (st.lookGlobal && st.profileLayout.bgMode != 'app')
                      AnimatedOpacity(
                        opacity: tab == 'profile' ? 0 : 1,
                        duration: const Duration(milliseconds: 350),
                        child: const ColoredBox(color: Color(0x40000000)),
                      ),
                  ],
                ),
              ),
            ),
            SafeArea(
              bottom: false,
              // Nur die aktive Seite wird gezeichnet und nimmt Eingaben an.
              child: NotificationListener<ScrollNotification>(
                onNotification: (n) {
                  _trackBar(tab, n);
                  return los && _onScroll(n);
                },
                child: _TabFade(
                  index: index,
                  tab: tab,
                  fx: st.fx,
                  los: los,
                  swipe: st.tabSwipe,
                  blur: st.motionBlur,
                  onSwipe: (i) {
                    if (i >= 0 && i < ids.length) select(i);
                  },
                  children: [for (final id in ids) KeyedSubtree(key: ValueKey(id), child: _page(id, tab))],
                ),
              ),
            ),
            // 4.1: progressive Unschaerfe oben – was unter die Statusleiste scrollt, verschwimmt nach oben
            // hin immer staerker (alle Designs, nicht im Performance-Modus)
            if (st.fx)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.paddingOf(context).top + 8,
                child: ValueListenableBuilder<int>(
                  valueListenable: _barTick,
                  builder: (_, _, _) => _underBar(tab)
                      ? ProgressiveTopBlur(height: MediaQuery.paddingOf(context).top + 8)
                      : const SizedBox.shrink(),
                ),
              ),
            // LiquidOS: weicher Rand oben, unter der Statusleiste verschwindet der Inhalt sanft (iOS 26)
            if (los)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.paddingOf(context).top + 18,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          (dark ? Colors.black : Colors.white).withValues(alpha: dark ? 0.55 : 0.6),
                          (dark ? Colors.black : Colors.white).withValues(alpha: 0),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            // Schneefall im Dezember (und im Profil, wenn die Vorlage Bildschirm-Schnee hat)
            const SeasonOverlay(),
            // Offline-Hinweis
            ValueListenableBuilder<DateTime?>(
              valueListenable: IndyApi.offline,
              builder: (context, since, _) => since == null
                  ? const SizedBox.shrink()
                  : Positioned(
                      top: MediaQuery.paddingOf(context).top + 4,
                      left: 0,
                      right: 0,
                      child: IgnorePointer(
                        child: Center(
                          child: GlassPanel(
                            radius: 18,
                            tint: 0.3,
                            backdrop: true, // schwebt ueber dem Inhalt
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(AppIcons.offline, size: 16),
                                const SizedBox(width: 8),
                                // Grund dazu, wenn er klar ist (z. B. Zertifikat der Schule abgelaufen)
                                ValueListenableBuilder<String?>(
                                  valueListenable: IndyApi.offlineWhy,
                                  builder: (context, why, _) => Text(
                                    '${why ?? 'Offline'} · Stand ${since.day}.${since.month}. '
                                    '${since.hour}:${since.minute.toString().padLeft(2, '0')}',
                                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: los && !st.ios
          // One UI, Nothing, HyperOS: eigene Leiste
          ? SkinNavBar(skin: st.skin, index: index, items: items, onChanged: select)
          : los && st.simpleGlass
          // LiquidOS + Performance: klassische Leiste ueber die ganze Breite (Apple-Look vor Liquid Glass)
          ? ClassicTabBar(index: index, items: items, onChanged: select)
          : SafeArea(
              minimum: EdgeInsets.fromLTRB(los ? 14 : 20, 0, los ? 14 : 20, land ? 6 : (los ? 10 : 12)),
              child: Align(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: land ? 460 : (los ? 520 : 620)),
                  // Echtes Liquid Glass in beiden: LiquidOS als abgerundetes Quadrat (beim Scrollen
                  // flacher, nur Symbole), Standard/OG als Kapsel wie iOS 26
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: land ? 58 : (los ? (_compact ? 54 : 66) : 66)),
                    duration: const Duration(milliseconds: 420),
                    curve: const Cubic(0.22, 1, 0.36, 1),
                    builder: (_, h, __) =>
                        LosTabBar(height: h, corner: los ? 26 : null, index: index, items: items, onChanged: select),
                  ),
                ),
              ),
            ),
    );
  }
}

/// Weicher Seitenwechsel: aktive Seite blendet leicht versetzt ein.
class _TabFade extends StatefulWidget {
  final int index;
  final String tab; // nur bei echtem Tab-Wechsel animieren (nicht, wenn ein Tab dazukommt/wegfaellt)
  final bool fx;
  final bool los; // LiquidOS: Ueberblenden mit leichtem Zoom statt Schieben
  final bool swipe; // zwischen den Tabs wischen
  final bool blur; // Bewegungsunschaerfe (Einstellungen)
  final ValueChanged<int> onSwipe;
  final List<Widget> children;
  const _TabFade({
    required this.index,
    required this.tab,
    required this.fx,
    required this.los,
    required this.swipe,
    required this.blur,
    required this.onSwipe,
    required this.children,
  });
  @override
  State<_TabFade> createState() => _TabFadeState();
}

class _TabFadeState extends State<_TabFade> with TickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 420),
    value: 1,
  );
  late final CurvedAnimation _a = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  int _dir = 1;

  // ---- Wischen: die Seite folgt dem Finger, der Nachbar-Tab schiebt sich daneben herein ----
  late final AnimationController _s = AnimationController(vsync: this)..addListener(_onSettle);
  double _dx = 0; // aktuelle Verschiebung in Pixeln (+ = nach rechts, zeigt den linken Tab)
  double _from = 0, _to = 0; // fuer die Nachlauf-Animation
  double _w = 1; // Breite der Seite
  bool _dragging = false;
  bool _swiped = false; // Tab wurde per Wischen gewechselt: dann keine zweite Animation

  // ---- Motion Blur: Unschaerfe in Bewegungsrichtung, staerker je schneller ----
  double _vel = 0; // px/s beim Wischen
  Duration? _lastT;
  int _lastMs = 0;
  // Glas darf in der Unschaerfe-Ebene nicht echt sein (wuerde schwarz) -> waehrenddessen Milchglas
  late final AnimationController _mb = AnimationController(vsync: this, value: 1);
  Timer? _still; // Finger steht: Unschaerfe weg

  @override
  void initState() {
    super.initState();
    LaunchSplash.covered.addListener(_onCover);
  }

  void _onCover() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(_TabFade old) {
    super.didUpdateWidget(old);
    if (old.tab != widget.tab) {
      // ein Scrollen im alten Tab darf die Effekte im neuen nicht anhalten
      fxPaused.value = false;
      _dir = widget.index > old.index ? 1 : -1;
      if (_swiped) {
        // die Seite steht schon an ihrem Platz (per Finger hereingeschoben)
        _swiped = false;
        _c.value = 1;
      } else {
        _s.stop();
        _dx = 0;
        _dragging = false;
        _c.duration = Duration(
          milliseconds: !widget.los
              ? (widget.fx ? 420 : 260)
              : switch (Los.skin) {
                  Skin.nothing => 160,
                  Skin.oneui => 400,
                  Skin.hyper => 450,
                  Skin.ios => 340,
                },
        );
        _c.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    LaunchSplash.covered.removeListener(_onCover);
    _a.dispose();
    _c.dispose();
    _s.dispose();
    _mb.dispose();
    _still?.cancel();
    super.dispose();
  }

  bool get _hasLeft => widget.index > 0;
  bool get _hasRight => widget.index < widget.children.length - 1;

  void _start(DragStartDetails d) {
    _s.stop();
    _dragging = true;
    _vel = 0;
    _lastT = d.sourceTimeStamp;
  }

  /// Geschwindigkeit glaetten (px/s)
  void _track(double delta, double dtMs) {
    if (dtMs <= 0) return;
    _vel = _vel * 0.55 + (delta / dtMs * 1000) * 0.45;
  }

  void _update(DragUpdateDetails d) {
    final t = d.sourceTimeStamp;
    final lt = _lastT;
    _track(d.delta.dx, t != null && lt != null ? (t - lt).inMicroseconds / 1000 : 8);
    _lastT = t;
    _still?.cancel();
    _still = Timer(const Duration(milliseconds: 90), () {
      if (!mounted || !_dragging) return;
      setState(() => _vel = 0);
    });
    var dx = _dx + d.delta.dx;
    // am Rand (kein Tab mehr): gummiartig nachgeben
    if ((dx > 0 && !_hasLeft) || (dx < 0 && !_hasRight)) dx = _dx + d.delta.dx * 0.3;
    setState(() => _dx = dx.clamp(-_w, _w));
  }

  void _end(DragEndDetails d) {
    _dragging = false;
    final v = d.primaryVelocity ?? 0;
    var target = 0.0;
    if ((_dx < -_w * 0.28 || v < -550) && _hasRight && _dx < 0) target = -_w;
    if ((_dx > _w * 0.28 || v > 550) && _hasLeft && _dx > 0) target = _w;
    if (target != 0) Haptic.select();
    _animateTo(target, v);
  }

  void _cancel() {
    _dragging = false;
    _animateTo(0, 0);
  }

  void _animateTo(double target, double v) {
    _from = _dx;
    _to = target;
    final dist = (target - _dx).abs();
    // je schneller der Finger, desto kuerzer der Nachlauf
    final ms = (dist / _w * 380).clamp(120.0, 380.0) * (v.abs() > 1200 ? 0.7 : 1.0);
    _s.duration = Duration(milliseconds: ms.round());
    _s.forward(from: 0).whenComplete(() {
      if (!mounted || _dragging) return;
      if (_to != 0) {
        final next = widget.index + (_to < 0 ? 1 : -1);
        _swiped = true;
        setState(() => _dx = 0);
        widget.onSwipe(next);
      } else {
        setState(() => _dx = 0);
      }
    });
  }

  void _onSettle() {
    final t = Curves.easeOutCubic.transform(_s.value);
    final nx = _from + (_to - _from) * t;
    final now = DateTime.now().millisecondsSinceEpoch;
    _track(nx - _dx, (now - _lastMs).toDouble().clamp(1, 50));
    _lastMs = now;
    if (_s.value >= 1) _vel = 0;
    setState(() => _dx = nx);
  }

  /// Staerke der Bewegungsunschaerfe (logische Pixel), nur mit Animationen an.
  /// 4.1.1: dezent und nur waagrecht (in Wischrichtung); beim Tippen nur, wenn die Seite auch seitlich
  /// schiebt (Standard, One UI, HyperOS) – iOS und Nothing blenden nur, da bleibt alles scharf.
  double _blur() {
    if (!widget.blur || !(widget.fx || widget.los)) return 0;
    final slides = !widget.los || Los.skin == Skin.oneui || Los.skin == Skin.hyper;
    final tap = _c.isAnimating && slides ? 2.4 * (1 - _c.value) * (1 - _c.value) : 0.0;
    final swipe = (_dragging || _s.isAnimating) ? (_vel.abs() / 900).clamp(0.0, 3.0) : 0.0;
    final b = tap > swipe ? tap : swipe;
    // Milchglas, solange es unscharf ist (der Wechsel faellt in der Bewegung nicht auf).
    // Erst nach dem Bild umschalten (nicht waehrend build); unscharf erst, wenn Milchglas schon aktiv ist.
    final want = b > 0.2 ? 0.999 : 1.0;
    if (_mb.value != want) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _mb.value = want;
      });
    }
    return b >= 0.35 && _mb.value < 1 ? b : 0;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      _w = box.maxWidth > 0 ? box.maxWidth : 1;
      final peek = _dx > 0 ? widget.index - 1 : (_dx < 0 ? widget.index + 1 : -1);
      final stack = Stack(
        fit: StackFit.expand,
        children: [
          // Alle Tabs bleiben geladen (Zustand, Bilder, Glas). Unsichtbare werden nicht gezeichnet
          // und ihre Animationen pausieren; nur unter der Start-Animation zeichnen sich alle einmal vor.
          for (var i = 0; i < widget.children.length; i++)
            _Hide(
              key: widget.children[i].key,
              hidden: i != widget.index && i != peek && !LaunchSplash.covered.value,
              child: Transform.translate(
                offset: Offset(i == widget.index ? _dx : (i == peek ? _dx + (_dx > 0 ? -_w : _w) : 0), 0),
                // eigene Ebene je Tab: Wischen/Ueberblenden verschiebt nur fertige Bilder,
                // und Effekte ueber der Seite (Schnee, Tab-Leiste) zeichnen die Seite nicht neu
                child: RepaintBoundary(
                  child: TickerMode(enabled: i == widget.index, child: widget.children[i]),
                ),
              ),
            ),
        ],
      );
      final moving = !widget.swipe
          ? stack
          : GestureDetector(
              // Innere Wisch-Gesten (LUntis-Woche, Kalender-Monat, Regler) haben Vorrang
              onHorizontalDragStart: _start,
              onHorizontalDragUpdate: _update,
              onHorizontalDragEnd: _end,
              onHorizontalDragCancel: _cancel,
              child: stack,
            );
      // Motion Blur beim Tab-Wechsel (Tippen und Wischen): waagrecht, klingt mit der Bewegung aus
      final body = GlassFade(
        opacity: _mb,
        child: AnimatedBuilder(
          animation: _c,
          builder: (_, child) {
            final b = _blur();
            return ImageFiltered(
              enabled: b > 0,
              imageFilter: ImageFilter.blur(sigmaX: b, sigmaY: 0, tileMode: TileMode.decal),
              child: child,
            );
          },
          child: moving,
        ),
      );
      // gleiche Struktur in allen Designs (sonst gingen beim Umschalten die Tabs verloren):
      // LiquidOS blendet mit einem Hauch Zoom ueber (wie iOS), sonst wird geschoben;
      // im Performance-Modus ohne Ueberblenden (kostet auf alten Handys)
      return GlassFade(
        opacity: widget.fx || widget.los ? _a : kAlwaysCompleteAnimation,
        child: SlideTransition(
          // Tab-Wechsel je System: iOS blendet mit Hauch Zoom, One UI schiebt seitlich, HyperOS
          // schiebt und waechst (Folme), Nothing blendet nur kurz um
          position: Tween<Offset>(
            begin: !widget.los
                ? Offset(0.06 * _dir, 0)
                : switch (Los.skin) {
                    Skin.oneui => Offset(0.08 * _dir, 0),
                    Skin.hyper => Offset(0.04 * _dir, 0),
                    _ => Offset.zero,
                  },
            end: Offset.zero,
          ).animate(_a),
          child: ScaleTransition(
            scale: Tween<double>(
              begin: !widget.los
                  ? 1
                  : switch (Los.skin) {
                      Skin.ios => 0.985,
                      Skin.hyper => 0.95,
                      _ => 1.0,
                    },
              end: 1,
            ).animate(_a),
            child: body,
          ),
        ),
      );
    },
  );
}

/// Unsichtbar ohne Ausbauen: bleibt im Baum und ausgelegt (alles bleibt geladen),
/// wird aber nicht gezeichnet und nimmt keine Eingaben an.
class _Hide extends SingleChildRenderObjectWidget {
  final bool hidden;
  const _Hide({super.key, required this.hidden, super.child});

  @override
  _RenderHide createRenderObject(BuildContext context) => _RenderHide(hidden);

  @override
  void updateRenderObject(BuildContext context, _RenderHide r) => r.hidden = hidden;
}

class _RenderHide extends RenderProxyBox {
  _RenderHide(this._hidden);
  bool _hidden;
  set hidden(bool v) {
    if (v == _hidden) return;
    _hidden = v;
    markNeedsPaint();
    markNeedsSemanticsUpdate();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!_hidden) super.paint(context, offset);
  }

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) =>
      !_hidden && super.hitTest(result, position: position);

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    if (!_hidden) super.visitChildrenForSemantics(visitor);
  }
}
