import 'dart:convert';
import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show FontLoader;
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'profile/profile_model.dart';
import 'sun.dart';

/// Alle Nutzer-Einstellungen, lokal gespeichert. Standard = maximale Qualitaet.
/// Standard-Update-Quelle: das LIndy-Repository auf GitHub.
/// Updates kommen fest aus diesem GitHub-Repository, ohne Eingabefeld.
const kUpdateRepo = 'Liqid-Bird/LIndy';

class AppSettings extends ChangeNotifier {
  static const accents = [
    Color(0xFFFFB300),
    Color(0xFFFF6D00),
    Color(0xFFF44336),
    Color(0xFFE91E63),
    Color(0xFFAB47BC),
    Color(0xFF7C4DFF),
    Color(0xFF3F51B5),
    Color(0xFF2196F3),
    Color(0xFF00BCD4),
    Color(0xFF00BFA5),
    Color(0xFF4CAF50),
    Color(0xFF9E9D24),
  ];
  final SharedPreferences _p;
  AppSettings._(this._p);

  /// Design (3.0): 0 Standard (alle Effekte und Regler), 1 LiquidOS (strenger iOS-26-Look,
  /// Standard fuer alle), 2 OG Lindy (das Original, nur Grundfunktionen).
  /// 3.5: 3 One UI (Samsung), 4 Nothing, 5 HyperOS (Xiaomi). Sie teilen das ruhige Geruest von
  /// LiquidOS (Karten, Listen, keine Emojis), haben aber eigene Farben, Formen, Leisten und Knopf-Plaetze.
  /// Alle eigenen Anpassungen bleiben gespeichert und sind im Standard-Design wieder da,
  /// darum liefern die Getter unten in LiquidOS und OG nur die Standardwerte.
  int uiStyle = 1;

  /// OG-Modus: nur die Grundfunktionen, keine Anpassungen. Erlaubt sind nur Hintergrund,
  /// Glas-Qualitaet (Performance / Ausgewogen / Quality) und der Kalender-Shortcut.
  bool get ogMode => uiStyle == 2;
  set ogMode(bool v) => uiStyle = v ? 2 : 0;

  /// Modernes System-Design (LiquidOS, One UI, Nothing, HyperOS): ruhige Karten und Listen,
  /// keine Emojis. Welche Optik genau gilt, sagt [skin].
  bool get liquidOs => uiStyle == 1 || uiStyle >= 3;

  /// Optik des modernen Designs (nur sinnvoll, wenn [liquidOs]).
  Skin get skin => switch (uiStyle) {
    3 => Skin.oneui,
    4 => Skin.nothing,
    5 => Skin.hyper,
    _ => Skin.ios,
  };

  /// Echtes LiquidOS (iOS 26 mit Liquid Glass, Hintergrundbildern und Glas-Stufen).
  bool get ios => uiStyle == 1;

  /// LiquidOS oder OG: Effekte, Editoren und Spielereien aus (nur im Standard-Design).
  bool get plain => uiStyle != 0;

  /// Echtes Schwarz im dunklen Modus (OLED).
  bool oled = false;

  /// Hintergrund der System-Designs: 0 Grau (Nothing: Punkte), danach die Bilder (siehe Los.wallNames).
  int losBg = 1;

  /// Erster Start: Einfuehrung (3 Seiten) schon gesehen?
  bool introSeen = true;

  ThemeMode _themeMode = ThemeMode.system;

  /// "Sonne": hell ab Sonnenaufgang, dunkel ab Sonnenuntergang
  bool sunTheme = false;
  ThemeMode get themeMode => ogMode
      ? ThemeMode.system
      : sunTheme
      ? (isDaylight() ? ThemeMode.light : ThemeMode.dark)
      : _themeMode;
  set themeMode(ThemeMode v) => _themeMode = v;

  /// Auswahl in den Einstellungen: 0 System, 1 Hell, 2 Dunkel, 3 Sonne
  int get themeIndex => sunTheme ? 3 : _themeMode.index;
  set themeIndex(int i) {
    sunTheme = i == 3;
    if (i < 3) _themeMode = ThemeMode.values[i];
  }

  /// Auto schonen: im Energiesparmodus des Handys automatisch wie Performance
  bool autoSave = true;
  bool powerSaving = false; // Energiesparmodus gerade an (nicht gespeichert)

  /// Wirksame Stufe (0 Performance, 1 Ausgewogen, 2 Quality)
  int get level => autoSave && powerSaving ? 0 : glassMode;

