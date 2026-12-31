"""LIndy 3.6.2 Hintergruende (eigene Kompositionen, keine Kopien).

python3 walls.py preview  -> Vorschau-PNGs in out/
python3 walls.py dart     -> lib/ui/walls_data.dart
"""
import math
import sys
import os
import numpy as np
from engine import render, encode, col, with_alpha, gauss_stops, lerp_col

N, SCR, PLUS, MUL = 0, 1, 2, 3


# ---------------------------------------------------------------------------
# Bausteine
# ---------------------------------------------------------------------------

def line_seg(a, b):
    """gerades Stueck als Kubik (Kontrollpunkte auf der Linie)."""
    return [a[0] + (b[0] - a[0]) / 3, a[1] + (b[1] - a[1]) / 3,
            a[0] + 2 * (b[0] - a[0]) / 3, a[1] + 2 * (b[1] - a[1]) / 3, b[0], b[1]]


def smooth(points, tension=1.0):
    """Catmull-Rom durch die Punkte -> [x0,y0, c1,c2,p ...]."""
    p = points
    out = [p[0][0], p[0][1]]
    for i in range(len(p) - 1):
        p0 = p[i - 1] if i > 0 else p[i]
        p1, p2 = p[i], p[i + 1]
        p3 = p[i + 2] if i + 2 < len(p) else p[i + 1]
        c1 = (p1[0] + (p2[0] - p0[0]) / 6 * tension, p1[1] + (p2[1] - p0[1]) / 6 * tension)
        c2 = (p2[0] - (p3[0] - p1[0]) / 6 * tension, p2[1] - (p3[1] - p1[1]) / 6 * tension)
        out.extend([c1[0], c1[1], c2[0], c2[1], p2[0], p2[1]])
    return out


def smooth_closed(points, tension=1.0):
    """geschlossene Catmull-Rom-Kurve (letzter Punkt = erster wird ignoriert)."""
    p = points[:-1] if points[0] == points[-1] or (abs(points[0][0]-points[-1][0]) < 1e-9 and abs(points[0][1]-points[-1][1]) < 1e-9) else points
    n = len(p)
    out = [p[0][0], p[0][1]]
    for i in range(n):
        p0, p1, p2, p3 = p[i - 1], p[i], p[(i + 1) % n], p[(i + 2) % n]
        c1 = (p1[0] + (p2[0] - p0[0]) / 6 * tension, p1[1] + (p2[1] - p0[1]) / 6 * tension)
        c2 = (p2[0] - (p3[0] - p1[0]) / 6 * tension, p2[1] - (p3[1] - p1[1]) / 6 * tension)
        out.extend([c1[0], c1[1], c2[0], c2[1], p2[0], p2[1]])
    return out


def sheet_path(edge, below=True):
    """Flaeche unter (oder ueber) einer Kante, die links und rechts aus dem Bild laeuft."""
    pts = smooth(edge)
    end = (edge[-1][0], edge[-1][1])
    yb = 1.6 if below else -0.6
    c1 = (end[0] + 0.0, yb)
    c2 = (edge[0][0], yb)
    pts += line_seg(end, c1)
    pts += line_seg(c1, c2)
    pts += line_seg(c2, edge[0])
    return pts


def ring_path(cx, cy, r, aspect, n=24):
    """geschlossener Kreis (y relativ zur Hoehe)."""
    pts = []
    for i in range(n + 1):
        a = 2 * math.pi * i / n
        pts.append((cx + r * math.cos(a), cy + r * math.sin(a) / aspect))
    return smooth_closed(pts)


def ellipse_pts(cx, cy, rx, ry, rot, aspect, n=36):
    out = []
    for i in range(n + 1):
        a = 2 * math.pi * i / n
        x = rx * math.cos(a)
        y = ry * math.sin(a)
        xr = x * math.cos(rot) - y * math.sin(rot)
        yr = x * math.sin(rot) + y * math.cos(rot)
        out.append((cx + xr, cy + yr / aspect))
    return out


ASPECT = 2.17  # typisches Handy (Hoehe/Breite), nur fuer Formen, die rund bleiben sollen


def glow(cx, cy, rx, ry, c, a, rot=0.0, blend=N, k=4.0):
    return ('glow', cx, cy, rx, ry, rot, blend, c, a, k)


def oval_fill(cx, cy, r, g, stops, blend=N, blur=0.0, ry=None, rot=0.0):
    return ('oval', blend, blur, 0.0, g, stops, cx, cy, r, r if ry is None else ry, rot)


def oval_stroke(cx, cy, r, width, c, a, blur=0.0, blend=N, g=(0, 0, 1, 1), c2=None, a2=None, ry=None, rot=0.0):
    st = [(with_alpha(c, a), 0.0), (with_alpha(c2 if c2 is not None else c, a2 if a2 is not None else a), 1.0)]
    return ('oval', blend, blur, width, g, st, cx, cy, r, r if ry is None else ry, rot)


def bg(c1, c2, x0=0.0, y0=0.0, x1=0.0, y1=1.0, c3=None):
    st = [(c1, 0.0), (c2, 1.0)] if c3 is None else [(c1, 0.0), (c2, 0.55), (c3, 1.0)]
    return ('lin', x0, y0, x1, y1, st)


def fill(c):
    return ('lin', 0, 0, 0, 1, [(c, 0.0), (c, 1.0)])


def grad_path(pts, g, stops, blend=N, blur=0.0):
    return ('path', blend, blur, 0.0, g, stops, pts)


def stroke_path(pts, width, c, a, blur=0.0, blend=N, g=(0, 0, 1, 1), c2=None, a2=None):
    st = [(with_alpha(c, a), 0.0), (with_alpha(c2 if c2 is not None else c, a2 if a2 is not None else a), 1.0)]
    return ('path', blend, blur, width, g, st, pts)


# ---------------------------------------------------------------------------
# Neue Bausteine 3.6.2
# ---------------------------------------------------------------------------

def ribbon(center, ws, c0, c1, g, dark, a=1.0, hi=True):
    """Satinband: Breiten ws (gleichmaessig ueber die Laenge), Glanz links, Schatten rechts."""
    return [('ribbon', center, ws, c0, c1, g, a, (0.55 if dark else 0.75) if hi else 0.0,
             (0.35 if dark else 0.25), lerp_col(c1, 0xFF000000, 0.35))]


def samples(fn, m=13):
    return [round(fn(i / (m - 1)), 4) for i in range(m)]


def band(center, ws, stops, g, edge, ea, gw=0.05, ga=0.5, lw=0.004, grid=0.0, grida=0.0, blend=SCR):
    return ('band', blend, g, stops, edge, ea, gw, ga, lw, grid, grida, center, ws if isinstance(ws, list) else [ws])


def stars(seed, n, y0, y1, rmin, rmax, c, a, blur=0.0, blend=SCR, x0=0.0, x1=1.0):
    """Sterne/Funken als Leuchtpunkte (DOTSX ohne Raster)."""
    import random
    rnd = random.Random(seed)
    hi = []
    for _ in range(n):
        x = rnd.uniform(x0, x1); y = rnd.uniform(y0, y1)
        r = rmin + (rmax - rmin) * rnd.random() ** 3
        hi.append((round(x, 4), round(y, 4), round(r, 4), with_alpha(c, a * (0.45 + 0.55 * rnd.random()))))
    return ('dotsx', blend, blur, 0.5, 0.0, 0.0, 1.0, 0, [], hi)


def dotsx(blend, blur, pitch, rmax, base, gamma, color, infl, hi=()):
    return ('dotsx', blend, blur, pitch, rmax, base, gamma, color, list(infl), list(hi))


def oval_g(cx, cy, rx, ry, width, stops, g, blend=N, blur=0.0, rot=0.0):
    """Ellipse/Ring mit beliebigen Verlaufsstopps (y-Radius in Breiten-Einheiten)."""
    return ('oval', blend, blur, width, g, stops, cx, cy, rx, ry, rot)


def vgrad(cx, cy, ry, top=0.0, bot=1.0):
    """Verlaufsachse senkrecht ueber eine Form (Mitte cy, Radius ry in W)."""
    return (cx, cy - ry / ASPECT + 2 * ry / ASPECT * top, cx, cy - ry / ASPECT + 2 * ry / ASPECT * bot)


def pill_path(cx, cy, length, width, ang):
    """Kapsel (Pille) als Pfad: Mitte, Laenge, Breite (W-Einheiten), Winkel. y relativ zur Hoehe."""
    hl, r = length / 2 - width / 2, width / 2
    ca, sa = math.cos(ang), math.sin(ang)
    def P(u, v):
        return (cx + u * ca - v * sa, cy + (u * sa + v * ca) / ASPECT)
    k = 0.5523 * r
    pts = [P(-hl, -r),
           P(-hl / 3, -r), P(hl / 3, -r), P(hl, -r),
           P(hl + k, -r), P(hl + r, -k), P(hl + r, 0),
           P(hl + r, k), P(hl + k, r), P(hl, r),
           P(hl / 3, r), P(-hl / 3, r), P(-hl, r),
           P(-hl - k, r), P(-hl - r, k), P(-hl - r, 0),
           P(-hl - r, -k), P(-hl - k, -r), P(-hl, -r)]
    flat = [pts[0][0], pts[0][1]]
    for q in pts[1:]:
        flat.extend(q)
    return flat


def line_pts(cx, cy, length, ang, off, t0, t1):
    """Gerade Strecke parallel zur Kapselachse (Innenreflex)."""
    ca, sa = math.cos(ang), math.sin(ang)
    def P(u, v):
        return (cx + u * ca - v * sa, cy + (u * sa + v * ca) / ASPECT)
    a = P(-length / 2 + length * t0, off)
    b = P(-length / 2 + length * t1, off)
    return [a[0], a[1]] + line_seg(a, b)


