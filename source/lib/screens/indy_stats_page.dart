import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;

import '../fun/insights.dart';
import '../fun/share_util.dart';
import '../settings.dart';
import '../ui/ui.dart';
import '../i18n.dart';

// 4.3.0: "Meine IndY-Statistik" wie in LIndy Web (und auf der IndY-Seite):
// zwei Torten (nach Typ, nach Fach), Tabelle aller Eintraege mit Suche, Sortieren und Seiten,
// dazu der Schuelerbericht als PDF. Antippen eines Tortenstuecks: es springt heraus, bekommt einen
// hellen Ring, der Rest wird blass, die Beschriftung fett und ein Kaertchen zeigt die Anzahl.

/// Farben wie Highcharts (die IndY-Seite nutzt dieselben).
const _hc = [
  Color(0xFF2CAFFE),
  Color(0xFF544FC5),
  Color(0xFF00E272),
  Color(0xFFFE6A35),
  Color(0xFF6B8ABC),
  Color(0xFFD568FB),
  Color(0xFF2EE0CA),
  Color(0xFFFA4B42),
  Color(0xFFFEB56A),
  Color(0xFF91E8E1),
];
const _typeName = {'n': 'Reguläre Einträge', 's': 'Special IndY', 'e': 'Schulveranstaltung'};

class IndyStatsPage extends StatefulWidget {
  final Map<String, dynamic>? stats;
  final Map<String, String> names;
  final Future<String> Function()? exportPdf;
  const IndyStatsPage({super.key, required this.stats, required this.names, this.exportPdf});
  @override
  State<IndyStatsPage> createState() => _IndyStatsPageState();
}

class _IndyStatsPageState extends State<IndyStatsPage> {
  int _per = 10, _page = 0, _dir = 1;
  String _sort = 'd', _q = '';
  bool _busy = false;

  Comparable<Object> _val(LogEntry x, String k) => switch (k) {
    't' => x.t.join(', '),
    'h' => x.h,
    'a' => x.a ?? '',
    's' => x.s ?? '',
    _ => x.d,
  };

  List<LogEntry> _filtered(List<LogEntry> log) {
    final q = _q.trim().toLowerCase();
    final l = log
        .where((x) => q.isEmpty || '${x.t.join(' ')} ${x.d} ${x.h} ${x.a ?? ''} ${x.s ?? ''}'.toLowerCase().contains(q))
        .toList();
    l.sort((a, b) {
      final c = _val(a, _sort).compareTo(_val(b, _sort)) * _dir;
      if (c != 0) return c;
      final d = a.d.compareTo(b.d);
      return d != 0 ? d : a.h.compareTo(b.h);
    });
    return l;
  }

  Future<void> _pdf() async {
    final f = widget.exportPdf;
    if (f == null || _busy) return;
    _busy = true;
    showToast(context, 'PDF wird erstellt …');
    try {
      await shareFile(await f(), text: 'Meine IndY-Übersicht');
    } catch (e) {
      if (mounted) showToast(context, 'PDF ging nicht: $e', error: true);
    }
    _busy = false;
  }