  /// Neu zeichnen ohne Aenderung (z. B. Sonnenuntergang)
  void poke() => notifyListeners();
  double _tint = 0.3; // Glas-Toenung 0..1
  double get tint => plain ? 0.3 : _tint;
  set tint(double v) => _tint = v;
  double bgBlur = 18; // Unschaerfe des Hintergrunds (ausser im Profil)
  int glassMode = 0; // 0 Performance (einfaches Glas, Start-Modus), 1 Ausgewogen, 2 Quality (volle Brechung)
  int hzMode = 0; // Bildrate: 0 automatisch (60 Hz, im Quality-Modus 120 Hz), 1 immer 60 Hz, 2 immer Maximum
  bool perfHint = false; // einmaliger Hinweis: App laeuft im Performance-Modus (nicht gespeichert)
  bool aurora = false; // animierter Farb-Hintergrund (seit 3.5.4 immer aus)
  int accentMode = 0; // 0 Auswahl, 1 eigene Farbe, 2 automatisch aus Hintergrund, 3 System (Material You)
  int accentIndex = 0;
  int accentCustom = 0xFFFFB300;
  int widgetColorMode = 0; // Homescreen-Widgets: 0 wie App-Akzent, 1 ohne Farbe, 2 eigene Farbe
  int widgetColor = 0xFF0A84FF;
  int widgetDesign = 0; // 0 Standard, 1 LiquidOS, 2 OG, 3 One UI, 4 Nothing, 5 HyperOS, 6 Eigenes
  int widgetBg = 0xFF1C1C1E; // eigenes Design: Flaechenfarbe
  double widgetOpacity = 0.85, widgetRadius = 24;
  bool widgetEdge = true, widgetShine = true;
  Color? autoAccent;
  Color? systemAccent; // Systemfarbe des Handys (Material You), beim Start vom Android-Teil geholt
  double bgLum = 0.5; // mittlere Helligkeit des Hintergrundbilds
  String? bgPath, avatarPath, logoPath;
  String? avatarSrc; // Originalfoto des Profilbilds (fuer "Ausschnitt aendern")
  String avatarCrop = '1,0,0'; // Zoom, x, y des Profilbild-Ausschnitts
  double bgZoom = 1, bgAx = 0, bgAy = 0; // Ausschnitt des Hintergrundbilds
  double bgDim = 0; // Lesbarkeit: Abdunkeln 0..0.8
  double _bgSat = 1; // Farbsaettigung 0..1
  double get bgSat => plain ? 1 : _bgSat;
  set bgSat(double v) => _bgSat = v;
  bool _bgVignette = false, _blurProfile = false; // Vignette; Unschaerfe auch im Profil
  bool get bgVignette => !plain && _bgVignette;
  set bgVignette(bool v) => _bgVignette = v;
  bool get blurProfile => !plain && _blurProfile;
  set blurProfile(bool v) => _blurProfile = v;
  String? _layoutOverview, _layoutCalendar; // Layout-Editor (JSON)
  String? get layoutOverview => plain ? null : _layoutOverview;
  set layoutOverview(String? v) => _layoutOverview = v;
  String? get layoutCalendar => plain ? null : _layoutCalendar;
  set layoutCalendar(String? v) => _layoutCalendar = v;
  String? profileLayoutJson; // Profil-Editor (JSON)
  int textMode = 0; // 0 Theme, 1 Schwarz, 2 Weiss, 3 Auto-Kontrast
  int _logoMode = 0; // 0 App-Icon, 1 eigenes Bild, 2 kein Logo
  int get logoMode => plain ? 0 : _logoMode;
  set logoMode(int v) => _logoMode = v;
  // Shortcut im Tages-Fenster: 0 = Abwesend, 1 = Schnelleintrag
  int scMode = 0;
  String? scTid, scSubject;
  String scActivity = '';
  List<int> scHours = [3, 4];
  // Hintergrundmusik (Standard: aus)
  // ---- Funktionen (auch im OG-Modus) ----
  bool remindTomorrow = false; // Erinnerung: morgen noch nichts eingetragen
  int remindHour = 18; // ab dieser Uhrzeit
  bool remindUnsigned = false; // freitags: fehlende Unterschriften
  bool appLock = false; // App-Sperre (PIN in sicherem Speicher)
  bool lockBio = true; // (alt) Fingerabdruck / Gesicht statt PIN
  String lockMode = 'pin'; // 'pin' LIndy-PIN, 'bio' Fingerabdruck/Gesicht (+PIN), 'device' Displaysperre des Handys
  // LUntis-Stundenplan
  int utView = 0; // 0 Woche, 1 Tag
  bool utTeacherFirst = true; // Lehrer oben (wie in Untis), sonst Fach oben
  bool utRoom = true; // Raum anzeigen
  bool utWeekend = false; // Samstag zeigen
  double utGlassBlur = 26; // LUntis-Woche: Weichzeichnen des Glases (0 = keins)
  double utGlassMilk = 0.62; // LUntis-Woche: Milchigkeit (0 = durchsichtig)
  bool utIndy = true; // IndY-Eintraege im Plan
  String? weekPlan; // Stamm-Stunden (JSON)
  String untisServer = '', untisSchool = '', untisUser = ''; // WebUntis (Passwort im sicheren Speicher)
  String get updateSource => kUpdateRepo;
  bool updatePush = true; // Push-Nachricht, sobald eine neue Version da ist
  bool showStart = true; // Start-Tab (Countdown, Tests, Hausuebungen); aus = App startet in LUntis
  bool holidayMode = true; // Ferienmodus: in den Ferien eine Ferien-Startseite statt Schulzeug
  bool gradesLock = false; // Noten nur nach Fingerabdruck/Gesicht zeigen
  bool briefOn = true; // Push am Morgen: was heute ansteht
  int briefMin = 390; // Uhrzeit der Tagesuebersicht in Minuten ab Mitternacht (6:30)
  bool launchAnim = true; // Start-Animation beim frischen App-Start
  bool tabSwipe = true; // zwischen den Tabs wischen
  bool motionBlur = true; // 4.1.1: dezente Bewegungsunschaerfe beim Tab-Wechsel
  bool mailTab = true; // E-Mail-Tab (Gmail, nur lesen), ersetzt seit 3.6.5 den Web-Tab
  bool overviewTab = true; // Uebersicht-Tab (Stundenliste aller IndY-Angebote mit Filtern), seit 3.6.4 wieder da
  String mailAccount = ''; // angemeldetes Google-Konto (nur zur Anzeige, leer = nicht angemeldet)
  bool mailTest = false; // E-Mail vor der Freigabe der Schule trotzdem nutzen (Testnutzer)
  bool pauseNotif = false; // dauerhafte Benachrichtigung mit dem Pausen-Countdown
  bool pauseLive = false; // ... als Live-Update (Status-Chip, Samsung Now Bar)
  bool pauseCountdown = false; // 4.3.0: Karte "Pause in" mit Sekunden-Countdown auf Heute
  String lang = 'de'; // 4.3.0: Sprache der Oberflaeche ('de' oder 'en', siehe i18n.dart)
  String tabsCfg =
      ''; // 4.3.0: Tabs anpassen als JSON [[id, wann], ...]; wann = show | hide | <id> (nur bei diesem Tab)

