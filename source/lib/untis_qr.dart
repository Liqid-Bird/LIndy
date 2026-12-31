import 'dart:typed_data';

import 'package:crypto/crypto.dart';

// ===================================================================
//  WebUntis-QR-Code ("Zugriff über Untis Mobile")
//  Inhalt: untis://setschool?url=xyz.webuntis.com&school=...&user=...&key=...&schoolNumber=...
// ===================================================================

class UntisQr {
  final String server, school, user, key, schoolNumber;
  const UntisQr({
    required this.server,
    required this.school,
    required this.user,
    required this.key,
    this.schoolNumber = '',
  });

  /// Liest den Text eines QR-Codes. null = kein WebUntis-Code.
  static UntisQr? parse(String raw) {
    final s = raw.trim();
    final q = s.indexOf('?');
    if (q < 0 || !s.toLowerCase().contains('setschool')) return null;
    final p = <String, String>{};
    for (final part in s.substring(q + 1).split('&')) {
      final i = part.indexOf('=');
      if (i <= 0) continue;
      final k = part.substring(0, i).trim().toLowerCase();
      final v = part.substring(i + 1);
      String dec;
      try {
        dec = Uri.decodeQueryComponent(v);
      } catch (_) {
        dec = v; // kaputte Kodierung (z. B. Umlaute): Rohtext nehmen
      }
      p[k] = dec.trim();
    }
    var server = p['url'] ?? '';
    server = server.replaceFirst(RegExp(r'^https?://'), '');
    final slash = server.indexOf('/');
    if (slash >= 0) server = server.substring(0, slash);
    final school = p['school'] ?? '';
    final user = p['user'] ?? '';
    final key = (p['key'] ?? '').replaceAll(RegExp(r'\s'), '');
    if (server.isEmpty || school.isEmpty || user.isEmpty || key.isEmpty) return null;
    return UntisQr(server: server, school: school, user: user, key: key, schoolNumber: p['schoolnumber'] ?? '');
  }
}

/// Base32 (RFC 4648) wie bei Authenticator-Apps. Unbekannte Zeichen werden uebersprungen.
Uint8List _base32(String s) {
  const alphabet = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ234567';
  final out = <int>[];
  var buffer = 0, bits = 0;
  for (final ch in s.toUpperCase().split('')) {
    final v = alphabet.indexOf(ch);
    if (v < 0) continue;
    buffer = ((buffer << 5) | v) & 0xFFFF;
    bits += 5;
    if (bits >= 8) {
      bits -= 8;
      out.add((buffer >> bits) & 0xFF);
    }
  }
  return Uint8List.fromList(out);
}

/// Einmal-Code (TOTP, 30 s, 6 Stellen, SHA-1) aus dem Schluessel im QR-Code.
int untisOtp(String secret, int timeMs) {
  final counter = timeMs ~/ 30000;
  final msg = Uint8List(8);
  var c = counter;
  for (var i = 7; i >= 0; i--) {
    msg[i] = c & 0xFF;
    c >>= 8;
  }
  final h = Hmac(sha1, _base32(secret)).convert(msg).bytes;
  final o = h[h.length - 1] & 0x0F;
  final bin = ((h[o] & 0x7F) << 24) | (h[o + 1] << 16) | (h[o + 2] << 8) | h[o + 3];
  return bin % 1000000;
}
