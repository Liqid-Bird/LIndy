"""Wallpaper-Engine fuer LIndy: gleiche Befehle wie lib/ui/walls.dart.

Koordinaten: x relativ zur Breite W, y relativ zur Hoehe H. Radien, Blur und Strichbreiten
in Einheiten der Breite W. Farben als 0xAARRGGBB.

Befehle (flache double-Liste, wie in Dart):
  0 LIN  x0 y0 x1 y1  n (farbe stop)*n
  1 RAD  cx cy rx ry rot blend  n (farbe stop)*n
  2 PATH blend blur stroke  gx0 gy0 gx1 gy1 n (farbe stop)*n  k x0 y0 (c1x c1y c2x c2y x y)*k
  3 DOTS pitch rmax base gamma farbe  m (typ cx cy a b w)*m  r (x y rad farbe)*r
  7 BAND blend gx0 gy0 gx1 gy1 n (farbe stop)*n  kante alpha glowW glowA lineW raster rasterA  k (x y)*k  m w*m
         flaches Band mit runden Enden, Leuchtkante und feinem Raster (y der Punkte relativ zur Hoehe)
  8 DOTSX blend blur  + wie DOTS (Punkte als Ebene, weichgezeichnet = Leuchten)
Blend: 0 normal, 1 screen, 2 plus, 3 multiply
"""
import math
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

SS = 3  # Supersampling fuer Kanten


def argb(c):
    a = ((c >> 24) & 255) / 255.0
    r = ((c >> 16) & 255) / 255.0
    g = ((c >> 8) & 255) / 255.0
    b = (c & 255) / 255.0
    return r, g, b, a


def col(hexstr, a=1.0):
    h = hexstr.lstrip('#')
    v = int(h, 16)
    return (int(round(a * 255)) << 24) | v


def with_alpha(c, a):
    return (int(round(max(0, min(1, a)) * 255)) << 24) | (c & 0xFFFFFF)


def lerp_col(c1, c2, t):
    r1, g1, b1, a1 = argb(c1)
    r2, g2, b2, a2 = argb(c2)
    f = lambda x, y: x + (y - x) * t
    return (int(round(f(a1, a2) * 255)) << 24) | (int(round(f(r1, r2) * 255)) << 16) | \
        (int(round(f(g1, g2) * 255)) << 8) | int(round(f(b1, b2) * 255))


def gauss_stops(c, a=1.0, n=7, k=4.0):
    """Weicher Lichtfleck: Farbe c, Alpha a in der Mitte, gaussartig bis 0 am Rand."""
    out = []
    e = math.exp(-k)
    for i in range(n):
        t = i / (n - 1)
        v = (math.exp(-k * t * t) - e) / (1 - e)
        out.append((with_alpha(c, a * v), t))
    return out


def eval_stops(stops, t):
    """t: ndarray -> rgba ndarray (unpremultiplied)."""
    t = np.clip(t, 0, 1)
    cs = np.array([argb(c) for c, _ in stops], dtype=np.float32)
    ss = np.array([s for _, s in stops], dtype=np.float32)
    out = np.empty(t.shape + (4,), dtype=np.float32)
    for ch in range(4):
        out[..., ch] = np.interp(t, ss, cs[:, ch])
    return out