  /// Reihenfolge und Sichtbarkeit der Tabs. Heute, Uebersicht und E-Mail haben dazu ihre alten Schalter:
  /// Schalter aus = versteckt. Profil ist immer da (dort sind die Einstellungen).
  static const tabIds = ['start', 'untis', 'indy', 'overview', 'mail', 'profile'];
  static const _tabDefault = {
    'start': 'show',
    'untis': 'show',
    'indy': 'show',
    'overview': 'indy',
    'mail': 'show',
    'profile': 'show',
  };
  List<(String, String)> tabConfig() {
    final out = <(String, String)>[];
    try {
      final j = tabsCfg.isEmpty ? const [] : jsonDecode(tabsCfg) as List;
      for (final x in j) {
        if (x is List && x.length == 2 && tabIds.contains(x[0]) && !out.any((o) => o.$1 == x[0])) {
          out.add((x[0] as String, '${x[1]}'));
        }
      }
    } catch (_) {}
    for (final id in tabIds) {
      if (!out.any((o) => o.$1 == id)) out.add((id, _tabDefault[id]!));
    }
    String fix(String id, String w) {
      if (id == 'profile') return 'show';
      final toggle = switch (id) {
        'start' => showStart,
        'overview' => overviewTab,
        'mail' => mailTab,
        _ => null,
      };
      if (toggle == false) return 'hide';
      if (w == 'hide') return toggle == true ? _tabDefault[id]! : 'hide';
      return w == 'show' || (tabIds.contains(w) && w != id) ? w : 'show';
    }

    return [for (final (id, w) in out) (id, fix(id, w))];
  }

  /// Speichert die Tab-Liste; "versteckt" schaltet bei Heute, Uebersicht und E-Mail auch den alten Schalter aus.
  void setTabConfig(List<(String, String)> c) => update(() {
    tabsCfg = jsonEncode([
      for (final (id, w) in c) [id, w],
    ]);
    for (final (id, w) in c) {
      if (id == 'start') showStart = w != 'hide';
      if (id == 'overview') overviewTab = w != 'hide';
      if (id == 'mail') mailTab = w != 'hide';
    }
  });
  bool _lookGlobal = false; // Profil-Look (Hintergrund, Bildschirm-Effekt) in der ganzen App
  bool get lookGlobal => !plain && _lookGlobal;
  set lookGlobal(bool v) => _lookGlobal = v;

  bool _seasonFx = true; // Schneefall im Dezember
  // 4.1.3: nicht mehr an !plain gekoppelt – plain gilt in allen Designs ausser Standard, das schaltete beides dort ab
  bool get seasonFx => _seasonFx;
  set seasonFx(bool v) => _seasonFx = v;

  /// 4.1: Wetter-Effekte in allen Designs (Schnee, Regen, Nebel); beim ersten Start gefragt
  bool _weatherFx = false;
  bool get weatherFx => _weatherFx;
  set weatherFx(bool v) => _weatherFx = v;

  /// Wetter nach echtem Wetter am Standort statt nach Jahreszeit
  bool weatherReal = false;
  bool _musicOn = false, musicAsked = false;
  bool get musicOn => _musicOn; // 3.6.1: in jedem Design
  set musicOn(bool v) => _musicOn = v;
  double musicVolume = 0.4;
  int musicMode = 0; // 0 Standard-Musik, 1 eigene Datei
  String? musicPath;

  /// Eigene App-Schrift (TTF/OTF im App-Ordner) und ihr Anzeigename; [fontFamily] ist der geladene
  /// Familienname zur Laufzeit (null = Schrift des Designs).
  String? fontPath, fontName, fontFamily;
  static int _fontGen = 0;

