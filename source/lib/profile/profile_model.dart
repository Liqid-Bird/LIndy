import 'dart:convert';
import 'dart:math' as math;

/// Ein Element auf der Profil-Leinwand. Masse in "Einheiten": die Leinwand ist
/// immer 400 Einheiten breit und wird auf die Bildschirmbreite skaliert.
class PItem {
  String id;
  String kind;
  double x, y, w, h; // linke obere Ecke und Groesse (ungedreht)
  double rot; // Drehung in Bogenmass, um die Mitte
  double opacity;
  String aura; // siehe auraTypes
  int? auraColor; // null = Akzentfarbe
  double auraStrength;
  Map<String, dynamic> p; // Eigenschaften je nach Art (Text, Foto, Farbe, Ecken ...)

  PItem({
    required this.id,
    required this.kind,
    required this.x,
    required this.y,
    required this.w,
    required this.h,
    this.rot = 0,
    this.opacity = 1,
    this.aura = 'none',
    this.auraColor,
    this.auraStrength = 1,
    Map<String, dynamic>? p,
  }) : p = p ?? {};

  double get cx => x + w / 2;
  double get cy => y + h / 2;

  void setCenter(double nx, double ny) {
    x = nx - w / 2;
    y = ny - h / 2;
  }

  /// Unterkante inklusive Drehung (fuer die Hoehe der Leinwand).
  double get bottom {
    final c = math.cos(rot).abs(), s = math.sin(rot).abs();
    return cy + (w * s + h * c) / 2;
  }

  PItem copy() => PItem.fromJson(toJson());

  Map<String, dynamic> toJson() => {
    'id': id,
    'k': kind,
    'x': _r(x),
    'y': _r(y),
    'w': _r(w),
    'h': _r(h),
    if (rot != 0) 'r': rot,
    if (opacity != 1) 'o': opacity,
    if (aura != 'none') 'a': aura,
    if (auraColor != null) 'ac': auraColor,
    if (auraStrength != 1) 'as': auraStrength,
    if (p.isNotEmpty) 'p': p,
  };

  static double _r(double v) => (v * 10).roundToDouble() / 10;

  static double _d(Object? v, double f) => v is num ? v.toDouble() : f;

  factory PItem.fromJson(Map<String, dynamic> j) => PItem(
    id: '${j['id'] ?? newId()}',
    kind: '${j['k'] ?? 'text'}',
    x: _d(j['x'], 0),
    y: _d(j['y'], 0),
    w: _d(j['w'], 100).clamp(8, 4000).toDouble(),
    h: _d(j['h'], 100).clamp(8, 4000).toDouble(),
    rot: _d(j['r'], 0),
    opacity: _d(j['o'], 1).clamp(0.05, 1).toDouble(),
    aura: '${j['a'] ?? 'none'}',
    auraColor: (j['ac'] as num?)?.toInt(),
    auraStrength: _d(j['as'], 1),
    p: (j['p'] as Map?)?.cast<String, dynamic>() ?? {},
  );

  static int _seq = 0;
  static String newId() => '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_seq++}';
}

/// Das ganze Profil: Elemente (Reihenfolge = Ebenen, letztes oben) und Hintergrund.
class PLayout {
  List<PItem> items;
  String bgMode; // 'app' | 'image' | 'gradient'
  String? bgPath;
  double bgZoom, bgAx, bgAy; // Bildausschnitt
  int bgC1, bgC2; // Verlauf
  double bgDim; // Abdunkeln des eigenen Hintergrunds 0..0.7
  String screenFx; // Bildschirm-Effekt im Profil-Tab: '' aus, 'snow' Schneefall

  PLayout({
    required this.items,
    this.bgMode = 'app',
    this.bgPath,
    this.bgZoom = 1,
    this.bgAx = 0,
    this.bgAy = 0,
    this.bgC1 = 0xFF5E5CE6,
    this.bgC2 = 0xFFFF375F,
    this.bgDim = 0,
    this.screenFx = '',
  });

  PLayout copy() => PLayout.fromJson(toJson());

  PItem? byId(String? id) {
    if (id == null) return null;
    for (final i in items) {
      if (i.id == id) return i;
    }
    return null;
  }

  bool has(String kind) => items.any((i) => i.kind == kind);