class Canvas:
    def __init__(self, w, h):
        self.w, self.h = w, h
        self.img = np.zeros((h, w, 3), dtype=np.float32)
        ys, xs = np.mgrid[0:h, 0:w].astype(np.float32)
        self.X = (xs + 0.5)
        self.Y = (ys + 0.5)

    def comp(self, rgb, a, blend):
        a = a[..., None]
        d = self.img
        if blend == 0:
            self.img = d * (1 - a) + rgb * a
        elif blend == 1:
            self.img = d + a * rgb * (1 - d)
        elif blend == 2:
            self.img = np.minimum(1, d + rgb * a)
        elif blend == 3:
            self.img = d * (1 - a) + a * rgb * d

    # 0
    def lin(self, x0, y0, x1, y1, stops):
        p0 = np.array([x0 * self.w, y0 * self.h])
        p1 = np.array([x1 * self.w, y1 * self.h])
        v = p1 - p0
        t = ((self.X - p0[0]) * v[0] + (self.Y - p0[1]) * v[1]) / (v @ v)
        c = eval_stops(stops, t)
        self.comp(c[..., :3], c[..., 3], 0)

    # 1
    def rad(self, cx, cy, rx, ry, rot, blend, stops):
        dx = self.X - cx * self.w
        dy = self.Y - cy * self.h
        cr, sr = math.cos(rot), math.sin(rot)
        u = (dx * cr + dy * sr) / (rx * self.w)
        v = (-dx * sr + dy * cr) / (ry * self.w)
        d = np.sqrt(u * u + v * v)
        c = eval_stops(stops, d)
        a = np.where(d <= 1, c[..., 3], 0)
        self.comp(c[..., :3], a, blend)

    # 2
    def path(self, blend, blur, stroke, g, stops, pts):
        W, H = self.w, self.h
        poly = []
        x0, y0 = pts[0], pts[1]
        poly.append((x0 * W * SS, y0 * H * SS))
        cur = (x0, y0)
        i = 2
        while i < len(pts):
            c1 = (pts[i], pts[i + 1]); c2 = (pts[i + 2], pts[i + 3]); p = (pts[i + 4], pts[i + 5])
            for s in range(1, 41):
                t = s / 40
                mt = 1 - t
                x = mt ** 3 * cur[0] + 3 * mt * mt * t * c1[0] + 3 * mt * t * t * c2[0] + t ** 3 * p[0]
                y = mt ** 3 * cur[1] + 3 * mt * mt * t * c1[1] + 3 * mt * t * t * c2[1] + t ** 3 * p[1]
                poly.append((x * W * SS, y * H * SS))
            cur = p
            i += 6
        m = Image.new('L', (W * SS, H * SS), 0)
        dr = ImageDraw.Draw(m)
        if stroke > 0:
            sw = max(1, int(round(stroke * W * SS)))
            dr.line(poly, fill=255, width=sw, joint='curve')
            r = sw / 2
            for q in (poly[0], poly[-1]):
                dr.ellipse((q[0] - r, q[1] - r, q[0] + r, q[1] + r), fill=255)
        else:
            dr.polygon(poly, fill=255)
        m = m.resize((W, H), Image.LANCZOS)
        if blur > 0:
            m = m.filter(ImageFilter.GaussianBlur(blur * W))
        mask = np.asarray(m, dtype=np.float32) / 255.0
        gx0, gy0, gx1, gy1 = g
        p0 = np.array([gx0 * W, gy0 * H]); p1 = np.array([gx1 * W, gy1 * H])
        v = p1 - p0
        t = ((self.X - p0[0]) * v[0] + (self.Y - p0[1]) * v[1]) / max(1e-6, (v @ v))
        c = eval_stops(stops, t)
        self.comp(c[..., :3], c[..., 3] * mask, blend)

    # 3
    def dots(self, pitch, rmax, base, gamma, color, infl, hi, blend=0, blur=0.0):
        W, H = self.w, self.h
        m = Image.new('L', (W * SS, H * SS), 0)
        dr = ImageDraw.Draw(m)
        rows = int(math.ceil(H / W / pitch)) + 1
        cols = int(math.ceil(1 / pitch)) + 1
        ox = (1 - (cols - 1) * pitch) / 2
        oy = (H / W - (rows - 1) * pitch) / 2
        for j in range(rows):
            for i in range(cols):
                x = ox + i * pitch  # Einheiten W
                y = oy + j * pitch
                v = field(infl, x, y / (H / W), H / W)
                f = base + (1 - base) * v
                if f <= 0.02:
                    continue
                r = rmax * (f ** gamma)
                if r * W < 0.35:
                    continue
                cx, cy, rr = x * W * SS, y * W * SS, r * W * SS
                dr.ellipse((cx - rr, cy - rr, cx + rr, cy + rr), fill=255)
        m = m.resize((W, H), Image.LANCZOS)
        if blur > 0:
            m = m.filter(ImageFilter.GaussianBlur(blur * W))
        mask = np.asarray(m, dtype=np.float32) / 255.0
        r, g, b, a = argb(color)
        rgb = np.empty((H, W, 3), dtype=np.float32); rgb[...] = (r, g, b)
        self.comp(rgb, mask * a, blend)
        for (x, y, rad, c) in hi:
            mm = Image.new('L', (W * SS, H * SS), 0)
            d2 = ImageDraw.Draw(mm)
            cx, cy, rr = x * W * SS, y * H * SS, rad * W * SS
            d2.ellipse((cx - rr, cy - rr, cx + rr, cy + rr), fill=255)
            mm = mm.resize((W, H), Image.LANCZOS)
            if blur > 0:
                mm = mm.filter(ImageFilter.GaussianBlur(blur * W))
            mm = np.asarray(mm, dtype=np.float32) / 255.0
            r, g, b, a = argb(c)
            rgb = np.empty((H, W, 3), dtype=np.float32); rgb[...] = (r, g, b)
            self.comp(rgb, mm * a, blend)

    # 7
    def band(self, blend, g, stops, ec, ea, gw, ga, lw, grid, grida, outline):
        W, H = self.w, self.h
        poly = [(x * W * SS, y * H * SS) for x, y in outline]
        m = Image.new('L', (W * SS, H * SS), 0)
        ImageDraw.Draw(m).polygon(poly, fill=255)
        m = m.resize((W, H), Image.LANCZOS)
        mask = np.asarray(m, dtype=np.float32) / 255.0
        gx0, gy0, gx1, gy1 = g
        p0 = np.array([gx0 * W, gy0 * H]); p1 = np.array([gx1 * W, gy1 * H])
        v = p1 - p0
        t = ((self.X - p0[0]) * v[0] + (self.Y - p0[1]) * v[1]) / max(1e-6, (v @ v))
        c = eval_stops(stops, t)
        self.comp(c[..., :3], c[..., 3] * mask, 0)
        r, gg, b, _ = argb(ec)
        rgb = np.empty((H, W, 3), dtype=np.float32); rgb[...] = (r, gg, b)
        if grid > 0 and grida > 0:
            gm = Image.new('L', (W * SS, H * SS), 0)
            dg = ImageDraw.Draw(gm)
            step = grid * W * SS
            lw2 = max(1, int(round(0.0012 * W * SS)))
            k = 0.0
            while k < W * SS:
                dg.line([(k, 0), (k, H * SS)], fill=255, width=lw2); k += step
            k = 0.0
            while k < H * SS:
                dg.line([(0, k), (W * SS, k)], fill=255, width=lw2); k += step
            gm = np.asarray(gm.resize((W, H), Image.LANCZOS), dtype=np.float32) / 255.0
            self.comp(rgb, gm * mask * grida, blend)
        closed = poly + [poly[0]]
        for (wd, bl, al) in ((gw, gw * 0.6, ga), (lw, 0.0008, ea)):
            if wd <= 0 or al <= 0:
                continue
            sm = Image.new('L', (W * SS, H * SS), 0)
            ImageDraw.Draw(sm).line(closed, fill=255, width=max(1, int(round(wd * W * SS))), joint='curve')
            sm = sm.resize((W, H), Image.LANCZOS)
            if bl > 0:
                sm = sm.filter(ImageFilter.GaussianBlur(bl * W))
            sm = np.asarray(sm, dtype=np.float32) / 255.0
            self.comp(rgb, sm * al, blend)

    def to_image(self):
        a = np.clip(self.img * 255 + 0.5, 0, 255).astype(np.uint8)
        return Image.fromarray(a, 'RGB')