def serpent(x0, x1, ys, r, ends=0.25):
    """Mittellinie eines gefalteten Bandes: waagerechte Lagen bei ys, Wendungen (Radius r, W) abwechselnd
    rechts und links. Liefert Punkte (x/W, y/H)."""
    pts = []
    first = True
    for i, y in enumerate(ys):
        rightward = i % 2 == 0
        xa, xb = (x0, x1) if rightward else (x1, x0)
        if first:
            xa = xa - ends if rightward else xa + ends
            first = False
        last = i == len(ys) - 1
        if last:
            xb = xb + ends if rightward else xb - ends
        for t in (0.0, 0.5, 1.0):
            pts.append((xa + (xb - xa) * t, y))
        if not last:
            # Halbkreis zur naechsten Lage
            y2 = ys[i + 1]
            cyw = (y + y2) / 2 * ASPECT
            rr = (y2 - y) * ASPECT / 2
            for k in range(1, 6):
                th = -math.pi / 2 + math.pi * k / 6
                xx = xb + (rr * math.cos(th) if rightward else -rr * math.cos(th))
                pts.append((xx, (cyw + rr * math.sin(th)) / ASPECT))
    return [(round(x, 4), round(y, 4)) for x, y in pts]


# ---------------------------------------------------------------------------
# LiquidOS (Apple 2026): Blaetter mit Haarlinie (iOS 27), gefaltetes Lichtband mit Raster (iPhone 18 Pro),
# brechendes Glas (iPhone 17 Pro), klare Scheiben (iOS 26), Duenen bei Tag und Nacht (iPhone Duo)
# Licht: duenne Kanten + ein, zwei grosse weiche Farbseen in den Ecken. Keine Funkeleffekte.
# ---------------------------------------------------------------------------

def track(start, moves, step=0.025):
    """Mittellinie aus Strecken und Halbkreisen, gleichmaessig abgetastet (W-Einheiten, y intern * ASPECT).
    moves: ('L', x, y) gerade bis Punkt (y relativ zur Hoehe) | ('U', dy, side) Halbkreis um dy (Hoehe), side +1 rechts."""
    x, y = start[0], start[1] * ASPECT
    pts = [(x, y)]
    for m in moves:
        if m[0] == 'L':
            tx, ty = m[1], m[2] * ASPECT
            d = math.hypot(tx - x, ty - y)
            k = max(1, int(d / step))
            for i in range(1, k + 1):
                pts.append((x + (tx - x) * i / k, y + (ty - y) * i / k))
            x, y = tx, ty
        else:
            dy, side = m[1] * ASPECT, m[2]
            r = abs(dy) / 2
            cyc = y + dy / 2
            k = max(6, int(math.pi * r / step))
            for i in range(1, k + 1):
                th = -math.pi / 2 + math.pi * i / k if dy > 0 else math.pi / 2 - math.pi * i / k
                pts.append((x + side * r * math.cos(th), cyc + r * math.sin(th)))
            y = y + dy
    return [(round(px, 4), round(py / ASPECT, 4)) for px, py in pts]


def region(edge, corners):
    """Flaeche zwischen einer Kante und Eckpunkten ausserhalb des Bildes."""
    pts = smooth(edge)
    prev = edge[-1]
    for c in corners:
        pts += line_seg(prev, c)
        prev = c
    pts += line_seg(prev, edge[0])
    return pts


def _offset(edge, dx, dy):
    return [(x + dx, y + dy) for x, y in edge]


def paper_sheet(edge, corners, g, c_near, c_far, rim, rim_a, shadow_a, dark, shade=(0.0, 0.012)):
    """Mattes Papierblatt (iOS-27-Gefuehl): weicher, getoenter Schatten auf dem Blatt darunter,
    Verlauf quer zur Kante, haarfeine helle Kante."""
    ops = []
    sh = _offset(edge, *shade)
    ops.append(stroke_path(smooth(sh), 0.06, col('#000000') if dark else col('#5A3A20'), shadow_a, blur=0.035, blend=MUL))
    ops.append(grad_path(region(edge, corners), g, [(c_near, 0.0), (c_far, 1.0)]))
    ops.append(stroke_path(smooth(edge), 0.012, rim, rim_a * 0.25, blur=0.006, blend=SCR))
    ops.append(stroke_path(smooth(edge), 0.0028, rim, rim_a, blur=0.0006, blend=SCR if dark else N))
    return ops


PAPER = {
    'warm': {
        'l': dict(bg=('#EFEBE7', '#D9CFC4'), glow=('#FFF6EA', 0.7), sheets=['#B88452', '#E9D9C4', '#CBB49A', '#F3ECE3', '#8C7A6A', '#2E2A36'],
                  far=['#7A4E28', '#C9B39A', '#9C8670', '#DCCFC0', '#4E4450', '#1C1A22'], rim='#FFFFFF', rim_a=0.95, sh=0.30),
        'd': dict(bg=('#26263C', '#141420'), glow=('#6D80A8', 0.45), sheets=['#3A3A5C', '#2C2D48', '#34365A', '#22233A', '#2A2B44', '#1A1A2C'],
                  far=['#1C1C30', '#191A2C', '#1E2036', '#141424', '#171829', '#0E0E18'], rim='#9EA9E0', rim_a=0.85, sh=0.55),
    },
    'blau': {
        'l': dict(bg=('#BFE3F5', '#7CC6E8'), glow=('#E8F7FF', 0.6), sheets=['#2F6FB8', '#9ED3F0', '#4E92D2', '#CBEAF8', '#1E5AA6', '#0E3D7A'],
                  far=['#163F7E', '#5FA9DA', '#25609F', '#86C6E8', '#0F3C80', '#082554'], rim='#F2FBFF', rim_a=0.95, sh=0.30),
        'd': dict(bg=('#0B2448', '#050D1C'), glow=('#2F7FD0', 0.5), sheets=['#123A72', '#0E2E5C', '#16447F', '#0B264C', '#13386A', '#08182F'],
                  far=['#0A2246', '#081C3A', '#0B2A52', '#061730', '#0A2142', '#040C18'], rim='#8FD0FF', rim_a=0.85, sh=0.55),
    },
}


def los_paper(dark, pal):
    """Bogen: sechs grosse, matte Blaetter in einer S/Z-Diagonale ueber den ganzen Schirm."""
    p = pal['d' if dark else 'l']
    ops = [bg(col(p['bg'][0]), col(p['bg'][1]), x0=1.0, y0=0.0, x1=0.0, y1=1.0)]
    ops.append(glow(0.95, 0.45, 0.7, 1.0, col(p['glow'][0]), p['glow'][1], blend=SCR))
    S, F = [col(c) for c in p['sheets']], [col(c) for c in p['far']]
    rim, ra, sh = col(p['rim']), p['rim_a'], p['sh']
    O = 1.4
    sheets = [
        # Mittelwelle (hinten)
        ([(-0.15, 0.47), (0.25, 0.42), (0.58, 0.52), (1.15, 0.46)], [(1.3, O), (-0.3, O)], (0.5, 0.45, 0.5, 0.9), 1),
        # Faecher rechts unten
        ([(1.15, 0.40), (0.88, 0.55), (0.72, 0.76), (0.62, 1.08)], [(0.62, O), (1.3, O), (1.3, 0.40)], (0.75, 0.6, 1.0, 0.95), 2),
        ([(1.15, 0.60), (0.94, 0.72), (0.84, 0.88), (0.80, 1.08)], [(0.8, O), (1.3, O), (1.3, 0.60)], (0.85, 0.75, 1.05, 1.0), 3),
        # unten links (dunkel)
        ([(-0.15, 0.62), (0.18, 0.67), (0.42, 0.82), (0.53, 1.08)], [(0.53, O), (-0.3, O), (-0.3, 0.62)], (0.35, 0.75, 0.0, 1.0), 5),
        # oben links (vorne, rollt sich ueber)
        ([(0.62, -0.06), (0.44, 0.10), (0.25, 0.24), (-0.12, 0.40)], [(-0.3, 0.40), (-0.3, -0.3), (0.62, -0.3)], (0.4, 0.15, 0.0, 0.0), 0),
        ([(0.30, -0.06), (0.20, 0.08), (0.08, 0.16), (-0.12, 0.22)], [(-0.3, 0.22), (-0.3, -0.3), (0.30, -0.3)], (0.2, 0.08, 0.0, 0.0), 4),
    ]
    for (edge, corners, g, k) in sheets:
        ops += paper_sheet(edge, corners, g, S[k], F[k], rim, ra, sh, dark)
    return ops


def los_bogen(dark):
    return los_paper(dark, PAPER['warm'])


def los_bogen_blau(dark):
    return los_paper(dark, PAPER['blau'])


def los_strap(dark, bgc, fill, edge, glowc, light_mid, track_ys=(0.14, 0.32, 0.50, 0.68, 0.86), w=0.24, tube=False, x0=0.30, x1=0.70):
    """Band in Etagen ueber die ganze Breite, Wendungen am Bildrand, runde Enden innen (Vitra/17-Pro-Gefuehl).
    Gezeichnet vor allem durch die leuchtenden Kanten; die Flaeche ist kaum heller als der Grund."""
    ops = [bg(col(bgc[0]), col(bgc[1]))]
    ops.append(glow(0.5, 0.5, 1.2, 0.5, col(light_mid), 0.35 if dark else 0.45, blend=SCR))
    ys = list(track_ys)
    moves = [('L', x0, ys[0])]
    left = True
    for i in range(len(ys) - 1):
        moves.append(('U', ys[i + 1] - ys[i], -1 if left else 1))
        x_next = x1 if left else x0
        moves.append(('L', x_next, ys[i + 1]))
        left = not left
    moves[-1] = ('L', 0.42 if not left else 0.58, ys[-1])
    c = track((0.62, ys[0]), moves)
    st = [(with_alpha(col(fill[0]), 0.96), 0.0), (with_alpha(col(fill[1]), 0.96), 1.0)]
    if tube:
        ops.append(band(c, w, st, (0, 0, 0, 1), col(glowc), 0.95, gw=0.07, ga=0.85, lw=0.008, grid=0.0, grida=0.0,
                        blend=SCR if dark else N))
        ops.append(band(c, w, [(0, 0.0), (0, 1.0)], (0, 0, 1, 1), col(edge), 0.9, gw=0.0, ga=0.0, lw=0.0025, blend=SCR if dark else N))
    else:
        ops.append(band(c, w, st, (0, 0, 0, 1), col(glowc), 0.0, gw=0.03, ga=0.55 if dark else 0.30, lw=0.0, grid=0.012, grida=0.045,
                        blend=SCR if dark else N))
        ops.append(band(c, w, [(0, 0.0), (0, 1.0)], (0, 0, 1, 1), col(edge), 0.95, gw=0.0, ga=0.0, lw=0.0032, blend=SCR if dark else N))
    # Lichtkante in der Mitte am hellsten
    ops.append(glow(0.5, 0.5, 0.9, 0.08, col(glowc), 0.30 if dark else 0.25, blend=SCR, k=3))
    return ops