  /// Hoehe der Leinwand in Einheiten.
  double contentHeight() {
    var b = 0.0;
    for (final i in items) {
      b = math.max(b, i.bottom);
    }
    return b + 24;
  }

  Map<String, dynamic> toJson() => {
    'v': 3,
    'items': [for (final i in items) i.toJson()],
    'bg': bgMode,
    if (bgPath != null) 'bgPath': bgPath,
    'bgZ': bgZoom,
    'bgX': bgAx,
    'bgY': bgAy,
    'bgC1': bgC1,
    'bgC2': bgC2,
    'bgDim': bgDim,
    if (screenFx.isNotEmpty) 'sfx': screenFx,
  };

  String encode() => jsonEncode(toJson());

  factory PLayout.fromJson(Map<String, dynamic> j) {
    double d(Object? v, double f) => v is num ? v.toDouble() : f;
    final list = (j['items'] as List?) ?? const [];
    return PLayout(
      items: [
        for (final e in list)
          if (e is Map) PItem.fromJson(e.cast<String, dynamic>()),
      ],
      bgMode: '${j['bg'] ?? 'app'}',
      bgPath: j['bgPath'] as String?,
      bgZoom: d(j['bgZ'], 1).clamp(1, 6).toDouble(),
      bgAx: d(j['bgX'], 0).clamp(-1, 1).toDouble(),
      bgAy: d(j['bgY'], 0).clamp(-1, 1).toDouble(),
      bgC1: (j['bgC1'] as num?)?.toInt() ?? 0xFF5E5CE6,
      bgC2: (j['bgC2'] as num?)?.toInt() ?? 0xFFFF375F,
      bgDim: d(j['bgDim'], 0).clamp(0, 0.8).toDouble(),
      screenFx: '${j['sfx'] ?? ''}',
    );
  }

  /// Liest gespeichertes JSON; bei Fehlern (oder leer) das Standard-Profil.
  static PLayout decode(String? s) {
    if (s == null || s.isEmpty) return PLayout.defaults();
    try {
      final j = (jsonDecode(s) as Map).cast<String, dynamic>();
      final l = PLayout.fromJson(j);
      if (!l.has('settings')) l.items.add(defaultItem('settings', 344, 24));
      // Profile von vor den Erfolgen bekommen die Erfolge-Karte einmalig unten dazu
      final v = (j['v'] as num?) ?? 1;
      if (v < 2 && !l.has('trophies')) {
        l.items.add(defaultItem('trophies', 24, l.contentHeight() - 12));
      }
      // Version 3: Wochen-Challenges und IndY Wrapped
      if (v < 3) {
        if (!l.has('challenges')) l.items.add(defaultItem('challenges', 24, l.contentHeight() - 12));
        if (!l.has('wrapped')) l.items.add(defaultItem('wrapped', 24, l.contentHeight() - 12));
      }
      return l;
    } catch (_) {
      return PLayout.defaults();
    }
  }

  /// Das Standard-Profil: sieht aus wie das bisherige Profil, ist aber frei veraenderbar.
  static PLayout defaults() => PLayout(
    items: [
      PItem(id: 'deco1', kind: 'glass', x: 10, y: 8, w: 380, h: 268, p: {'radius': 40}),
      defaultItem('avatar', 136, 26),
      defaultItem('name', 70, 166),
      defaultItem('settings', 336, 22),
      defaultItem('editbtn', 18, 22),
      PItem(id: 'deco2', kind: 'glass', x: 10, y: 290, w: 380, h: 758, p: {'radius': 40}),
      PItem(
        id: 'title',
        kind: 'text',
        x: 30,
        y: 306,
        w: 240,
        h: 34,
        p: {'text': 'Dein Schuljahr', 'bold': true, 'align': 'left'},
      ),
      defaultItem('refresh', 340, 304),
      defaultItem('ring', 26, 352),
      defaultItem('hours', 150, 352),
      defaultItem('favorite', 24, 478),
      defaultItem('missing', 24, 540),
      defaultItem('legend', 24, 602),
      defaultItem('trophies', 24, 674),
      defaultItem('challenges', 24, 770),
      defaultItem('wrapped', 24, 950),
    ],
  );

