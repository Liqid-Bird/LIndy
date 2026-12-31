import 'dart:convert';
import 'dart:io' show gzip;

import 'package:shared_preferences/shared_preferences.dart';

import 'profile_model.dart';

/// Eine fertige Profil-Vorlage.
class ProfileTemplate {
  final String id, name, emoji, desc;
  final PLayout Function() build;

  /// Saison-Vorlage: Monate, in denen sie oben als "Saison" erscheint (leer = immer gleich).
  final List<int> months;
  const ProfileTemplate(this.id, this.name, this.emoji, this.desc, this.build, {this.months = const []});
  bool get inSeason => months.contains(DateTime.now().month);
}

/// Vorlagen mit den passenden Saison-Looks zuerst.
List<ProfileTemplate> sortedTemplates() {
  final all = [...profileTemplates];
  final season = all.where((t) => t.inSeason).toList();
  final rest = all.where((t) => !t.inSeason).toList();
  return [...season, ...rest];
}

// ---------------------------------------------------------------------------
//  Bausteine
// ---------------------------------------------------------------------------

var _n = 0;
String _id() => 'tpl${_n++}';

PItem _emoji(
  String e,
  double x,
  double y,
  double size, {
  String motion = 'none',
  double speed = 1,
  double rot = 0,
  double opacity = 1,
  bool flip = false,
}) => PItem(
  id: _id(),
  kind: 'emoji',
  x: x,
  y: y,
  w: size,
  h: size,
  rot: rot,
  opacity: opacity,
  p: {'e': e, if (motion != 'none') 'motion': motion, if (speed != 1) 'motionSpeed': speed, if (flip) 'flip': true},
);

PItem _blob(double x, double y, double size, int c1, int c2, {double opacity = 0.45, bool flow = true}) => PItem(
  id: _id(),
  kind: 'shape',
  x: x,
  y: y,
  w: size,
  h: size,
  opacity: opacity,
  p: {'color': c1, 'color2': c2, 'grad': true, 'gtype': 'radial', 'clip': 'circle', 'radius': size / 2, 'flow': flow},
);

PItem _stat(String m, double x, double y, {String style = 'tile', double? w}) {
  final it = PItem(id: _id(), kind: 'stat', x: x, y: y, w: 1, h: 1, p: {'m': m, 'style': style});
  final nat = naturalOf(it);
  final k = (w ?? nat.w) / nat.w;
  it.w = nat.w * k;
  it.h = nat.h * k;
  return it;
}

PItem _with(PItem it, {String? aura, int? auraColor, double? auraStrength, Map<String, dynamic> p = const {}}) {
  if (aura != null) it.aura = aura;
  if (auraColor != null) it.auraColor = auraColor;
  if (auraStrength != null) it.auraStrength = auraStrength;
  it.p.addAll(p);
  return it;
}

/// Gemeinsamer Aufbau: oben Profilbild & Name, unten das Schuljahr.
/// Die Vorlagen unterscheiden sich in Hintergrund, Glas, Rahmen, Auren, Text und Deko.
PLayout _base({
  String bg = 'app',
  int c1 = 0xFF5E5CE6,
  int c2 = 0xFFFF375F,
  bool panels = true,
  double radius = 40,
  int? tint,
  double? milk,
  String frame1 = 'none',
  String frame2 = 'none',
  int? frameColor1,
  int? frameColor2,
  double frameSpeed = 1,
  String avatarAura = 'none',
  int? avatarAuraColor,
  double avatarAuraStrength = 1,
  String ringAura = 'none',
  int? ringAuraColor,
  String trophyAura = 'none',
  int? trophyAuraColor,
  String title = 'Dein Schuljahr',
  Map<String, dynamic> titleStyle = const {},
  List<PItem> behind = const [],
  List<PItem> extra = const [],
}) {
  Map<String, dynamic> glass(String frame, int? fc) => {
    'radius': radius,
    if (tint != null) 'tint': tint,
    if (milk != null) 'milk': milk,
    if (frame != 'none') 'frame': frame,
    if (fc != null) 'frameColor': fc,
    if (frame != 'none' && frameSpeed != 1) 'frameSpeed': frameSpeed,
  };
  return PLayout(
    bgMode: bg,
    bgC1: c1,
    bgC2: c2,
    items: [
      ...behind,
      if (panels) PItem(id: 'deco1', kind: 'glass', x: 10, y: 8, w: 380, h: 268, p: glass(frame1, frameColor1)),
      _with(
        PLayout.defaultItem('avatar', 136, 26),
        aura: avatarAura,
        auraColor: avatarAuraColor,
        auraStrength: avatarAuraStrength,
      ),
      PLayout.defaultItem('name', 70, 166),
      PLayout.defaultItem('settings', 336, 22),
      PLayout.defaultItem('editbtn', 18, 22),
      if (panels) PItem(id: 'deco2', kind: 'glass', x: 10, y: 290, w: 380, h: 758, p: glass(frame2, frameColor2)),
      PItem(
        id: 'title',
        kind: 'text',
        x: 30,
        y: 306,
        w: 280,
        h: 34,
        p: {'text': title, 'bold': true, 'align': 'left', ...titleStyle},
      ),
      PLayout.defaultItem('refresh', 340, 304),
      _with(PLayout.defaultItem('ring', 26, 352), aura: ringAura, auraColor: ringAuraColor),
      PLayout.defaultItem('hours', 150, 352),
      PLayout.defaultItem('favorite', 24, 478),
      PLayout.defaultItem('missing', 24, 540),
      PLayout.defaultItem('legend', 24, 602),
      _with(PLayout.defaultItem('trophies', 24, 674), aura: trophyAura, auraColor: trophyAuraColor),
      PLayout.defaultItem('challenges', 24, 770),
      PLayout.defaultItem('wrapped', 24, 950),
      ...extra,
    ],
  );
}