def los_band(dark):
    if dark:  # Bordeaux
        return los_strap(dark, ('#2B1418', '#120809'), ('#4E2A31', '#3A1E24'), '#F2B9C6', '#C27A88', '#6B2E3A')
    return los_strap(dark, ('#F4EEF0', '#E3D6DA'), ('#EADFE2', '#DCCCD1'), '#FFFFFF', '#C98C9A', '#FFFFFF')


def los_band_eis(dark):
    if dark:  # Graphit mit Silberkanten
        return los_strap(dark, ('#2D2D30', '#121214'), ('#38383C', '#2A2A2E'), '#F2F2F5', '#A9AABA', '#3E3F4A',
                         track_ys=(0.12, 0.31, 0.50, 0.69, 0.88))
    return los_strap(dark, ('#D6DCEE', '#BFC8E3'), ('#DDE3F3', '#CBD3EA'), '#FFFFFF', '#8E9DD8', '#FFFFFF',
                     track_ys=(0.12, 0.31, 0.50, 0.69, 0.88))


def los_roehre(dark):
    """Leuchtende Glasroehre (dunkel, 17-Pro-Gefuehl) bzw. polierte Glasplatte (hell, Air-Gefuehl)."""
    if dark:
        return los_strap(dark, ('#0A0604', '#000000'), ('#120A06', '#0A0604'), '#FFE2C2', '#FF8A2A', '#3A1A06',
                         track_ys=(0.10, 0.34, 0.58, 0.82), w=0.17, tube=True, x0=0.24, x1=0.76)
    return los_strap(dark, ('#E9F1FA', '#C9D9EC'), ('#F4F8FD', '#DCE7F4'), '#8FA6C4', '#FFFFFF', '#FFFFFF',
                     track_ys=(0.10, 0.34, 0.58, 0.82), w=0.30, x0=0.30, x1=0.70)


def los_lotus(dark):
    """Bluetenrosette (iPhone-17-Gefuehl): symmetrische, durchscheinende Blaetter mit schillernden Kanten."""
    ops = []
    cx, cy = 0.5, 0.54
    if dark:
        ops.append(bg(col('#0C0A24'), col('#05040F')))
        ops.append(glow(cx, cy, 0.9, 1.2, col('#4B3BC8'), 0.55))
        deep, pale, blend = col('#5A49E0'), col('#C9B8FF'), SCR
    else:
        ops.append(bg(col('#F3F0FB'), col('#E6E2F6')))
        ops.append(glow(cx, cy, 0.9, 1.2, col('#D9CCFF'), 0.55))
        deep, pale, blend = col('#4A2FC8'), col('#E6DCFF'), N
    petals = []
    for k in range(16):
        ang = -math.pi / 2 + (k + 0.5) * 2 * math.pi / 16
        vert = abs(math.sin(ang))
        L = 0.62 + 0.75 * vert ** 2
        petals.append((ang, L, 0.12 + 0.05 * vert))
    petals.sort(key=lambda t: -t[1])  # lange zuerst (hinten)
    for (ang, L, wd) in petals:
        d = L * 0.55
        px, py = cx + math.cos(ang) * d, cy + math.sin(ang) * d / ASPECT
        g = (cx, cy, px + math.cos(ang) * L * 0.5, py + math.sin(ang) * L * 0.5 / ASPECT)
        a_in, a_out = (0.55, 0.10) if dark else (0.55, 0.12)
        ops.append(oval_g(px, py, L * 0.5, wd, 0.0, [(with_alpha(deep, a_in), 0.0), (with_alpha(pale, a_out), 1.0)], g, blend=blend, rot=ang))
        ops.append(oval_g(px, py, L * 0.5, wd, 0.0025, [(with_alpha(col('#FF9AD5'), 0.55), 0.0), (with_alpha(col('#8FE3FF'), 0.6), 1.0)],
                          g, blend=SCR if dark else N, blur=0.0008, rot=ang))
    ops.append(glow(cx, cy, 0.12, 0.12, deep, 0.9 if dark else 0.85, k=3))
    return ops


def los_scheibe(dark):
    """Grosse Glasscheiben mit Lichtstreifen wie Sonne durch eine Jalousie (iOS-26-Gefuehl)."""
    ops = []
    if dark:
        ops.append(bg(col('#071634'), col('#02060F')))
        discs = [(0.82, 0.20, 0.62, col('#3A5BD9'), col('#1A2E8C')), (0.05, 0.70, 0.78, col('#1E8C7A'), col('#0B3A40')),
                 (0.95, 0.88, 0.55, col('#2F7BE0'), col('#0E2E6B'))]
        stripe_c, sa = col('#B8CCFF'), 0.22
    else:
        ops.append(bg(col('#EEF3F8'), col('#D7E6EF')))
        discs = [(0.82, 0.20, 0.62, col('#5C6FE0'), col('#2C3FB0')), (0.05, 0.70, 0.78, col('#7FDCC8'), col('#3FA99A')),
                 (0.95, 0.88, 0.55, col('#6FB6F0'), col('#3478C8'))]
        stripe_c, sa = col('#FFFFFF'), 0.35
    for (x, y, r, c0, c1) in discs:
        g = (x - r * 0.6, y - r / ASPECT * 0.6, x + r * 0.6, y + r / ASPECT * 0.6)
        ops.append(oval_g(x, y, r, r, 0.0, [(with_alpha(c0, 0.92), 0.0), (with_alpha(c1, 0.95), 1.0)], g))
        ops.append(oval_g(x, y, r, r, 0.004, [(with_alpha(col('#FFFFFF'), 0.85 if not dark else 0.6), 0.0),
                                            (with_alpha(col('#FFFFFF'), 0.2), 1.0)], g, blend=SCR if dark else N, blur=0.001))
        # Lichtstreifen in der Scheibe (Jalousie), weich
        for k in range(4):
            sx = x - r * 0.35 + k * r * 0.22
            sy = y - r * 0.30 / ASPECT + k * r * 0.12 / ASPECT
            ops.append(glow(sx, sy, r * 0.6, r * 0.075, stripe_c, sa * 0.75, rot=-0.62, blend=SCR, k=2.2))
    return ops


# ---------------------------------------------------------------------------
# HyperOS (Xiaomi 2026): riesige gestapelte Linsen/Schalen, deren Raender von hinten oben leuchten
# (Xiaomi 18 Pro), verkettete Glaskapseln auf 45 Grad, Neonringe (17 Ultra). Hell: dieselben Formen
# als Milchglas auf Pastell mit farbigem Lichtrand.
# ---------------------------------------------------------------------------

def shell(cx, cy, rx, ry, c, dark, rot=0.0):
    g = vgrad(cx, cy, ry)
    ops = []
    if dark:
        body0 = lerp_col(c, 0xFF000000, 0.72)
        ops.append(oval_g(cx, cy, rx, ry, 0.07, [(with_alpha(c, 0.55), 0.0), (with_alpha(c, 0.12), 0.35), (with_alpha(c, 0.0), 0.6)],
                          g, blend=SCR, blur=0.05, rot=rot))
        ops.append(oval_g(cx, cy, rx, ry, 0.0, [(body0, 0.0), (lerp_col(c, 0xFF000000, 0.9), 0.45), (col('#000000'), 1.0)], g, rot=rot))
        ops.append(glow(cx, cy - ry * 0.70 / ASPECT, rx * 0.55, ry * 0.18, c, 0.22, rot=rot, blend=SCR, k=3))
        ops.append(oval_g(cx, cy, rx, ry, 0.016, [(with_alpha(c, 0.95), 0.0), (with_alpha(c, 0.5), 0.35), (with_alpha(c, 0.18), 0.7),
                                                  (with_alpha(c, 0.0), 0.9)], g, blend=SCR, blur=0.008, rot=rot))
        ops.append(oval_g(cx, cy, rx, ry, 0.0035, [(with_alpha(col('#FFFFFF'), 0.95), 0.0), (with_alpha(lerp_col(c, 0xFFFFFFFF, 0.4), 0.7), 0.25),
                                                   (with_alpha(c, 0.25), 0.6), (with_alpha(c, 0.0), 0.85)], g, blend=SCR, blur=0.0008, rot=rot))
    else:
        ops.append(oval_g(cx, cy, rx, ry, 0.07, [(with_alpha(c, 0.45), 0.0), (with_alpha(c, 0.10), 0.35), (with_alpha(c, 0.0), 0.6)],
                          g, blur=0.05, rot=rot))
        ops.append(oval_g(cx, cy, rx, ry, 0.0, [(with_alpha(col('#FFFFFF'), 0.92), 0.0),
                                                (with_alpha(lerp_col(c, 0xFFFFFFFF, 0.82), 0.92), 0.5),
                                                (with_alpha(lerp_col(c, 0xFFFFFFFF, 0.65), 0.92), 1.0)], g, rot=rot))
        ops.append(oval_g(cx, cy, rx, ry, 0.012, [(with_alpha(c, 0.85), 0.0), (with_alpha(c, 0.25), 0.3), (with_alpha(c, 0.0), 0.6)],
                          g, blur=0.006, rot=rot))
        ops.append(oval_g(cx, cy, rx, ry, 0.003, [(with_alpha(col('#FFFFFF'), 1.0), 0.0), (with_alpha(col('#FFFFFF'), 0.5), 0.5),
                                                  (with_alpha(col('#FFFFFF'), 0.9), 1.0)], g, blur=0.0006, rot=rot))
    return ops


