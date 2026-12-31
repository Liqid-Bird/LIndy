import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../api/indy_api.dart';
import '../i18n.dart';
import 'insights.dart';

/// Die Standardschrift im PDF kennt nur westeuropaeische Zeichen: Rest ersetzen.
String _safe(Object? v) {
  const map = {
    'č': 'c',
    'ć': 'c',
    'Č': 'C',
    'Ć': 'C',
    'ř': 'r',
    'Ř': 'R',
    'ł': 'l',
    'Ł': 'L',
    'ő': 'ö',
    'ű': 'ü',
    'ę': 'e',
    'ą': 'a',
    'ś': 's',
    'ń': 'n',
    'ź': 'z',
    'ż': 'z',
    'ğ': 'g',
    'ş': 's',
    'ı': 'i',
    'đ': 'd',
    'Đ': 'D',
    '–': '-',
    '—': '-',
    '„': '"',
    '“': '"',
    '”': '"',
    '‚': "'",
    '‘': "'",
    '’': "'",
    '·': '-',
  };
  final b = StringBuffer();
  for (final r in tr('${v ?? ''}').runes) {
    final ch = String.fromCharCode(r);
    final m = map[ch];
    if (m != null) {
      b.write(m);
    } else if (r < 256) {
      b.write(ch);
    } else if ('ŠšŽžŒœŸ€'.contains(ch)) {
      b.write(ch);
    } else {
      b.write('?');
    }
  }
  return b.toString();
}

const _statusText = {1: 'abgezeichnet', 0: 'offen', 2: 'heute', 3: 'Lehrer abwesend', 4: 'vom KV erledigt'};

/// Erstellt die IndY-Uebersicht als PDF und gibt den Dateipfad zurueck.
Future<String> buildReportPdf({
  required Map<String, dynamic>? stats,
  required Map<String, String> names,
  required List<dynamic>? missing,
  String? student,
  String? className,
}) async {
  final s = stats ?? const <String, dynamic>{};
  int i(String k) => (s[k] as num?)?.toInt() ?? 0;
  final hours = i('hours'), signed = i('signed');
  final due = (s['due'] as num?)?.toInt() ?? hours;
  final quote = due == 0 ? 0 : (signed * 100 / due).round();
  final log = [...logOf(stats)]..sort((a, b) => a.d.compareTo(b.d) != 0 ? a.d.compareTo(b.d) : a.h.compareTo(b.h));
  String nm(String t) => names[t]?.isNotEmpty == true ? '${names[t]} ($t)' : t;
  final now = DateTime.now();
  final teachers = ((s['teachers'] as Map?)?.cast<String, dynamic>() ?? const <String, dynamic>{}).entries.toList()
    ..sort((a, b) => ((b.value as num?) ?? 0).compareTo((a.value as num?) ?? 0));

  final doc = pw.Document(title: 'IndY-Übersicht', author: _safe(student ?? 'LIndy'));
  final accent = PdfColor.fromInt(0xFF5E5CE6);
  pw.Widget kv(String k, String v) => pw.Container(
    width: 120,
    padding: const pw.EdgeInsets.all(8),
    margin: const pw.EdgeInsets.only(right: 8, bottom: 8),
    decoration: pw.BoxDecoration(
      color: PdfColor.fromInt(0xFFF1F0FF),
      borderRadius: const pw.BorderRadius.all(pw.Radius.circular(6)),
    ),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(_safe(k), style: pw.TextStyle(fontSize: 8, color: PdfColors.grey700)),
        pw.SizedBox(height: 2),
        pw.Text(_safe(v), style: pw.TextStyle(fontSize: 16, fontWeight: pw.FontWeight.bold)),
      ],
    ),
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(36, 36, 36, 40),
      footer: (ctx) => pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            _safe('Erstellt mit LIndy am ${dmy(ymd(now))}'),
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
          pw.Text(
            _safe('Seite ${ctx.pageNumber} von ${ctx.pagesCount}'),
            style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
          ),
        ],
      ),
      build: (ctx) => [
        pw.Text(
          _safe('IndY-Übersicht'),
          style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold, color: accent),
        ),
        pw.Text(
          _safe('Schuljahr ${seasonLabel(now)} · Stand ${dmy(ymd(now))}'),
          style: const pw.TextStyle(fontSize: 11, color: PdfColors.grey700),
        ),
        if (student != null) ...[
          pw.SizedBox(height: 6),
          pw.Text(
            _safe('$student${className != null ? ' · $className' : ''}'),
            style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
          ),
        ],
        pw.SizedBox(height: 16),
        pw.Wrap(
          children: [
            kv('IndY-Stunden', '$hours'),
            kv('Abgezeichnet', '$signed von $due ($quote %)'),
            kv('Noch offen', '${(due - signed).clamp(0, 1 << 30)}'),
            kv('Fehlstunden', missing == null ? '-' : '${missing.length}'),
            kv('Lehrer', '${teachers.length}'),
            kv('Längste Serie', '${i('streak')} Tage'),
          ],
        ),
        if (teachers.isNotEmpty) ...[
          pw.SizedBox(height: 12),
          pw.Text(_safe('Stunden pro Lehrer'), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: [
              for (final h in const ['Lehrer', 'Stunden']) _safe(h),
            ],
            data: [
              for (final t in teachers) [_safe(nm(t.key)), '${t.value}'],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white, fontSize: 9),
            headerDecoration: pw.BoxDecoration(color: accent),
            cellStyle: const pw.TextStyle(fontSize: 9),
            cellAlignments: {1: pw.Alignment.centerRight},
          ),
        ],
        if (missing != null && missing.isNotEmpty) ...[
          pw.SizedBox(height: 14),
          pw.Text(_safe('Fehlstunden'), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          for (final m in missing)
            pw.Bullet(text: _safe(m is Map ? m.values.join(' · ') : '$m'), style: const pw.TextStyle(fontSize: 9)),
        ],
        if (log.isNotEmpty) ...[
          pw.SizedBox(height: 14),
          pw.Text(_safe('Alle IndY-Stunden'), style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold)),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: [
              for (final h in const ['Datum', 'Std.', 'Lehrer', 'Fach', 'Art', 'Status']) _safe(h),
            ],
            data: [
              for (final e in log)
                [
                  dmy(e.d),
                  '${e.h}',
                  _safe(e.t.map(nm).join(', ')),
                  _safe(e.s ?? ''),
                  _safe(e.k == 's' ? 'Special' : (e.k == 'e' ? 'Veranstaltung' : 'IndY')),
                  _safe(_statusText[e.g] ?? ''),
                ],
            ],
            headerStyle: pw.TextStyle(fontWeight: pw.FontWeight.bold, color: PdfColors.white, fontSize: 8),
            headerDecoration: pw.BoxDecoration(color: accent),
            cellStyle: const pw.TextStyle(fontSize: 8),
            oddRowDecoration: pw.BoxDecoration(color: PdfColor.fromInt(0xFFF6F6FA)),
          ),
        ] else
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 14),
            child: pw.Text(
              _safe('Die Stundenliste erscheint, sobald die Statistik im Profil einmal neu geladen wurde.'),
              style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
            ),
          ),
      ],
    ),
  );

  final dir = await getTemporaryDirectory();
  final f = File('${dir.path}/IndY_Uebersicht_${ymd(now)}.pdf');
  await f.writeAsBytes(await doc.save());
  return f.path;
}