def field(infl, x, yn, aspect):
    """Wert 0..1 an Punkt (x in W, yn relativ zur Hoehe). Wie _field in walls.dart."""
    v = 0.0
    for (typ, cx, cy, a, b, w) in infl:
        dx = x - cx
        dy = (yn - cy) * aspect
        if typ == 0:  # Scheibe: Radius a, weicher Rand w
            d = math.hypot(dx, dy)
            t = 1.0 if d <= a else max(0.0, 1 - (d - a) / max(w, 1e-6))
        elif typ == 1:  # Ring: Radius a, Halbbreite b, weich w
            d = abs(math.hypot(dx, dy) - a)
            t = 1.0 if d <= b else max(0.0, 1 - (d - b) / max(w, 1e-6))
        elif typ == 2:  # Welle: Mittellinie y = cy + a*sin(2pi*x/b), Halbbreite w
            yc = (cy + a * math.sin(2 * math.pi * x / b)) * aspect
            d = abs(yn * aspect - yc)
            t = max(0.0, 1 - d / max(w, 1e-6))
        elif typ == 3:  # Rechteck mit runden Ecken: Mitte cx,cy, halbe Breite a, halbe Hoehe b (W), Rand w
            qx = abs(dx) - a + w
            qy = abs(dy) - b + w
            d = math.hypot(max(qx, 0), max(qy, 0)) + min(max(qx, qy), 0) - w
            t = 1.0 if d <= 0 else 0.0
        else:
            t = 0.0
        v = max(v, t)
    return v


ASPECT_REF = 2.17


def ellipse_poly(cx, cy, rx, ry, rot, W, H, n=128):
    """Ellipse als kubischer Pfad aus geraden Stuecken (Mitte x/W, y/H; Radien in W)."""
    pts = []
    for i in range(n + 1):
        a = 2 * math.pi * i / n
        x = rx * math.cos(a); y = ry * math.sin(a)
        xr = x * math.cos(rot) - y * math.sin(rot)
        yr = x * math.sin(rot) + y * math.cos(rot)
        pts.append((cx + xr, cy + yr * W / H))
    out = [pts[0][0], pts[0][1]]
    for a, b in zip(pts, pts[1:]):
        out += [a[0] + (b[0]-a[0])/3, a[1] + (b[1]-a[1])/3, a[0] + 2*(b[0]-a[0])/3, a[1] + 2*(b[1]-a[1])/3, b[0], b[1]]
    return out