LAYOUTS = {
    # Spirale aus Schalen (18-Pro-Orb-Gefuehl): grosse flache Schalen, abwechselnd versetzt, unten angeschnitten
    'coil': [(0.60, 0.17, 0.70, 0.58, -0.12, 1), (0.38, 0.45, 0.72, 0.60, 0.14, 0), (0.64, 0.58, 0.50, 0.14, -0.06, 1),
             (0.46, 0.88, 0.85, 0.66, 0.08, 0)],
}


def hyp_coil(dark, c, c2, bg_l):
    ops = []
    if dark:
        ops.append(fill(col('#010101')))
        ops.append(glow(0.5, 0.10, 1.2, 0.6, c, 0.22))
    else:
        ops.append(bg(*bg_l))
        ops.append(glow(0.5, 0.15, 1.2, 0.7, c, 0.30))
    for (x, y, rx, ry, rot, which) in LAYOUTS['coil']:
        ops += shell(x, y, rx, ry, c2 if which else c, dark, rot=rot)
    if dark:
        ops.append(stars(11, 50, 0.06, 0.95, 0.0012, 0.0035, col('#FFFFFF'), 0.75, blend=SCR))
    return ops


def glass_capsule(cx, cy, L, W, ang, c, hi, dark, back=False):
    """Glaspille (18-Pro-Kapsel-Gefuehl): dunkler Koerper, weissgluehender Rand mit enger Farbglut,
    ein leuchtender Schlitz im Inneren."""
    ops = []
    p = pill_path(cx, cy, L, W, ang)
    ca, sa = math.cos(ang), math.sin(ang)
    # Verlauf quer zur Achse
    nx, ny = -sa, ca
    g = (cx - nx * W * 0.5, cy - ny * W * 0.5 / ASPECT, cx + nx * W * 0.5, cy + ny * W * 0.5 / ASPECT)
    if dark:
        if back:
            ops.append(('path', SCR, 0.06, 0.0, g, [(with_alpha(c, 0.55), 0.0), (with_alpha(c, 0.25), 1.0)], p))
            return ops
        ops.append(grad_path(p, g, [(with_alpha(lerp_col(c, 0xFF000000, 0.55), 0.95), 0.0),
                                    (with_alpha(lerp_col(c, 0xFF000000, 0.88), 0.97), 0.55),
                                    (with_alpha(lerp_col(c, 0xFF000000, 0.7), 0.95), 1.0)]))
        ops.append(('path', SCR, 0.03, 0.06, g, [(with_alpha(c, 0.75), 0.0), (with_alpha(c, 0.15), 0.6), (with_alpha(c, 0.5), 1.0)], p))
        ops.append(('path', SCR, 0.004, 0.012, g, [(with_alpha(c, 0.95), 0.0), (with_alpha(c, 0.2), 0.6), (with_alpha(c, 0.7), 1.0)], p))
        ops.append(('path', SCR, 0.0008, 0.0035, g, [(with_alpha(hi, 1.0), 0.0), (with_alpha(hi, 0.25), 0.55), (with_alpha(hi, 0.85), 1.0)], p))
    else:
        if back:
            ops.append(('path', N, 0.06, 0.0, g, [(with_alpha(c, 0.35), 0.0), (with_alpha(c, 0.15), 1.0)], p))
            return ops
        ops.append(grad_path(p, g, [(with_alpha(col('#FFFFFF'), 0.72), 0.0), (with_alpha(lerp_col(c, 0xFFFFFFFF, 0.75), 0.6), 0.6),
                                    (with_alpha(lerp_col(c, 0xFFFFFFFF, 0.55), 0.65), 1.0)]))
        ops.append(('path', N, 0.03, 0.05, g, [(with_alpha(c, 0.45), 0.0), (with_alpha(c, 0.1), 0.6), (with_alpha(c, 0.35), 1.0)], p))
        ops.append(('path', N, 0.0008, 0.003, g, [(with_alpha(lerp_col(c, 0xFF000000, 0.3), 0.75), 0.0),
                                                   (with_alpha(c, 0.3), 0.6), (with_alpha(lerp_col(c, 0xFF000000, 0.2), 0.6), 1.0)], p))
    # leuchtender Schlitz innen
    sl = pill_path(cx - nx * W * 0.12, cy - ny * W * 0.12 / ASPECT, L * 0.62, W * 0.22, ang)
    gs = (cx - ca * L * 0.3, cy - sa * L * 0.3 / ASPECT, cx + ca * L * 0.3, cy + sa * L * 0.3 / ASPECT)
    if dark:
        ops.append(('path', SCR, 0.02, 0.0, gs, [(with_alpha(c, 0.0), 0.0), (with_alpha(c, 0.7), 0.5), (with_alpha(c, 0.1), 1.0)], sl))
        ops.append(('path', SCR, 0.0, 0.003, gs, [(with_alpha(hi, 0.0), 0.0), (with_alpha(hi, 0.9), 0.55), (with_alpha(hi, 0.1), 1.0)], sl))
    else:
        ops.append(('path', N, 0.015, 0.0, gs, [(with_alpha(c, 0.0), 0.0), (with_alpha(c, 0.45), 0.5), (with_alpha(c, 0.05), 1.0)], sl))
    return ops


def hyp_capsules(dark, c, bg_d, bg_l, hi):
    """Zwei parallele Glaspillen auf etwa 50 Grad, eine hellere dahinter leuchtet durch die Luecke."""
    ops = []
    if dark:
        ops.append(bg(*bg_d))
        ops.append(glow(0.5, 0.5, 1.0, 1.2, c, 0.30))
    else:
        ops.append(bg(*bg_l))
        ops.append(glow(0.5, 0.5, 1.0, 1.2, c, 0.25))
    ang = -0.92
    ops += glass_capsule(0.50, 0.50, 1.30, 0.46, ang, lerp_col(c, 0xFFFFFFFF, 0.25), hi, dark, back=True)
    ops += glass_capsule(0.40, 0.29, 1.35, 0.44, ang, c, hi, dark)
    ops += glass_capsule(0.60, 0.72, 1.35, 0.44, ang, c, hi, dark)
    return ops


def hyp_orange(dark):
    return hyp_capsules(dark, col('#FF7A1A'), (col('#2A0E00'), col('#050100')), (col('#FFF3E8'), col('#FFE1C6')), col('#FFE9C8'))


def hyp_jade(dark):
    return hyp_capsules(dark, col('#3FD6C4'), (col('#003C34'), col('#00100D')), (col('#EEFBF8'), col('#D3F1EA')), col('#D4FFFF'))


def hyp_kokon(dark):
    return hyp_coil(dark, col('#2F7BFF'), col('#5AD2FF'), (col('#EEF5FF'), col('#D6E6FF')))


def hyp_halo(dark):
    """Riesiger Ring, rechts angeschnitten, mit leuchtender Innenkante und unscharfem Geisterring (17-Ultra-Gefuehl)."""
    c1, c2 = col('#B45CFF'), col('#3D7BFF')
    ops = []
    cx, cy, r = 1.02, 0.48, 0.78
    g = vgrad(cx, cy, r)
    if dark:
        ops.append(fill(col('#020108')))
        ops.append(glow(0.75, 0.48, 1.0, 1.6, c1, 0.30))
        ops.append(oval_g(cx - 0.10, cy, r * 1.05, r * 1.05, 0.10, [(with_alpha(c1, 0.35), 0.0), (with_alpha(c2, 0.35), 1.0)], g, blend=SCR, blur=0.08))
        ops.append(oval_g(cx, cy, r, r, 0.09, [(with_alpha(c1, 0.6), 0.0), (with_alpha(c2, 0.6), 1.0)], g, blend=SCR, blur=0.03))
        ops.append(oval_g(cx, cy, r - 0.05, r - 0.05, 0.02, [(with_alpha(lerp_col(c1, 0xFFFFFFFF, 0.5), 0.95), 0.0),
                                                            (with_alpha(lerp_col(c2, 0xFFFFFFFF, 0.5), 0.95), 1.0)], g, blend=SCR, blur=0.005))
        ops.append(oval_g(cx, cy, r - 0.05, r - 0.05, 0.004, [(with_alpha(col('#FFFFFF'), 0.95), 0.0), (with_alpha(col('#FFFFFF'), 0.9), 1.0)], g, blend=SCR))
        ops.append(oval_g(cx, cy, r - 0.08, r - 0.08, 0.0, [(with_alpha(col('#000000'), 0.85), 0.0), (with_alpha(col('#000000'), 0.85), 1.0)], g))
    else:
        ops.append(bg(col('#F6F1FF'), col('#E6E6FF')))
        ops.append(oval_g(cx - 0.10, cy, r * 1.05, r * 1.05, 0.10, [(with_alpha(c1, 0.25), 0.0), (with_alpha(c2, 0.25), 1.0)], g, blur=0.08))
        ops.append(oval_g(cx, cy, r, r, 0.09, [(with_alpha(c1, 0.45), 0.0), (with_alpha(c2, 0.45), 1.0)], g, blur=0.03))
        ops.append(oval_g(cx, cy, r - 0.05, r - 0.05, 0.016, [(with_alpha(c1, 0.85), 0.0), (with_alpha(c2, 0.85), 1.0)], g, blur=0.004))
        ops.append(oval_g(cx, cy, r - 0.08, r - 0.08, 0.0, [(with_alpha(col('#FFFFFF'), 0.75), 0.0), (with_alpha(col('#F4F0FF'), 0.75), 1.0)], g))
    return ops