  /// Ein eingebautes Element in seiner natuerlichen Groesse.
  static PItem defaultItem(String kind, double x, double y) {
    final k = kindInfo[kind]!;
    return PItem(id: kind, kind: kind, x: x, y: y, w: k.w, h: k.h);
  }
}

/// Beschreibung einer Element-Art.
class KindInfo {
  final String name;
  final double w, h; // natuerliche Groesse (Einheiten)
  final bool builtIn; // Teil des Profils (Name, Ring ...)
  final bool deletable;
  final bool fill; // fuellt den Rahmen (Foto, Glas) statt proportional zu skalieren
  final double radius; // Ecken fuer die Aura (in natuerlichen Einheiten)
  const KindInfo(
    this.name,
    this.w,
    this.h, {
    this.builtIn = true,
    this.deletable = true,
    this.fill = false,
    this.radius = 24,
  });
}

const kindInfo = <String, KindInfo>{
  'avatar': KindInfo('Profilbild', 128, 128, radius: 64),
  'name': KindInfo('Name & Klasse', 260, 96),
  'settings': KindInfo('Einstellungen-Knopf', 46, 46, deletable: false, radius: 23),
  'editbtn': KindInfo('Bearbeiten-Knopf', 46, 46, radius: 23),
  'refresh': KindInfo('Aktualisieren-Knopf', 38, 38, radius: 19),
  'ring': KindInfo('Quote-Ring', 112, 112, radius: 56),
  'hours': KindInfo('Stunden-Zahl', 224, 112),
  'favorite': KindInfo('Lieblingslehrer', 352, 60, radius: 22),
  'missing': KindInfo('Fehlstunden', 352, 60, radius: 22),
  'legend': KindInfo('Legende', 352, 60, radius: 22),
  'trophies': KindInfo('Erfolge', 352, 84),
  'challenges': KindInfo('Wochen-Challenges', 352, 168),
  'wrapped': KindInfo('IndY Wrapped', 352, 84),
  'badge': KindInfo('Abzeichen', 110, 140, radius: 48),
  // eigene Elemente
  'text': KindInfo('Text', 220, 44, builtIn: false),
  'emoji': KindInfo('Emoji', 80, 80, builtIn: false, radius: 40),
  'photo': KindInfo('Foto', 200, 200, builtIn: false, fill: true),
  'glass': KindInfo('Glasfläche', 200, 140, builtIn: false, fill: true),
  'shape': KindInfo('Farbfläche', 160, 160, builtIn: false, fill: true),
  'stat': KindInfo('Statistik', 170, 104),
};

/// Natuerliche Groesse eines Elements (Statistiken je nach Stil verschieden).
({double w, double h}) naturalOf(PItem it) {
  if (it.kind == 'stat') return statNatural('${it.p['style'] ?? 'tile'}');
  final k = kindInfo[it.kind] ?? kindInfo['text']!;
  return (w: k.w, h: k.h);
}

({double w, double h}) statNatural(String style) => switch (style) {
  'big' => (w: 220.0, h: 120.0),
  'ring' => (w: 140.0, h: 166.0),
  'bar' => (w: 320.0, h: 80.0),
  'chart' => (w: 320.0, h: 176.0),
  _ => (w: 170.0, h: 104.0),
};

/// Eingebaute Elemente in der Reihenfolge, wie sie im "Hinzufuegen"-Menue stehen.
const builtInKinds = [
  'avatar',
  'name',
  'ring',
  'hours',
  'favorite',
  'missing',
  'legend',
  'trophies',
  'challenges',
  'wrapped',
  'refresh',
  'editbtn',
  'settings',
];

/// Auren: Name je Art.
const auraTypes = ['none', 'glow', 'pulse', 'rainbow', 'galaxy', 'neon', 'fire', 'sparkle', 'orbit', 'snow', 'blossom'];
const auraNames = {
  'none': 'Keine',
  'glow': 'Leuchten',
  'pulse': 'Puls',
  'rainbow': 'Regenbogen',
  'galaxy': 'Galaxie',
  'neon': 'Neon',
  'fire': 'Feuer',
  'sparkle': 'Funkeln',
  'orbit': 'Orbit',
  'snow': 'Schnee',
  'blossom': 'Blüten',
};