  @override
  Widget build(BuildContext context) {
    final st = SettingsScope.of(context);
    final on = Theme.of(context).colorScheme.onSurface;
    final log = logOf(widget.stats);
    final byType = <String, int>{}, bySub = <String, int>{};
    for (final x in log) {
      byType[x.k] = (byType[x.k] ?? 0) + 1;
      final s = x.s;
      if (s != null && x.k != 'e') bySub[s] = (bySub[s] ?? 0) + 1;
    }
    final typeData = (byType.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
        .map((e) => (_typeName[e.key] ?? e.key, e.value))
        .toList();
    final subData = (bySub.entries.toList()..sort((a, b) => b.value.compareTo(a.value)))
        .map((e) => (e.key, e.value))
        .toList();
    final rows = _filtered(log);
    final pages = math.max(1, (rows.length / _per).ceil());
    if (_page >= pages) _page = pages - 1;
    final a = _page * _per;
    final part = rows.skip(a).take(_per).toList();
    final wide = MediaQuery.sizeOf(context).width >= 700;
    final muted = on.withValues(alpha: 0.6);

    Widget head(String k, String label) => Pressable(
      scale: 0.96,
      onTap: () => setState(() {
        _dir = _sort == k ? -_dir : 1;
        _sort = k;
      }),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(label, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800)),
            ),
            const SizedBox(width: 3),
            Icon(
              _sort == k ? (_dir > 0 ? AppIcons.up : AppIcons.down) : AppIcons.swap,
              size: 13,
              color: _sort == k ? accent : muted,
            ),
          ],
        ),
      ),
    );
    const widths = [80.0, 100.0, 64.0, 190.0, 100.0];
    Widget row(List<Widget> cells, {bool line = true}) => Container(
      decoration: BoxDecoration(
        border: line ? Border(top: BorderSide(color: on.withValues(alpha: 0.1))) : null,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, c) in cells.indexed)
            SizedBox(
              width: widths[i],
              child: Padding(padding: const EdgeInsets.only(right: 10), child: c),
            ),
        ],
      ),
    );
    Widget cell(String s) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Text(s, style: const TextStyle(fontSize: 13.5)),
    );

    return Scaffold(
      body: AppBackground(
        sigma: st.bgBlur,
        child: SafeArea(
          child: Column(
            children: [
              ScreenHeader(
                title: 'Meine IndY-Statistik',
                onBack: () => Navigator.pop(context),
                trailing: widget.exportPdf == null ? null : GlassIconButton(icon: AppIcons.pdf, size: 42, onTap: _pdf),
              ),
              Expanded(
                child: ListView(
                  physics: skinPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                  children: [
                    if (log.isEmpty)
                      const FrostCard(
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Text(
                            'Noch keine Einträge. Die Zahlen kommen, sobald das Profil das Schuljahr durchgezählt hat.',
                          ),
                        ),
                      )
                    else ...[
                      FrostCard(
                        radius: 26,
                        padding: const EdgeInsets.fromLTRB(8, 14, 8, 8),
                        child: Flex(
                          direction: wide ? Axis.horizontal : Axis.vertical,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final (title, data) in [
                              ('Einträge nach Typ', typeData),
                              ('Einträge nach Fach', subData),
                            ])
                              Flexible(
                                fit: wide ? FlexFit.tight : FlexFit.loose,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                                    const SizedBox(height: 4),
                                    _Pie(data: data),
                                  ],
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      FrostCard(
                        radius: 26,
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            GlassField(
                              hint: 'Suchen',
                              icon: AppIcons.search,
                              autocorrect: false,
                              onChanged: (v) => setState(() {
                                _q = v;
                                _page = 0;
                              }),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Text('Pro Seite', style: TextStyle(fontSize: 13, color: muted)),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: GlassSegments(
                                    height: 36,
                                    labels: const ['10', '25', '50', '100'],
                                    index: const [10, 25, 50, 100].indexOf(_per),
                                    onChanged: (i) => setState(() {
                                      _per = const [10, 25, 50, 100][i];
                                      _page = 0;
                                    }),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  row([
                                    head('t', 'Kürzel'),
                                    head('d', 'Tag'),
                                    head('h', 'Stunde'),
                                    head('a', 'Aktivität'),
                                    head('s', 'Fachgebiet'),
                                  ], line: false),
                                  if (part.isEmpty)
                                    row([
                                      cell('Keine passenden Einträge'),
                                      const SizedBox(),
                                      const SizedBox(),
                                      const SizedBox(),
                                      const SizedBox(),
                                    ]),
                                  for (final x in part)
                                    row([
                                      cell(x.t.join(', ')),
                                      cell(_dmy(x.d)),
                                      cell('${x.h}'),
                                      // Taetigkeit ist eigener Text: nicht uebersetzen
                                      Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 9),
                                        child: KeepText(x.a ?? '', style: const TextStyle(fontSize: 13.5)),
                                      ),
                                      cell(x.s ?? ''),
                                    ]),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    rows.isEmpty
                                        ? 'Zeige 0 Einträge'
                                        : 'Zeige ${a + 1} bis ${a + part.length} von ${rows.length} Einträgen',
                                    style: TextStyle(fontSize: 12.5, color: muted),
                                  ),
                                ),
                                GlassIconButton(
                                  icon: AppIcons.chevLeft,
                                  size: 38,
                                  onTap: _page > 0 ? () => setState(() => _page--) : null,
                                ),
                                const SizedBox(width: 6),
                                GlassIconButton(
                                  icon: AppIcons.chevRight,
                                  size: 38,
                                  onTap: _page < pages - 1 ? () => setState(() => _page++) : null,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// yyyy-mm-dd -> d.m.yyyy
String _dmy(String d) {
  final p = d.split('-');
  return p.length == 3 ? '${int.tryParse(p[2]) ?? p[2]}.${int.tryParse(p[1]) ?? p[1]}.${p[0]}' : d;
}

/// Tortendiagramm mit Beschriftung aussen. Antippen hebt ein Stueck hervor, nochmal oder daneben schliesst.
class _Pie extends StatefulWidget {
  final List<(String, int)> data;
  const _Pie({required this.data});
  @override
  State<_Pie> createState() => _PieState();
}

class _PieState extends State<_Pie> with SingleTickerProviderStateMixin {
  int? _sel;
  late final AnimationController _a = AnimationController(vsync: this, duration: const Duration(milliseconds: 260));

  @override
  void dispose() {
    _a.dispose();
    super.dispose();
  }

  void _tap(Offset p, Size size) {
    final sum = widget.data.fold<int>(0, (s, x) => s + x.$2);
    if (sum == 0) return;
    final g = _PiePainter.geo(size);
    final v = p - g.c;
    int? hit;
    if (v.distance <= g.r + 12) {
      // Winkel ab 12 Uhr im Uhrzeigersinn
      var ang = math.atan2(v.dy, v.dx) + math.pi / 2;
      if (ang < 0) ang += math.pi * 2;
      var a0 = 0.0;
      for (final (i, (_, n)) in widget.data.indexed) {
        final a1 = a0 + n / sum * math.pi * 2;
        if (ang >= a0 && ang < a1) hit = i;
        a0 = a1;
      }
    }
    Haptic.select();
    setState(() => _sel = hit == _sel ? null : hit);
    if (_sel != null) _a.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    final on = Theme.of(context).colorScheme.onSurface;
    final card = Theme.of(context).colorScheme.surface;
    if (widget.data.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(24),
        child: Text('Noch keine Einträge', style: TextStyle(color: on.withValues(alpha: 0.6))),
      );
    }
    // Beschriftungen vorher uebersetzen lassen (Typen); Fachkuerzel bleiben gleich
    final labels = [for (final (l, _) in widget.data) tr(l)];
    return LayoutBuilder(
      builder: (context, cons) {
        final size = Size(math.min(cons.maxWidth, 420), 230);
        final sel = _sel;
        final g = _PiePainter.geo(size);
        Widget? tip;
        if (sel != null && sel < widget.data.length) {
          final sum = widget.data.fold<int>(0, (s, x) => s + x.$2);
          var a0 = -math.pi / 2;
          for (var i = 0; i < sel; i++) {
            a0 += widget.data[i].$2 / sum * math.pi * 2;
          }
          final mid = a0 + widget.data[sel].$2 / sum * math.pi;
          final at = g.c + Offset(math.cos(mid), math.sin(mid)) * g.r * 0.55;
          tip = Positioned(
            left: (at.dx - 70).clamp(0.0, size.width - 140),
            top: (at.dy - 62).clamp(0.0, size.height - 52),
            width: 140,
            child: IgnorePointer(
              child: FadeTransition(
                opacity: _a,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                  decoration: ShapeDecoration(
                    color: Color.alphaBlend(card.withValues(alpha: 0.94), Colors.black),
                    shadows: const [BoxShadow(color: Color(0x33000000), blurRadius: 12, offset: Offset(0, 4))],
                    shape: RoundedSuperellipseBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(color: on.withValues(alpha: 0.12)),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      KeepText(
                        labels[sel],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: on.withValues(alpha: 0.75)),
                      ),
                      Row(
                        children: [
                          Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(color: _hc[sel % _hc.length], shape: BoxShape.circle),
                          ),
                          const SizedBox(width: 6),
                          const Text('Einträge: ', style: TextStyle(fontSize: 13)),
                          Text(
                            '${widget.data[sel].$2}',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }
        return Center(
          child: SizedBox(
            width: size.width,
            height: size.height,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: (d) => _tap(d.localPosition, size),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned.fill(
                    child: AnimatedBuilder(
                      animation: _a,
                      builder: (_, _) => CustomPaint(
                        painter: _PiePainter(
                          data: widget.data,
                          labels: labels,
                          sel: sel,
                          t: Curves.easeOutBack.transform(_a.value).clamp(0.0, 1.2),
                          text: on,
                          sep: card,
                        ),
                      ),
                    ),
                  ),
                  ?tip,
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _PiePainter extends CustomPainter {
  final List<(String, int)> data;
  final List<String> labels;
  final int? sel;
  final double t; // 0..1 Animation des gewaehlten Stuecks
  final Color text, sep;
  _PiePainter({
    required this.data,
    required this.labels,
    required this.sel,
    required this.t,
    required this.text,
    required this.sep,
  });

  static ({Offset c, double r}) geo(Size s) =>
      (c: Offset(s.width / 2, s.height / 2), r: math.min(s.height / 2 - 26, s.width / 2 - 70).clamp(40.0, 90.0));

  @override
  void paint(Canvas canvas, Size size) {
    final sum = data.fold<int>(0, (s, x) => s + x.$2);
    if (sum == 0) return;
    final g = geo(size);
    final act = sel != null;
    var a0 = -math.pi / 2;
    for (final (i, (_, n)) in data.indexed) {
      final sweep = n / sum * math.pi * 2;
      final mid = a0 + sweep / 2;
      final col = _hc[i % _hc.length];
      final on = i == sel;
      final fade = act && !on ? 0.25 : 1.0;
      final off = on ? Offset(math.cos(mid), math.sin(mid)) * 6 * t : Offset.zero;
      final c = g.c + off;
      final rect = Rect.fromCircle(center: c, radius: g.r);
      // Halo: heller Ring aussen um das gewaehlte Stueck
      if (on) {
        canvas.drawArc(
          Rect.fromCircle(center: c, radius: g.r + 5),
          a0,
          sweep,
          false,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 10
            ..color = col.withValues(alpha: 0.25 * t.clamp(0.0, 1.0)),
        );
      }
      final p = Path();
      if (data.length == 1) {
        p.addOval(rect);
      } else {
        p
          ..moveTo(c.dx, c.dy)
          ..arcTo(rect, a0, sweep, false)
          ..close();
      }
      canvas.drawPath(p, Paint()..color = col.withValues(alpha: fade));
      if (data.length > 1) {
        canvas.drawPath(
          p,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1
            ..color = sep,
        );
      }
      // Beschriftung aussen mit Linie
      final right = math.cos(mid) >= 0;
      final p1 = g.c + Offset(math.cos(mid), math.sin(mid)) * (g.r + 4);
      final p2 = g.c + Offset(math.cos(mid), math.sin(mid)) * (g.r + 14);
      final p3 = p2 + Offset(right ? 8 : -8, 0);
      canvas.drawPath(
        Path()
          ..moveTo(p1.dx, p1.dy)
          ..lineTo(p2.dx, p2.dy)
          ..lineTo(p3.dx, p3.dy),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = col.withValues(alpha: fade),
      );
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: on ? FontWeight.w800 : FontWeight.w600,
            color: text.withValues(alpha: act && !on ? 0.3 : 0.9),
          ),
        ),
        textDirection: TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: 66);
      tp.paint(canvas, Offset(right ? p3.dx + 3 : p3.dx - 3 - tp.width, p3.dy - tp.height / 2));
      a0 += sweep;
    }
  }

  @override
  bool shouldRepaint(_PiePainter o) =>
      o.sel != sel || o.t != t || o.data != data || o.text != text || o.labels != labels;
}