def leaf_path(bx, by, ang, L, Wd, bend=0.12):
    """Blatt/Feder vom Fusspunkt aus (W-Einheiten, Winkel), leicht gebogen."""
    ca, sa = math.cos(ang), math.sin(ang)
    nx, ny = -sa, ca
    def P(t, o):
        x = bx + ca * L * t + nx * (o + bend * L * t * t)
        y = by * ASPECT + sa * L * t + ny * (o + bend * L * t * t)
        return (x, y / ASPECT)
    left = [P(t, -Wd * math.sin(math.pi * t) ** 0.8 * (1 - 0.3 * t)) for t in (0, 0.15, 0.35, 0.6, 0.85, 1.0)]
    right = [P(t, Wd * math.sin(math.pi * t) ** 0.8 * (1 - 0.3 * t)) for t in (1.0, 0.85, 0.6, 0.35, 0.15, 0)]
    return smooth_closed(left + right[1:])


def hyp_petals(dark):
    """Bluetenfaecher (HyperOS-3-Gefuehl): hohe Federblaetter, aus einem Punkt unter dem Bild aufgefaechert."""
    ops = []
    if dark:
        ops.append(bg(col('#1A0630'), col('#07010F')))
        cs = ['#3A1FB0', '#6A2BD8', '#9B3BE0', '#C944C8', '#E0508F', '#7F2FD0', '#4A2BC0']
    else:
        ops.append(bg(col('#FFE7D2'), col('#FFC6A4')))
        cs = ['#FF6A2A', '#FF8A3C', '#FFB04A', '#FF5A6E', '#E8456E', '#FF7A4A', '#FF9F5A']
    bx, by = 0.52, 1.06
    angs = [-2.75, -2.40, -2.05, -1.72, -1.40, -1.08, -0.75]
    for k, (a, cc) in enumerate(zip(angs, cs)):
        L = 2.55 - abs(a + 1.72) * 0.45
        p = leaf_path(bx, by, a, L, 0.36, bend=0.10 * (1 if a < -1.72 else -1))
        c0 = col(cc)
        g = (bx, by, bx + math.cos(a) * L, by + math.sin(a) * L / ASPECT)
        ops.append(('path', N, 0.025, 0.0, g, [(with_alpha(col('#000000'), 0.35 if dark else 0.12), 0.0),
                                              (with_alpha(col('#000000'), 0.0), 1.0)], p))
        ops.append(grad_path(p, g, [(with_alpha(lerp_col(c0, 0xFF000000, 0.35), 0.98), 0.0), (with_alpha(c0, 0.98), 0.55),
                                    (with_alpha(lerp_col(c0, 0xFFFFFFFF, 0.35), 0.98), 1.0)]))
        ops.append(('path', SCR, 0.0, 0.003, g, [(with_alpha(col('#FFFFFF'), 0.0), 0.0), (with_alpha(col('#FFFFFF'), 0.55), 1.0)], p))
    return ops


def hyp_glas(dark):
    """Mattglas (HyperOS-4-Standard): grosse matte Glasscheiben und ein gefaltetes Blatt, Haarkante mit Farbsaum."""
    ops = []
    if dark:
        ops.append(bg(col('#0B1A2E'), col('#040A14')))
        body, deep = col('#2E6FD8'), col('#0E2E6B')
        ops.append(glow(0.3, 0.3, 0.9, 0.9, body, 0.35))
    else:
        ops.append(bg(col('#D9E4EA'), col('#C6D2D9')))
        body, deep = col('#4A90E2'), col('#1E5AA6')
    discs = [(0.70, 0.30, 0.62), (0.18, 0.72, 0.70)]
    for (x, y, r) in discs:
        g = (x - r, y - r / ASPECT, x + r, y + r / ASPECT)
        ops.append(oval_g(x, y, r, r, 0.0, [(with_alpha(lerp_col(body, 0xFFFFFFFF, 0.55 if not dark else 0.1), 0.75), 0.0),
                                            (with_alpha(deep, 0.85), 1.0)], g))
        # Farbsaum an der Kante: gelb aussen, cyan innen, dazu eine dunkle Haarkante
        ops.append(oval_g(x, y, r + 0.003, r + 0.003, 0.004, [(with_alpha(col('#FFD84A'), 0.65), 0.0), (with_alpha(col('#FFD84A'), 0.15), 1.0)], g,
                          blend=SCR if dark else N, blur=0.002))
        ops.append(oval_g(x, y, r - 0.004, r - 0.004, 0.004, [(with_alpha(col('#4AE3FF'), 0.15), 0.0), (with_alpha(col('#4AE3FF'), 0.65), 1.0)], g,
                          blend=SCR if dark else N, blur=0.002))
        ops.append(oval_g(x, y, r, r, 0.0018, [(with_alpha(col('#0A1428'), 0.6 if not dark else 0.3), 0.0),
                                               (with_alpha(col('#0A1428'), 0.6 if not dark else 0.3), 1.0)], g))
    # gefaltetes Blatt
    fold = [(-0.1, 0.42), (0.25, 0.38), (0.58, 0.50), (0.78, 0.66), (1.15, 0.70)]
    ops.append(grad_path(sheet_path(fold), (0.4, 0.4, 0.6, 0.9), [(with_alpha(lerp_col(body, 0xFFFFFFFF, 0.7 if not dark else 0.2), 0.55), 0.0),
                                                                  (with_alpha(body, 0.5), 1.0)]))
    ops.append(stroke_path(smooth(fold), 0.004, col('#FFD84A'), 0.55, blur=0.002, blend=SCR if dark else N))
    ops.append(stroke_path(smooth(fold), 0.0018, col('#0A1428'), 0.5 if not dark else 0.3))
    return ops


# ---------------------------------------------------------------------------
# One UI (Samsung 2026): glaesernes, abstraktes S-Band mit leuchtender Mitte (S26), Band als liegende
# Acht auf Pastell (Fold8/Flip8). Licht kommt aus dem Glas selbst.
# ---------------------------------------------------------------------------

def oui_orb(dark, pal):
    """Glasform aus zwei Rundungen mit innerer S-Falte (S26-Gefuehl): Pastellgrund oben heller,
    Raender am dunkelsten und sattesten, ein warmer Kern leuchtet von innen. Keine weissen Kanten."""
    p = pal['d' if dark else 'l']
    ops = [bg(col(p['top']), col(p['bot']))]
    ops.append(glow(0.5, 0.50, 0.70, 1.05, col(p['core']), p['core_a']))
    ops.append(glow(0.5, 0.48, 0.32, 0.55, col(p['core2']), p['core_a'] * 0.8))
    edge, mid = col(p['edge']), col(p['mid'])
    lobes = [(0.44, 0.31, 0.47, (0.02, 0.13, 0.70, 0.47)), (0.56, 0.69, 0.47, (0.98, 0.87, 0.30, 0.53))]
    for (cx, cy, r, g) in lobes:
        # Glasflaeche: von der satten Seite her eingefaerbt, zur anderen Seite klar
        ops.append(oval_g(cx, cy, r, r, 0.0, [(with_alpha(mid, p['sheet']), 0.0), (with_alpha(mid, p['sheet'] * 0.35), 0.45),
                                            (with_alpha(mid, 0.0), 0.8)], g))
        # Randstaerke: weiche, satte Innenkante + klare Kante
        ops.append(oval_g(cx, cy, r - 0.045, r - 0.045, 0.05, [(with_alpha(edge, 0.40), 0.0), (with_alpha(edge, 0.10), 0.55),
                                                            (with_alpha(edge, 0.0), 0.85)], g, blur=0.02))
        ops.append(oval_g(cx, cy, r - 0.006, r - 0.006, 0.012, [(with_alpha(edge, 0.95), 0.0), (with_alpha(edge, 0.45), 0.5),
                                                              (with_alpha(edge, 0.0), 0.85)], g, blur=0.0015))
    # S-Falte durch die Mitte: Doppelkante, an den Enden satt, in der Mitte vom Kern ueberstrahlt
    fold = [(0.42, 0.10), (0.58, 0.20), (0.63, 0.34), (0.50, 0.50), (0.37, 0.66), (0.42, 0.80), (0.58, 0.90)]
    fp = smooth(fold)
    fold2 = smooth([(x + 0.022, y + 0.004) for x, y in fold])
    vg = (0.5, 0.08, 0.5, 0.92)
    fst = [(with_alpha(edge, 0.9), 0.0), (with_alpha(edge, 0.18), 0.5), (with_alpha(edge, 0.9), 1.0)]
    ops.append(('path', N, 0.03, 0.08, vg, [(with_alpha(mid, 0.42), 0.0), (with_alpha(mid, 0.06), 0.5), (with_alpha(mid, 0.42), 1.0)], fold2))
    ops.append(('path', N, 0.0012, 0.009, vg, fst, fp))
    # Kern zuletzt noch einmal weich darueber (Licht kommt aus dem Glas)
    ops.append(glow(0.5, 0.5, 0.42, 0.6, col(p['core']), p['core_a'] * 0.55, blend=SCR))
    return ops


ORB = {
    'iris': {'l': dict(top='#C3A9EE', bot='#8580DC', core='#F4D8D0', core2='#FFE9E0', core_a=0.85, edge='#3F2688', mid='#6B4FD0', sheet=0.55),
             'd': dict(top='#4A3F78', bot='#23203F', core='#E9C2B4', core2='#F6D9CF', core_a=0.55, edge='#140D33', mid='#2E2268', sheet=0.6)},
    'lagune': {'l': dict(top='#BFE1EA', bot='#7FB3CF', core='#F6D6CC', core2='#FFEAE2', core_a=0.8, edge='#0A5560', mid='#1C8A96', sheet=0.5),
               'd': dict(top='#2E5560', bot='#152A36', core='#E3BFB2', core2='#F2D6CC', core_a=0.5, edge='#04252C', mid='#0F4F5A', sheet=0.6)},
    'koralle': {'l': dict(top='#F3C2AE', bot='#E59C93', core='#FBE3D6', core2='#FFF1E8', core_a=0.85, edge='#A8302A', mid='#D6624F', sheet=0.5),
                'd': dict(top='#6A3A38', bot='#2E1A1D', core='#EFC1AE', core2='#F8D9CB', core_a=0.5, edge='#2E0A0A', mid='#7A2A26', sheet=0.6)},
    'schiefer': {'l': dict(top='#B9B8BF', bot='#6E7286', core='#F1D6C8', core2='#FBE8DE', core_a=0.8, edge='#16161C', mid='#3E4152', sheet=0.5),
                 'd': dict(top='#55545C', bot='#24273A', core='#D9B4A4', core2='#EBCDBF', core_a=0.5, edge='#050508', mid='#1A1C28', sheet=0.6)},
}