  /// Alle Effekte (Animationen, Wellen ...) an? Aus im Performance-Modus.
  bool get fx => level > 0;

  /// Performance-Modus: einfacher Blur statt Brechung, keine Animationen.
  bool get simpleGlass => level == 0;

  /// Quality-Modus: staerkste Brechung, Farbsaeume, echtes Glas auch in Listen.
  bool get quality => level == 2;

  /// Gewuenschte Bildrate fuer Android (0 = Maximum des Handys).
  /// Automatisch im Quality-Modus 120 Hz: Bei 144/165-Hz-Displays (viele Snapdragon-Handys)
  /// bleiben so 8,3 ms pro Bild statt 6-7 ms, das Glas laeuft gleichmaessig ohne Ruckler.
  int get refreshHz => switch (hzMode) {
    1 => 60,
    2 => 0,
    _ => quality ? 120 : 60,
  };

  String? _plCacheKey;
  PLayout? _plCache;

  /// Das Profil-Layout, wie es angezeigt wird (in LiquidOS und OG das Original-Profil).
  PLayout get profileLayout => plain ? _ogLayout : savedProfileLayout;

  /// Das selbst gestaltete Profil (auch im OG-Modus, z. B. fuer die Erfolge).
  PLayout get savedProfileLayout {
    if (_plCache == null || _plCacheKey != profileLayoutJson) {
      _plCache = PLayout.decode(profileLayoutJson);
      _plCacheKey = profileLayoutJson;
    }
    return _plCache!;
  }

  /// Original-Profil ohne Bearbeiten-Knopf.
  static final PLayout _ogLayout = PLayout.defaults()..items.removeWhere((i) => i.kind == 'editbtn');

  /// Farbe der Homescreen-Widgets (null = ohne Farbe, neutrales Glas).
  Color? get widgetAccent => ogMode
      ? accent
      : switch (widgetColorMode) {
          1 => null,
          2 => Color(widgetColor),
          _ => accent,
        };

  Color get accent => ogMode ? accents[0] : _customAccent;

  Color get _customAccent => switch (accentMode) {
    1 => Color(accentCustom),
    2 => autoAccent ?? accents[0],
    3 => systemAccent ?? accents[0],
    _ => accents[accentIndex],
  };

  /// 0 = Theme-Farbe, 1 = dunkler Text, 2 = heller Text.
  int get tone => plain
      ? 0
      : switch (textMode) {
          1 => 1,
          2 => 2,
          3 => bgPath == null ? 0 : (bgLum > 0.55 ? 1 : 2),
          _ => 0,
        };

  /// Glas-Helligkeit passend zur Textfarbe: dunkler Text -> helles Glas.
  Brightness glassBrightness(Brightness themeB) => switch (tone) {
    1 => Brightness.light,
    2 => Brightness.dark,
    _ => themeB,
  };