// ---------------------------------------------------------------------------
//  Die Vorlagen
// ---------------------------------------------------------------------------

final profileTemplates = <ProfileTemplate>[
  ProfileTemplate('std', 'Standard', '✨', 'Das klassische LIndy-Profil', PLayout.defaults),
  ProfileTemplate(
    'galaxy',
    'Galaxie',
    '🌌',
    'Tiefes Lila, Galaxie-Rahmen und eine Aura wie ein Sternennebel',
    () => _base(
      bg: 'gradient',
      c1: 0xFF140A33,
      c2: 0xFF4A1C7A,
      tint: 0xFF7C4DFF,
      frame1: 'galaxy',
      frame2: 'stardust',
      frameColor1: 0xFFB388FF,
      frameColor2: 0xFFE0D4FF,
      avatarAura: 'galaxy',
      avatarAuraColor: 0xFF9D7CFF,
      avatarAuraStrength: 1.2,
      ringAura: 'orbit',
      ringAuraColor: 0xFF7DF9FF,
      title: 'Mein Universum',
      titleStyle: {'color': 0xFFE0D4FF, 'tgrad': 0xFF7DF9FF, 'glow': true},
      behind: [
        _blob(250, 90, 170, 0xFFB388FF, 0xFF140A33, opacity: 0.4),
        _blob(0, 300, 150, 0xFF4FC3F7, 0xFF140A33, opacity: 0.3),
      ],
      extra: [
        _emoji('🪐', 300, 196, 68, motion: 'float', rot: 0.2),
        _emoji('✨', 36, 204, 46, motion: 'pulse'),
      ],
    ),
  ),
  ProfileTemplate(
    'neon',
    'Neon',
    '💡',
    'Dunkel mit leuchtenden Neon-Rahmen in Cyan und Pink',
    () => _base(
      bg: 'gradient',
      c1: 0xFF05050F,
      c2: 0xFF1A0530,
      milk: 0.05,
      frame1: 'neon',
      frame2: 'neon',
      frameColor1: 0xFF00F0FF,
      frameColor2: 0xFFFF2BD6,
      avatarAura: 'neon',
      avatarAuraColor: 0xFFFF2BD6,
      ringAura: 'neon',
      ringAuraColor: 0xFF00F0FF,
      trophyAura: 'glow',
      trophyAuraColor: 0xFFFF2BD6,
      title: 'NEON MODE',
      titleStyle: {'color': 0xFF00F0FF, 'glow': true, 'font': 'mono', 'spacing': 2.0},
      extra: [_emoji('⚡', 318, 202, 54, motion: 'heartbeat')],
    ),
  ),
  ProfileTemplate(
    'fire',
    'Feuer',
    '🔥',
    'Glühende Lava-Töne, Feuer-Rahmen und eine brennende Aura',
    () => _base(
      bg: 'gradient',
      c1: 0xFF1F0500,
      c2: 0xFF7A1A00,
      tint: 0xFFFF5722,
      frame1: 'fire',
      frame2: 'lava',
      avatarAura: 'fire',
      avatarAuraStrength: 1.2,
      ringAura: 'glow',
      ringAuraColor: 0xFFFF9800,
      title: 'Heiß gelaufen',
      titleStyle: {'color': 0xFFFFD54F, 'tgrad': 0xFFFF5722, 'glow': true},
      extra: [
        _emoji('🔥', 30, 200, 54, motion: 'pulse'),
        _emoji('🔥', 316, 200, 54, motion: 'pulse', speed: 1.3, flip: true),
      ],
    ),
  ),
  ProfileTemplate(
    'ice',
    'Eis',
    '❄️',
    'Kühles Blau, Eis-Rahmen und funkelnde Schneeflocken',
    () => _base(
      bg: 'gradient',
      c1: 0xFF06213D,
      c2: 0xFF3D8FC4,
      tint: 0xFF81D4FA,
      frame1: 'ice',
      frame2: 'ice',
      frameSpeed: 0.7,
      avatarAura: 'sparkle',
      avatarAuraColor: 0xFFBDEBFF,
      ringAura: 'glow',
      ringAuraColor: 0xFF7DD3FC,
      title: 'Cool bleiben',
      titleStyle: {'color': 0xFFE3F6FF, 'tgrad': 0xFF7DD3FC, 'glow': true},
      extra: [
        _emoji('❄️', 34, 200, 46, motion: 'spin', speed: 0.3),
        _emoji('❄️', 322, 206, 38, motion: 'spin', speed: 0.4),
      ],
    ),
  ),
  ProfileTemplate(
    'royal',
    'Royal',
    '👑',
    'Schwarz-Gold mit Krone, Gold-Rahmen und Hall of Fame',
    () => _base(
      bg: 'gradient',
      c1: 0xFF140D00,
      c2: 0xFF4D3800,
      tint: 0xFFFFC107,
      frame1: 'gold',
      frame2: 'gold',
      avatarAura: 'glow',
      avatarAuraColor: 0xFFFFD54F,
      avatarAuraStrength: 1.3,
      trophyAura: 'glow',
      trophyAuraColor: 0xFFFFD54F,
      title: 'Hall of Fame',
      titleStyle: {'color': 0xFFFFE082, 'tgrad': 0xFFFFB300, 'font': 'serif', 'italic': true},
      extra: [_emoji('👑', 222, 8, 62, motion: 'float', rot: 0.35)],
    ),
  ),
  ProfileTemplate(
    'gamer',
    'Gamer',
    '🎮',
    'Regenbogen-Rahmen, Pixel-Schrift und hüpfende Controller',
    () => _base(
      bg: 'gradient',
      c1: 0xFF0B0B12,
      c2: 0xFF14302A,
      frame1: 'rainbow',
      frame2: 'electric',
      frameColor2: 0xFF39FF14,
      avatarAura: 'rainbow',
      ringAura: 'neon',
      ringAuraColor: 0xFF39FF14,
      trophyAura: 'sparkle',
      trophyAuraColor: 0xFFFFD54F,
      title: 'PLAYER 1',
      titleStyle: {'color': 0xFF39FF14, 'font': 'mono', 'outline': true, 'outlineColor': 0xFF000000, 'spacing': 2.0},
      extra: [
        _emoji('🎮', 302, 196, 62, motion: 'bounce'),
        _emoji('👾', 34, 202, 50, motion: 'tilt'),
      ],
    ),
  ),
  ProfileTemplate(
    'pastel',
    'Pastell',
    '🌸',
    'Weiche Pastellfarben, Blüten und ein Schmetterling',
    () => _base(
      bg: 'gradient',
      c1: 0xFFD681B5,
      c2: 0xFF7FA6E8,
      tint: 0xFFFFC0E0,
      frame1: 'stardust',
      frameColor1: 0xFFFFFFFF,
      avatarAura: 'glow',
      avatarAuraColor: 0xFFFFB3D9,
      ringAura: 'glow',
      ringAuraColor: 0xFFB3E5FC,
      title: 'Mein Schuljahr 🌸',
      titleStyle: {'color': 0xFFFFFFFF, 'shadow': true},
      behind: [
        _blob(230, 110, 160, 0xFFFFD1E8, 0xFFD681B5, opacity: 0.5),
        _blob(0, 330, 140, 0xFFC7E3FF, 0xFF7FA6E8, opacity: 0.5),
      ],
      extra: [
        _emoji('🌸', 32, 200, 48, motion: 'float'),
        _emoji('🦋', 316, 194, 56, motion: 'swing'),
      ],
    ),
  ),
  ProfileTemplate(
    'minimal',
    'Minimal',
    '◻️',
    'Ohne Glasflächen und Effekte: nur das Wichtigste',
    () => _base(
      panels: false,
      title: 'Schuljahr',
      titleStyle: {'bold': false, 'font': 'narrow', 'spacing': 0.5},
      extra: [
        PItem(
          id: _id(),
          kind: 'shape',
          x: 30,
          y: 290,
          w: 340,
          h: 2,
          opacity: 0.35,
          p: {'color': 0xFFFFFFFF, 'radius': 1},
        ),
      ],
    ),
  ),
  ProfileTemplate(
    'stats',
    'Statistik-Profi',
    '📊',
    'Alle Zahlen auf einen Blick: Kacheln und Diagramme',
    _statsTemplate,
  ),
  // ---------------- Saison ----------------
  ProfileTemplate(
    'winter',
    'Winterzauber',
    '⛄',
    'Eisblau mit Schnee-Aura, Eis-Rahmen und Schneemann',
    () => _base(
      bg: 'gradient',
      c1: 0xFF0B1E3A,
      c2: 0xFF6FA8DC,
      tint: 0xFFB3E5FC,
      frame1: 'ice',
      frame2: 'stardust',
      frameColor2: 0xFFFFFFFF,
      avatarAura: 'snow',
      avatarAuraColor: 0xFFFFFFFF,
      avatarAuraStrength: 1.2,
      ringAura: 'snow',
      trophyAura: 'snow',
      title: 'Winterzauber ❄️',
      titleStyle: {'color': 0xFFFFFFFF, 'tgrad': 0xFFB3E5FC, 'glow': true},
      extra: [
        _emoji('⛄', 30, 196, 58, motion: 'swing'),
        _emoji('❄️', 322, 204, 42, motion: 'spin', speed: 0.3),
      ],
    ),
    months: [12, 1, 2],
  ),
  ProfileTemplate(
    'xmas',
    'Weihnachten',
    '🎄',
    'Tannengrün und Rot, goldene Rahmen, Christbaum und Geschenke',
    () => _base(
      bg: 'gradient',
      c1: 0xFF0B3D1E,
      c2: 0xFF8B1A1A,
      tint: 0xFFFFD54F,
      frame1: 'gold',
      frame2: 'gold',
      avatarAura: 'sparkle',
      avatarAuraColor: 0xFFFFD54F,
      ringAura: 'snow',
      trophyAura: 'glow',
      trophyAuraColor: 0xFFFFD54F,
      title: 'Frohe Weihnachten',
      titleStyle: {'color': 0xFFFFF3C4, 'tgrad': 0xFFFFB300, 'font': 'serif', 'glow': true},
      extra: [
        _emoji('🎄', 28, 190, 62, motion: 'pulse', speed: 0.6),
        _emoji('🎁', 318, 200, 50, motion: 'bounce'),
        _emoji('⭐', 222, 10, 46, motion: 'spin', speed: 0.25),
      ],
    ),
    months: [12],
  ),
  ProfileTemplate(
    'halloween',
    'Halloween',
    '🎃',
    'Kürbis-Orange, Feuer-Aura, Geist und Fledermaus',
    () => _base(
      bg: 'gradient',
      c1: 0xFF0E0700,
      c2: 0xFF4A1A00,
      tint: 0xFFFF6D00,
      frame1: 'fire',
      frame2: 'lava',
      avatarAura: 'fire',
      ringAura: 'pulse',
      ringAuraColor: 0xFFFF6D00,
      title: 'Süßes oder Saures',
      titleStyle: {'color': 0xFFFFB74D, 'outline': true, 'outlineColor': 0xFF000000, 'glow': true},
      extra: [
        _emoji('🎃', 28, 196, 58, motion: 'heartbeat'),
        _emoji('👻', 318, 196, 52, motion: 'float'),
        _emoji('🦇', 236, 16, 40, motion: 'swing', speed: 1.4),
      ],
    ),
    months: [10],
  ),
  ProfileTemplate(
    'spring',
    'Frühling',
    '🌷',
    'Frisches Grün und Rosa, Blüten-Aura und Biene',
    () => _base(
      bg: 'gradient',
      c1: 0xFF3E8E5E,
      c2: 0xFFE58FB5,
      tint: 0xFFFFD1E8,
      frame1: 'stardust',
      frameColor1: 0xFFFFFFFF,
      avatarAura: 'blossom',
      avatarAuraColor: 0xFFFFB7D5,
      ringAura: 'blossom',
      title: 'Frühlingsgefühle 🌷',
      titleStyle: {'color': 0xFFFFFFFF, 'shadow': true},
      extra: [
        _emoji('🌷', 30, 198, 50, motion: 'swing'),
        _emoji('🐝', 318, 196, 48, motion: 'float', speed: 1.6),
      ],
    ),
    months: [3, 4, 5],
  ),
  ProfileTemplate(
    'summer',
    'Sommer',
    '☀️',
    'Sonnenuntergang und Meer, warmes Leuchten und Palmen',
    () => _base(
      bg: 'gradient',
      c1: 0xFFFF8A3D,
      c2: 0xFF1FA2D6,
      tint: 0xFFFFE082,
      frame1: 'aurora',
      avatarAura: 'glow',
      avatarAuraColor: 0xFFFFD54F,
      avatarAuraStrength: 1.3,
      ringAura: 'glow',
      ringAuraColor: 0xFFFFD54F,
      title: 'Sommer, Sonne, IndY',
      titleStyle: {'color': 0xFFFFFFFF, 'shadow': true, 'bold': true},
      extra: [
        _emoji('☀️', 228, 6, 56, motion: 'spin', speed: 0.15),
        _emoji('🌴', 28, 192, 56, motion: 'swing', speed: 0.7),
        _emoji('🍦', 320, 200, 46, motion: 'bounce'),
      ],
    ),
    months: [6, 7, 8],
  ),
];