def cr_sample(points, aspect, n=90):
    """Catmull-Rom dicht abtasten; y intern in W-Einheiten (wie walls.dart)."""
    p = [(x, y * aspect) for x, y in points]
    out = []
    segs = len(p) - 1
    for s in range(n + 1):
        u = s / n * segs
        i = min(int(u), segs - 1)
        t = u - i
        p0 = p[i - 1] if i > 0 else p[i]
        p1, p2 = p[i], p[i + 1]
        p3 = p[i + 2] if i + 2 < len(p) else p[i + 1]
        t2, t3 = t * t, t * t * t
        x = 0.5 * ((2 * p1[0]) + (-p0[0] + p2[0]) * t + (2 * p0[0] - 5 * p1[0] + 4 * p2[0] - p3[0]) * t2 + (-p0[0] + 3 * p1[0] - 3 * p2[0] + p3[0]) * t3)
        y = 0.5 * ((2 * p1[1]) + (-p0[1] + p2[1]) * t + (2 * p0[1] - 5 * p1[1] + 4 * p2[1] - p3[1]) * t2 + (-p0[1] + 3 * p1[1] - 3 * p2[1] + p3[1]) * t3)
        out.append((x, y))
    return out


def width_at(ws, t):
    if len(ws) == 1:
        return ws[0]
    u = t * (len(ws) - 1)
    i = min(int(u), len(ws) - 2)
    f = u - i
    return ws[i] + (ws[i + 1] - ws[i]) * f


def ribbon_edges(center, ws, aspect, n=90):
    c = cr_sample(center, aspect, n)
    L, R = [], []
    for i, (x, y) in enumerate(c):
        a = c[max(0, i - 1)]; b = c[min(len(c) - 1, i + 1)]
        dx, dy = b[0] - a[0], b[1] - a[1]
        ln = math.hypot(dx, dy) or 1
        nx, ny = -dy / ln, dx / ln
        w = width_at(ws, i / n) / 2
        L.append((x + nx * w, (y + ny * w) / aspect))
        R.append((x - nx * w, (y - ny * w) / aspect))
    return L, R


def band_outline(center, ws, aspect):
    """Umriss eines flachen Bandes mit runden Enden (x/W, y/H). Gleiche Rechnung wie walls.dart."""
    n = max(90, (len(center) - 1) * 8)
    c = cr_sample(center, aspect, n)
    L, R = [], []
    nrm = []
    for i, (x, y) in enumerate(c):
        a = c[max(0, i - 1)]; b = c[min(len(c) - 1, i + 1)]
        dx, dy = b[0] - a[0], b[1] - a[1]
        ln = math.hypot(dx, dy) or 1
        nx, ny = -dy / ln, dx / ln
        nrm.append((nx, ny, dx / ln, dy / ln))
        w = width_at(ws, i / n) / 2
        L.append((x + nx * w, y + ny * w))
        R.append((x - nx * w, y - ny * w))
    def cap(i, sign):
        x, y = c[i]
        nx, ny, tx, ty = nrm[i]
        w = width_at(ws, i / n) / 2
        out = []
        for s in range(1, 12):
            th = math.pi * s / 12
            if sign > 0:   # Ende: von L nach R ueber die Spitze
                ux, uy = math.cos(th) * nx + math.sin(th) * tx, math.cos(th) * ny + math.sin(th) * ty
            else:          # Anfang: von R nach L ueber den Ruecken
                ux, uy = -math.cos(th) * nx - math.sin(th) * tx, -math.cos(th) * ny - math.sin(th) * ty
            out.append((x + ux * w, y + uy * w))
        return out
    pts = L + cap(len(c) - 1, 1) + R[::-1] + cap(0, -1)
    return [(x, y / aspect) for x, y in pts]


def lines_path(pts):
    out = [pts[0][0], pts[0][1]]
    for a, b in zip(pts, pts[1:]):
        out += [a[0] + (b[0]-a[0])/3, a[1] + (b[1]-a[1])/3, a[0] + 2*(b[0]-a[0])/3, a[1] + 2*(b[1]-a[1])/3, b[0], b[1]]
    return out


