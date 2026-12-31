import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart' hide Text;
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'native.dart';
import 'settings.dart';
import 'ui/ui.dart';
import 'version.dart';
import 'i18n.dart';

// ===================================================================
//  Updates in der App: neue LIndy-Version finden, laden, installieren
// ===================================================================

class UpdateInfo {
  final int build;
  final String version, apk, notes;
  const UpdateInfo(this.build, this.version, this.apk, this.notes);
  bool get newer => build > kLindyBuild;
}

/// "nutzer/repo" oder ein github.com-Link -> (nutzer, repo)
(String, String)? _github(String src) {
  final s = src.trim();
  final m = RegExp(r'github\.com/([\w.-]+)/([\w.-]+)').firstMatch(s) ?? RegExp(r'^([\w.-]+)/([\w.-]+)$').firstMatch(s);
  if (m == null) return null;
  return (m.group(1)!, m.group(2)!.replaceAll(RegExp(r'\.git$'), ''));
}

int _buildFrom(String s) {
  // "v2.2.0+220", "b220", "LIndy-220.apk" ...
  final plus = RegExp(r'\+(\d+)').firstMatch(s);
  if (plus != null) return int.parse(plus.group(1)!);
  final b = RegExp(r'(?:^|[^\d.])b?(\d{3,})(?:\D|$)').firstMatch(s);
  return b == null ? 0 : int.parse(b.group(1)!);
}

/// Ein GitHub-Release -> UpdateInfo (null, wenn keine APK dabei ist)
UpdateInfo? _fromRelease(Map j) {
  final tag = '${j['tag_name'] ?? ''}';
  var build = _buildFrom(tag);
  for (final a in (j['assets'] as List? ?? const [])) {
    if (a is Map && '${a['name']}'.toLowerCase().endsWith('.apk')) {
      if (build == 0) build = _buildFrom('${a['name']}');
      final ver = RegExp(r'(\d+\.\d+(?:\.\d+)?)').firstMatch(tag)?.group(1) ?? tag;
      return UpdateInfo(build, ver, '${a['browser_download_url']}', '${j['body'] ?? ''}'.trim());
    }
  }
  return null;
}

/// Neueste Version aus der Update-Quelle (GitHub-Release oder update.json).
Future<UpdateInfo?> fetchUpdate(String source) async {
  final src = source.trim();
  if (src.isEmpty) return null;
  final gh = _github(src);
  if (gh != null) {
    final base = 'https://api.github.com/repos/${gh.$1}/${gh.$2}/releases';
    Future<http.Response> get(String u) =>
        http.get(Uri.parse(u), headers: {'Accept': 'application/vnd.github+json'}).timeout(const Duration(seconds: 15));
    final r = await get('$base/latest');
    if (r.statusCode < 300) {
      final j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is! Map) throw Exception('Unerwartete Antwort von GitHub.');
      return _fromRelease(j) ?? (throw Exception('Im neuesten Release fehlt die APK-Datei.'));
    }
    if (r.statusCode != 404) throw Exception('GitHub antwortet mit ${r.statusCode}.');
    // 404 bei "latest": es gibt kein veroeffentlichtes Voll-Release (nur Entwuerfe/Vorabversionen)
    // oder das Repository ist privat bzw. falsch geschrieben -> die Liste unterscheidet beides
    final l = await get('$base?per_page=20');
    if (l.statusCode == 404) {
      throw Exception(
        'GitHub findet ${gh.$1}/${gh.$2} nicht (404). Ist das Repository privat? '
        'Updates gehen nur aus einem öffentlichen Repository.',
      );
    }
    if (l.statusCode >= 300) throw Exception('GitHub antwortet mit ${l.statusCode}.');
    final all = jsonDecode(utf8.decode(l.bodyBytes));
    final rel = all is List ? all : const [];
    final found = [
      for (final j in rel)
        if (j is Map) _fromRelease(j),
    ].whereType<UpdateInfo>();
    if (found.isEmpty) throw Exception('Im Repository ${gh.$1}/${gh.$2} gibt es kein Release mit APK.');
    return found.reduce((a, b) => b.build > a.build ? b : a);
  }
  final r = await http.get(Uri.parse(src)).timeout(const Duration(seconds: 15));
  if (r.statusCode >= 300) throw Exception('Update-Quelle antwortet mit ${r.statusCode}.');
  final j = jsonDecode(utf8.decode(r.bodyBytes));
  if (j is! Map || j['apk'] == null) throw Exception('Die update.json ist ungültig.');
  return UpdateInfo((j['build'] as num?)?.toInt() ?? 0, '${j['version'] ?? '?'}', '${j['apk']}', '${j['notes'] ?? ''}');
}