// ---------------------------------------------------------------------------
//  Performance-Vorlagen: fuer schwache Handys. Ruhiger Verlauf, keine Auren, keine
//  animierten Rahmen oder Emojis, nur ein sparsamer Effekt ueber dem Bildschirm.
// ---------------------------------------------------------------------------

PLayout _affen({
  required int c1,
  required int c2,
  required String fx,
  required String title,
  int? tint,
  List<PItem> extra = const [],
}) {
  final l = _base(
    bg: 'gradient',
    c1: c1,
    c2: c2,
    tint: tint,
    title: title,
    titleStyle: const {'color': 0xFFFFFFFF, 'shadow': true},
    extra: extra,
  );
  l.screenFx = fx;
  return l;
}

final affenTemplates = <ProfileTemplate>[
  ProfileTemplate(
    'a_snow',
    'Winterruhe',
    '❄️',
    'Nachtblau, ruhiges Glas und leiser Schneefall',
    () => _affen(
      c1: 0xFF0D1B2A,
      c2: 0xFF415A77,
      fx: 'snow',
      title: 'Winterruhe',
      tint: 0xFFE3F2FD,
      extra: [_emoji('⛄', 30, 196, 50)],
    ),
    months: [12, 1, 2],
  ),
  ProfileTemplate(
    'a_xmas',
    'Stille Nacht',
    '🎄',
    'Tannengrün und Rot mit Schnee – ohne Leuchten und Rahmen',
    () => _affen(
      c1: 0xFF0B3D1E,
      c2: 0xFF5C1010,
      fx: 'snow',
      title: 'Frohe Weihnachten',
      tint: 0xFFFFE082,
      extra: [_emoji('🎄', 28, 192, 56), _emoji('🎁', 320, 202, 46)],
    ),
    months: [12],
  ),
  ProfileTemplate(
    'a_rain',
    'Regentag',
    '🌧️',
    'Graublau mit feinem Regen',
    () => _affen(c1: 0xFF232526, c2: 0xFF414345, fx: 'rain', title: 'Regentag', extra: [_emoji('☔', 318, 198, 48)]),
    months: [10, 11],
  ),
  ProfileTemplate(
    'a_stars',
    'Sternennacht',
    '🌌',
    'Tiefes Violett, funkelnde Sterne',
    () => _affen(c1: 0xFF0F0C29, c2: 0xFF302B63, fx: 'stars', title: 'Sternennacht', tint: 0xFFD1C4E9),
  ),
  ProfileTemplate(
    'a_party',
    'Konfetti',
    '🎉',
    'Bunter Verlauf, ein bisschen Konfetti',
    () => _affen(
      c1: 0xFF614385,
      c2: 0xFF516395,
      fx: 'confetti',
      title: 'Party-Modus',
      extra: [_emoji('🥳', 318, 198, 48)],
    ),
  ),
  ProfileTemplate('a_plain', 'Schlicht', '⚪', 'Hintergrund der App, gar keine Effekte', () {
    final l = PLayout.defaults();
    l.screenFx = '';
    return l;
  }),
];