  static Future<AppSettings> load() async {
    final p = await SharedPreferences.getInstance();
    final s = AppSettings._(p);
    // 3.0: LiquidOS ist fuer alle der neue Standard (auch nach dem Update). Der alte
    // OG-Schalter bleibt gespeichert, wird aber nicht mehr ausgewertet.
    s.uiStyle = (p.getInt('uiStyle') ?? 1).clamp(0, 5);
    s.oled = p.getBool('oled') ?? false;
    s.losBg = (p.getInt('losBg') ?? 1).clamp(0, 20); // je System bis zu 7 Bilder, Los.wallIndex begrenzt
    s.introSeen = p.getBool('introSeen') ?? (p.getInt('seenBuild') != null);
    s.seasonFx = p.getBool('seasonFx') ?? true;
    s.weatherFx = p.getBool('weatherFx') ?? false;
    s.weatherReal = p.getBool('weatherReal') ?? false;
    s.hzMode = (p.getInt('hzMode') ?? 0).clamp(0, 2);
    s.remindTomorrow = p.getBool('remindTomorrow') ?? false;
    s.remindHour = (p.getInt('remindHour') ?? 18).clamp(12, 22);
    s.remindUnsigned = p.getBool('remindUnsigned') ?? false;
    s.appLock = p.getBool('appLock') ?? false;
    s.lockBio = p.getBool('lockBio') ?? true;
    s.lockMode = p.getString('lockMode') ?? (s.lockBio ? 'bio' : 'pin');
    s.utView = (p.getInt('utView') ?? 0).clamp(0, 1);
    s.utTeacherFirst = p.getBool('utTeacherFirst') ?? true;
    s.utRoom = p.getBool('utRoom') ?? true;
    s.utWeekend = p.getBool('utWeekend') ?? false;
    s.utGlassBlur = p.getDouble('utGlassBlur') ?? 26;
    s.utGlassMilk = p.getDouble('utGlassMilk') ?? 0.62;
    s.utIndy = p.getBool('utIndy') ?? true;
    s.weekPlan = p.getString('weekPlan');
    s.untisServer = p.getString('untisServer') ?? '';
    s.untisSchool = p.getString('untisSchool') ?? '';
    s.untisUser = p.getString('untisUser') ?? '';
    s.updatePush = p.getBool('updatePush') ?? true;
    s.showStart = p.getBool('showStart') ?? true;
    s.holidayMode = p.getBool('holidayMode') ?? true;
    s.gradesLock = p.getBool('gradesLock') ?? false;
    s.briefOn = p.getBool('briefOn') ?? true;
    s.briefMin = (p.getInt('briefMin') ?? 390).clamp(240, 720);
    s.launchAnim = p.getBool('launchAnim') ?? true;
    s.tabSwipe = p.getBool('tabSwipe') ?? true;
    s.motionBlur = p.getBool('motionBlur') ?? true;
    s.mailTab = p.getBool('mailTab') ?? true;
    s.overviewTab = p.getBool('overviewTab') ?? true;
    s.mailAccount = p.getString('mailAccount') ?? '';
    s.mailTest = p.getBool('mailTest') ?? false;
    s.pauseNotif = p.getBool('pauseNotif') ?? false;
    s.pauseLive = p.getBool('pauseLive') ?? false;
    s.pauseCountdown = p.getBool('pauseCountdown') ?? false;
    s.lang = p.getString('lang') == 'en' ? 'en' : 'de';
    s.tabsCfg = p.getString('tabsCfg') ?? '';
    s.lookGlobal = p.getBool('lookGlobal') ?? false;
    s.themeMode = ThemeMode.values[(p.getInt('theme') ?? 0).clamp(0, 2)];
    s.sunTheme = p.getBool('sunTheme') ?? false;
    s.autoSave = p.getBool('autoSave') ?? true;
    s.tint = p.getDouble('tint') ?? 0.3;
    s.bgBlur = p.getDouble('blur') ?? 18;
    s.glassMode = (p.getInt('glassMode') ?? 0).clamp(0, 2);
    // Die App startet (einmalig, auch nach dem Update) im Performance-Modus, damit sie
    // auf aelteren Handys fluessig laeuft. Ein Hinweis erklaert, wie man umschaltet.
    if (p.getBool('perfStartV1') != true) {
      s.glassMode = 0;
      s.perfHint = true;
      p.setBool('perfStartV1', true);
      p.setInt('glassMode', 0);
    }
    // 3.5.4: keine wandernden Farbwolken mehr (nur noch Saison-Effekte)
    s.aurora = false;
    s.accentMode = (p.getInt('accentMode') ?? 0).clamp(0, 3);
    final sa = p.getInt('systemAccent');
    s.systemAccent = sa == null ? null : Color(sa);
    s.accentIndex = (p.getInt('accent') ?? 0).clamp(0, accents.length - 1);
    s.accentCustom = p.getInt('accentCustom') ?? 0xFFFFB300;
    s.widgetColorMode = (p.getInt('wColorMode') ?? 0).clamp(0, 2);
    s.widgetColor = p.getInt('wColor') ?? 0xFF0A84FF;
    s.widgetDesign = (p.getInt('wDesign') ?? 0).clamp(0, 6);
    s.widgetBg = p.getInt('wBg') ?? 0xFF1C1C1E;
    s.widgetOpacity = p.getDouble('wOpacity') ?? 0.85;
    s.widgetRadius = p.getDouble('wRadius') ?? 24;
    s.widgetEdge = p.getBool('wEdge') ?? true;
    s.widgetShine = p.getBool('wShine') ?? true;
    final aa = p.getInt('accentAuto');
    s.autoAccent = aa == null ? null : Color(aa);
    s.bgLum = p.getDouble('bgLum') ?? 0.5;
    s.scMode = p.getInt('scMode') ?? 0;
    s.scTid = p.getString('scTid');
    s.scSubject = p.getString('scSubject');
    s.scActivity = p.getString('scAct') ?? '';
    s.scHours = (p.getStringList('scHours') ?? ['3', '4']).map((e) => int.tryParse(e) ?? 3).toList();
    s.textMode = (p.getInt('textMode') ?? 0).clamp(0, 3);
    s.logoMode = p.getInt('logoMode') ?? 0;
    s.logoPath = p.getString('logo');
    s.musicOn = p.getBool('musicOn') ?? false;
    s.musicAsked = p.getBool('musicAsked') ?? false;
    s.musicVolume = p.getDouble('musicVol') ?? 0.4;
    s.musicMode = p.getInt('musicMode') ?? 0;
    s.musicPath = p.getString('musicPath');
    s.fontPath = p.getString('fontPath');
    s.fontName = p.getString('fontName');
    s.bgPath = p.getString('bg');
    s.bgZoom = (p.getDouble('bgZoom') ?? 1).clamp(1, 6).toDouble();
    s.bgDim = (p.getDouble('bgDim') ?? 0).clamp(0, 0.8).toDouble();
    s.bgSat = (p.getDouble('bgSat') ?? 1).clamp(0, 1).toDouble();
    s.bgVignette = p.getBool('bgVig') ?? false;
    s.blurProfile = p.getBool('blurProfile') ?? false;
    s.bgAx = (p.getDouble('bgAx') ?? 0).clamp(-1, 1).toDouble();
    s.bgAy = (p.getDouble('bgAy') ?? 0).clamp(-1, 1).toDouble();
    s.layoutOverview = p.getString('layoutOverview');
    s.layoutCalendar = p.getString('layoutCalendar');
    s.profileLayoutJson = p.getString('profileLayout');
    s.avatarPath = p.getString('avatar');
    s.avatarSrc = p.getString('avatarSrc');
    s.avatarCrop = p.getString('avatarCrop') ?? '1,0,0';
    if (s.bgPath != null && !File(s.bgPath!).existsSync()) s.bgPath = null;
    if (s.avatarPath != null && !File(s.avatarPath!).existsSync()) s.avatarPath = null;
    if (s.avatarSrc != null && !File(s.avatarSrc!).existsSync()) s.avatarSrc = null;
    if (s.logoPath != null && !File(s.logoPath!).existsSync()) s.logoPath = null;
    if (s.musicPath != null && !File(s.musicPath!).existsSync()) s.musicPath = null;
    if (s.bgPath != null && s.autoAccent == null) s.analyzeBackground();
    await s._loadFont(); // vor dem ersten Bild, damit die App gleich in der eigenen Schrift startet
    return s;
  }

