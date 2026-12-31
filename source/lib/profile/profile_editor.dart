import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' hide Text;

import '../editor/crop_editor.dart';
import '../editor/editor_ui.dart';
import '../settings.dart';
import '../ui/ui.dart';

import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../fun/share_util.dart';
import 'achievements.dart';
import 'frame.dart';
import 'motion.dart';
import 'profile_canvas.dart';
import 'profile_model.dart';
import 'shapes.dart';
import 'stats.dart';
import 'templates.dart';
import '../i18n.dart';

/// Farben zur Auswahl in allen Farbreihen.
const _swatches = <int>[
  0xFFFFFFFF,
  0xFF111111,
  0xFFFF375F,
  0xFFFF453A,
  0xFFFF9F0A,
  0xFFFFD60A,
  0xFF30D158,
  0xFF64D2FF,
  0xFF0A84FF,
  0xFF5E5CE6,
  0xFFBF5AF2,
  0xFFAC8E68,
];

const _emojis = [
  '⭐',
  '🔥',
  '✨',
  '💫',
  '🌙',
  '☀️',
  '🌈',
  '⚡',
  '❤️',
  '💜',
  '💙',
  '💚',
  '🎧',
  '🎮',
  '📚',
  '✏️',
  '🎨',
  '⚽',
  '🏀',
  '🎸',
  '🚀',
  '🌸',
  '🍀',
  '🦋',
  '😎',
  '🤓',
  '😂',
  '🥳',
  '😴',
  '🤯',
  '👑',
  '💎',
  '🎯',
  '🏆',
  '🐱',
  '🐶',
];

/// Profil-Editor: alles frei verschieben, skalieren, drehen; eigene Elemente; Auren; Hintergrund.
class ProfileEditor extends StatefulWidget {
  final PLayout initial;
  final BuiltInBuilder builtIn;

  /// Liefert die Erfolge (fuer Abzeichen); ohne Statistik nur die Profil-Erfolge.
  final List<Achievement> Function(PLayout layout)? achievements;
  const ProfileEditor({super.key, required this.initial, required this.builtIn, this.achievements});
  @override
  State<ProfileEditor> createState() => _ProfileEditorState();
}

class _ProfileEditorState extends State<ProfileEditor> {
  late PLayout _l = widget.initial.copy();
  late final String _saved = widget.initial.encode();
  String? _sel;
  bool _grid = false, _info = true, _guideX = false;
  final _undo = <String>[], _redo = <String>[];
  final _canvasKey = GlobalKey();
  final _scroll = ScrollController();
  final _newFiles = <String>{};
  Set<String> _presetFiles = {}; // Fotos, die eigene Vorlagen noch brauchen
  double _s = 1; // Pixel pro Einheit
  double _padTop = 80; // Abstand der Leinwand vom oberen Rand des Scrollbereichs

  // ---- laufende Geste ----
  final Map<int, Offset> _pts = {};
  String? _gId;
  String _gMode = 'move';
  PItem? _gStart;
  Offset _gFocal = Offset.zero;
  double _gDist = 1, _gAngle = 0, _gAngleCenter = 0;
  Offset _gCenter = Offset.zero;
  bool _gChanged = false, _gWasSelected = false;

