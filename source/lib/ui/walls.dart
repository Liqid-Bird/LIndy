import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

import '../settings.dart' show Skin;

part 'walls_data.dart';

/// Hintergruende der System-Designs (3.6): werden nicht als Bild mitgeliefert, sondern beim ersten
/// Gebrauch aus ein paar Formen gezeichnet (Verlaeufe, Lichtflecken, Baender, Punktraster) und als
/// fertiges Bild im Grafikspeicher gehalten. 0 KB in der App, scharf auf jedem Display, danach so
/// billig wie ein normales Bild. Die Formen stehen in walls_data.dart (erzeugt von tools/walls.py,
/// das dieselben Befehle auch als Vorschau rendert).
/// Jahreszeit fuer die dezenten Saison-Akzente der System-Designs (3.6.3).
enum Season { none, winter, spring, summer, autumn }

class Walls {
  /// Jahreszeit nach Monat: Winter Dez-Feb, Fruehling Maerz-Mai, Sommer Juni-Aug, Herbst Sep-Nov.
  static Season seasonOf([DateTime? d]) {
    final m = (d ?? DateTime.now()).month;
    if (m == 12 || m <= 2) return Season.winter;
    if (m <= 5) return Season.spring;
    if (m <= 8) return Season.summer;
    return Season.autumn;
  }