/// Performance-Vorlagen mit Saison zuerst.
List<ProfileTemplate> sortedAffenTemplates() {
  final season = affenTemplates.where((t) => t.inSeason).toList();
  final rest = affenTemplates.where((t) => !t.inSeason).toList();
  return [...season, ...rest];
}

PLayout _statsTemplate() {
  final l = PLayout(
    items: [
      PItem(id: 'deco1', kind: 'glass', x: 10, y: 8, w: 380, h: 268, p: {'radius': 40}),
      PLayout.defaultItem('avatar', 136, 26),
      PLayout.defaultItem('name', 70, 166),
      PLayout.defaultItem('settings', 336, 22),
      PLayout.defaultItem('editbtn', 18, 22),
      PItem(id: 'deco2', kind: 'glass', x: 10, y: 290, w: 380, h: 1362, p: {'radius': 40}),
      PItem(
        id: 'title',
        kind: 'text',
        x: 30,
        y: 306,
        w: 240,
        h: 34,
        p: {'text': 'Meine Zahlen', 'bold': true, 'align': 'left'},
      ),
      PLayout.defaultItem('refresh', 340, 304),
      _stat('hours', 22, 352),
      _stat('quote', 208, 352),
      _stat('streak', 22, 472),
      _stat('teachers', 208, 472),
      _stat('favTeacher', 22, 592),
      _stat('favSubject', 208, 592),
      _stat('byMonth', 22, 712, style: 'chart', w: 356),
      _stat('byWeekday', 22, 924, style: 'chart', w: 356),
      PLayout.defaultItem('trophies', 24, 1136),
      PLayout.defaultItem('challenges', 24, 1232),
      PLayout.defaultItem('wrapped', 24, 1412),
      PLayout.defaultItem('missing', 24, 1508),
      PLayout.defaultItem('legend', 24, 1580),
    ],
  );
  return l;
}

