// 4.3.0: Englisch. LIndy wird auf Deutsch geschrieben; mit Sprache = English uebersetzt dieses
// "Text"-Widget jeden angezeigten Text beim Zeichnen (Woerterbuch in i18n_en.dart).
// Die Dateien importieren Flutter mit "hide Text" und bekommen dieses Text hier - dieselbe API
// (auch const und Text.rich), nur dass der Text vorher durch tr() geht.
// Eigene Inhalte (Taetigkeiten, Namen) mit KeepText zeigen: die werden nie uebersetzt.
import 'package:flutter/material.dart' as m;

import 'i18n_en.dart';

/// Aktuelle Sprache ('de' oder 'en'); main.dart setzt sie aus den Einstellungen.
String appLang = 'de';

/// Uebersetzt einen fertigen Text (Deutsch -> aktuelle Sprache). Unbekanntes bleibt wie es ist.
String tr(String s) {
  if (appLang != 'en' || s.isEmpty) return s;
  final c = _cache[s];
  if (c != null) return c;
  final out = _translate(s);
  if (_cache.length > 6000) _cache.clear();
  _cache[s] = out;
  return out;
}

final _cache = <String, String>{};
final _date = RegExp(
  r'^(Montag|Dienstag|Mittwoch|Donnerstag|Freitag|Samstag|Sonntag|MONTAG|DIENSTAG|MITTWOCH|DONNERSTAG|FREITAG|SAMSTAG|SONNTAG), '
  r'(\d{1,2})\.(?: (\S+))?(.*)$',
);
final _letters = RegExp(r'[A-Za-zÄÖÜäöüß]{2}');
Map<String, String>? _upper;
List<_Tpl>? _tpls;

class _Tpl {
  final RegExp re, reUpper;
  final String en;
  final String anchor; // laengstes festes Stueck (schneller Vorfilter)
  _Tpl(this.re, this.reUpper, this.en, this.anchor);
}

List<_Tpl> _buildTpls() {
  final out = <_Tpl>[];
  for (final e in kEnTpl.entries) {
    final parts = e.key.split(RegExp(r'\{\d+\}'));
    final idx = [for (final x in RegExp(r'\{(\d+)\}').allMatches(e.key)) int.parse(x.group(1)!)];
    final b = StringBuffer('^');
    for (var i = 0; i < parts.length; i++) {
      b.write(RegExp.escape(parts[i]));
      if (i < idx.length) b.write('(?<g${idx[i]}>.+?)');
    }
    b.write(r'$');
    var anchor = '';
    for (final p in parts) {
      if (p.trim().length > anchor.length) anchor = p.trim();
    }
    out.add(
      _Tpl(
        RegExp(b.toString(), dotAll: true),
        RegExp(b.toString().toUpperCase().replaceAll('(?<G', '(?<g'), dotAll: true),
        e.value,
        anchor,
      ),
    );
  }
  // spezifischere (laengere feste Teile) zuerst
  out.sort((a, b) => b.anchor.length.compareTo(a.anchor.length));
  return out;
}

String _translate(String s) {
  if (!_letters.hasMatch(s)) return s;
  final lead = RegExp(r'^\s*').stringMatch(s) ?? '';
  final trail = RegExp(r'\s*$').stringMatch(s.substring(lead.length)) ?? '';
  final t = s.substring(lead.length, s.length - trail.length);
  if (t.isEmpty) return s;
  final r = _core(t);
  return r == null ? s : '$lead$r$trail';
}

String? _core(String t) {
  final ex = kEn[t];
  if (ex != null) return ex;
  // GROSSBUCHSTABEN (z. B. Datum ueber dem Titel in LiquidOS)
  final up = t == t.toUpperCase() && RegExp(r'[A-ZÄÖÜ]{4}').hasMatch(t);
  if (up) {
    final u = (_upper ??= {for (final e in kEn.entries) e.key.toUpperCase(): e.value})[t];
    if (u != null) return u.toUpperCase();
  }
  // Datum: "Donnerstag, 17. Dezember" -> "Thursday, 17 December" (auch in GROSS)
  final dm = _date.firstMatch(t);
  if (dm != null) {
    String w(String x) => up ? (_upper![x]?.toUpperCase() ?? x) : (kEn[x] ?? x);
    final r = '${w(dm.group(1)!)}, ${dm.group(2)}${dm.group(3) == null ? '.' : ' ${w(dm.group(3)!)}'}';
    return dm.group(4)!.isEmpty ? r : '$r${_core(dm.group(4)!) ?? dm.group(4)}';
  }
  for (final p in _tpls ??= _buildTpls()) {
    if (p.anchor.isNotEmpty && !(up ? t.contains(p.anchor.toUpperCase()) : t.contains(p.anchor))) continue;
    final mm = (up ? p.reUpper : p.re).firstMatch(t);
    if (mm == null) continue;
    final res = p.en.replaceAllMapped(RegExp(r'\{(\d+)\}'), (x) {
      final v = mm.namedGroup('g${x.group(1)}') ?? '';
      // eingesetzte Teile (z. B. Wochentag, "jetzt · R112") selbst uebersetzen; kuerzer als t, endet also
      if (v.length >= t.length) return v;
      final w = _core(v);
      return w == null ? v : (up ? w.toUpperCase() : w);
    });
    return up ? res.toUpperCase() : res;
  }
  // zusammengesetzte Texte ("jetzt · R112 · bis 11:35"): Stueck fuer Stueck
  if (t.contains(' · ')) {
    final parts = t.split(' · ');
    var changed = false;
    final out = [
      for (final p in parts)
        () {
          final x = p.trim().isEmpty ? null : _core(p.trim());
          if (x != null) changed = true;
          return x ?? p;
        }(),
    ];
    if (changed) return out.join(' · ');
  }
  return null;
}

