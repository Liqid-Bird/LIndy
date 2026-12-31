// Lunara: KI-Zusammenfassungen (eigene KI auf eigenem Server).
// Fertig eingebaut, aber AUS, bis das grosse KI-Update kommt (kAiFeatures = true).
import 'dart:async';
import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../mail/gmail.dart';

/// Schalter fuer alle KI-Funktionen. Erst mit dem KI-Update auf true setzen.
const kAiFeatures = false;

/// Zugang zu Lunara. Liegt verschluesselt nur auf dem Handy, nie in der APK.
class LunaraConfig {
  final String baseUrl, apiKey, model;
  const LunaraConfig({required this.baseUrl, required this.apiKey, this.model = 'lunara'});
}

class LunaraException implements Exception {
  final String message;
  const LunaraException(this.message);
  @override
  String toString() => message;
}

class Lunara {
  Lunara._();
  static const _store = FlutterSecureStorage();
  static LunaraConfig? _cfg;
  static bool _consent = false;
  static bool _loaded = false;
  static final _cache = <String, String>{}; // Mail-ID -> Zusammenfassung (nur fuer diese Sitzung)

  /// Einstellungen vom Handy laden (einmal beim Start oder vor der ersten Nutzung).
  static Future<void> load() async {
    if (_loaded) return;
    _loaded = true;
    try {
      final url = await _store.read(key: 'lunaraUrl');
      final key = await _store.read(key: 'lunaraKey');
      final model = await _store.read(key: 'lunaraModel');
      if (url != null && url.isNotEmpty) {
        _cfg = LunaraConfig(baseUrl: url, apiKey: key ?? '', model: model ?? 'lunara');
      }
      _consent = await _store.read(key: 'lunaraConsent') == '1';
    } catch (_) {}
  }

  /// Nur nutzbar, wenn das KI-Update aktiv ist, Lunara eingerichtet ist und der Nutzer zugestimmt hat,
  /// dass Mail-Inhalte an Lunara gehen.
  static bool get enabled => kAiFeatures && _cfg != null && _consent;
  static bool get consent => _consent;
  static LunaraConfig? get config => _cfg;

  static Future<void> configure(LunaraConfig? c) async {
    _cfg = c;
    if (c == null) {
      for (final k in ['lunaraUrl', 'lunaraKey', 'lunaraModel']) {
        await _store.delete(key: k);
      }
      return;
    }
    await _store.write(key: 'lunaraUrl', value: c.baseUrl);
    await _store.write(key: 'lunaraKey', value: c.apiKey);
    await _store.write(key: 'lunaraModel', value: c.model);
  }

  static Future<void> setConsent(bool v) async {
    _consent = v;
    if (!v) _cache.clear();
    await _store.write(key: 'lunaraConsent', value: v ? '1' : '0');
  }

  static const _mailPrompt =
      'Du bist Lunara und fasst E-Mails für Schülerinnen und Schüler zusammen. '
      'Antworte auf Deutsch in höchstens drei kurzen Stichpunkten (je eine Zeile, beginnend mit "• "). '
      'Nenne zuerst, was zu tun ist und bis wann (Datum/Uhrzeit), dann das Wichtigste. '
      'Keine Begrüßung, keine Einleitung, nichts erfinden.';

  static const _inboxPrompt =
      'Du bist Lunara. Du bekommst eine Liste neuer E-Mails (Absender, Betreff, Vorschau). '
      'Fasse auf Deutsch in höchstens fünf Stichpunkten zusammen, was wichtig ist '
      '(Fristen, Termine, Aufgaben zuerst). Werbung und Newsletter weglassen. Nichts erfinden.';

  /// Eine Mail zusammenfassen.
  static Future<String> summarizeMail(MailMessage m) async {
    final hit = _cache[m.head.id];
    if (hit != null) return hit;
    var body = m.plain;
    if (body.length > 6000) body = '${body.substring(0, 6000)} …';
    final out = await _chat(
      _mailPrompt,
      'Von: ${m.head.fromName} <${m.head.fromMail}>\nBetreff: ${m.head.subject}\n\n$body',
    );
    return _cache[m.head.id] = out;
  }

  /// Posteingang (z. B. ungelesene Mails) in wenigen Punkten.
  static Future<String> summarizeInbox(List<MailSummary> mails) async {
    if (mails.isEmpty) return 'Keine neuen E-Mails.';
    final list = mails.take(25).map((m) => '- ${m.fromName}: ${m.subject} — ${m.snippet}').join('\n');
    return _chat(_inboxPrompt, list);
  }

  /// OpenAI-kompatibler Chat-Aufruf (POST {baseUrl}/v1/chat/completions).
  static Future<String> _chat(String system, String user) async {
    await load();
    final c = _cfg;
    if (!enabled || c == null) throw const LunaraException('KI-Zusammenfassung ist noch nicht verfügbar.');
    final base = c.baseUrl.endsWith('/') ? c.baseUrl.substring(0, c.baseUrl.length - 1) : c.baseUrl;
    final url = base.endsWith('/v1') ? '$base/chat/completions' : '$base/v1/chat/completions';
    final http.Response r;
    try {
      r = await http
          .post(
            Uri.parse(url),
            headers: {
              'Content-Type': 'application/json',
              if (c.apiKey.isNotEmpty) 'Authorization': 'Bearer ${c.apiKey}',
            },
            body: jsonEncode({
              'model': c.model,
              'temperature': 0.2,
              'max_tokens': 350,
              'messages': [
                {'role': 'system', 'content': system},
                {'role': 'user', 'content': user},
              ],
            }),
          )
          .timeout(const Duration(seconds: 40));
    } on TimeoutException {
      throw const LunaraException('Lunara antwortet gerade nicht.');
    } catch (_) {
      throw const LunaraException('Lunara ist nicht erreichbar.');
    }
    if (r.statusCode == 401 || r.statusCode == 403) throw const LunaraException('Lunara-Zugang ungültig.');
    if (r.statusCode >= 300) throw LunaraException('Lunara-Fehler (${r.statusCode}).');
    try {
      final j = jsonDecode(utf8.decode(r.bodyBytes)) as Map<String, dynamic>;
      final text = ((j['choices'] as List).first as Map)['message']['content'] as String;
      return text.trim();
    } catch (_) {
      throw const LunaraException('Lunara hat unerwartet geantwortet.');
    }
  }
}