  Timer? _saveT;

  /// Wert aendern, UI aktualisieren und verzoegert speichern (Slider/Tippen
  /// loesen sonst dutzende Schreibvorgaenge pro Sekunde aus).
  /// [notify] = false: nur speichern (z. B. Texteingabe ohne App-Neuaufbau).
  void update(VoidCallback change, {bool notify = true}) {
    change();
    _saveT?.cancel();
    _saveT = Timer(const Duration(milliseconds: 400), _persist);
    if (notify) notifyListeners();
  }

  /// Sofort speichern (z. B. wenn die App in den Hintergrund geht).
  void flush() {
    if (_saveT?.isActive ?? false) {
      _saveT!.cancel();
      _persist();
    }
  }

  @override
  void dispose() {
    flush();
    _saveT?.cancel();
    super.dispose();
  }

  void _persist() {
    // Hier immer die eigenen Werte speichern, nie die OG-Standardwerte
    _p.setInt('uiStyle', uiStyle);
    _p.setBool('oled', oled);
    _p.setInt('losBg', losBg);
    _p.setBool('introSeen', introSeen);
    _p.setBool('seasonFx', _seasonFx);
    _p.setBool('weatherFx', _weatherFx);
    _p.setBool('weatherReal', weatherReal);
    _p.setInt('hzMode', hzMode);
    _p.setBool('remindTomorrow', remindTomorrow);
    _p.setInt('remindHour', remindHour);
    _p.setBool('remindUnsigned', remindUnsigned);
    _p.setBool('appLock', appLock);
    _p.setBool('lockBio', lockBio);
    _p.setString('lockMode', lockMode);
    _p.setInt('utView', utView);
    _p.setBool('utTeacherFirst', utTeacherFirst);
    _p.setBool('utRoom', utRoom);
    _p.setBool('utWeekend', utWeekend);
    _p.setDouble('utGlassBlur', utGlassBlur);
    _p.setDouble('utGlassMilk', utGlassMilk);
    _p.setBool('utIndy', utIndy);
    final wp = weekPlan;
    wp == null ? _p.remove('weekPlan') : _p.setString('weekPlan', wp);
    _p.setString('untisServer', untisServer);
    _p.setString('untisSchool', untisSchool);
    _p.setString('untisUser', untisUser);
    _p.setBool('updatePush', updatePush);
    _p.setBool('showStart', showStart);
    _p.setBool('holidayMode', holidayMode);
    _p.setBool('gradesLock', gradesLock);
    _p.setBool('briefOn', briefOn);
    _p.setInt('briefMin', briefMin);
    _p.setBool('launchAnim', launchAnim);
    _p.setBool('tabSwipe', tabSwipe);
    _p.setBool('motionBlur', motionBlur);
    _p.setBool('mailTab', mailTab);
    _p.setBool('overviewTab', overviewTab);
    _p.setString('mailAccount', mailAccount);
    _p.setBool('mailTest', mailTest);
    _p.setBool('pauseNotif', pauseNotif);
    _p.setBool('pauseLive', pauseLive);
    _p.setBool('pauseCountdown', pauseCountdown);
    _p.setString('lang', lang);
    _p.setString('tabsCfg', tabsCfg);
    _p.setBool('lookGlobal', _lookGlobal);
    _p.setInt('theme', _themeMode.index);
    _p.setBool('sunTheme', sunTheme);
    _p.setBool('autoSave', autoSave);
    _p.setDouble('tint', _tint);
    _p.setDouble('blur', bgBlur);
    _p.setInt('glassMode', glassMode);
    _p.setBool('aurora', aurora);
    _p.setInt('accentMode', accentMode);
    final sa = systemAccent;
    sa == null ? _p.remove('systemAccent') : _p.setInt('systemAccent', sa.toARGB32());
    _p.setInt('accent', accentIndex);
    _p.setInt('accentCustom', accentCustom);
    _p.setInt('wColorMode', widgetColorMode);
    _p.setInt('wColor', widgetColor);
    _p.setInt('wDesign', widgetDesign);
    _p.setInt('wBg', widgetBg);
    _p.setDouble('wOpacity', widgetOpacity);
    _p.setDouble('wRadius', widgetRadius);
    _p.setBool('wEdge', widgetEdge);
    _p.setBool('wShine', widgetShine);
    final aa = autoAccent;
    aa == null ? _p.remove('accentAuto') : _p.setInt('accentAuto', aa.toARGB32());
    _p.setDouble('bgLum', bgLum);
    _p.setInt('scMode', scMode);
    scTid == null ? _p.remove('scTid') : _p.setString('scTid', scTid!);
    scSubject == null ? _p.remove('scSubject') : _p.setString('scSubject', scSubject!);
    _p.setString('scAct', scActivity);
    _p.setStringList('scHours', scHours.map((e) => '$e').toList());
    _p.setInt('textMode', textMode);
    _p.setInt('logoMode', _logoMode);
    logoPath == null ? _p.remove('logo') : _p.setString('logo', logoPath!);
    _p.setBool('musicOn', _musicOn);
    _p.setBool('musicAsked', musicAsked);
    _p.setDouble('musicVol', musicVolume);
    _p.setInt('musicMode', musicMode);
    musicPath == null ? _p.remove('musicPath') : _p.setString('musicPath', musicPath!);
    fontPath == null ? _p.remove('fontPath') : _p.setString('fontPath', fontPath!);
    fontName == null ? _p.remove('fontName') : _p.setString('fontName', fontName!);
    bgPath == null ? _p.remove('bg') : _p.setString('bg', bgPath!);
    _p.setDouble('bgZoom', bgZoom);
    _p.setDouble('bgDim', bgDim);
    _p.setDouble('bgSat', _bgSat);
    _p.setBool('bgVig', _bgVignette);
    _p.setBool('blurProfile', _blurProfile);
    _p.setDouble('bgAx', bgAx);
    _p.setDouble('bgAy', bgAy);
    final lo = _layoutOverview, lc = _layoutCalendar;
    lo == null ? _p.remove('layoutOverview') : _p.setString('layoutOverview', lo);
    lc == null ? _p.remove('layoutCalendar') : _p.setString('layoutCalendar', lc);
    profileLayoutJson == null ? _p.remove('profileLayout') : _p.setString('profileLayout', profileLayoutJson!);
    avatarPath == null ? _p.remove('avatar') : _p.setString('avatar', avatarPath!);
    avatarSrc == null ? _p.remove('avatarSrc') : _p.setString('avatarSrc', avatarSrc!);
    _p.setString('avatarCrop', avatarCrop);
  }