  static String _seasonKey(Skin k, Season s, bool dark) =>
      '${_pre(k)}${switch (s) {
        Season.winter => 'W',
        Season.spring => 'F',
        Season.summer => 'S',
        Season.autumn => 'H',
        Season.none => '',
      }}${dark ? 'd' : 'l'}';

  static final Map<String, List<double>> _parsedSeason = {};
  static List<double> _seasonOps(Skin k, Season s, bool dark) {
    if (s == Season.none) return const [];
    final key = _seasonKey(k, s, dark);
    final hit = _parsedSeason[key];
    if (hit != null) return hit;
    final str = _wallSeason[key];
    final l = str == null || str.isEmpty ? <double>[] : [for (final p in str.split(',')) double.parse(p)];
    return _parsedSeason[key] = l;
  }

  static String _pre(Skin k) => switch (k) {
    Skin.ios => 'los',
    Skin.oneui => 'oui',
    Skin.hyper => 'hyp',
    Skin.nothing => 'not',
  };

  /// Namen: 0 = flach (Grau bzw. bei Nothing das feine Punktraster), danach die Bilder.
  static List<String> names(Skin k) => [k == Skin.nothing ? 'Punkte' : 'Grau', ...?_wallNames[_pre(k)]];

  static String _key(Skin k, int i, bool dark) => '${_pre(k)}$i${dark ? 'd' : 'l'}';

  /// Leitfarbe eines Hintergrunds (HyperOS toent Glas und Leiste leicht damit), null = flach.
  static Color? ambient(Skin k, int i, bool dark) {
    if (i <= 0) return null;
    final v = _wallAmbient[_key(k, i, dark)];
    return v == null ? null : Color(v);
  }

  static final Map<String, List<double>> _parsed = {};
  static List<double>? _ops(String key) {
    final hit = _parsed[key];
    if (hit != null) return hit;
    final s = _wallOps[key];
    if (s == null) return null;
    final l = [for (final p in s.split(',')) double.parse(p)];
    _parsed[key] = l;
    return l;
  }

  // ---------------------------------------------------------------------------------------------
  // Fertige Bilder: Cache haelt die Vorlage, Widgets bekommen eine eigene Kopie (clone) und geben
  // sie selbst frei. So darf der Cache alte Bilder jederzeit loslassen.
  static final Map<String, ui.Image> _img = {};
  static const _maxImages = 16;

  /// [soft]: stark weichgezeichnet (Lese-Seiten). Wird klein gezeichnet, einmal weichgezeichnet und
  /// als fertiges Bild gehalten – danach kostet es nichts mehr (kein Blur pro Bild).
  /// [season]: dezente Saison-Akzente werden ueber das Bild gelegt (eigene Befehle je System).
  static ui.Image? image(Skin k, int i, bool dark, int pw, int ph, {bool soft = false, Season season = Season.none}) {
    final key = '${_key(k, i, dark)}@${pw}x$ph${soft ? 's' : ''}${season.index}';
    final hit = _img.remove(key);
    if (hit != null) {
      _img[key] = hit; // zuletzt benutzt nach hinten
      return hit.clone();
    }
    final base = _ops(_key(k, i, dark));
    if (base == null || pw <= 0 || ph <= 0) return null;
    final extra = _seasonOps(k, season, dark);
    final ops = extra.isEmpty ? base : [...base, ...extra];
    ui.Image draw(int w, int h, void Function(Canvas c, Size s) paint) {
      final rec = ui.PictureRecorder();
      final s = Size(w.toDouble(), h.toDouble());
      paint(Canvas(rec, Offset.zero & s), s);
      final pic = rec.endRecording();
      final img = pic.toImageSync(w, h);
      pic.dispose();
      return img;
    }

    final ui.Image img;
    if (!soft) {
      img = draw(pw, ph, (c, s) => paintOps(c, s, ops));
    } else {
      // klein zeichnen, dann mit Blur auf halbe Groesse ziehen: weich wie Milchglas, ohne Treppen
      final sw = math.max(24, pw ~/ 6), sh = math.max(48, ph ~/ 6);
      final small = draw(sw, sh, (c, s) => paintOps(c, s, ops));
      final ow = math.max(48, pw ~/ 2), oh = math.max(96, ph ~/ 2);
      img = draw(ow, oh, (c, s) {
        c.drawImageRect(
          small,
          Rect.fromLTWH(0, 0, sw.toDouble(), sh.toDouble()),
          Offset.zero & s,
          Paint()
            ..filterQuality = FilterQuality.medium
            ..imageFilter = ui.ImageFilter.blur(sigmaX: ow * 0.035, sigmaY: ow * 0.035, tileMode: TileMode.clamp),
        );
      });
      small.dispose();
    }
    while (_img.length >= _maxImages) {
      final old = _img.keys.first;
      _img.remove(old)?.dispose();
    }
    _img[key] = img;
    return img.clone();
  }

  // ---------------------------------------------------------------------------------------------
  // Zeichnen (gleiche Befehle wie tools/engine.py)

  static BlendMode _bm(double v) => switch (v.toInt()) {
    1 => BlendMode.screen,
    2 => BlendMode.plus,
    3 => BlendMode.multiply,
    _ => BlendMode.srcOver,
  };

  static void paintOps(Canvas canvas, Size s, List<double> d) {
    final w = s.width, h = s.height, aspect = h / w;
    var i = 0;
    double n() => d[i++];
    Color c() => Color(d[i++].toInt());
    (List<Color>, List<double>) stops() {
      final k = n().toInt();
      final cs = <Color>[], ss = <double>[];
      for (var j = 0; j < k; j++) {
        cs.add(c());
        ss.add(n());
      }
      return (cs, ss);
    }

    Shader lin(double x0, double y0, double x1, double y1, (List<Color>, List<double>) st) {
      var b = Offset(x1 * w, y1 * h);
      final a = Offset(x0 * w, y0 * h);
      if ((b - a).distanceSquared < 1e-6) b = a + const Offset(0, 0.01);
      return ui.Gradient.linear(a, b, st.$1, st.$2);
    }

    void radial(double cx, double cy, double rx, double ry, double rot, BlendMode bm, List<Color> cs, List<double> ss) {
      canvas.save();
      canvas.translate(cx * w, cy * h);
      canvas.rotate(rot);
      canvas.scale(rx * w, ry * w);
      canvas.drawCircle(
        Offset.zero,
        1,
        Paint()
          ..blendMode = bm
          ..shader = ui.Gradient.radial(Offset.zero, 1, cs, ss),
      );
      canvas.restore();
    }

    Paint shaped(BlendMode bm, double blur, double stroke) {
      final p = Paint()..blendMode = bm;
      if (blur > 0) p.maskFilter = MaskFilter.blur(BlurStyle.normal, blur * w);
      if (stroke > 0) {
        p
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke * w
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
      }
      return p;
    }

    // Punktraster: pitch rmax base gamma farbe | Einfluesse | Einzelpunkte (gemeinsam fuer 3 und 8)
    void dots() {
      final pitch = n(), rmax = n(), base = n(), gamma = n();
      final dot = Paint()..color = c();
      final m = n().toInt();
      final infl = <List<double>>[
        for (var j = 0; j < m; j++) [n(), n(), n(), n(), n(), n()],
      ];
      if (rmax > 0) {
        final rows = (aspect / pitch).ceil() + 1;
        final cols = (1 / pitch).ceil() + 1;
        final ox = (1 - (cols - 1) * pitch) / 2;
        final oy = (aspect - (rows - 1) * pitch) / 2;
        for (var jy = 0; jy < rows; jy++) {
          for (var ix = 0; ix < cols; ix++) {
            final x = ox + ix * pitch, y = oy + jy * pitch;
            final f = base + (1 - base) * _field(infl, x, y / aspect, aspect);
            if (f <= 0.02) continue;
            final r = rmax * math.pow(f, gamma);
            if (r * w < 0.35) continue;
            canvas.drawCircle(Offset(x * w, y * w), r * w, dot);
          }
        }
      }
      final hc = n().toInt();
      for (var j = 0; j < hc; j++) {
        final x = n(), y = n(), r = n();
        canvas.drawCircle(Offset(x * w, y * h), r * w, Paint()..color = c());
      }
    }

    while (i < d.length) {
      switch (n().toInt()) {
        case 0: // Verlauf ueber die ganze Flaeche
          final x0 = n(), y0 = n(), x1 = n(), y1 = n();
          canvas.drawRect(Offset.zero & s, Paint()..shader = lin(x0, y0, x1, y1, stops()));
        case 1: // elliptischer Verlauf
          final cx = n(), cy = n(), rx = n(), ry = n(), rot = n(), bm = _bm(n());
          final st = stops();
          radial(cx, cy, rx, ry, rot, bm, st.$1, st.$2);
        case 5: // weicher Lichtfleck (gaussartig)
          final cx = n(), cy = n(), rx = n(), ry = n(), rot = n(), bm = _bm(n());
          final col = c(), a = n(), k = n();
          final e = math.exp(-k);
          final cs = <Color>[], ss = <double>[];
          for (var j = 0; j < 8; j++) {
            final t = j / 7;
            final v = (math.exp(-k * t * t) - e) / (1 - e);
            cs.add(col.withValues(alpha: (a * v).clamp(0.0, 1.0)));
            ss.add(t);
          }
          radial(cx, cy, rx, ry, rot, bm, cs, ss);
        case 2: // Pfad (Flaeche oder Linie) mit Verlauf
          final bm = _bm(n()), blur = n(), stroke = n();
          final gx0 = n(), gy0 = n(), gx1 = n(), gy1 = n();
          final st = stops();
          final k = n().toInt();
          final path = Path()..moveTo(n() * w, n() * h);
          for (var j = 0; j < k; j++) {
            path.cubicTo(n() * w, n() * h, n() * w, n() * h, n() * w, n() * h);
          }
          if (stroke <= 0) path.close();
          canvas.drawPath(path, shaped(bm, blur, stroke)..shader = lin(gx0, gy0, gx1, gy1, st));
        case 6: // Ellipse (Flaeche oder Ring)
          final bm = _bm(n()), blur = n(), stroke = n();
          final gx0 = n(), gy0 = n(), gx1 = n(), gy1 = n();
          final st = stops();
          final cx = n(), cy = n(), rx = n(), ry = n(), rot = n();
          final co = math.cos(rot), si = math.sin(rot);
          final m = Float64List.fromList([co, si, 0, 0, -si, co, 0, 0, 0, 0, 1, 0, cx * w, cy * h, 0, 1]);
          final path = (Path()..addOval(Rect.fromCenter(center: Offset.zero, width: 2 * rx * w, height: 2 * ry * w)))
              .transform(m);
          canvas.drawPath(path, shaped(bm, blur, stroke)..shader = lin(gx0, gy0, gx1, gy1, st));
        case 4: // Satinband
          final c0 = c(), c1 = c();
          final gx0 = n(), gy0 = n(), gx1 = n(), gy1 = n();
          final a = n(), hia = n(), sha = n(), shc = c();
          final pc = n().toInt();
          final pts = <Offset>[for (var j = 0; j < pc; j++) Offset(n(), n() * aspect)];
          final wc = n().toInt();
          final ws = <double>[for (var j = 0; j < wc; j++) n()];
          final (l, r) = _ribbon(pts, ws, aspect);
          Path poly(List<Offset> p, {bool close = false}) {
            final path = Path()..moveTo(p.first.dx * w, p.first.dy * h);
            for (final q in p.skip(1)) {
              path.lineTo(q.dx * w, q.dy * h);
            }
            if (close) path.close();
            return path;
          }

          canvas.drawPath(
            poly([...l, ...r.reversed], close: true),
            Paint()
              ..shader = lin(gx0, gy0, gx1, gy1, (
                [c0.withValues(alpha: a), c1.withValues(alpha: a)],
                const [0.0, 1.0],
              )),
          );
          if (hia > 0) {
            final lp = poly(l);
            canvas.drawPath(
              lp,
              shaped(BlendMode.screen, 0.01, 0.018)..color = const Color(0xFFFFFFFF).withValues(alpha: hia),
            );
            canvas.drawPath(lp, shaped(BlendMode.screen, 0.001, 0.0035)..color = const Color(0xD9FFFFFF));
            canvas.drawPath(poly(r), shaped(BlendMode.multiply, 0.02, 0.03)..color = shc.withValues(alpha: sha));
          }
        case 3: // Punktraster (Nothing)
          dots();
        case 8: // Punktraster als Leuchtebene (weichgezeichnet = Lichthof um jede LED)
          final bm = _bm(n()), blur = n();
          canvas.saveLayer(
            Offset.zero & s,
            Paint()
              ..blendMode = bm
              ..imageFilter = blur > 0 ? ui.ImageFilter.blur(sigmaX: blur * w, sigmaY: blur * w) : null,
          );
          dots();
          canvas.restore();
        case 7: // flaches Band mit runden Enden, feinem Raster und Leuchtkante
          final bm = _bm(n());
          final gx0 = n(), gy0 = n(), gx1 = n(), gy1 = n();
          final st = stops();
          final ec = c();
          final ea = n(), gw = n(), ga = n(), lw = n(), grid = n(), grida = n();
          final pc = n().toInt();
          final pts = <Offset>[for (var j = 0; j < pc; j++) Offset(n(), n() * aspect)];
          final wc = n().toInt();
          final ws = <double>[for (var j = 0; j < wc; j++) n()];
          final path = Path()
            ..addPolygon([for (final q in _bandOutline(pts, ws, aspect)) Offset(q.dx * w, q.dy * h)], true);
          canvas.drawPath(path, Paint()..shader = lin(gx0, gy0, gx1, gy1, st));
          if (grid > 0 && grida > 0) {
            canvas.save();
            canvas.clipPath(path);
            canvas.saveLayer(
              Offset.zero & s,
              Paint()
                ..blendMode = bm
                ..color = Color.fromRGBO(0, 0, 0, grida),
            );
            final gp = Paint()
              ..color = ec.withValues(alpha: 1)
              ..strokeWidth = math.max(0.35, 0.0012 * w);
            for (var x = 0.0; x < w; x += grid * w) {
              canvas.drawLine(Offset(x, 0), Offset(x, h), gp);
            }
            for (var y = 0.0; y < h; y += grid * w) {
              canvas.drawLine(Offset(0, y), Offset(w, y), gp);
            }
            canvas.restore();
            canvas.restore();
          }
          if (gw > 0 && ga > 0) canvas.drawPath(path, shaped(bm, gw * 0.6, gw)..color = ec.withValues(alpha: ga));
          if (lw > 0 && ea > 0) canvas.drawPath(path, shaped(bm, 0.0008, lw)..color = ec.withValues(alpha: ea));
        default:
          return; // unbekannter Befehl: lieber aufhoeren als Unsinn malen
      }
    }
  }

  /// Wert 0..1 eines Punktes im Raster (x in Breiten-Einheiten, yn relativ zur Hoehe).
  static double _field(List<List<double>> infl, double x, double yn, double aspect) {
    var v = 0.0;
    for (final f in infl) {
      final typ = f[0].toInt(), cx = f[1], cy = f[2], a = f[3], b = f[4], wd = f[5];
      final dx = x - cx, dy = (yn - cy) * aspect;
      double t;
      switch (typ) {
        case 0: // Scheibe
          final d = math.sqrt(dx * dx + dy * dy);
          t = d <= a ? 1.0 : math.max(0.0, 1 - (d - a) / math.max(wd, 1e-6));
        case 1: // Ring
          final d = (math.sqrt(dx * dx + dy * dy) - a).abs();
          t = d <= b ? 1.0 : math.max(0.0, 1 - (d - b) / math.max(wd, 1e-6));
        case 2: // Welle
          final yc = (cy + a * math.sin(2 * math.pi * x / b)) * aspect;
          t = math.max(0.0, 1 - (yn * aspect - yc).abs() / math.max(wd, 1e-6));
        case 3: // abgerundetes Rechteck
          final qx = dx.abs() - a + wd, qy = dy.abs() - b + wd;
          final d =
              math.sqrt(math.pow(math.max(qx, 0.0), 2) + math.pow(math.max(qy, 0.0), 2)) +
              math.min(math.max(qx, qy), 0.0) -
              wd;
          t = d <= 0 ? 1.0 : 0.0;
        default:
          t = 0;
      }
      if (t > v) v = t;
    }
    return v;
  }

  /// Catmull-Rom durch die Punkte, n Abschnitte (Punkte in Breiten-Einheiten).
  static List<Offset> _crSample(List<Offset> p, int n) {
    final segs = p.length - 1;
    final c = <Offset>[];
    for (var s = 0; s <= n; s++) {
      final u = s / n * segs;
      final i = math.min(u.floor(), segs - 1);
      final t = u - i, t2 = t * t, t3 = t2 * t;
      final p0 = i > 0 ? p[i - 1] : p[i], p1 = p[i], p2 = p[i + 1], p3 = i + 2 < p.length ? p[i + 2] : p[i + 1];
      double cr(double a0, double a1, double a2, double a3) =>
          0.5 * (2 * a1 + (-a0 + a2) * t + (2 * a0 - 5 * a1 + 4 * a2 - a3) * t2 + (-a0 + 3 * a1 - 3 * a2 + a3) * t3);
      c.add(Offset(cr(p0.dx, p1.dx, p2.dx, p3.dx), cr(p0.dy, p1.dy, p2.dy, p3.dy)));
    }
    return c;
  }

  static double _widthAt(List<double> ws, double t) {
    if (ws.length == 1) return ws.first;
    final u = t * (ws.length - 1);
    final i = math.min(u.floor(), ws.length - 2);
    return ws[i] + (ws[i + 1] - ws[i]) * (u - i);
  }

  /// Umriss eines flachen Bandes mit runden Enden (wie band_outline in tools/engine.py).
  /// Rueckgabe in x/Breite, y/Hoehe.
  static List<Offset> _bandOutline(List<Offset> p, List<double> ws, double aspect) {
    final n = math.max(90, (p.length - 1) * 8);
    final c = _crSample(p, n);
    final l = <Offset>[], r = <Offset>[], nrm = <(double, double, double, double)>[];
    for (var i = 0; i < c.length; i++) {
      final a = c[math.max(0, i - 1)], b = c[math.min(c.length - 1, i + 1)];
      final dx = b.dx - a.dx, dy = b.dy - a.dy;
      var ln = math.sqrt(dx * dx + dy * dy);
      if (ln == 0) ln = 1;
      final nx = -dy / ln, ny = dx / ln;
      nrm.add((nx, ny, dx / ln, dy / ln));
      final hw = _widthAt(ws, i / n) / 2;
      l.add(Offset(c[i].dx + nx * hw, c[i].dy + ny * hw));
      r.add(Offset(c[i].dx - nx * hw, c[i].dy - ny * hw));
    }
    List<Offset> cap(int i, bool end) {
      final (nx, ny, tx, ty) = nrm[i];
      final hw = _widthAt(ws, i / n) / 2;
      final sg = end ? 1.0 : -1.0;
      return [
        for (var k = 1; k < 12; k++)
          Offset(
            c[i].dx + sg * (math.cos(math.pi * k / 12) * nx + math.sin(math.pi * k / 12) * tx) * hw,
            c[i].dy + sg * (math.cos(math.pi * k / 12) * ny + math.sin(math.pi * k / 12) * ty) * hw,
          ),
      ];
    }

    final pts = [...l, ...cap(c.length - 1, true), ...r.reversed, ...cap(0, false)];
    return [for (final q in pts) Offset(q.dx, q.dy / aspect)];
  }

  /// Kanten eines Bandes: Mittellinie als Catmull-Rom (y in Breiten-Einheiten), Breiten gleichmaessig
  /// ueber die Laenge. Rueckgabe in x/Breite, y/Hoehe.
  static (List<Offset>, List<Offset>) _ribbon(List<Offset> p, List<double> ws, double aspect) {
    const n = 90;
    final segs = p.length - 1;
    final c = <Offset>[];
    for (var s = 0; s <= n; s++) {
      final u = s / n * segs;
      final i = math.min(u.floor(), segs - 1);
      final t = u - i, t2 = t * t, t3 = t2 * t;
      final p0 = i > 0 ? p[i - 1] : p[i], p1 = p[i], p2 = p[i + 1], p3 = i + 2 < p.length ? p[i + 2] : p[i + 1];
      double cr(double a0, double a1, double a2, double a3) =>
          0.5 * (2 * a1 + (-a0 + a2) * t + (2 * a0 - 5 * a1 + 4 * a2 - a3) * t2 + (-a0 + 3 * a1 - 3 * a2 + a3) * t3);
      c.add(Offset(cr(p0.dx, p1.dx, p2.dx, p3.dx), cr(p0.dy, p1.dy, p2.dy, p3.dy)));
    }
    double width(double t) {
      if (ws.length == 1) return ws.first;
      final u = t * (ws.length - 1);
      final i = math.min(u.floor(), ws.length - 2);
      return ws[i] + (ws[i + 1] - ws[i]) * (u - i);
    }

    final l = <Offset>[], r = <Offset>[];
    for (var i = 0; i < c.length; i++) {
      final a = c[math.max(0, i - 1)], b = c[math.min(c.length - 1, i + 1)];
      final dx = b.dx - a.dx, dy = b.dy - a.dy;
      final ln = math.sqrt(dx * dx + dy * dy);
      final nx = ln == 0 ? 0.0 : -dy / ln, ny = ln == 0 ? 0.0 : dx / ln;
      final hw = width(i / n) / 2;
      l.add(Offset(c[i].dx + nx * hw, (c[i].dy + ny * hw) / aspect));
      r.add(Offset(c[i].dx - nx * hw, (c[i].dy - ny * hw) / aspect));
    }
    return (l, r);
  }
}

