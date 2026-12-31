import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Teilt ein Widget (hinter einem RepaintBoundary mit [key]) als PNG-Bild.
Future<void> shareWidgetImage(GlobalKey key, String fileName, {String? text, double pixelRatio = 3}) async {
  final obj = key.currentContext?.findRenderObject();
  if (obj is! RenderRepaintBoundary) throw Exception('Bild nicht bereit');
  final img = await obj.toImage(pixelRatio: pixelRatio);
  final data = await img.toByteData(format: ui.ImageByteFormat.png);
  img.dispose();
  if (data == null) throw Exception('Bild konnte nicht erstellt werden');
  final dir = await getTemporaryDirectory();
  final f = File('${dir.path}/$fileName');
  await f.writeAsBytes(data.buffer.asUint8List());
  await shareFile(f.path, text: text);
}

Future<void> shareFile(String path, {String? text}) async {
  await SharePlus.instance.share(ShareParams(files: [XFile(path)], text: text));
}

Future<void> shareText(String text) async {
  await SharePlus.instance.share(ShareParams(text: text));
}