  /// Hauptfarbe und mittlere Helligkeit des Hintergrundbilds bestimmen
  /// (bei GIF: erstes Bild).
  Future<void> analyzeBackground() async {
    final path = bgPath;
    if (path == null) {
      update(() {
        autoAccent = null;
        bgLum = 0.5;
      });
      return;
    }
    try {
      final codec = await ui.instantiateImageCodec(await File(path).readAsBytes(), targetWidth: 48);
      final img = (await codec.getNextFrame()).image;
      final bd = await img.toByteData(format: ui.ImageByteFormat.rawRgba);
      img.dispose();
      codec.dispose();
      if (bd == null) return;
      double lum = 0, r = 0, g = 0, b = 0, w = 0;
      final n = bd.lengthInBytes ~/ 4;
      for (var i = 0; i < n; i++) {
        final pr = bd.getUint8(i * 4), pg = bd.getUint8(i * 4 + 1), pb = bd.getUint8(i * 4 + 2);
        lum += (0.2126 * pr + 0.7152 * pg + 0.0722 * pb) / 255;
        final hsv = HSVColor.fromColor(Color.fromARGB(255, pr, pg, pb));
        final wt = hsv.saturation * hsv.value + 0.02;
        r += pr * wt;
        g += pg * wt;
        b += pb * wt;
        w += wt;
      }
      final avg = HSVColor.fromColor(Color.fromARGB(255, (r / w).round(), (g / w).round(), (b / w).round()));
      final accentC = avg
          .withSaturation(avg.saturation.clamp(0.55, 1.0))
          .withValue(avg.value.clamp(0.6, 1.0))
          .toColor();
      update(() {
        autoAccent = accentC;
        bgLum = lum / n;
      });
    } catch (_) {}
  }

  /// Dateiendung aus dem Dateinamen (nur Buchstaben/Ziffern, sonst [fallback]).
  static String _ext(String name, String fallback) {
    final i = name.lastIndexOf('.');
    if (i < 0 || i >= name.length - 1) return fallback;
    final e = name.substring(i + 1).toLowerCase();
    return RegExp(r'^[a-z0-9]{1,5}$').hasMatch(e) ? e : fallback;
  }