// ---------------------------------------------------------------------------
//  Eigene Vorlagen (gespeicherte Profile)
// ---------------------------------------------------------------------------

class UserPreset {
  final String name;
  final String json;
  const UserPreset(this.name, this.json);
  PLayout get layout => PLayout.decode(json);
  Map<String, dynamic> toJson() => {'name': name, 'layout': json};
}

Future<List<UserPreset>> loadUserPresets() async {
  final p = await SharedPreferences.getInstance();
  try {
    final list = jsonDecode(p.getString('profilePresets') ?? '[]') as List;
    return [
      for (final e in list)
        if (e is Map && e['layout'] is String) UserPreset('${e['name'] ?? 'Vorlage'}', e['layout'] as String),
    ];
  } catch (_) {
    return [];
  }
}

Future<void> saveUserPresets(List<UserPreset> list) async {
  final p = await SharedPreferences.getInstance();
  await p.setString('profilePresets', jsonEncode([for (final u in list) u.toJson()]));
}

/// Dateien (Fotos, Hintergrund), auf die ein Profil verweist.
Set<String> layoutFiles(PLayout l) => {
  if (l.bgPath != null) l.bgPath!,
  for (final i in l.items)
    if (i.kind == 'photo' && i.p['path'] is String) i.p['path'] as String,
};