def _satin_lines(center, ws, n_lines, c, a, g, blend=N, npts=11):
    """Feine Faeden eines Satinbands: Linien quer ueber die Breite, folgen Biegung und Drehung."""
    from engine import cr_sample, width_at
    n = max(60, (len(center) - 1) * 10)
    cs = cr_sample(center, ASPECT, n)
    nrm = []
    for i in range(len(cs)):
        a0 = cs[max(0, i - 1)]; b0 = cs[min(len(cs) - 1, i + 1)]
        dx, dy = b0[0] - a0[0], b0[1] - a0[1]
        ln = math.hypot(dx, dy) or 1
        nrm.append((-dy / ln, dx / ln))
    ops = []
    for j in range(n_lines):
        fr = -0.46 + 0.92 * j / (n_lines - 1)
        pts = []
        for k in range(npts):
            i = round(k * (len(cs) - 1) / (npts - 1))
            w = width_at(ws, i / n) / 2
            x, y = cs[i][0] + nrm[i][0] * w * 2 * fr, cs[i][1] + nrm[i][1] * w * 2 * fr
            pts.append((round(x, 4), round(y / ASPECT, 4)))
        aa = a * (0.55 + 0.45 * abs(fr) * 2)  # zu den Kanten hin dichter
        ops.append(('path', blend, 0.0, 0.0022, g, [(with_alpha(c, aa), 0.0), (with_alpha(c, aa * 0.5), 1.0)], smooth(pts)))
    return ops


def _satin_edges(center, ws, c, a, g):
    """Die beiden Kanten eines Satinbands als feine, dunklere Linien."""
    out = []
    for o in _satin_lines(center, ws, 2, c, a, g, npts=15):
        out.append(('path', o[1], o[2], 0.0035, o[4], o[5], o[6]))
    return out


def oui_satin(dark, pal):
    """Zwei durchscheinende Satinbaender, die sich wie eine angeschnittene Acht kreuzen (Fold8-Gefuehl):
    zweifarbiger Pastellgrund, Baender mit feinen Faeden, Raender dunkler, kein Glanz."""
    p = pal['d' if dark else 'l']
    ops = [bg(col(p['a']), col(p['b']), x0=0.0, y0=0.0, x1=1.0, y1=1.0)]
    ops.append(glow(0.85, 0.85, 0.9, 1.2, col(p['warm']), p['warm_a']))
    r1 = [(-0.25, 0.12), (0.18, 0.16), (0.56, 0.30), (0.50, 0.46), (0.34, 0.58), (0.52, 0.72), (1.0, 0.80), (1.3, 0.84)]
    r2 = [(0.10, -0.08), (0.20, 0.10), (0.10, 0.30), (0.32, 0.50), (0.70, 0.52), (0.86, 0.66), (0.72, 0.92), (0.80, 1.12)]
    tw1 = samples(lambda t: 0.015 + 0.34 * abs(math.sin(t * math.pi * 1.6 + 0.35)), 21)
    tw2 = samples(lambda t: 0.015 + 0.30 * abs(math.cos(t * math.pi * 1.4 + 0.2)), 21)
    for (cl, tw, cc, gg) in ((r2, tw2, p['r2'], (0.1, 0.0, 0.8, 1.0)), (r1, tw1, p['r1'], (0.0, 0.1, 1.0, 0.85))):
        c0, c1 = col(cc[0]), col(cc[1])
        ops.append(('ribbon', cl, tw, with_alpha(c0, 1.0), with_alpha(c1, 1.0), gg, p['fill'], 0.0, p['shade'], lerp_col(c1, 0xFF000000, 0.25)))
        ops += _satin_lines(cl, tw, 7, lerp_col(c1, 0xFF000000, 0.35), p['thread'], gg)
        ops += _satin_edges(cl, tw, lerp_col(c1, 0xFF000000, 0.45), p['thread'] * 2.2, gg)
    return ops


SATIN = {
    'pistazie': {'l': dict(a='#BFEBDD', b='#F6EBC2', warm='#FFE3B8', warm_a=0.55, r1=('#5FC9B8', '#7CCB7A'), r2=('#8FE0C8', '#D9E59A'), fill=0.42, shade=0.18, thread=0.22),
                 'd': dict(a='#1F3A36', b='#3A3A24', warm='#6B5A34', warm_a=0.45, r1=('#3FA595', '#6EAA5A'), r2=('#4F9E88', '#9AA45A'), fill=0.42, shade=0.25, thread=0.28)},
    'flieder': {'l': dict(a='#D8CCF2', b='#FAD3C6', warm='#FFD9C6', warm_a=0.55, r1=('#9C82E0', '#E39BB4'), r2=('#B9A6EE', '#F2B6A6'), fill=0.42, shade=0.18, thread=0.22),
                'd': dict(a='#2E2742', b='#43302F', warm='#6A4840', warm_a=0.45, r1=('#7E66C4', '#C47C94'), r2=('#8C7BC0', '#C48C80'), fill=0.42, shade=0.25, thread=0.28)},
}


def oui_iris(dark):
    return oui_orb(dark, ORB['iris'])


def oui_lagune(dark):
    return oui_orb(dark, ORB['lagune'])


def oui_koralle(dark):
    return oui_orb(dark, ORB['koralle'])


def oui_schiefer(dark):
    return oui_orb(dark, ORB['schiefer'])


def oui_pistazie(dark):
    return oui_satin(dark, SATIN['pistazie'])


def oui_flieder(dark):
    return oui_satin(dark, SATIN['flieder'])


# ---------------------------------------------------------------------------
# Nothing (2026): Glyph-Licht aus Punkten (leuchtende LED-Matrix), weiche Lichtverlaeufe in den
# Geraetefarben mit Punktraster, durchsichtige Roehren (Phone (3a)), konzentrische Kreise in
# Grau -> Tiefseeblau. Monochrom bleibt monochrom, ein roter Punkt pro Bild.
# ---------------------------------------------------------------------------
RED = col('#D71921')


def not_base(dark):
    return fill(col('#000000') if dark else col('#F2F2F2'))


def ink(dark, a=1.0):
    return with_alpha(col('#FFFFFF') if dark else col('#000000'), a)


def led(dark, pitch, rmax, base, gamma, infl, hi, a=0.95):
    """Punkte als LEDs: im Dunkeln mit Leuchthof (weichgezeichnete Kopie darunter)."""
    ops = []
    if dark:
        ops.append(dotsx(SCR, pitch * 0.55, pitch, rmax * 1.25, base, gamma, ink(dark, 0.55), infl))
        ops.append(dotsx(SCR, 0.0, pitch, rmax, base, gamma, ink(dark, a), infl, hi))
    else:
        ops.append(dotsx(N, pitch * 0.5, pitch, rmax * 1.2, base, gamma, ink(dark, 0.18), infl))
        ops.append(dotsx(N, 0.0, pitch, rmax, base, gamma, ink(dark, a * 0.9), infl, hi))
    return ops


def red_dot(x, y, r, dark):
    ops = [glow(x, y, r * 4.5, r * 4.5, RED, 0.55 if dark else 0.35, blend=SCR if dark else N, k=3)]
    ops.append(dotsx(N, 0.0, 0.5, 0.0, 0.0, 1.0, 0, [], [(x, y, r, RED)]))
    return ops


def not_hourglass(dark, pal):
    """Sanduhr (Phone-(4a)-Gefuehl): Schale oben und Kuppel unten beruehren sich in der Mitte, rechts eine
    halbe Kapsel; durchscheinendes Acryl mit dunklen Kanten, Farbe wird zum Rand hin satt."""
    p = pal['d' if dark else 'l']
    ops = [bg(col(p['top']), col(p['bot']))]
    deep, soft, edge = col(p['deep']), col(p['soft']), col(p['edge'])
    r = 0.62
    for (cx, cy, up) in ((0.50, 0.5 - r / ASPECT, False), (0.50, 0.5 + r / ASPECT, True)):
        # Verlauf: an der Beruehrstelle satt, nach aussen heller
        g = (cx, 0.5, cx, cy - (r / ASPECT if up else -r / ASPECT) * -1) if False else (cx, 0.5, cx, cy + (r / ASPECT if up else -r / ASPECT))
        ops.append(oval_g(cx, cy, r, r, 0.0, [(with_alpha(deep, p['a_deep']), 0.0), (with_alpha(soft, p['a_soft']), 0.75),
                                            (with_alpha(soft, p['a_soft'] * 0.4), 1.0)], g, blend=MUL if not dark else N))
        ops.append(oval_g(cx, cy, r, r, 0.004, [(with_alpha(edge, 0.85), 0.0), (with_alpha(edge, 0.15), 0.8)], g, blur=0.0015))
    # halbe Kapsel rechts, vom Rand angeschnitten
    cap = pill_path(1.02, 0.5, 1.55, 0.62, math.pi / 2)
    gc = (0.70, 0.5, 1.05, 0.5)
    ops.append(('path', MUL if not dark else N, 0.0, 0.0, gc, [(with_alpha(deep, p['a_deep'] * 0.9), 0.0), (with_alpha(soft, p['a_soft'] * 0.6), 1.0)], cap))
    ops.append(('path', N, 0.0015, 0.004, gc, [(with_alpha(edge, 0.8), 0.0), (with_alpha(edge, 0.2), 1.0)], cap))
    # feines Korn statt glatter Verlaeufe
    ops.append(dotsx(N, 0.0, 0.006, 0.0011, 1.0, 1.0, with_alpha(col('#FFFFFF') if dark else col('#000000'), 0.05), []))
    return ops