def render(ops, w, h):
    """ops: Liste von Tupeln wie in walls.py. Liefert PIL-Bild."""
    cv = Canvas(w, h)
    aspect = h / w
    for op in ops:
        k = op[0]
        if k == 'glow':
            cx, cy, rx, ry, rot, blend, c, a, kk = op[1:10]
            cv.rad(cx, cy, rx, ry, rot, blend, gauss_stops(c, a, n=8, k=kk))
        elif k == 'oval':
            blend, blur, stroke, g, st, cx, cy, rx, ry, rot = op[1:11]
            cv.path(blend, blur, stroke, g, st, ellipse_poly(cx, cy, rx, ry, rot, w, h))
        elif k == 'ribbon':
            center, ws, c0, c1, g, a, hia, sha, shc = op[1:10]
            L, R = ribbon_edges(center, ws, aspect)
            body = lines_path(L + R[::-1] + [L[0]])
            cv.path(0, 0.0, 0.0, g, [(with_alpha(c0, a), 0.0), (with_alpha(c1, a), 1.0)], body)
            if hia > 0:
                lp = lines_path(L)
                cv.path(1, 0.01, 0.018, (0, 0, 1, 1), [(with_alpha(0xFFFFFFFF, hia), 0.0), (with_alpha(0xFFFFFFFF, hia), 1.0)], lp)
                cv.path(1, 0.001, 0.0035, (0, 0, 1, 1), [(with_alpha(0xFFFFFFFF, 0.85), 0.0), (with_alpha(0xFFFFFFFF, 0.85), 1.0)], lp)
                cv.path(3, 0.02, 0.03, (0, 0, 1, 1), [(with_alpha(shc, sha), 0.0), (with_alpha(shc, sha), 1.0)], lines_path(R))
        elif k == 'lin':
            cv.lin(*op[1:5], op[5])
        elif k == 'rad':
            cv.rad(*op[1:7], op[7])
        elif k == 'path':
            cv.path(op[1], op[2], op[3], op[4], op[5], op[6])
        elif k == 'dots':
            cv.dots(*op[1:8])
        elif k == 'dotsx':
            blend, blur = op[1], op[2]
            cv.dots(*op[3:10], blend=blend, blur=blur)
        elif k == 'band':
            blend, g, st, ec, ea, gw, ga, lw, grid, grida, center, ws = op[1:13]
            cv.band(blend, g, st, ec, ea, gw, ga, lw, grid, grida, band_outline(center, ws, aspect))
    return cv.to_image()


def encode(ops):
    """ops -> flache Zahlenliste fuer Dart."""
    out = []
    def stops_out(st):
        out.append(len(st))
        for c, s in st:
            out.extend([c, s])
    for op in ops:
        k = op[0]
        if k == 'glow':
            out.extend([5, *op[1:10]])
        elif k == 'oval':
            blend, blur, stroke, g, st, cx, cy, rx, ry, rot = op[1:11]
            out.extend([6, blend, blur, stroke, *g]); stops_out(st); out.extend([cx, cy, rx, ry, rot])
        elif k == 'ribbon':
            center, ws, c0, c1, g, a, hia, sha, shc = op[1:10]
            out.extend([4, c0, c1, *g, a, hia, sha, shc, len(center)])
            for p in center:
                out.extend(p)
            out.append(len(ws)); out.extend(ws)
        elif k == 'lin':
            out.extend([0, *op[1:5]]); stops_out(op[5])
        elif k == 'rad':
            out.extend([1, *op[1:7]]); stops_out(op[7])
        elif k == 'path':
            blend, blur, stroke, g, st, pts = op[1:7]
            out.extend([2, blend, blur, stroke, *g]); stops_out(st)
            k2 = (len(pts) - 2) // 6
            out.append(k2); out.extend(pts)
        elif k in ('dots', 'dotsx'):
            if k == 'dots':
                pitch, rmax, base, gamma, color, infl, hi = op[1:8]
                out.extend([3, pitch, rmax, base, gamma, color, len(infl)])
            else:
                blend, blur, pitch, rmax, base, gamma, color, infl, hi = op[1:10]
                out.extend([8, blend, blur, pitch, rmax, base, gamma, color, len(infl)])
            for f in infl:
                out.extend(f)
            out.append(len(hi))
            for hdot in hi:
                out.extend(hdot)
        elif k == 'band':
            blend, g, st, ec, ea, gw, ga, lw, grid, grida, center, ws = op[1:13]
            out.extend([7, blend, *g]); stops_out(st)
            out.extend([ec, ea, gw, ga, lw, grid, grida, len(center)])
            for p in center:
                out.extend(p)
            out.append(len(ws)); out.extend(ws)
    return out