// ---------------------------------------------------------------------------
//  Looks teilen: als Code (und QR) ohne eigene Fotos
// ---------------------------------------------------------------------------

const _codePrefix = 'LINDY1:';

/// Profil als kurzer Code zum Teilen. Fotos und Hintergrundbilder bleiben auf dem Handy.
String presetCode(PLayout l) {
  final c = PLayout.decode(l.encode());
  c.items.removeWhere((i) => i.kind == 'photo');
  if (c.bgMode == 'image') {
    c.bgMode = 'app';
    c.bgPath = null;
  }
  return _codePrefix + base64Url.encode(gzip.encode(utf8.encode(c.encode()))).replaceAll('=', '');
}

/// Code wieder in ein Profil verwandeln (null = ungueltig).
PLayout? decodePresetCode(String raw) {
  var t = raw.trim().replaceAll(RegExp(r'\s'), '');
  final i = t.indexOf(_codePrefix);
  if (i < 0) return null;
  t = t.substring(i + _codePrefix.length);
  while (t.length % 4 != 0) {
    t += '=';
  }
  try {
    final json = utf8.decode(gzip.decode(base64Url.decode(t)));
    final m = jsonDecode(json);
    if (m is! Map || m['items'] is! List) return null;
    return PLayout.decode(json);
  } catch (_) {
    return null;
  }
}