/// Sprache fuer die Widgets darunter: wechselt sie, zeichnen alle Texte neu.
class I18nScope extends m.InheritedWidget {
  final String lang;
  const I18nScope({super.key, required this.lang, required super.child});
  static String of(m.BuildContext c) => c.dependOnInheritedWidgetOfExactType<I18nScope>()?.lang ?? appLang;
  @override
  bool updateShouldNotify(I18nScope old) => old.lang != lang;
}

m.InlineSpan _trSpan(m.InlineSpan s) {
  if (s is! m.TextSpan) return s;
  final t = s.text;
  return m.TextSpan(
    text: t == null ? null : tr(t),
    children: s.children == null ? null : [for (final c in s.children!) _trSpan(c)],
    style: s.style,
    recognizer: s.recognizer,
    mouseCursor: s.mouseCursor,
    onEnter: s.onEnter,
    onExit: s.onExit,
    semanticsLabel: s.semanticsLabel,
    locale: s.locale,
    spellOut: s.spellOut,
  );
}

/// Wie Flutters Text, uebersetzt aber den Inhalt (siehe oben).
class Text extends m.StatelessWidget {
  final String? data;
  final m.InlineSpan? textSpan;
  final m.TextStyle? style;
  final m.StrutStyle? strutStyle;
  final m.TextAlign? textAlign;
  final m.TextDirection? textDirection;
  final m.Locale? locale;
  final bool? softWrap;
  final m.TextOverflow? overflow;
  final m.TextScaler? textScaler;
  final int? maxLines;
  final String? semanticsLabel;
  final m.TextWidthBasis? textWidthBasis;
  final m.TextHeightBehavior? textHeightBehavior;
  final bool keep;

  const Text(
    String this.data, {
    super.key,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
  }) : textSpan = null,
       keep = false;

  const Text.rich(
    m.InlineSpan this.textSpan, {
    super.key,
    this.style,
    this.strutStyle,
    this.textAlign,
    this.textDirection,
    this.locale,
    this.softWrap,
    this.overflow,
    this.textScaler,
    this.maxLines,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
  }) : data = null,
       keep = false;

  const Text._keep(
    String this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.overflow,
    this.maxLines,
    this.softWrap,
  }) : textSpan = null,
       strutStyle = null,
       textDirection = null,
       locale = null,
       textScaler = null,
       semanticsLabel = null,
       textWidthBasis = null,
       textHeightBehavior = null,
       keep = true;

  @override
  m.Widget build(m.BuildContext context) {
    final en = I18nScope.of(context) == 'en' && !keep;
    final d = data;
    if (d != null) {
      return m.Text(
        en ? tr(d) : d,
        style: style,
        strutStyle: strutStyle,
        textAlign: textAlign,
        textDirection: textDirection,
        locale: locale,
        softWrap: softWrap,
        overflow: overflow,
        textScaler: textScaler,
        maxLines: maxLines,
        semanticsLabel: semanticsLabel,
        textWidthBasis: textWidthBasis,
        textHeightBehavior: textHeightBehavior,
      );
    }
    return m.Text.rich(
      en ? _trSpan(textSpan!) : textSpan!,
      style: style,
      strutStyle: strutStyle,
      textAlign: textAlign,
      textDirection: textDirection,
      locale: locale,
      softWrap: softWrap,
      overflow: overflow,
      textScaler: textScaler,
      maxLines: maxLines,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
    );
  }
}

/// Text, der nie uebersetzt wird (eigene Eintraege, Namen, Fachkuerzel).
class KeepText extends Text {
  const KeepText(super.data, {super.key, super.style, super.textAlign, super.overflow, super.maxLines, super.softWrap})
    : super._keep();
}

/// Texte in Daten fuer Android (Widgets, Benachrichtigungen) uebersetzen. Nur Text-Felder,
/// keine Kennungen, Farben oder Fachnamen.
const _textKeys = {'a', 'b', 't', 's', 'l', 'title', 'text', 'label'};
Object? trJson(Object? v, [String k = '']) {
  if (appLang != 'en') return v;
  if (v is String) return _textKeys.contains(k) ? tr(v) : v;
  if (v is List) return [for (final x in v) trJson(x, k)];
  if (v is Map) return {for (final e in v.entries) e.key: trJson(e.value, '${e.key}')};
  return v;
}