int _shownBuild = 0;

/// Prueft auf Updates. [manual]: auch melden, wenn nichts Neues da ist.
Future<void> checkForUpdate(BuildContext context, AppSettings st, {bool manual = false}) async {
  if (LindyNative.ios) return; // iPhone: Updates kommen ueber TestFlight
  final p = await SharedPreferences.getInstance();
  if (!manual) {
    final last = p.getInt('updateCheck') ?? 0;
    if (DateTime.now().millisecondsSinceEpoch - last < 10 * 60 * 1000) return; // alle 10 Minuten
  }
  UpdateInfo? u;
  try {
    u = await fetchUpdate(st.updateSource);
    await p.setInt('updateCheck', DateTime.now().millisecondsSinceEpoch);
  } catch (e) {
    if (manual && context.mounted) showToast(context, '$e'.replaceFirst('Exception: ', ''), error: true);
    return;
  }
  if (!context.mounted) return;
  final info = u;
  if (info == null || !info.newer) {
    if (manual) showToast(context, 'LIndy ist aktuell ($kLindyVersion).');
    return;
  }
  if (!manual && p.getInt('updateSkip') == info.build) return;
  // automatisch hoechstens einmal pro Sitzung und Version zeigen (nicht alle 10 Minuten nerven)
  if (!manual && _shownBuild == info.build) return;
  _shownBuild = info.build;
  await showGlassSheet<void>(context, _UpdateSheet(info: info), title: 'Update verfügbar');
}

class _UpdateSheet extends StatefulWidget {
  final UpdateInfo info;
  const _UpdateSheet({required this.info});
  @override
  State<_UpdateSheet> createState() => _UpdateSheetState();
}

class _UpdateSheetState extends State<_UpdateSheet> {
  double? _progress;
  String? _err;
  bool _busy = false;

  Future<void> _install() async {
    setState(() {
      _busy = true;
      _err = null;
      _progress = 0;
    });
    try {
      if (!await LindyNative.canInstall()) {
        await LindyNative.openInstallSettings();
        throw Exception('Erlaube LIndy einmal „Unbekannte Apps installieren" und tippe dann nochmal auf Installieren.');
      }
      final dir = await getTemporaryDirectory();
      final f = File('${dir.path}/lindy_update.apk');
      final client = http.Client();
      try {
        final res = await client.send(http.Request('GET', Uri.parse(widget.info.apk)));
        if (res.statusCode >= 300) throw Exception('Download fehlgeschlagen (${res.statusCode}).');
        final total = res.contentLength ?? 0;
        final sink = f.openWrite();
        var got = 0;
        await for (final chunk in res.stream) {
          sink.add(chunk);
          got += chunk.length;
          if (total > 0 && mounted) setState(() => _progress = got / total);
        }
        await sink.close();
      } finally {
        client.close();
      }
      final r = await LindyNative.installApk(f.path);
      if (r != 'ok') throw Exception(r);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          _err = '$e'.replaceFirst('Exception: ', '');
          _busy = false;
          _progress = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final i = widget.info;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('LIndy ${i.version}', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        Text('Du hast $kLindyVersion', style: TextStyle(color: on.withValues(alpha: 0.65))),
        if (i.notes.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(i.notes, style: const TextStyle(fontSize: 14, height: 1.35)),
        ],
        const SizedBox(height: 18),
        if (_progress != null) ...[
          ClipRSuperellipse(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(value: _progress == 0 ? null : _progress, minHeight: 8, color: accent),
          ),
          const SizedBox(height: 12),
        ],
        if (_err != null) ...[
          Text(
            _err!,
            style: const TextStyle(color: Color(0xFFFF453A), fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
        ],
        GlassButton(label: 'Installieren', icon: AppIcons.update, loading: _busy, onPressed: _busy ? null : _install),
        const SizedBox(height: 8),
        GlassButton(
          label: 'Diese Version überspringen',
          filled: false,
          onPressed: _busy
              ? null
              : () async {
                  final p = await SharedPreferences.getInstance();
                  await p.setInt('updateSkip', i.build);
                  if (context.mounted) Navigator.pop(context);
                },
        ),
      ],
    );
  }
}