HOUR = {
    'blau': {'l': dict(top='#E6EDF6', bot='#B6CBE6', deep='#1E4FA0', soft='#C9DAF0', edge='#0B2A66', a_deep=0.85, a_soft=0.35),
             'd': dict(top='#121B28', bot='#070B12', deep='#3C6FC8', soft='#16233A', edge='#9CC0FF', a_deep=0.75, a_soft=0.6)},
    'rose': {'l': dict(top='#F6E6EA', bot='#E6BCC6', deep='#7A3548', soft='#F0D3DA', edge='#4A1626', a_deep=0.85, a_soft=0.35),
             'd': dict(top='#24141A', bot='#0D0709', deep='#B4506A', soft='#2E1820', edge='#FFB2C4', a_deep=0.75, a_soft=0.6)},
}


def not_sanduhr(dark):
    return not_hourglass(dark, HOUR['blau'])


def not_sanduhr_rose(dark):
    return not_hourglass(dark, HOUR['rose'])


def not_linse(dark):
    """Linse (Phone-(3)-Gefuehl): riesige, unscharfe Scheibe wie ein Makrofoto, feine Rillen, eine harte Kante
    und genau ein kleines warmes LED-Glimmen."""
    ops = []
    if dark:
        ops.append(bg(col('#2C3B3D'), col('#0C1415')))
        body0, body1, rim = col('#4E7A7C'), col('#14292B'), col('#BFE3E0')
    else:
        ops.append(bg(col('#D3DEDD'), col('#9FB4B4')))
        body0, body1, rim = col('#7FA6A6'), col('#3E5F61'), col('#FFFFFF')
    # unscharfe Scheibe im Hintergrund
    ops.append(oval_g(0.08, 0.16, 0.55, 0.55, 0.0, [(with_alpha(body0, 0.55), 0.0), (with_alpha(body1, 0.2), 1.0)], vgrad(0.08, 0.16, 0.55), blur=0.07))
    cx, cy, r = 0.78, 0.64, 0.92
    g = (cx - r * 0.7, cy - r / ASPECT * 0.7, cx + r * 0.3, cy + r / ASPECT * 0.3)
    ops.append(oval_g(cx, cy, r, r, 0.0, [(with_alpha(body0, 0.95), 0.0), (with_alpha(body1, 0.98), 1.0)], g, blur=0.012))
    for k in range(14):
        rr = 0.26 + k * 0.045
        ops.append(oval_g(cx, cy, rr, rr, 0.0025, [(with_alpha(rim, 0.10), 0.0), (with_alpha(rim, 0.02), 1.0)], g, blend=SCR, blur=0.002))
    ops.append(oval_g(cx, cy, r, r, 0.004, [(with_alpha(rim, 0.75), 0.0), (with_alpha(rim, 0.05), 0.6)], g, blend=SCR, blur=0.001))
    # LED-Glimmen (einziger warmer Akzent)
    ops.append(glow(0.30, 0.40, 0.07, 0.035, col('#F47247'), 0.95, rot=-0.5, blend=SCR, k=2.6))
    ops.append(glow(0.30, 0.40, 0.025, 0.012, col('#FFD0B8'), 0.9, rot=-0.5, blend=SCR, k=2.4))
    return ops


def not_saeulen(dark):
    """Scheibenstapel (Phone-(3a)-Gefuehl): drei unscharfe Scheiben uebereinander, eine kleine rote Lasche am Rand."""
    ops = []
    if dark:
        ops.append(bg(col('#232B36'), col('#0B0F15')))
        c0, c1 = col('#5A82C0'), col('#1A2433')
    else:
        ops.append(bg(col('#C2CAD3'), col('#8FA3BC')))
        c0, c1 = col('#1E4C9A'), col('#DCE3EB')
    for k, y in enumerate((0.20, 0.50, 0.80)):
        r = 0.46
        g = (0.44, y + r / ASPECT, 0.44, y - r / ASPECT)
        ops.append(oval_g(0.44, y, r, r, 0.0, [(with_alpha(c0, 0.75), 0.0), (with_alpha(c1, 0.25), 1.0)], g,
                          blend=MUL if not dark else N, blur=0.02 + 0.02 * k))
        ops.append(oval_g(0.44, y, r, r, 0.003, [(with_alpha(col('#FFFFFF'), 0.35 if dark else 0.55), 0.0),
                                               (with_alpha(col('#FFFFFF'), 0.0), 0.6)], g, blend=SCR, blur=0.002))
    # rote Lasche am linken Rand
    for (y, h) in ((0.30, 0.026), (0.338, 0.014)):
        tab = [0.0, y] + line_seg((0.0, y), (0.05, y)) + line_seg((0.05, y), (0.05, y + h)) + line_seg((0.05, y + h), (0.0, y + h)) + line_seg((0.0, y + h), (0.0, y))
        ops.append(('path', N, 0.0, 0.0, (0, 0, 1, 1), [(col('#8A3F3B'), 0.0), (col('#704948'), 1.0)], tab))
    return ops


def not_schlaufe(dark):
    """Glasroehre (Nothing-OS-5-Gefuehl): eine klare, leicht gruene Roehre windet sich durchs Bild."""
    ops = []
    if dark:
        ops.append(fill(col('#050606')))
        tint, edge = col('#9FE3C0'), col('#DFFFF0')
    else:
        ops.append(bg(col('#EEF0EF'), col('#D5DAD8')))
        tint, edge = col('#4FAF86'), col('#2F6E55')
    c = [(1.25, 0.86), (0.78, 0.80), (0.40, 0.66), (0.24, 0.48), (0.36, 0.30), (0.64, 0.24), (0.84, 0.34), (0.80, 0.50), (0.60, 0.56)]
    st = [(with_alpha(tint, 0.16), 0.0), (with_alpha(tint, 0.08), 1.0)]
    ops.append(band(c, 0.16, st, (0, 0, 1, 1), tint, 0.0, gw=0.05, ga=0.35 if dark else 0.25, lw=0.0, blend=SCR if dark else N))
    ops.append(band(c, 0.16, [(0, 0.0), (0, 1.0)], (0, 0, 1, 1), edge, 0.85, gw=0.0, ga=0.0, lw=0.003, blend=SCR if dark else N))
    ops.append(band(c, 0.07, [(0, 0.0), (0, 1.0)], (0, 0, 1, 1), edge, 0.35, gw=0.0, ga=0.0, lw=0.002, blend=SCR if dark else N))
    ops.append(stroke_path(smooth([(x, y - 0.012) for x, y in c]), 0.008, col('#FFFFFF'), 0.55 if dark else 0.7, blur=0.004, blend=SCR))
    return ops


def not_rillen(dark):
    """Rillenglas (Nothing-OS-5-Gefuehl): kraeftiges Rot, senkrechte Glasrillen, dahinter unscharf eine dunkle Bluete."""
    ops = []
    base0, base1 = (col('#C50D25'), col('#6E0613')) if dark else (col('#E23A4E'), col('#B3122A'))
    ops.append(bg(base0, base1))
    # unscharfe Bluete hinter dem Glas: Blaetter um eine Mitte, Stiel nach unten
    cx, cy = 0.50, 0.40
    ops.append(glow(cx + 0.02, 0.72, 0.035, 0.55, col('#0E1440'), 0.75, rot=0.08, blend=N, k=2.4))
    for k in range(9):
        a = -math.pi / 2 + (k - 4) * 0.34
        ops.append(glow(cx + math.cos(a) * 0.16, cy + math.sin(a) * 0.16 / ASPECT, 0.15, 0.05, col('#1E2A8A'), 0.75,
                        rot=a, blend=N, k=2.4))
        ops.append(glow(cx + math.cos(a) * 0.20, cy + math.sin(a) * 0.20 / ASPECT, 0.10, 0.03, col('#5A78F0'), 0.45,
                        rot=a, blend=SCR, k=2.6))
    ops.append(glow(cx, cy + 0.015, 0.10, 0.06, col('#141C5A'), 0.85, blend=N, k=2.4))
    for k in range(13):
        x = (k + 0.5) / 13
        ops.append(glow(x - 0.018, 0.5, 0.022, 1.6, col('#FFFFFF'), 0.16, blend=SCR, k=2.2))
        ops.append(glow(x + 0.030, 0.5, 0.010, 1.6, col('#000000'), 0.22, blend=MUL, k=2.2))
    return ops


WALLS = {
    'los': [('Bogen', los_bogen), ('Bogen Blau', los_bogen_blau), ('Band', los_band), ('Band Eis', los_band_eis),
            ('Röhre', los_roehre), ('Rosette', los_lotus), ('Scheiben', los_scheibe)],
    'hyp': [('Kokon', hyp_kokon), ('Kapsel', hyp_orange), ('Jade', hyp_jade), ('Halo', hyp_halo),
            ('Fächer', hyp_petals), ('Mattglas', hyp_glas)],
    'oui': [('Iris', oui_iris), ('Lagune', oui_lagune), ('Koralle', oui_koralle), ('Schiefer', oui_schiefer),
            ('Pistazie', oui_pistazie), ('Flieder', oui_flieder)],
    'not': [('Sanduhr', not_sanduhr), ('Sanduhr Rosé', not_sanduhr_rose), ('Linse', not_linse), ('Säulen', not_saeulen),
            ('Schlaufe', not_schlaufe), ('Rillen', not_rillen)],
}


def season_ops(sk, se, dark):
    """Saison-Akzente (W Winter, F Fruehling, S Sommer, H Herbst) je System – siehe unten SEASONS."""
    fn = SEASONS.get(sk, {}).get(se)
    return fn(dark) if fn else []


SEASONS = {}