/// Zeigt einen System-Hintergrund. Gezeichnet wird immer im Seitenverhaeltnis des Bildschirms
/// (wie ein echtes Wallpaper) und dann bildfuellend ausgeschnitten: Vorschauen zeigen damit genau
/// das, was spaeter hinter der App liegt. Die Tastatur aendert nichts (kein Neuzeichnen).
class WallView extends StatefulWidget {
  final Skin skin;
  final int index;
  final bool dark;
  final Alignment alignment;

  /// Stark weichgezeichnet (Lese-Seiten wie die Einstellungen).
  final bool soft;

  /// Saison-Akzent ueber dem Bild (Season.none = keiner).
  final Season season;
  const WallView({
    super.key,
    required this.skin,
    required this.index,
    required this.dark,
    this.alignment = Alignment.center,
    this.soft = false,
    this.season = Season.none,
  });
  @override
  State<WallView> createState() => _WallViewState();
}

class _WallViewState extends State<WallView> {
  ui.Image? _img;
  String? _for;

  @override
  void dispose() {
    _img?.dispose();
    super.dispose();
  }

  ui.Image? _get(double boxW) {
    final screen = MediaQuery.sizeOf(context);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final aspect = screen.width > 0
        ? math.max(screen.height, screen.width) / math.min(screen.height, screen.width)
        : 2.17;
    // Breite in Pixeln: Vollbild hoechstens 1440, Vorschauen nur so gross wie noetig (Stufen, damit
    // kleine Groessenaenderungen kein neues Bild brauchen)
    final want = (boxW * dpr).clamp(64.0, 1440.0);
    final pw = boxW >= screen.width - 1 ? want.round() : ((want / 64).ceil() * 64).clamp(64, 1440);
    final ph = (pw * aspect).round();
    final key = '${widget.skin.index}/${widget.index}/${widget.dark}/$pw/${widget.soft}/${widget.season.index}';
    if (key != _for) {
      _img?.dispose();
      _img = Walls.image(widget.skin, widget.index, widget.dark, pw, ph, soft: widget.soft, season: widget.season);
      _for = key;
    }
    return _img;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, cons) {
      final w = cons.maxWidth.isFinite ? cons.maxWidth : MediaQuery.sizeOf(context).width;
      final img = _get(w);
      if (img == null) return const SizedBox.expand();
      return RawImage(
        image: img,
        fit: BoxFit.cover,
        alignment: widget.alignment,
        width: double.infinity,
        height: double.infinity,
        filterQuality: FilterQuality.medium,
      );
    },
  );
}
