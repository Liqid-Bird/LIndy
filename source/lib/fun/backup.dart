import 'dart:convert';
import 'dart:io';

import 'package:file_selector/file_selector.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../api/indy_api.dart';

/// Sicherung aller LIndy-Einstellungen samt eigener Bilder (Profil, Hintergrund, Fotos)
/// als eine Datei. Anmeldedaten sind NICHT enthalten.
Future<String> createBackup() async {
  final p = await SharedPreferences.getInstance();
  final docs = await getApplicationDocumentsDirectory();
  final prefs = <String, Map<String, dynamic>>{};
  for (final k in p.getKeys()) {
    final v = p.get(k);
    final String t;
    if (v is bool) {
      t = 'b';
    } else if (v is int) {
      t = 'i';
    } else if (v is double) {
      t = 'd';
    } else if (v is String) {
      t = 's';
    } else if (v is List) {
      t = 'l';
    } else {
      continue;
    }
    prefs[k] = {'t': t, 'v': v};
  }
  final files = <String, String>{};
  await for (final e in docs.list(followLinks: false)) {
    if (e is! File) continue;
    final name = e.uri.pathSegments.isEmpty ? '' : e.uri.pathSegments.last;
    if (name.isEmpty || name.startsWith('.')) continue;
    if (await e.length() > 40 * 1024 * 1024) continue;
    files[name] = base64Encode(await e.readAsBytes());
  }
  final out = jsonEncode({
    'lindyBackup': 1,
    'created': DateTime.now().toIso8601String(),
    'docs': docs.path,
    'prefs': prefs,
    'files': files,
  });
  final dir = await getTemporaryDirectory();
  final f = File('${dir.path}/LIndy_Sicherung_${ymd(DateTime.now())}.json');
  await f.writeAsString(out);
  return f.path;
}

/// Sicherung waehlen und einspielen. Gibt die Zahl der Einstellungen zurueck,
/// null wenn abgebrochen. Danach muss die App neu starten.
Future<int?> restoreBackup() async {
  final x = await openFile(
    acceptedTypeGroups: [
      const XTypeGroup(label: 'LIndy-Sicherung', extensions: ['json'], mimeTypes: ['application/json', 'text/plain']),
    ],
  );
  if (x == null) return null;
  final m = jsonDecode(await x.readAsString());
  if (m is! Map || m['lindyBackup'] == null) throw Exception('Das ist keine LIndy-Sicherung.');
  final docs = await getApplicationDocumentsDirectory();
  final oldDocs = '${m['docs'] ?? ''}';
  // Bilder zurueckschreiben
  final files = (m['files'] as Map?) ?? const {};
  for (final e in files.entries) {
    final name = '${e.key}';
    if (name.contains('/') || name.contains('..')) continue;
    await File('${docs.path}/$name').writeAsBytes(base64Decode('${e.value}'));
  }
  String fix(String s) => oldDocs.isEmpty || oldDocs == docs.path ? s : s.replaceAll(oldDocs, docs.path);
  final p = await SharedPreferences.getInstance();
  final prefs = (m['prefs'] as Map?) ?? const {};
  var n = 0;
  for (final e in prefs.entries) {
    final k = '${e.key}';
    final v = e.value;
    if (v is! Map) continue;
    final val = v['v'];
    switch (v['t']) {
      case 'b':
        if (val is bool) await p.setBool(k, val);
      case 'i':
        if (val is num) await p.setInt(k, val.toInt());
      case 'd':
        if (val is num) await p.setDouble(k, val.toDouble());
      case 's':
        if (val is String) await p.setString(k, fix(val));
      case 'l':
        if (val is List) await p.setStringList(k, [for (final x in val) fix('$x')]);
      default:
        continue;
    }
    n++;
  }
  return n;
}
