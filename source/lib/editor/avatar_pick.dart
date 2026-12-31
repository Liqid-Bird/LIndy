// Profilbild: Foto waehlen, runden Ausschnitt selbst festlegen, als kleines Bild speichern.
import 'dart:async';
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../settings.dart';
import '../ui/ui.dart';
import 'crop_editor.dart';

Future<void> _rm(String? p) async {
  if (p == null) return;
  try {
    await File(p).delete();
  } catch (_) {}
}

/// Neues Profilbild ([recrop] = false) oder nur den Ausschnitt des bisherigen Fotos aendern.
Future<void> pickAvatar(BuildContext context, {bool recrop = false}) async {
  final st = SettingsScope.of(context);
  final dir = await getApplicationDocumentsDirectory();
  final ts = DateTime.now().millisecondsSinceEpoch;
  String src;
  var crop = const CropResult(1, 0, 0);
  if (recrop && st.avatarSrc != null) {
    src = st.avatarSrc!;
    final p = st.avatarCrop.split(',').map((v) => double.tryParse(v) ?? 0).toList();
    if (p.length == 3) crop = CropResult(p[0] < 1 ? 1 : p[0], p[1], p[2]);
  } else {
    final x = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (x == null) return;
    final ext = x.name.contains('.') ? x.name.split('.').last.toLowerCase() : 'jpg';
    src = '${dir.path}/avatar_src_$ts.${RegExp(r'^[a-z0-9]{1,5}$').hasMatch(ext) ? ext : 'jpg'}';
    await File(x.path).copy(src);
    // GIFs bleiben ganz (sonst waere die Animation weg)
    if (src.endsWith('.gif')) {
      final oldA = st.avatarPath, oldS = st.avatarSrc;
      st.update(() {
        st.avatarPath = src;
        st.avatarSrc = null;
        st.avatarCrop = '1,0,0';
      });
      await _rm(oldA);
      if (oldS != src) await _rm(oldS);
      return;
    }
  }
  if (!context.mounted) return;
  final r = await showCropEditor(
    context,
    src,
    zoom: crop.zoom,
    ax: crop.ax,
    ay: crop.ay,
    title: 'Profilbild-Ausschnitt',
    circle: true,
  );
  if (r == null) {
    if (!recrop) await _rm(src); // abgebrochen: neues Foto wieder weg
    return;
  }
  final String out;
  try {
    out = await _bake(src, r, '${dir.path}/avatar_$ts.png');
  } catch (_) {
    if (context.mounted) showToast(context, 'Das Foto konnte nicht zugeschnitten werden.', error: true);
    if (!recrop) await _rm(src);
    return;
  }
  final oldA = st.avatarPath, oldS = st.avatarSrc;
  imageCache.clear();
  imageCache.clearLiveImages();
  st.update(() {
    st.avatarPath = out;
    st.avatarSrc = src;
    st.avatarCrop = '${r.zoom.toStringAsFixed(3)},${r.ax.toStringAsFixed(3)},${r.ay.toStringAsFixed(3)}';
  });
  if (oldA != out) await _rm(oldA);
  if (oldS != src) await _rm(oldS);
  Haptic.ok();
}

/// Profilbild samt Originalfoto loeschen.
Future<void> removeAvatar(AppSettings st) async {
  final a = st.avatarPath, s = st.avatarSrc;
  st.update(() {
    st.avatarPath = null;
    st.avatarSrc = null;
    st.avatarCrop = '1,0,0';
  });
  await _rm(a);
  await _rm(s);
}

/// Antippen des Profilbilds: ohne Bild gleich waehlen, sonst kurz fragen (neu, Ausschnitt, entfernen).
Future<void> avatarActions(BuildContext context) async {
  final st = SettingsScope.of(context);
  if (st.avatarPath == null) return pickAvatar(context);
  final r = await showGlassSheet<String>(
    context,
    Builder(
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GlassCell(
            icon: AppIcons.photo,
            iconColor: accent,
            title: 'Neues Foto wählen',
            onTap: () => Navigator.pop(ctx, 'new'),
          ),
          if (st.avatarSrc != null)
            GlassCell(
              icon: AppIcons.crop,
              iconColor: accent,
              title: 'Ausschnitt ändern',
              onTap: () => Navigator.pop(ctx, 'crop'),
            ),
          GlassCell(
            icon: AppIcons.trash,
            iconColor: const Color(0xFFFF453A),
            title: 'Profilbild entfernen',
            onTap: () => Navigator.pop(ctx, 'rm'),
          ),
        ],
      ),
    ),
    title: 'Profilbild',
  );
  if (!context.mounted) return;
  switch (r) {
    case 'new':
      await pickAvatar(context);
    case 'crop':
      await pickAvatar(context, recrop: true);
    case 'rm':
      await removeAvatar(st);
  }
}

/// Runden Ausschnitt als 600×600-PNG speichern (Kreis maskiert die Anzeige, das Bild bleibt quadratisch).
Future<String> _bake(String src, CropResult r, String dest) async {
  final img = await _load(src);
  try {
    final w = img.width.toDouble(), h = img.height.toDouble();
    final mn = math.min(w, h);
    final z = r.zoom < 1 ? 1.0 : r.zoom;
    // in Rahmen-Einheiten (Rahmen = 1): Bildgroesse nach "Cover" und Zoom, erlaubte Verschiebung
    final cw = w / mn * z, ch = h / mn * z;
    final mx = math.max(0.0, (cw - 1) / 2), my = math.max(0.0, (ch - 1) / 2);
    final dx = -r.ax * mx, dy = -r.ay * my;
    final ox = cw / 2 - dx - 0.5, oy = ch / 2 - dy - 0.5;
    final k = mn / z; // Bildpunkte je Rahmen-Einheit
    final srcRect = Rect.fromLTWH(ox * k, oy * k, k, k);
    const size = 600.0;
    final rec = ui.PictureRecorder();
    Canvas(
      rec,
    ).drawImageRect(img, srcRect, const Rect.fromLTWH(0, 0, size, size), Paint()..filterQuality = FilterQuality.high);
    final out = await rec.endRecording().toImage(size.toInt(), size.toInt());
    final bytes = await out.toByteData(format: ui.ImageByteFormat.png);
    out.dispose();
    if (bytes == null) throw StateError('png');
    await File(dest).writeAsBytes(bytes.buffer.asUint8List(), flush: true);
    return dest;
  } finally {
    img.dispose();
  }
}

/// Foto laden wie in der Anzeige (Drehung aus den Kameradaten), hoechstens 2048 px.
Future<ui.Image> _load(String path) {
  final c = Completer<ui.Image>();
  final stream = ResizeImage(
    FileImage(File(path)),
    width: 2048,
    height: 2048,
    policy: ResizeImagePolicy.fit,
  ).resolve(ImageConfiguration.empty);
  late final ImageStreamListener l;
  l = ImageStreamListener(
    (info, _) {
      if (!c.isCompleted) c.complete(info.image.clone());
      info.dispose();
      stream.removeListener(l);
    },
    onError: (e, st) {
      if (!c.isCompleted) c.completeError(e, st);
      stream.removeListener(l);
    },
  );
  stream.addListener(l);
  return c.future;
}
