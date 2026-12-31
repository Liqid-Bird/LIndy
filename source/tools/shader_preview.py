"""Nachbau von shaders/liquid_light.frag in numpy (nur fuer Vorschaubilder)."""
import numpy as np


def light(w, h, t, dark, c1, c2, amount=1.0, season=0.0):
    ys, xs = np.mgrid[0:h, 0:w].astype(np.float64) + 0.5
    px, py = xs / w, ys / w
    asp = h / w
    col = np.zeros((h, w, 3)); acc = np.zeros((h, w))
    c1, c2 = np.array(c1), np.array(c2)
    for k in range(4):
        cx = 0.5 + 0.42 * np.sin(t * (0.050 + 0.013 * k) + k * 1.9)
        cy = asp * (0.5 + 0.40 * np.sin(t * (0.037 + 0.009 * k) + k * 2.7 + 1.1))
        r = 0.42 + 0.12 * np.sin(k * 1.3 + t * 0.02)
        g = np.exp(-((px - cx) ** 2 + (py - cy) ** 2) / (r * r) * 2.4)
        col += (c1 * (1 - k / 3) + c2 * (k / 3))[None, None, :] * g[..., None]
        acc += g
    y1 = asp * (0.34 + 0.06 * np.sin(t * 0.07)) + 0.10 * np.sin(px * 3.1 + t * 0.21)
    y2 = asp * (0.68 + 0.05 * np.sin(t * 0.05 + 2.0)) + 0.08 * np.sin(px * 2.4 - t * 0.17 + 1.3)
    s1 = np.exp(-((py - y1) * 16) ** 2); s2 = np.exp(-((py - y2) * 20) ** 2)
    sm = np.clip((acc - 0.05) / 0.55, 0, 1); sm = sm * sm * (3 - 2 * sm)
    streak = (s1 * (0.6 + 0.4 * np.sin(px * 2 + t * 0.3)) + s2 * 0.7) * sm
    ice = np.array([0.82, 0.92, 1.0])
    col = col * (1 - 0.4 * season) + ice[None, None, :] * acc[..., None] * 0.4 * season
    tint = np.ones(3) * (1 - season) + ice * season
    rgb = col * 0.5 + tint[None, None, :] * streak[..., None] * 0.35
    rgb *= (1 + (0.6 - 1) * np.clip(py / asp, 0, 1))[..., None]
    rgb *= (0.38 + 0.62 * dark) * amount
    return np.clip(rgb, 0, 1)