# ---------------------------------------------------------------------------
# Saison-Akzente 3.6.3: werden ueber jedes Bild des Systems gelegt. Professionell statt verspielt:
# Licht und Farbe aendern sich, dazu wenige, ruhige Zeichen (Glanzpunkte, unscharfe Lichter,
# bei Nothing Punktmatrix-Zeichen). Kein fallender Schnee, keine Hauben.
# ---------------------------------------------------------------------------

def _glints(seed, n, y0, y1, c, a, dark):
    """Feine Glanzpunkte mit Lichthof (wie Eiskristalle im Licht)."""
    return [stars(seed, n, y0, y1, 0.0012, 0.0032, c, a, blend=SCR if dark else N),
            stars(seed, n, y0, y1, 0.0012, 0.0032, c, a * 0.7, blur=0.005, blend=SCR if dark else N)]


def season_light(dark, se, strong=1.0):
    """Gemeinsames Saison-Licht: Farbe und Richtung je Jahreszeit. Dunkel leuchtet es (Screen),
    hell legt es eine zarte Farbe darueber (sonst waere es auf hellem Grund unsichtbar)."""
    b = SCR if dark else N
    if se == 'W':
        ops = [glow(0.5, 0.0, 1.3, 0.55, col('#BFE3FF') if dark else col('#B6D9FF'), (0.32 if dark else 0.42) * strong, blend=b),
               glow(0.5, 1.05, 1.4, 0.35, col('#FFFFFF') if dark else col('#F4FAFF'), (0.16 if dark else 0.75) * strong, blend=b)]
    elif se == 'F':
        ops = [glow(0.92, 0.10, 0.8, 0.5, col('#FFB8D6'), (0.30 if dark else 0.36) * strong, blend=b),
               glow(0.05, 0.95, 0.8, 0.45, col('#B8F0C8'), (0.22 if dark else 0.34) * strong, blend=b)]
    elif se == 'S':
        ops = [glow(0.95, 0.02, 1.0, 0.6, col('#FFD48A') if dark else col('#FFD27A'), (0.32 if dark else 0.38) * strong, blend=b),
               glow(0.5, 0.5, 1.4, 1.2, col('#FFB347'), (0.08 if dark else 0.08) * strong, blend=b)]
    else:  # Herbst
        ops = [glow(0.0, 0.92, 1.0, 0.6, col('#FF9A3C') if dark else col('#FFAE6B'), (0.30 if dark else 0.36) * strong, blend=b),
               glow(1.0, 0.25, 0.7, 0.45, col('#C8643C') if dark else col('#E8A07A'), (0.16 if dark else 0.22) * strong, blend=b)]
    return ops


def los_season(se):
    """Apple: nur Licht und Farbe (kuehles Streiflicht und Frosthauch im Winter) - keine Funken, keine Symbole."""
    def f(dark):
        ops = season_light(dark, se)
        if se == 'W':
            # Frost nur als zarter Hauch am unteren Rand, kuehles Streiflicht von oben links
            ops.append(glow(0.0, 0.0, 1.1, 0.35, col('#E4F1FF') if dark else col('#FFFFFF'), 0.22 if dark else 0.55,
                            rot=0.5, blend=SCR if dark else N))
        return ops
    return f


def hyp_season(se):
    """Xiaomi: Licht der Jahreszeit; im Winter feiner Funkenstaub (passt zu den Gegenlicht-Bildern)."""
    def f(dark):
        ops = season_light(dark, se, 1.1)
        if se == 'W':
            ops += _glints(41, 45, 0.05, 0.95, col('#DFF2FF') if dark else col('#7FB0E0'), 0.85 if dark else 0.5, dark)
        return ops
    return f


def oui_season(se):
    """Samsung: nur Licht und Farbe, kein Glitzer."""
    def f(dark):
        return season_light(dark, se, 0.9)
    return f


def _pixel_field(seed, y0, y1, density, c, a, pitch=0.022, r=0.0026, fade_down=True):
    """Feines Pixelfeld auf festem Raster (Glyph-Licht), Dichte nimmt nach unten (oder oben) ab."""
    import random
    rnd = random.Random(seed)
    hi = []
    cols = int(1 / pitch)
    rows = int((y1 - y0) * ASPECT / pitch)
    for j in range(rows):
        y = y0 + j * pitch / ASPECT
        t = j / max(1, rows - 1)
        pr = density * ((1 - t) if fade_down else t) ** 1.5
        for i in range(cols):
            if rnd.random() < pr:
                hi.append((round((i + 0.5) * pitch, 4), round(y, 4), r, with_alpha(c, a * (0.5 + 0.5 * rnd.random()))))
    return hi


def not_season(se):
    """Nothing: Licht und Farbe der Jahreszeit plus ein feines Pixelfeld (wie Glyph-Licht).
    Keine Symbole (Schneeflocken, Blaetter) - das wirkt laut Recherche billig."""
    def f(dark):
        tint = {'W': col('#CFE6FF'), 'F': col('#FFD1E1'), 'S': col('#FFE2A0'), 'H': col('#FFC48C')}[se]
        ops = [glow(0.5, 0.0, 1.3, 0.5, tint, 0.20 if dark else 0.45, blend=SCR if dark else N)]
        ink_c = col('#FFFFFF') if dark else col('#000000')
        if se == 'W':
            hi = _pixel_field(71, 0.03, 0.46, 0.11, ink_c, 0.75 if dark else 0.45)
        elif se == 'F':
            hi = _pixel_field(72, 0.62, 0.98, 0.07, ink_c, 0.55 if dark else 0.35, fade_down=False)
        elif se == 'S':
            hi = _pixel_field(73, 0.03, 0.30, 0.06, ink_c, 0.55 if dark else 0.35)
        else:
            hi = _pixel_field(74, 0.55, 0.98, 0.08, ink_c, 0.55 if dark else 0.35, fade_down=False)
        if dark:
            ops.append(('dotsx', SCR, 0.004, 0.5, 0.0, 0.0, 1.0, 0, [], [(x, y, r * 1.4, with_alpha(ink_c, 0.35)) for (x, y, r, _) in hi]))
        ops.append(('dotsx', SCR if dark else N, 0.0, 0.5, 0.0, 0.0, 1.0, 0, [], hi))
        return ops  # kein zusaetzlicher roter Punkt: die Bilder haben schon ihren einen warmen Akzent
    return f


SEASONS = {
    'los': {se: los_season(se) for se in 'WFSH'},
    'hyp': {se: hyp_season(se) for se in 'WFSH'},
    'oui': {se: oui_season(se) for se in 'WFSH'},
    'not': {se: not_season(se) for se in 'WFSH'},
}


def preview(skins=None, w=240, h=520):
    from PIL import Image, ImageDraw
    os.makedirs('out', exist_ok=True)
    for sk, lst in WALLS.items():
        if skins and sk not in skins:
            continue
        sheet = Image.new('RGB', ((w + 8) * len(lst), (h + 8) * 2 + 20), (128, 128, 128))
        for i, (name, fn) in enumerate(lst):
            for j, dark in enumerate([False, True]):
                im = render(fn(dark), w, h)
                sheet.paste(im, (i * (w + 8), j * (h + 8)))
            ImageDraw.Draw(sheet).text((i * (w + 8) + 4, 2 * (h + 8) + 4), name, fill=(0, 0, 0))
        sheet.save(f'out/{sk}.png')
        print('ok', sk)


def ambient(img):
    """Leitfarbe eines Hintergrunds: Mittel der kraeftigsten Pixel (fuer HyperOS-Toenung)."""
    a = np.asarray(img, dtype=np.float32) / 255.0
    mx = a.max(axis=2); mn = a.min(axis=2)
    sat = (mx - mn) * mx
    flat = a.reshape(-1, 3); s = sat.reshape(-1)
    idx = np.argsort(s)[-max(50, len(s) // 12):]
    c = flat[idx].mean(axis=0)
    return (0xFF << 24) | (int(c[0] * 255) << 16) | (int(c[1] * 255) << 8) | int(c[2] * 255)


def dart():
    lines = ['// GENERIERT von tools/walls.py – nicht von Hand aendern.',
             '// Eigene Kompositionen fuer LIndy 3.6.3 (angelehnt an die Systeme 2026, keine Kopien).',
             "part of 'walls.dart';", '']
    names = {}
    lines.append('const Map<String, String> _wallOps = {')
    amb = {}
    for sk, lst in WALLS.items():
        names[sk] = [n for n, _ in lst]
        for i, (name, fn) in enumerate(lst):
            for dark in (False, True):
                ops = fn(dark)
                enc = encode(ops)
                key = f"{sk}{i + 1}{'d' if dark else 'l'}"
                nums = ','.join(fmt(v) for v in enc)
                lines.append(f"  '{key}': '{nums}',")
                if sk != 'not':
                    amb[key] = ambient(render(ops, 60, 130))
    lines.append('};')
    lines.append('')
    lines.append('const Map<String, int> _wallAmbient = {')
    for k, v in amb.items():
        lines.append(f"  '{k}': 0x{v:08X},")
    lines.append('};')
    lines.append('')
    lines.append('const Map<String, String> _wallSeason = {')
    for sk in WALLS:
        for se in 'WFSH':
            for dark in (False, True):
                ops = season_ops(sk, se, dark)
                nums = ','.join(fmt(v) for v in encode(ops)) if ops else ''
                lines.append(f"  '{sk}{se}{'d' if dark else 'l'}': '{nums}',")
    lines.append('};')
    lines.append('')
    lines.append('const Map<String, List<String>> _wallNames = {')
    for sk, ns in names.items():
        lines.append(f"  '{sk}': [{', '.join(repr(n) for n in ns)}],")
    lines.append('};')
    out = '/home/claude/out/lindy/lib/ui/walls_data.dart'
    open(out, 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print('geschrieben', out, os.path.getsize(out), 'Bytes')


def fmt(v):
    if isinstance(v, int):
        return f'{v}'
    s = f'{v:.4f}'.rstrip('0').rstrip('.')
    if s in ('-0', ''):
        s = '0'
    return s


if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'preview'
    if cmd == 'preview':
        preview(sys.argv[2:] or None)
    elif cmd == 'dart':
        dart()