  @override
  void initState() {
    super.initState();
    loadUserPresets().then((list) {
      if (mounted) _presetFiles = {for (final u in list) ...layoutFiles(u.layout)};
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  bool get _dirty => _l.encode() != _saved;
  PItem? get _selItem => _l.byId(_sel);

  // ===================== Rueckgaengig =====================

  void _snapshot() {
    _undo.add(_l.encode());
    if (_undo.length > 80) _undo.removeAt(0);
    _redo.clear();
  }

  void _doUndo() {
    if (_undo.isEmpty) return;
    Haptic.select();
    _redo.add(_l.encode());
    setState(() {
      _l = PLayout.decode(_undo.removeLast());
      if (_l.byId(_sel) == null) _sel = null;
    });
  }

  void _doRedo() {
    if (_redo.isEmpty) return;
    Haptic.select();
    _undo.add(_l.encode());
    setState(() {
      _l = PLayout.decode(_redo.removeLast());
      if (_l.byId(_sel) == null) _sel = null;
    });
  }

  /// Aenderung mit Rueckgaengig-Punkt.
  void _change(VoidCallback f) {
    _snapshot();
    setState(f);
  }

  // ===================== Gesten =====================

  void _itemDown(String id, PointerDownEvent e, String mode) {
    if (_gId != null) {
      _addPointer(e);
      return;
    }
    _snapshot();
    _gChanged = false;
    _gWasSelected = _sel == id && mode == 'move';
    _gId = id;
    _gMode = mode;
    _pts[e.pointer] = e.position;
    _rebase();
    if (_sel != id) Haptic.select();
    setState(() => _sel = id);
  }

  void _addPointer(PointerDownEvent e) {
    if (_gId == null || _pts.containsKey(e.pointer)) return;
    _pts[e.pointer] = e.position;
    _gMode = 'move'; // zwei Finger: verschieben + skalieren + drehen
    _rebase();
  }

  /// Ausgangswerte neu setzen (Beginn oder ein Finger mehr/weniger).
  void _rebase() {
    final it = _l.byId(_gId);
    if (it == null) return;
    _gStart = it.copy();
    final ps = _pts.values.toList();
    if (ps.length >= 2) {
      _gFocal = (ps[0] + ps[1]) / 2;
      _gDist = math.max(1.0, (ps[0] - ps[1]).distance);
      _gAngle = (ps[1] - ps[0]).direction;
    } else if (ps.isNotEmpty) {
      _gFocal = ps[0];
    }
    final box = _canvasKey.currentContext?.findRenderObject() as RenderBox?;
    if (box != null) _gCenter = box.localToGlobal(Offset(it.cx * _s, it.cy * _s));
    _gAngleCenter = ps.isEmpty ? 0 : (ps[0] - _gCenter).direction;
  }

  void _move(PointerMoveEvent e) {
    if (_gId == null || !_pts.containsKey(e.pointer)) return;
    _pts[e.pointer] = e.position;
    final it = _l.byId(_gId), st = _gStart;
    if (it == null || st == null) return;
    final ps = _pts.values.toList();
    final keep = !(kindInfo[it.kind]?.fill ?? true) && it.kind != 'text';
    var guide = false;
    if (ps.length >= 2) {
      final focal = (ps[0] + ps[1]) / 2;
      final k = ((ps[0] - ps[1]).distance / _gDist).clamp(0.08, 12.0);
      it.w = (st.w * k).clamp(16.0, 2400.0);
      it.h = (st.h * k).clamp(16.0, 4000.0);
      it.rot = _snapRot(st.rot + ((ps[1] - ps[0]).direction - _gAngle));
      final d = (focal - _gFocal) / _s;
      it.setCenter(st.cx + d.dx, st.cy + d.dy);
    } else if (_gMode == 'move') {
      final d = (ps[0] - _gFocal) / _s;
      var nx = st.cx + d.dx, ny = st.cy + d.dy;
      if (_grid) {
        nx = (nx / 8).round() * 8.0;
        ny = (ny / 8).round() * 8.0;
      }
      if ((nx - kCanvasUnits / 2).abs() < 4) {
        nx = kCanvasUnits / 2; // an der Mitte einrasten
        guide = true;
      }
      it.setCenter(nx, ny);
    } else if (_gMode == 'resize') {
      final d = (ps[0] - _gFocal) / _s;
      final c = math.cos(-st.rot), sn = math.sin(-st.rot);
      final lx = d.dx * c - d.dy * sn, ly = d.dx * sn + d.dy * c; // in Richtung des gedrehten Elements
      var nw = st.w + 2 * lx, nh = st.h + 2 * ly;
      if (keep) {
        final k = (nw / st.w + nh / st.h) / 2;
        nw = st.w * k;
        nh = st.h * k;
      }
      if (_grid) {
        nw = (nw / 8).round() * 8.0;
        nh = (nh / 8).round() * 8.0;
      }
      it.w = nw.clamp(16.0, 2400.0);
      it.h = nh.clamp(16.0, 4000.0);
      it.setCenter(st.cx, st.cy);
    } else if (_gMode == 'rotate') {
      final a = (ps[0] - _gCenter).direction;
      it.rot = _snapRot(st.rot + (a - _gAngleCenter));
    }
    // Mitte bleibt auf der Leinwand
    it.setCenter(it.cx.clamp(0.0, kCanvasUnits), math.max(0.0, it.cy));
    _gChanged = true;
    setState(() => _guideX = guide);
  }

  void _up(PointerEvent e) {
    if (!_pts.containsKey(e.pointer)) return;
    _pts.remove(e.pointer);
    if (_pts.isNotEmpty) {
      _rebase();
      return;
    }
    final id = _gId;
    if (!_gChanged) {
      if (_undo.isNotEmpty) _undo.removeLast(); // nichts veraendert
      // zweites Antippen eines ausgewaehlten Elements: Stil oeffnen
      if (_gWasSelected && _gMode == 'move' && id != null && e is PointerUpEvent) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _styleSheet());
      }
    }
    setState(() {
      _gId = null;
      _gStart = null;
      _guideX = false;
    });
  }

  double _snapRot(double r) {
    // auf (-pi, pi] bringen, nahe 15-Grad-Schritten einrasten
    var a = r % (2 * math.pi);
    if (a > math.pi) a -= 2 * math.pi;
    final step = math.pi / 12;
    final n = (a / step).roundToDouble() * step;
    return (a - n).abs() < math.pi / 60 ? n : a;
  }

  // ===================== Aktionen =====================

  void _toFront() => _change(() {
    final it = _selItem!;
    _l.items
      ..remove(it)
      ..add(it);
  });

  void _toBack() => _change(() {
    final it = _selItem!;
    _l.items
      ..remove(it)
      ..insert(0, it);
  });

  void _duplicate() {
    final it = _selItem;
    if (it == null || it.kind == 'settings') return;
    final c = it.copy()
      ..id = PItem.newId()
      ..x = it.x + 16
      ..y = it.y + 16;
    _change(() {
      _l.items.add(c);
      _sel = c.id;
    });
  }

  void _delete() {
    final it = _selItem;
    if (it == null || !(kindInfo[it.kind]?.deletable ?? true)) return;
    Haptic.tap();
    _change(() {
      _l.items.remove(it);
      _sel = null;
    });
  }

  /// Mitte des sichtbaren Bereichs in Einheiten (fuer neue Elemente).
  Offset _viewCenter() {
    final vh = MediaQuery.sizeOf(context).height;
    final off = _scroll.hasClients ? _scroll.offset : 0.0;
    return Offset(kCanvasUnits / 2, math.max(60.0, (off + vh * 0.45 - _padTop) / _s));
  }

  void _addItem(PItem it) {
    final c = _viewCenter();
    it.setCenter(c.dx, c.dy);
    _change(() {
      _l.items.add(it);
      _sel = it.id;
    });
    Haptic.ok();
  }

  Future<double> _aspect(String path) async {
    try {
      final buf = await ui.ImmutableBuffer.fromUint8List(await File(path).readAsBytes());
      final d = await ui.ImageDescriptor.encoded(buf);
      final a = d.height / math.max(1, d.width);
      d.dispose();
      buf.dispose();
      return a.clamp(0.25, 4.0).toDouble();
    } catch (_) {
      return 1;
    }
  }

  Future<String?> _pickPhoto() async {
    final path = await SettingsScope.of(context).importImage('pphoto');
    if (path != null) _newFiles.add(path);
    return path;
  }

  Future<void> _add(String kind) async {
    final info = kindInfo[kind]!;
    final it = PItem(id: PItem.newId(), kind: kind, x: 0, y: 0, w: info.w, h: info.h);
    switch (kind) {
      case 'photo':
        final path = await _pickPhoto();
        if (path == null || !mounted) return;
        final a = await _aspect(path);
        it.p = {'path': path, 'radius': 24};
        it.w = 200;
        it.h = 200 * a;
        break;
      case 'text':
        it.p = {'text': 'Dein Text', 'bold': true, 'align': 'center'};
        break;
      case 'emoji':
        final e = await _pickEmoji();
        if (e == null || !mounted) return;
        it.p = {'e': e};
        break;
      case 'glass':
        it.p = {'radius': 32};
        break;
      case 'shape':
        it.p = {'radius': 30, 'color': accent.toARGB32(), 'grad': true};
        break;
    }
    if (!mounted) return;
    if (kind == 'glass' || kind == 'shape' || kind == 'photo') {
      final f = await pickFrame(context, title: 'Animierten Rahmen dazu?');
      if (f != null && f != 'none') it.p['frame'] = f;
      if (!mounted) return;
    }
    _addItem(it);
    if (kind == 'text') WidgetsBinding.instance.addPostFrameCallback((_) => _styleSheet());
  }

  Future<void> _addSheet() async {
    final missing = [
      for (final k in builtInKinds)
        if (!_l.has(k)) k,
    ];
    final r = await showGlassSheet<String>(
      context,
      Builder(
        builder: (ctx) {
          Widget tile(String kind, IconData icon, String label) => Expanded(
            child: Pressable(
              onTap: () => Navigator.pop(ctx, kind),
              child: Container(
                margin: const EdgeInsets.all(5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: ShapeDecoration(
                  color: accent.withValues(alpha: 0.16),
                  shape: RoundedSuperellipseBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(color: accent.withValues(alpha: 0.45)),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(icon, color: accent, size: 28),
                    const SizedBox(height: 6),
                    Text(label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                  ],
                ),
              ),
            ),
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  tile('photo', AppIcons.photo, 'Foto'),
                  tile('text', AppIcons.text, 'Text'),
                  tile('emoji', AppIcons.emoji, 'Emoji'),
                ],
              ),
              Row(
                children: [
                  tile('glass', AppIcons.square, 'Glasfläche'),
                  tile('shape', AppIcons.shape, 'Farbfläche'),
                  tile('stat', AppIcons.sliders, 'Statistik'),
                ],
              ),
              Row(
                children: [
                  tile('badge', AppIcons.trophy, 'Abzeichen'),
                  tile('trophies', AppIcons.star, 'Erfolge'),
                  tile('templates', AppIcons.templates, 'Vorlage'),
                ],
              ),
              if (missing.isNotEmpty) ...[
                const SizedBox(height: 14),
                const Text(
                  'Profil-Elemente wieder einfügen',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final k in missing)
                      GlassChip(label: kindInfo[k]!.name, icon: AppIcons.plus, onTap: () => Navigator.pop(ctx, k)),
                  ],
                ),
              ],
            ],
          );
        },
      ),
      title: 'Hinzufügen',
    );
    if (r == null || !mounted) return;
    if (r == 'templates') {
      await _templatesSheet();
    } else if (r == 'badge') {
      final id = await _pickBadge();
      if (id == null || !mounted) return;
      _addItem(PItem(id: PItem.newId(), kind: 'badge', x: 0, y: 0, w: 110, h: 140, p: {'a': id}));
    } else if (r == 'stat') {
      final id = await _pickStat();
      if (id == null || !mounted) return;
      final m = metricById(id);
      final it = PItem(id: PItem.newId(), kind: 'stat', x: 0, y: 0, w: 1, h: 1, p: {'m': id, 'style': defaultStyle(m)});
      final nat = naturalOf(it);
      it.w = nat.w;
      it.h = nat.h;
      _addItem(it);
      if (id == 'custom' || id == 'goal' || id == 'forecast')
        WidgetsBinding.instance.addPostFrameCallback((_) => _styleSheet());
    } else if (kindInfo[r]!.builtIn) {
      final it = PLayout.defaultItem(r, 0, 0)..id = PItem.newId();
      _addItem(it);
    } else {
      await _add(r);
    }
  }

  Future<String?> _pickEmoji() {
    final ctrl = TextEditingController();
    return showGlassSheet<String>(
      context,
      Builder(
        builder: (ctx) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Wrap(
              spacing: 6,
              runSpacing: 6,
              alignment: WrapAlignment.center,
              children: [
                for (final e in _emojis)
                  Pressable(
                    onTap: () => Navigator.pop(ctx, e),
                    child: SizedBox(
                      width: 46,
                      height: 46,
                      child: Center(child: Text(e, style: const TextStyle(fontSize: 30))),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: GlassField(controller: ctrl, hint: 'Oder eigenes Emoji / Zeichen'),
                ),
                const SizedBox(width: 8),
                GlassIconButton(
                  icon: AppIcons.check,
                  onTap: () {
                    final t = ctrl.text.trim();
                    if (t.isNotEmpty) Navigator.pop(ctx, t.characters.take(4).toString());
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      title: 'Emoji wählen',
    ).whenComplete(ctrl.dispose);
  }

  // ===================== Stil-Fenster =====================

  Future<void> _styleSheet() async {
    final id = _sel;
    final start = _l.byId(id);
    if (start == null || !mounted) return;
    _snapshot();
    final before = _undo.last;
    final textCtrl = TextEditingController(text: '${start.p['text'] ?? ''}');
    final statCtrls = (
      label: TextEditingController(text: '${start.p['label'] ?? ''}'),
      value: TextEditingController(text: '${start.p['value'] ?? ''}'),
      goal: TextEditingController(text: start.p['goal'] is num ? '${(start.p['goal'] as num).round()}' : ''),
    );
    await showGlassSheet<void>(
      context,
      StatefulBuilder(
        builder: (ctx, setSheet) {
          final it = _l.byId(id);
          if (it == null) return const SizedBox.shrink();
          void up(VoidCallback f) {
            setState(f);
            setSheet(() {});
          }

          final on = Theme.of(ctx).colorScheme.onSurface;
          Widget label(String t) => Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              t.toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
                color: on.withValues(alpha: 0.6),
              ),
            ),
          );
          Widget slider(String name, double v, double min, double max, ValueChanged<double> f, String shown) => Row(
            children: [
              SizedBox(
                width: 92,
                child: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
              ),
              Expanded(
                child: GlassSlider(value: v.clamp(min, max).toDouble(), min: min, max: max, onChanged: f),
              ),
              SizedBox(width: 50, child: Text(shown, textAlign: TextAlign.right)),
            ],
          );

          final kind = it.kind;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ---- Art-spezifisch ----
              if (kind == 'text') ...[
                GlassField(
                  controller: textCtrl,
                  hint: 'Text',
                  maxLines: 4,
                  onChanged: (v) => up(() => it.p['text'] = v.isEmpty ? ' ' : v),
                ),
                label('Schrift'),
                GlassSegments(
                  labels: const ['Standard', 'Serif', 'Mono', 'Schmal'],
                  index: const ['std', 'serif', 'mono', 'narrow'].indexOf('${it.p['font'] ?? 'std'}').clamp(0, 3),
                  onChanged: (i) => up(() => it.p['font'] = const ['std', 'serif', 'mono', 'narrow'][i]),
                ),
                const SizedBox(height: 10),
                GlassSegments(
                  labels: const ['Links', 'Mitte', 'Rechts'],
                  index: const ['left', 'center', 'right'].indexOf('${it.p['align'] ?? 'center'}').clamp(0, 2),
                  onChanged: (i) => up(() => it.p['align'] = const ['left', 'center', 'right'][i]),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Fett',
                      selected: it.p['bold'] != false,
                      onTap: () => up(() => it.p['bold'] = it.p['bold'] == false),
                    ),
                    GlassChip(
                      label: 'Kursiv',
                      selected: it.p['italic'] == true,
                      onTap: () => up(() => it.p['italic'] = it.p['italic'] != true),
                    ),
                    GlassChip(
                      label: 'Leuchten',
                      selected: it.p['glow'] == true,
                      onTap: () => up(() => it.p['glow'] = it.p['glow'] != true),
                    ),
                  ],
                ),
                label('Textfarbe'),
                _ColorPick(
                  value: (it.p['color'] as num?)?.toInt(),
                  noneLabel: 'Standard',
                  onChanged: (c) => up(() => c == null ? it.p.remove('color') : it.p['color'] = c),
                ),
                label('Farbverlauf (zweite Farbe)'),
                _ColorPick(
                  value: (it.p['tgrad'] as num?)?.toInt(),
                  noneLabel: 'Kein Verlauf',
                  onChanged: (c) => up(() => c == null ? it.p.remove('tgrad') : it.p['tgrad'] = c),
                ),
                label('Effekte'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Kontur',
                      selected: it.p['outline'] == true,
                      onTap: () => up(() => it.p['outline'] = it.p['outline'] != true),
                    ),
                    GlassChip(
                      label: 'Hintergrund',
                      selected: it.p['pill'] == true,
                      onTap: () => up(() => it.p['pill'] = it.p['pill'] != true),
                    ),
                  ],
                ),
                if (it.p['outline'] == true) ...[
                  label('Konturfarbe'),
                  _ColorPick(
                    value: (it.p['outlineColor'] as num?)?.toInt(),
                    noneLabel: 'Automatisch',
                    onChanged: (c) => up(() => c == null ? it.p.remove('outlineColor') : it.p['outlineColor'] = c),
                  ),
                ],
                if (it.p['pill'] == true) ...[
                  label('Hintergrundfarbe'),
                  _ColorPick(
                    value: (it.p['pillColor'] as num?)?.toInt(),
                    noneLabel: 'Dunkel',
                    onChanged: (c) => up(() => c == null ? it.p.remove('pillColor') : it.p['pillColor'] = c),
                  ),
                ],
                const SizedBox(height: 6),
                slider(
                  'Abstand',
                  (it.p['spacing'] as num?)?.toDouble() ?? -0.5,
                  -3,
                  12,
                  (v) => up(() => it.p['spacing'] = (v * 2).round() / 2),
                  '${(it.p['spacing'] as num?) ?? -0.5}',
                ),
              ],
              if (kind == 'stat') ..._statOptions(ctx, it, up, label, statCtrls),
              if (kind == 'badge') ...[
                _PickButton(
                  icon: AppIcons.trophy,
                  text: _badgeTitle('${it.p['a'] ?? ''}'),
                  onTap: () async {
                    final id = await _pickBadge(ctx);
                    if (id != null) up(() => it.p['a'] = id);
                  },
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Titel zeigen',
                      selected: it.p['title'] != false,
                      onTap: () => up(() => it.p['title'] = it.p['title'] == false),
                    ),
                  ],
                ),
              ],
              if (kind == 'emoji')
                GlassButton(
                  label: 'Emoji ändern',
                  icon: AppIcons.emoji,
                  onPressed: () async {
                    final e = await _pickEmoji();
                    if (e != null) up(() => it.p['e'] = e);
                  },
                ),
              if (kind == 'photo') ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Foto ändern',
                      icon: AppIcons.photo,
                      onTap: () async {
                        final p = await _pickPhoto();
                        if (p == null) return;
                        final a = await _aspect(p);
                        up(() {
                          it.p['path'] = p;
                          it.p.remove('zoom');
                          it.p.remove('ax');
                          it.p.remove('ay');
                          it.h = it.w * a;
                        });
                      },
                    ),
                    GlassChip(
                      label: 'Ausschnitt',
                      icon: AppIcons.resize,
                      onTap: () async {
                        final p = it.p['path'] as String?;
                        if (p == null) return;
                        final r = await _cropFor(p, it);
                        if (r != null) {
                          up(() {
                            it.p['zoom'] = r.zoom;
                            it.p['ax'] = r.ax;
                            it.p['ay'] = r.ay;
                          });
                        }
                      },
                    ),
                    GlassChip(
                      label: 'Rahmen',
                      selected: it.p['border'] == true,
                      onTap: () => up(() => it.p['border'] = it.p['border'] != true),
                    ),
                  ],
                ),
                if (it.p['border'] == true) ...[
                  label('Rahmenfarbe'),
                  _ColorPick(
                    value: (it.p['borderColor'] as num?)?.toInt(),
                    noneLabel: 'Weiß',
                    onChanged: (c) => up(() => c == null ? it.p.remove('borderColor') : it.p['borderColor'] = c),
                  ),
                ],
              ],
              if (kind == 'photo') ...[
                label('Filter'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final f in photoFilters)
                      GlassChip(
                        label: photoFilterNames[f]!,
                        selected: '${it.p['filter'] ?? 'none'}' == f,
                        onTap: () => up(() => f == 'none' ? it.p.remove('filter') : it.p['filter'] = f),
                      ),
                  ],
                ),
              ],
              if (kind == 'photo' || kind == 'shape') ...[
                label('Umriss'),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final c in clipShapes)
                      GlassChip(
                        label: clipNames[c]!,
                        selected: '${it.p['clip'] ?? 'rounded'}' == c,
                        onTap: () => up(() => c == 'rounded' ? it.p.remove('clip') : it.p['clip'] = c),
                      ),
                  ],
                ),
              ],
              if ((kind == 'photo' || kind == 'shape') && '${it.p['clip'] ?? 'rounded'}' != 'rounded')
                const SizedBox.shrink()
              else if (kind == 'photo' || kind == 'glass' || kind == 'shape') ...[
                label('Form'),
                slider(
                  'Ecken',
                  (it.p['radius'] as num?)?.toDouble() ?? 24.0,
                  0,
                  200,
                  (v) => up(() => it.p['radius'] = v.roundToDouble()),
                  '${((it.p['radius'] as num?) ?? 24).round()}',
                ),
              ],
              if (kind == 'glass') ...[
                label('Milchig'),
                slider(
                  'Milchig',
                  (it.p['milk'] as num?)?.toDouble() ?? SettingsScope.of(ctx).tint,
                  0,
                  1,
                  (v) => up(() => it.p['milk'] = (v * 100).round() / 100),
                  '${((((it.p['milk'] as num?) ?? SettingsScope.of(ctx).tint)) * 100).round()} %',
                ),
                label('Glas-Tönung'),
                _ColorPick(
                  value: (it.p['tint'] as num?)?.toInt(),
                  noneLabel: 'Klar',
                  onChanged: (c) => up(() => c == null ? it.p.remove('tint') : it.p['tint'] = c),
                ),
              ],
              if (kind == 'shape') ...[
                label('Farbe'),
                _ColorPick(
                  value: (it.p['color'] as num?)?.toInt(),
                  noneLabel: 'Akzent',
                  onChanged: (c) => up(() => c == null ? it.p.remove('color') : it.p['color'] = c),
                ),
                const SizedBox(height: 8),
                GlassChip(
                  label: 'Farbverlauf',
                  selected: it.p['grad'] == true,
                  onTap: () => up(() => it.p['grad'] = it.p['grad'] != true),
                ),
                if (it.p['grad'] == true) ...[
                  const SizedBox(height: 10),
                  GlassSegments(
                    labels: const ['Linear', 'Kreis', 'Rundum'],
                    index: const ['linear', 'radial', 'sweep'].indexOf('${it.p['gtype'] ?? 'linear'}').clamp(0, 2),
                    onChanged: (i) => up(() => it.p['gtype'] = const ['linear', 'radial', 'sweep'][i]),
                  ),
                  const SizedBox(height: 10),
                  GlassChip(
                    label: 'Fließend animiert',
                    selected: it.p['flow'] == true,
                    onTap: () => up(() => it.p['flow'] = it.p['flow'] != true),
                  ),
                  label('Zweite Farbe'),
                  _ColorPick(
                    value: (it.p['color2'] as num?)?.toInt(),
                    noneLabel: 'Automatisch',
                    onChanged: (c) => up(() => c == null ? it.p.remove('color2') : it.p['color2'] = c),
                  ),
                ],
              ],

              // ---- Rahmen ----
              label('Animierter Rahmen'),
              _PickButton(
                icon: AppIcons.square,
                text: frameNames['${it.p['frame'] ?? 'none'}'] ?? 'Ohne',
                onTap: () async {
                  final f = await pickFrame(
                    ctx,
                    current: '${it.p['frame'] ?? 'none'}',
                    color: it.p['frameColor'] is num ? Color((it.p['frameColor'] as num).toInt()) : null,
                  );
                  if (f != null) up(() => f == 'none' ? it.p.remove('frame') : it.p['frame'] = f);
                },
              ),
              if ('${it.p['frame'] ?? 'none'}' != 'none') ...[
                const SizedBox(height: 10),
                if (frameUsesColor.contains('${it.p['frame']}')) ...[
                  _ColorPick(
                    value: (it.p['frameColor'] as num?)?.toInt(),
                    noneLabel: 'Akzent',
                    onChanged: (c) => up(() => c == null ? it.p.remove('frameColor') : it.p['frameColor'] = c),
                  ),
                  const SizedBox(height: 6),
                ],
                slider(
                  'Breite',
                  (it.p['frameW'] as num?)?.toDouble() ?? 1.0,
                  0.5,
                  2.5,
                  (v) => up(() => it.p['frameW'] = (v * 10).round() / 10),
                  '${(((it.p['frameW'] as num?) ?? 1) * 100).round()} %',
                ),
                slider(
                  'Tempo',
                  (it.p['frameSpeed'] as num?)?.toDouble() ?? 1.0,
                  0.25,
                  3,
                  (v) => up(() => it.p['frameSpeed'] = (v * 20).round() / 20),
                  '${(((it.p['frameSpeed'] as num?) ?? 1) * 100).round()} %',
                ),
              ],

              // ---- Aura ----
              label('Leuchtende Aura'),
              _PickButton(
                icon: AppIcons.sparkle,
                text: auraNames[it.aura] ?? 'Keine',
                onTap: () async {
                  final a = await pickAura(
                    ctx,
                    current: it.aura,
                    color: it.auraColor == null ? null : Color(it.auraColor!),
                  );
                  if (a != null) up(() => it.aura = a);
                },
              ),
              if (it.aura != 'none') ...[
                const SizedBox(height: 12),
                _ColorPick(value: it.auraColor, noneLabel: 'Akzent', onChanged: (c) => up(() => it.auraColor = c)),
                const SizedBox(height: 6),
                slider(
                  'Stärke',
                  it.auraStrength,
                  0.3,
                  2.2,
                  (v) => up(() => it.auraStrength = (v * 10).round() / 10),
                  '${(it.auraStrength * 100).round()} %',
                ),
              ],

              // ---- Bewegung ----
              label('Bewegung'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final mo in motionTypes)
                    GlassChip(
                      label: motionNames[mo]!,
                      selected: '${it.p['motion'] ?? 'none'}' == mo,
                      onTap: () => up(() => mo == 'none' ? it.p.remove('motion') : it.p['motion'] = mo),
                    ),
                ],
              ),
              if ('${it.p['motion'] ?? 'none'}' != 'none') ...[
                const SizedBox(height: 6),
                slider(
                  'Tempo',
                  (it.p['motionSpeed'] as num?)?.toDouble() ?? 1.0,
                  0.25,
                  3,
                  (v) => up(() => it.p['motionSpeed'] = (v * 20).round() / 20),
                  '${(((it.p['motionSpeed'] as num?) ?? 1) * 100).round()} %',
                ),
                Text(
                  'Im Editor bewegt sich das ausgewählte Element nicht, damit du es greifen kannst.',
                  style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.6)),
                ),
              ],

              // ---- Allgemein ----
              label('Allgemein'),
              slider(
                'Deckkraft',
                it.opacity,
                0.1,
                1,
                (v) => up(() => it.opacity = (v * 100).round() / 100),
                '${(it.opacity * 100).round()} %',
              ),
              if (kind != 'glass') ...[
                const SizedBox(height: 4),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Schatten',
                      selected: it.p['shadow'] == true,
                      onTap: () => up(() => it.p['shadow'] = it.p['shadow'] != true),
                    ),
                    if (kind == 'photo' || kind == 'emoji' || kind == 'text' || kind == 'shape')
                      GlassChip(
                        label: 'Spiegeln',
                        selected: it.p['flip'] == true,
                        onTap: () => up(() => it.p['flip'] = it.p['flip'] != true),
                      ),
                  ],
                ),
                if (it.p['shadow'] == true && (kindInfo[kind]!.fill || kindInfo[kind]!.builtIn))
                  slider(
                    'Schatten',
                    (it.p['shadowS'] as num?)?.toDouble() ?? 1.0,
                    0.3,
                    2.5,
                    (v) => up(() => it.p['shadowS'] = (v * 10).round() / 10),
                    '${(((it.p['shadowS'] as num?) ?? 1) * 100).round()} %',
                  ),
              ],
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GlassChip(
                    label: it.p['lock'] == true ? 'Gesperrt' : 'Sperren',
                    icon: AppIcons.lock,
                    selected: it.p['lock'] == true,
                    onTap: () => up(() => it.p['lock'] = it.p['lock'] != true),
                  ),
                  GlassChip(
                    label: 'Mittig',
                    icon: AppIcons.resize,
                    onTap: () => up(() => it.setCenter(kCanvasUnits / 2, it.cy)),
                  ),
                  GlassChip(label: 'Gerade', icon: AppIcons.rotate, onTap: () => up(() => it.rot = 0)),
                  GlassChip(
                    label: '90°',
                    icon: AppIcons.rotate,
                    onTap: () => up(() => it.rot = _snapRot(it.rot + math.pi / 2)),
                  ),
                  if (kindInfo[it.kind]!.builtIn)
                    GlassChip(
                      label: 'Originalgröße',
                      icon: AppIcons.resize,
                      onTap: () => up(() {
                        final cx = it.cx, cy = it.cy;
                        final nat = naturalOf(it);
                        it.w = nat.w;
                        it.h = nat.h;
                        it.setCenter(cx, cy);
                      }),
                    ),
                ],
              ),
              if (it.p['lock'] == true)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    'Gesperrt: lässt sich nicht verschieben, nur noch antippen und gestalten.',
                    style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.6)),
                  ),
                ),
              const SizedBox(height: 8),
            ],
          );
        },
      ),
      title: kindInfo[start.kind]?.name ?? 'Stil',
    );
    textCtrl.dispose();
    statCtrls.label.dispose();
    statCtrls.value.dispose();
    statCtrls.goal.dispose();
    // Nichts geaendert? Dann keinen Rueckgaengig-Punkt behalten
    if (_undo.isNotEmpty && _undo.last == before && _l.encode() == before) _undo.removeLast();
    if (mounted) setState(() {});
  }

  /// Einstellungen eines Statistik-Elements.
  List<Widget> _statOptions(
    BuildContext ctx,
    PItem it,
    void Function(VoidCallback) up,
    Widget Function(String) label,
    ({TextEditingController label, TextEditingController value, TextEditingController goal}) c,
  ) {
    final m = metricById(it.p['m']);
    final styles = stylesFor(m);
    final style = '${it.p['style'] ?? defaultStyle(m)}';
    void setStyle(String st) {
      final old = naturalOf(it);
      final k = it.w / old.w;
      final cx = it.cx, cy = it.cy;
      it.p['style'] = st;
      final nat = naturalOf(it);
      it.w = nat.w * k;
      it.h = nat.h * k;
      it.setCenter(cx, cy);
    }

    return [
      _PickButton(
        icon: m.icon,
        text: m.name,
        onTap: () async {
          final id = await _pickStat(ctx);
          if (id == null) return;
          up(() {
            it.p['m'] = id;
            final nm = metricById(id);
            if (!stylesFor(nm).contains('${it.p['style'] ?? defaultStyle(nm)}')) setStyle(defaultStyle(nm));
          });
        },
      ),
      if (styles.length > 1) ...[
        label('Darstellung'),
        GlassSegments(
          labels: [for (final st in styles) statStyleNames[st]!],
          index: styles.indexOf(style).clamp(0, styles.length - 1),
          onChanged: (i) => up(() => setStyle(styles[i])),
        ),
      ],
      label('Beschriftung'),
      GlassField(
        controller: c.label,
        hint: m.name,
        onChanged: (v) => up(() => v.trim().isEmpty ? it.p.remove('label') : it.p['label'] = v),
      ),
      if (m.id == 'custom') ...[
        label('Wert'),
        GlassField(
          controller: c.value,
          hint: 'z. B. 42 oder „Mathe-König"',
          onChanged: (v) => up(() => it.p['value'] = v),
        ),
      ],
      if ((!m.text && !m.chart && (style == 'ring' || style == 'bar' || m.id == 'goal')) || m.id == 'forecast') ...[
        label(m.id == 'goal' || m.id == 'forecast' ? 'Ziel (Stunden)' : 'Zielwert (100 %)'),
        GlassField(
          controller: c.goal,
          hint: m.id == 'goal' || m.id == 'forecast' ? '100' : 'automatisch',
          keyboard: TextInputType.number,
          onChanged: (v) => up(() {
            final n = int.tryParse(v.trim());
            n == null || n <= 0 ? it.p.remove('goal') : it.p['goal'] = n;
          }),
        ),
      ],
      label('Farbe'),
      _ColorPick(
        value: (it.p['color'] as num?)?.toInt(),
        noneLabel: 'Akzent',
        onChanged: (c) => up(() => c == null ? it.p.remove('color') : it.p['color'] = c),
      ),
      const SizedBox(height: 8),
      GlassChip(
        label: 'Kartenhintergrund',
        selected: it.p['bg'] != false,
        onTap: () => up(() => it.p['bg'] = it.p['bg'] == false),
      ),
    ];
  }

  /// Kennzahl auswaehlen.
  Future<String?> _pickStat([BuildContext? from]) => showGlassSheet<String>(
    from ?? context,
    Builder(
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final m in statMetrics)
            GlassCell(
              icon: m.icon,
              iconColor: accent,
              title: m.name,
              subtitle: m.chart ? 'Diagramm' : (m.text ? 'Wort' : (m.progress ? 'Fortschritt' : 'Zahl')),
              chevron: true,
              onTap: () => Navigator.pop(ctx, m.id),
            ),
        ],
      ),
    ),
    title: 'Statistik wählen',
  );

  Future<CropResult?> _cropFor(String path, PItem it) => showCropEditor(
    context,
    path,
    zoom: (it.p['zoom'] as num?)?.toDouble() ?? 1,
    ax: (it.p['ax'] as num?)?.toDouble() ?? 0,
    ay: (it.p['ay'] as num?)?.toDouble() ?? 0,
    title: 'Ausschnitt (Vorschau bildschirmfüllend)',
  );

  // ===================== Abzeichen =====================

  List<Achievement> _achList() => widget.achievements?.call(_l) ?? computeAchievements(layout: _l);

  String _badgeTitle(String id) {
    for (final a in _achList()) {
      if (a.id == id) return a.secret && !a.unlocked ? 'Geheimer Erfolg' : a.title;
    }
    return 'Erfolg wählen';
  }

  Future<String?> _pickBadge([BuildContext? from]) {
    final list = [..._achList()]
      ..sort((a, b) {
        if (a.unlocked != b.unlocked) return a.unlocked ? -1 : 1;
        return b.tier.compareTo(a.tier);
      });
    final done = list.where((a) => a.unlocked).length;
    return showGlassSheet<String>(
      from ?? context,
      Builder(
        builder: (ctx) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              done == 0
                  ? 'Noch keine Erfolge freigeschaltet. Du kannst trotzdem eins als Ziel ausstellen (grau mit Schloss).'
                  : 'Freigeschaltete Erfolge leuchten, gesperrte bleiben grau mit Schloss.',
              style: const TextStyle(fontSize: 13.5, height: 1.3),
            ),
            const SizedBox(height: 14),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 4,
              runSpacing: 12,
              children: [
                for (final a in list)
                  Pressable(
                    onTap: () => Navigator.pop(ctx, a.id),
                    child: AchievementBadge(a: a),
                  ),
              ],
            ),
          ],
        ),
      ),
      title: 'Abzeichen wählen',
    );
  }

  // ===================== Vorlagen =====================

  /// Kleine Vorschau eines Profils (Glas ohne Blur, damit viele Vorschauen fluessig bleiben).
  Widget _preview(PLayout l, double w) {
    final h = w * 1.55;
    return IgnorePointer(
      child: RepaintBoundary(
        child: GlassForceSimple(
          flat: true,
          child: ClipRSuperellipse(
            borderRadius: BorderRadius.circular(18),
            child: SizedBox(
              width: w,
              height: h,
              child: Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  const Positioned.fill(child: ColoredBox(color: Color(0x33000000))),
                  Positioned.fill(child: ProfileBackdrop(layout: l)),
                  Positioned(
                    left: 0,
                    top: 0,
                    width: w,
                    child: ProfileCanvas(layout: l, width: w, builtIn: widget.builtIn),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Aktuellen Look als Code und QR zeigen (ohne eigene Fotos).
  Future<void> _shareLook(BuildContext from) async {
    final code = presetCode(_l);
    await showGlassSheet<void>(
      from,
      Builder(
        builder: (ctx) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Freunde scannen den QR mit der Kamera (oder bekommen den Code geschickt), kopieren den Text '
              'und tippen in LIndy unter Vorlagen auf „Code einfügen". Eigene Fotos werden nicht mitgeschickt.',
              style: TextStyle(fontSize: 13.5, height: 1.3),
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: ShapeDecoration(
                  color: Colors.white,
                  shape: RoundedSuperellipseBorder(borderRadius: BorderRadius.circular(20)),
                ),
                child: QrImageView(
                  data: code,
                  size: 250,
                  backgroundColor: Colors.white,
                  errorStateBuilder: (_, __) => const SizedBox(
                    width: 250,
                    height: 120,
                    child: Center(
                      child: Text(
                        'Dieser Look ist zu groß für einen QR-Code. Teile einfach den Code.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text('${code.length} Zeichen', textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: GlassButton(
                    label: 'Kopieren',
                    icon: AppIcons.duplicate,
                    filled: false,
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: code));
                      showToast(ctx, 'Code kopiert');
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: GlassButton(label: 'Teilen', icon: AppIcons.share, onPressed: () => shareText(code)),
                ),
              ],
            ),
          ],
        ),
      ),
      title: 'Look teilen',
    );
  }

  void _apply(PLayout l, String name) {
    _change(() {
      _l = l.copy();
      _sel = null;
    });
    Haptic.ok();
    showToast(context, '„$name" übernommen · Rückgängig holt dein altes Profil zurück');
  }

  /// Schalter: Profil-Look (Hintergrund + Bildschirm-Effekt) gilt in der ganzen App.
  Widget _globalCell(BuildContext ctx, StateSetter setSheet) {
    final st = SettingsScope.of(context);
    return GlassCell(
      icon: AppIcons.palette,
      iconColor: accent,
      title: 'Für die ganze App',
      subtitle: 'Hintergrund und Effekt der Vorlage auch in Start, Untis und Indy.',
      trailing: GlassSwitch(
        value: st.lookGlobal,
        onChanged: (v) {
          st.update(() => st.lookGlobal = v);
          setSheet(() {});
        },
      ),
    );
  }

  Future<void> _templatesSheet() async {
    var presets = await loadUserPresets();
    if (!mounted) return;
    final nameCtrl = TextEditingController();
    final tpls = [for (final t in sortedTemplates()) (t, t.build())];
    final affen = [for (final t in sortedAffenTemplates()) (t, t.build())];
    // Im Performance-Modus gleich die sparsamen Vorlagen zeigen
    var tab = SettingsScope.of(context).simpleGlass ? 1 : 0;
    final picked = await showGlassSheet<(PLayout, String)>(
      context,
      StatefulBuilder(
        builder: (ctx, setSheet) {
          final on = Theme.of(ctx).colorScheme.onSurface;
          Widget card(PLayout l, String title, String sub, double w, {VoidCallback? onDelete}) => Pressable(
            onTap: () => Navigator.pop(ctx, (l, title)),
            child: SizedBox(
              width: w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      _preview(l, w),
                      if (onDelete != null)
                        Positioned(
                          right: 6,
                          top: 6,
                          child: GlassIconButton(icon: AppIcons.trash, size: 34, onTap: onDelete),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
                  ),
                  Text(
                    sub,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 12, height: 1.2, color: on.withValues(alpha: 0.65)),
                  ),
                ],
              ),
            ),
          );

          Future<void> savePreset() async {
            final name = nameCtrl.text.trim().isEmpty ? 'Mein Profil ${presets.length + 1}' : nameCtrl.text.trim();
            presets = [...presets, UserPreset(name, _l.encode())];
            await saveUserPresets(presets);
            _presetFiles = {for (final u in presets) ...layoutFiles(u.layout)};
            nameCtrl.clear();
            Haptic.ok();
            if (ctx.mounted) setSheet(() {});
          }

          Future<void> deletePreset(int i) async {
            final ok = await showGlassConfirm(
              ctx,
              title: 'Vorlage löschen?',
              message: '„${presets[i].name}" wird gelöscht. Dein aktuelles Profil bleibt, wie es ist.',
              confirmLabel: 'Löschen',
              danger: true,
            );
            if (!ok) return;
            final gone = presets[i];
            presets = [...presets]..removeAt(i);
            await saveUserPresets(presets);
            _presetFiles = {for (final u in presets) ...layoutFiles(u.layout)};
            // Fotos nur dieser Vorlage aufraeumen
            final still = {..._presetFiles, ..._files(_l), ..._files(PLayout.decode(_saved)), ..._newFiles};
            _deleteFiles(layoutFiles(gone.layout).where((f) => !still.contains(f)));
            if (ctx.mounted) setSheet(() {});
          }

          return LayoutBuilder(
            builder: (ctx, cons) {
              final w = (cons.maxWidth - 14) / 2;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Tippe auf eine Vorlage, um sie zu übernehmen. Mit „Rückgängig" kommst du jederzeit zurück, '
                    'gespeichert wird erst mit „Speichern".',
                    style: TextStyle(fontSize: 13.5, height: 1.3, color: on.withValues(alpha: 0.8)),
                  ),
                  const SizedBox(height: 10),
                  _globalCell(ctx, setSheet),
                  const SizedBox(height: 12),
                  GlassSegments(
                    labels: const ['Vorlagen', 'Performance'],
                    index: tab,
                    onChanged: (i) => setSheet(() => tab = i),
                  ),
                  if (tab == 1) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Für schwächere Handys: keine Auren, keine animierten Rahmen – nur ein ganz sparsamer Effekt '
                      'wie Schnee, der über den Bildschirm fliegt.',
                      style: TextStyle(fontSize: 13, height: 1.3, color: on.withValues(alpha: 0.7)),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 14,
                    runSpacing: 16,
                    children: [
                      for (final (t, l) in (tab == 1 ? affen : tpls))
                        card(l, '${t.emoji} ${t.name}', t.inSeason ? 'Saison · ${t.desc}' : t.desc, w),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text('Deine Vorlagen', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 17)),
                  const SizedBox(height: 4),
                  Text(
                    'Speichere dein aktuelles Profil, um später zwischen deinen Looks zu wechseln.',
                    style: TextStyle(fontSize: 13, color: on.withValues(alpha: 0.7)),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: GlassField(controller: nameCtrl, hint: 'Name, z. B. Sommer-Look'),
                      ),
                      const SizedBox(width: 8),
                      GlassIconButton(icon: AppIcons.plus, onTap: savePreset),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      GlassChip(label: 'Look teilen (Code/QR)', icon: AppIcons.qr, onTap: () => _shareLook(ctx)),
                      GlassChip(
                        label: 'Code einfügen',
                        icon: AppIcons.duplicate,
                        onTap: () async {
                          final data = await Clipboard.getData(Clipboard.kTextPlain);
                          final l = decodePresetCode(data?.text ?? '');
                          if (!ctx.mounted) return;
                          if (l == null) {
                            showToast(ctx, 'Kein LIndy-Code in der Zwischenablage', error: true);
                            return;
                          }
                          Navigator.pop(ctx, (l, 'Geteilter Look'));
                        },
                      ),
                    ],
                  ),
                  if (presets.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 14,
                      runSpacing: 16,
                      children: [
                        for (var i = 0; i < presets.length; i++)
                          card(
                            presets[i].layout,
                            presets[i].name,
                            'Eigene Vorlage',
                            w,
                            onDelete: () => deletePreset(i),
                          ),
                      ],
                    ),
                  ],
                ],
              );
            },
          );
        },
      ),
      title: 'Vorlagen',
    );
    nameCtrl.dispose();
    if (picked == null || !mounted) return;
    _apply(picked.$1, picked.$2);
  }

  // ===================== Hintergrund =====================

  Future<void> _bgSheet() async {
    _snapshot();
    final before = _undo.last;
    await showGlassSheet<void>(
      context,
      StatefulBuilder(
        builder: (ctx, setSheet) {
          void up(VoidCallback f) {
            setState(f);
            setSheet(() {});
          }

          final mode = const ['app', 'image', 'gradient'].indexOf(_l.bgMode).clamp(0, 2);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              GlassSegments(
                labels: const ['Wie App', 'Eigenes Bild', 'Verlauf'],
                index: mode,
                onChanged: (i) async {
                  if (i == 1 && _l.bgPath == null) {
                    final p = await _pickPhoto();
                    if (p == null) return;
                    up(() {
                      _l.bgPath = p;
                      _l.bgMode = 'image';
                    });
                  } else {
                    up(() => _l.bgMode = const ['app', 'image', 'gradient'][i]);
                  }
                },
              ),
              const SizedBox(height: 14),
              if (_l.bgMode == 'app')
                const Text('Das Profil nutzt den Hintergrund der App (Einstellungen → Bilder & Logo).'),
              if (_l.bgMode == 'image') ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    GlassChip(
                      label: 'Bild ändern',
                      icon: AppIcons.photo,
                      onTap: () async {
                        final p = await _pickPhoto();
                        if (p != null) {
                          up(() {
                            _l.bgPath = p;
                            _l.bgZoom = 1;
                            _l.bgAx = 0;
                            _l.bgAy = 0;
                          });
                        }
                      },
                    ),
                    GlassChip(
                      label: 'Ausschnitt',
                      icon: AppIcons.resize,
                      onTap: () async {
                        final p = _l.bgPath;
                        if (p == null) return;
                        final r = await showCropEditor(context, p, zoom: _l.bgZoom, ax: _l.bgAx, ay: _l.bgAy);
                        if (r != null) {
                          up(() {
                            _l.bgZoom = r.zoom;
                            _l.bgAx = r.ax;
                            _l.bgAy = r.ay;
                          });
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const SizedBox(
                      width: 92,
                      child: Text('Abdunkeln', style: TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    Expanded(
                      child: GlassSlider(
                        value: _l.bgDim,
                        max: 0.8,
                        onChanged: (v) => up(() => _l.bgDim = (v * 100).round() / 100),
                      ),
                    ),
                    SizedBox(width: 50, child: Text('${(_l.bgDim * 100).round()} %', textAlign: TextAlign.right)),
                  ],
                ),
              ],
              if (_l.bgMode == 'gradient') ...[
                const Text('Farbe oben', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                _ColorPick(value: _l.bgC1, onChanged: (c) => up(() => _l.bgC1 = c ?? 0xFF5E5CE6)),
                const SizedBox(height: 14),
                const Text('Farbe unten', style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                _ColorPick(value: _l.bgC2, onChanged: (c) => up(() => _l.bgC2 = c ?? 0xFFFF375F)),
              ],
              const SizedBox(height: 14),
              _globalCell(ctx, setSheet),
              const SizedBox(height: 8),
            ],
          );
        },
      ),
      title: 'Profil-Hintergrund',
    );
    if (_undo.isNotEmpty && _undo.last == before && _l.encode() == before) _undo.removeLast();
    if (mounted) setState(() {});
  }

  // ===================== Speichern / Schliessen =====================

  Set<String> _files(PLayout l) => {
    if (l.bgPath != null) l.bgPath!,
    for (final i in l.items)
      if (i.kind == 'photo' && i.p['path'] is String) i.p['path'] as String,
  };

  void _deleteFiles(Iterable<String> paths) {
    for (final p in paths) {
      try {
        File(p).deleteSync();
      } catch (_) {}
    }
  }

  void _save() {
    final st = SettingsScope.of(context);
    final keep = {..._files(_l), ..._presetFiles};
    final old = _files(PLayout.decode(_saved));
    _deleteFiles({...old, ..._newFiles}.where((p) => !keep.contains(p)));
    final enc = _l.encode();
    st.update(() => st.profileLayoutJson = enc == PLayout.defaults().encode() ? null : enc);
    Haptic.ok();
    showToast(context, 'Profil gespeichert');
    Navigator.pop(context);
  }

  Future<void> _close() async {
    if (_dirty && !await confirmDiscard(context)) return;
    final keep = {..._files(PLayout.decode(_saved)), ..._presetFiles};
    _deleteFiles(_newFiles.where((p) => !keep.contains(p)));
    if (mounted) Navigator.pop(context);
  }

  Future<void> _reset() async {
    final ok = await showGlassConfirm(
      context,
      title: 'Standard-Profil?',
      message:
          'Alle Elemente, Auren und der Profil-Hintergrund werden auf den Anfang zurückgesetzt. '
          'Mit „Rückgängig" holst du alles zurück, solange du den Editor nicht schließt.',
      confirmLabel: 'Zurücksetzen',
      danger: true,
    );
    if (!ok) return;
    _change(() {
      _l = PLayout.defaults();
      _sel = null;
    });
  }

  // ===================== Aufbau =====================

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final w = math.min(size.width, 560.0);
    _s = w / kCanvasUnits;
    final sel = _selItem;
    final canvasH = math.max(_l.contentHeight() + 240, size.height / _s);
    _padTop =
        MediaQuery.paddingOf(context).top + 64 + (_info ? (SettingsScope.of(context).simpleGlass ? 334 : 296) : 8);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _close();
      },
      child: Scaffold(
        body: AppBackground(
          sigma: 0,
          child: Stack(
            children: [
              Positioned.fill(child: ProfileBackdrop(layout: _l)),
              // Leinwand: Gesten auf Elementen gehen an den Editor, sonst wird gescrollt
              Positioned.fill(
                child: Listener(
                  onPointerDown: _addPointer,
                  onPointerMove: _move,
                  onPointerUp: _up,
                  onPointerCancel: _up,
                  child: AbsorbPointer(
                    absorbing: _gId != null,
                    child: SingleChildScrollView(
                      controller: _scroll,
                      physics: skinPhysics(),
                      padding: EdgeInsets.only(top: _padTop, bottom: 160 + MediaQuery.paddingOf(context).bottom),
                      child: Center(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => setState(() => _sel = null),
                          child: SizedBox(
                            key: _canvasKey,
                            width: w,
                            height: canvasH * _s,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                // Rand der Leinwand und Raster
                                Positioned.fill(
                                  child: IgnorePointer(child: CustomPaint(painter: _CanvasPainter(_s, _grid, _guideX))),
                                ),
                                for (final it in _l.items) _itemBox(it),
                                if (sel != null) _selection(sel),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Kopfzeile
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      EditorTopBar(
                        title: 'Profil-Editor',
                        dirty: _dirty,
                        onClose: _close,
                        onSave: _save,
                        extra: [
                          GlassIconButton(icon: AppIcons.undo, size: 40, onTap: _undo.isEmpty ? null : _doUndo),
                          const SizedBox(width: 6),
                          GlassIconButton(icon: AppIcons.redo, size: 40, onTap: _redo.isEmpty ? null : _doRedo),
                          if (!_info) ...[
                            const SizedBox(width: 6),
                            GlassIconButton(icon: AppIcons.help, size: 40, onTap: () => setState(() => _info = true)),
                          ],
                        ],
                      ),
                      AnimatedSize(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        alignment: Alignment.topCenter,
                        child: !_info
                            ? const SizedBox(width: double.infinity)
                            : Padding(
                                padding: const EdgeInsets.fromLTRB(14, 0, 14, 0),
                                child: Constrained(
                                  maxWidth: 560,
                                  child: EditorInfo(
                                    title: 'Was kann der Profil-Editor?',
                                    onHide: () => setState(() => _info = false),
                                    lines: const [
                                      (AppIcons.hand, 'Alles verschieben: antippen zum Auswählen, dann ziehen'),
                                      (AppIcons.resize, 'Größe: Griff unten rechts oder mit zwei Fingern'),
                                      (AppIcons.rotate, 'Drehen: Griff oben oder mit zwei Fingern'),
                                      (AppIcons.plus, 'Neu: Fotos, Texte, Emojis, Glas- und Farbflächen'),
                                      (AppIcons.sparkle, 'Leuchtende Auren für jedes Element (Stil)'),
                                      (AppIcons.photo, 'Eigener Hintergrund nur fürs Profil'),
                                      (AppIcons.templates, 'Vorlagen, eigene Looks speichern, Abzeichen'),
                                      (AppIcons.undo, 'Ebenen, Kopieren, Löschen, Rückgängig'),
                                    ],
                                    footer:
                                        'Ein ausgewähltes Element nochmal antippen öffnet seinen Stil. '
                                        'Der Einstellungen-Knopf bleibt immer, damit du zurückfindest.'
                                        '${SettingsScope.of(context).simpleGlass ? '\nPerformance-Modus (für ältere Handys): Auren, Rahmen und '
                                                  'Bewegung stehen still. Für Animationen in den Einstellungen auf Quality stellen.' : ''}',
                                  ),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
              // Werkzeugleiste
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SafeArea(
                  top: false,
                  minimum: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                  child: Constrained(
                    maxWidth: 560,
                    child: GlassPanel(
                      radius: 30,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: sel == null
                            ? Row(
                                key: const ValueKey('none'),
                                children: [
                                  _Tool(icon: AppIcons.plus, label: 'Hinzufügen', onTap: _addSheet),
                                  _Tool(icon: AppIcons.templates, label: 'Vorlagen', onTap: _templatesSheet),
                                  _Tool(icon: AppIcons.photo, label: 'Hintergrund', onTap: _bgSheet),
                                  _Tool(
                                    icon: AppIcons.grid,
                                    label: 'Raster',
                                    active: _grid,
                                    onTap: () => setState(() => _grid = !_grid),
                                  ),
                                  _Tool(icon: AppIcons.refresh, label: 'Standard', onTap: _reset),
                                ],
                              )
                            : Row(
                                key: const ValueKey('sel'),
                                children: [
                                  _Tool(icon: AppIcons.sparkle, label: 'Stil', onTap: _styleSheet),
                                  _Tool(icon: AppIcons.up, label: 'Vorne', onTap: _toFront),
                                  _Tool(icon: AppIcons.down, label: 'Hinten', onTap: _toBack),
                                  _Tool(
                                    icon: AppIcons.duplicate,
                                    label: 'Kopie',
                                    onTap: sel.kind == 'settings' ? null : _duplicate,
                                  ),
                                  _Tool(
                                    icon: AppIcons.trash,
                                    label: 'Löschen',
                                    danger: true,
                                    onTap: (kindInfo[sel.kind]?.deletable ?? true) ? _delete : null,
                                  ),
                                  _Tool(
                                    icon: AppIcons.check,
                                    label: 'Fertig',
                                    onTap: () => setState(() => _sel = null),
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
      ),
    );
  }

  /// Ein Element auf der Leinwand, das Gesten an den Editor gibt.
  Widget _itemBox(PItem it) {
    return Positioned(
      key: ValueKey(it.id),
      left: it.x * _s,
      top: it.y * _s,
      width: it.w * _s,
      height: it.h * _s,
      child: _Grab(
        // Ausgewaehlt: Ziehen bewegt. Sonst: Antippen waehlt aus, Ziehen scrollt die Seite.
        // Gesperrte Elemente lassen sich nur antippen.
        active: it.id == _sel && it.p['lock'] != true,
        onDown: (e) => _itemDown(it.id, e, 'move'),
        onTap: () {
          if (_sel == it.id) {
            _styleSheet();
            return;
          }
          Haptic.select();
          setState(() => _sel = it.id);
        },
        child: PItemView(item: it, scale: _s, builtIn: widget.builtIn, editing: true, motion: it.id != _sel),
      ),
    );
  }

  /// Rahmen mit Griffen um das ausgewaehlte Element.
  Widget _selection(PItem it) {
    const m = 40.0; // Platz fuer die Griffe
    final bw = it.w * _s, bh = it.h * _s;
    return Positioned(
      left: it.x * _s - m,
      top: it.y * _s - m,
      width: bw + 2 * m,
      height: bh + 2 * m,
      child: Transform.rotate(
        angle: it.rot,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: m,
              top: m,
              width: bw,
              height: bh,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: ShapeDecoration(
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(6),
                      side: BorderSide(color: accent, width: 2),
                    ),
                  ),
                ),
              ),
            ),
            // Verbindungslinie zum Dreh-Griff
            if (it.p['lock'] == true)
              Positioned(
                left: m + bw - 14,
                top: m - 14,
                child: const IgnorePointer(child: _Handle(icon: AppIcons.lock)),
              ),
            if (it.p['lock'] != true) ...[
              Positioned(
                left: m + bw / 2 - 1,
                top: m - 10,
                width: 2,
                height: 10,
                child: IgnorePointer(child: ColoredBox(color: accent)),
              ),
              Positioned(
                left: m + bw / 2 - 14,
                top: m - 38,
                child: _Grab(
                  onDown: (e) => _itemDown(it.id, e, 'rotate'),
                  child: const _Handle(icon: AppIcons.rotate),
                ),
              ),
              Positioned(
                left: m + bw - 14,
                top: m + bh - 14,
                child: _Grab(
                  onDown: (e) => _itemDown(it.id, e, 'resize'),
                  child: const _Handle(icon: AppIcons.resize),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Aktiv: nimmt eine Beruehrung sofort fuer sich (kein Scrollen) und meldet den Beginn.
/// Inaktiv: nur Antippen ([onTap]); Ziehen bleibt fuers Scrollen frei.
class _Grab extends StatelessWidget {
  final bool active;
  final ValueChanged<PointerDownEvent> onDown;
  final VoidCallback? onTap;
  final Widget child;
  const _Grab({this.active = true, required this.onDown, this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return RawGestureDetector(
      behavior: HitTestBehavior.opaque,
      gestures: active
          ? {
              EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
                () => EagerGestureRecognizer(),
                (_) {},
              ),
            }
          : {
              TapGestureRecognizer: GestureRecognizerFactoryWithHandlers<TapGestureRecognizer>(
                () => TapGestureRecognizer(),
                (r) => r.onTap = onTap,
              ),
            },
      child: Listener(behavior: HitTestBehavior.opaque, onPointerDown: active ? onDown : null, child: child),
    );
  }
}

/// Knopf, der eine Auswahl (Rahmen, Aura, Statistik) oeffnet und die aktuelle zeigt.
class _PickButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  const _PickButton({required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    return Pressable(
      scale: 0.97,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: ShapeDecoration(
          color: accent.withValues(alpha: 0.14),
          shape: RoundedSuperellipseBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: accent.withValues(alpha: 0.5)),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: accent, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(text, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            ),
            Text(
              'Ändern',
              style: TextStyle(color: on.withValues(alpha: 0.6), fontWeight: FontWeight.w600),
            ),
            Icon(AppIcons.chevRight, size: 16, color: on.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }
}

class _Handle extends StatelessWidget {
  final IconData icon;
  const _Handle({required this.icon});
  @override
  Widget build(BuildContext context) => Container(
    width: 28,
    height: 28,
    decoration: BoxDecoration(
      color: Colors.white,
      shape: BoxShape.circle,
      border: Border.all(color: accent, width: 2.5),
      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 6, offset: const Offset(0, 2))],
    ),
    child: Icon(icon, size: 14, color: const Color(0xFF111111)),
  );
}

class _Tool extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool active, danger;
  const _Tool({required this.icon, required this.label, this.onTap, this.active = false, this.danger = false});

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final c = danger ? const Color(0xFFFF453A) : (active ? accent : on);
    return Expanded(
      child: Opacity(
        opacity: onTap == null ? 0.35 : 1,
        child: Pressable(
          scale: 0.9,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: c, size: 23),
                const SizedBox(height: 3),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: c),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Rand der Leinwand, Raster und Mittellinie.
class _CanvasPainter extends CustomPainter {
  final double s;
  final bool grid, guide;
  _CanvasPainter(this.s, this.grid, this.guide);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawRSuperellipse(RSuperellipse.fromRectAndRadius(Offset.zero & size, const Radius.circular(12)), p);
    if (grid) {
      final g = Paint()
        ..color = Colors.white.withValues(alpha: 0.12)
        ..strokeWidth = 1;
      for (var x = 0.0; x <= size.width; x += 16 * s) {
        canvas.drawLine(Offset(x, 0), Offset(x, size.height), g);
      }
      for (var y = 0.0; y <= size.height; y += 16 * s) {
        canvas.drawLine(Offset(0, y), Offset(size.width, y), g);
      }
    }
    if (guide) {
      final c = Paint()
        ..color = const Color(0xFFFF375F)
        ..strokeWidth = 1.5;
      canvas.drawLine(Offset(size.width / 2, 0), Offset(size.width / 2, size.height), c);
    }
  }

  @override
  bool shouldRepaint(_CanvasPainter old) => old.s != s || old.grid != grid || old.guide != guide;
}

/// Farbauswahl: Standard/keine, Farbpunkte und eigener Farbton.
class _ColorPick extends StatefulWidget {
  final int? value;
  final String? noneLabel; // null = keine "ohne"-Option
  final ValueChanged<int?> onChanged;
  const _ColorPick({required this.value, required this.onChanged, this.noneLabel});
  @override
  State<_ColorPick> createState() => _ColorPickState();
}

class _ColorPickState extends State<_ColorPick> {
  bool _custom = false;

  @override
  Widget build(BuildContext context) {
    final v = widget.value;
    Widget dot(int? c) {
      final sel = c == v && !_custom;
      final col = c == null ? accent : Color(c);
      return Pressable(
        scale: 0.88,
        onTap: () {
          setState(() => _custom = false);
          widget.onChanged(c);
        },
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: col,
            shape: BoxShape.circle,
            border: Border.all(color: sel ? Colors.white : Colors.white.withValues(alpha: 0.35), width: sel ? 3 : 1),
            boxShadow: sel ? [BoxShadow(color: col.withValues(alpha: 0.6), blurRadius: 10)] : null,
          ),
          child: c == null ? Icon(AppIcons.palette, size: 15, color: onAccent(col)) : null,
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 9,
          runSpacing: 9,
          children: [
            if (widget.noneLabel != null) Tooltip(message: widget.noneLabel!, child: dot(null)),
            for (final c in _swatches) dot(c),
            Pressable(
              scale: 0.88,
              onTap: () => setState(() => _custom = !_custom),
              child: Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: SweepGradient(
                    colors: [for (var h = 0; h <= 360; h += 60) HSVColor.fromAHSV(1, h.toDouble(), 0.9, 1).toColor()],
                  ),
                  border: Border.all(color: Colors.white, width: _custom ? 3 : 1),
                ),
              ),
            ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          alignment: Alignment.topCenter,
          child: !_custom
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: HueSlider(
                    hue: v == null ? HSVColor.fromColor(accent).hue : HSVColor.fromColor(Color(v)).hue,
                    onChanged: (h) => widget.onChanged(HSVColor.fromAHSV(1, h, 0.85, 1).toColor().toARGB32()),
                  ),
                ),
        ),
      ],
    );
  }
}