  /// Foto oder GIF aus der Galerie waehlen und in den App-Ordner kopieren.
  Future<void> pickImage({bool avatar = false, bool logo = false}) async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (x == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final kind = logo ? 'logo' : (avatar ? 'avatar' : 'bg');
    final dest = '${dir.path}/${kind}_${DateTime.now().millisecondsSinceEpoch}.${_ext(x.name, 'jpg')}';
    await File(x.path).copy(dest);
    final old = logo ? logoPath : (avatar ? avatarPath : bgPath);
    if (old != null) {
      try {
        await File(old).delete();
      } catch (_) {}
    }
    imageCache.clear();
    imageCache.clearLiveImages();
    update(() {
      if (logo) {
        logoPath = dest;
        logoMode = 1;
      } else if (avatar) {
        avatarPath = dest;
      } else {
        bgPath = dest;
        bgZoom = 1; // neues Bild: Ausschnitt zuruecksetzen
        bgAx = 0;
        bgAy = 0;
      }
    });
    if (!logo && !avatar) await analyzeBackground();
  }

  /// Bild aus der Galerie in den App-Speicher kopieren (fuer Profil-Fotos).
  /// Liefert den neuen Pfad oder null, wenn abgebrochen.
  Future<String?> importImage(String prefix) async {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (x == null) return null;
    final dir = await getApplicationDocumentsDirectory();
    final dest = '${dir.path}/${prefix}_${DateTime.now().millisecondsSinceEpoch}.${_ext(x.name, 'jpg')}';
    await File(x.path).copy(dest);
    return dest;
  }

  /// Eigene Musikdatei waehlen.
  Future<void> pickMusic() async {
    final f = await openFile(
      acceptedTypeGroups: [
        const XTypeGroup(label: 'Audio', extensions: ['mp3', 'm4a', 'aac', 'wav', 'ogg', 'flac']),
      ],
    );
    if (f == null) return;
    final dir = await getApplicationDocumentsDirectory();
    final dest = '${dir.path}/music_${DateTime.now().millisecondsSinceEpoch}.${_ext(f.name, 'mp3')}';
    await f.saveTo(dest);
    final old = musicPath;
    if (old != null) {
      try {
        await File(old).delete();
      } catch (_) {}
    }
    update(() {
      musicPath = dest;
      musicMode = 1;
    });
  }

  /// TTF, OTF oder TTC? (WOFF und andere Dateien kann Flutter nicht laden)
  static bool _isFont(List<int> b) {
    if (b.length < 12) return false;
    final h = String.fromCharCodes(b.sublist(0, 4));
    return (b[0] == 0 && b[1] == 1 && b[2] == 0 && b[3] == 0) || h == 'OTTO' || h == 'true' || h == 'ttcf';
  }

  /// Gespeicherte Schrift laden; bei Fehler zurueck zur Design-Schrift.
  Future<bool> _loadFont() async {
    final path = fontPath;
    if (path == null) {
      fontFamily = null;
      userFont = null;
      return true;
    }
    try {
      final bytes = await File(path).readAsBytes();
      if (!_isFont(bytes)) throw const FormatException();
      // jede geladene Datei bekommt einen eigenen Familiennamen (sonst bliebe die alte Schrift aktiv)
      final fam = 'LindyUserFont${++_fontGen}';
      await (FontLoader(fam)..addFont(Future.value(ByteData.sublistView(bytes)))).load();
      fontFamily = fam;
      userFont = fam;
      return true;
    } catch (_) {
      fontFamily = null;
      userFont = null;
      fontPath = null;
      fontName = null;
      return false;
    }
  }

  /// Eigene Schriftdatei waehlen. Liefert false, wenn die Datei keine Schrift ist.
  Future<bool> pickFont() async {
    // ohne Typfilter: Android kennt fuer .ttf/.otf oft keinen Dateityp und wuerde sie ausblenden
    final f = await openFile();
    if (f == null) return true;
    final head = await f.openRead(0, 12).fold<List<int>>([], (a, b) => a..addAll(b));
    if (!_isFont(head)) return false;
    final dir = await getApplicationDocumentsDirectory();
    final dest = '${dir.path}/font_${DateTime.now().millisecondsSinceEpoch}.${_ext(f.name, 'ttf')}';
    await f.saveTo(dest);
    final old = fontPath;
    fontPath = dest;
    fontName = f.name.replaceAll(RegExp(r'\.(ttf|otf|ttc)$', caseSensitive: false), '');
    if (!await _loadFont()) return false;
    if (old != null && old != dest) {
      try {
        await File(old).delete();
      } catch (_) {}
    }
    update(() {});
    return true;
  }

  /// Zurueck zur Schrift des Designs.
  void resetFont() {
    final old = fontPath;
    update(() {
      fontPath = null;
      fontName = null;
      fontFamily = null;
      userFont = null;
    });
    if (old != null) {
      try {
        File(old).deleteSync();
      } catch (_) {}
    }
  }
}

class SettingsScope extends InheritedNotifier<AppSettings> {
  const SettingsScope({super.key, required AppSettings settings, required super.child}) : super(notifier: settings);
  static AppSettings of(BuildContext c) => c.dependOnInheritedWidgetOfExactType<SettingsScope>()!.notifier!;
}

/// Eigene App-Schrift (aus den Einstellungen) statt der festen Design-Schrift [f], falls gesetzt.
String? userFont;
String uf(String f) => userFont ?? f;

/// Optik der modernen System-Designs (3.5).
enum Skin { ios, oneui, nothing, hyper }
