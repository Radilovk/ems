#!/usr/bin/env python3
"""Client card figures from the illustrated art in branding/report/figures/.

Sources (one canvas each, front view left, back view right, figure on black):
  <sex>.png          the illustration; every suit zone painted in its own hue
                       front: chest magenta, abs green, arms blue, front thigh pink, calves orange
                       back:  traps yellow, back (lats) green, lower back purple, glutes red,
                              back thigh blue, arms blue, calves orange
  <sex>_layers.png   optional: the zones cut out by hand/tool (R = layer index, 0 = none), aligned
                     to <sex>.png. Each layer's zone is its majority vote of the hue rules below.
                     Without it the hue rules make the zones directly.
Every zone is cleaned the same way: whiskers opened away, holes filled, crumbs dropped, the edge
smoothed at sub-pixel level. The art keeps the whole body; zone pixels and the coloured glow
around them turn to the body's graphite, the zones keep their painted light for the card.

Writes into branding/report/client-card.html and session-report.html, per view (<sex>_<side>):
  art-…  WebP with alpha: the neutral figure
  fig-…  lossless WebP map: R = zone + 1 (0 = none; 13 = the deltoid, scripts/body_deltoid.py),
         G = the zone's light (32 levels), B = zone coverage (soft edge)

usage: python3 scripts/gen-card-art.py        (needs numpy, scipy, Pillow with WebP)
"""
from __future__ import annotations

import base64
import io
import sys
from pathlib import Path

import numpy as np
from PIL import Image
from scipy import ndimage

sys.path.insert(0, str(Path(__file__).resolve().parent))
from body_deltoid import DELTOID_R, add_deltoid  # noqa: E402  (the shoulder cap: the suit has no channel there)

ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "branding" / "report" / "figures"
CARD = ROOT / "branding" / "report" / "client-card.html"
REPORT = ROOT / "branding" / "report" / "session-report.html"

CHEST, ABS, QUADS, CALVES, ARMS, TRAPS, BACK, LOWBACK, GLUTES, HAMS = range(10)


def hsv(rgb: np.ndarray):
    r, g, b = rgb[..., 0], rgb[..., 1], rgb[..., 2]
    mx, mn = rgb.max(-1), rgb.min(-1)
    d = mx - mn + 1e-6
    h = np.where(mx == r, ((g - b) / d) % 6, np.where(mx == g, (b - r) / d + 2, (r - g) / d + 4)) * 60
    return h, (mx - mn) / np.maximum(mx, 1e-6), mx


def silhouette(rgb: np.ndarray) -> np.ndarray:
    """The figure on black: bright enough, solid inside, soft 1 px edge."""
    lum = rgb.max(-1)
    # a very dark crease (under the glutes) is body, not background: narrow slits are closed (owner, 1.1.702 —
    # the background showed through as black dashes under the man's glutes)
    base = ndimage.binary_fill_holes(lum > 0.045)
    add = ndimage.binary_fill_holes(ndimage.binary_closing(lum > 0.045, iterations=4) | base) & ~base
    lab, n = ndimage.label(add)
    keep = np.zeros_like(base)
    for i in range(1, n + 1):
        m = lab == i
        # a crease is painted (dim, not the black background) and wide; a real gap (hand / thigh, the crotch) is ~0
        if m.sum() >= 200 and lum[m].mean() >= 0.018:
            keep |= m
    solid = base | keep
    lab, n = ndimage.label(solid)
    if n > 1:
        sizes = ndimage.sum(solid, lab, range(1, n + 1))
        solid = np.isin(lab, [i + 1 for i, s in enumerate(sizes) if s > sizes.max() * 0.02])
    soft = ndimage.gaussian_filter(solid.astype(np.float32), 0.8)
    return np.clip((soft - 0.2) / 0.6, 0, 1)


def views(al: np.ndarray):
    """Front left, back right: one crop size for both so they keep one scale."""
    w = al.shape[1]
    col = al.sum(0)
    mid = int(np.argmin(col[w // 3: 2 * w // 3])) + w // 3
    rows = np.nonzero(al.max(1) > 0.5)[0]
    y0, y1 = max(0, rows[0] - 12), min(al.shape[0], rows[-1] + 13)
    boxes = []
    for x0, x1 in ((0, mid), (mid, w)):
        cols = np.nonzero(al[:, x0:x1].max(0) > 0.5)[0] + x0
        boxes.append((cols[0], cols[-1]))
    half = max((b - a) // 2 for a, b in boxes) + 14
    return [((a + b) // 2 - half, y0, (a + b) // 2 + half, y1) for a, b in boxes]


def hue_rules(rgb, al, side, smin=0.5, vmin=0.33):
    """Per pixel zone from its hue and height on the body (ry: 0 head … 1 feet)."""
    h, s, v = hsv(rgb)
    rows = np.nonzero(al.max(1) > 0.5)[0]
    top, bot = rows[0], rows[-1]
    ry = ((np.arange(rgb.shape[0]) - top) / max(1, bot - top))[:, None] * np.ones(rgb.shape[:2])
    sat = (al > 0.5) & (s > smin) & (v > vmin)
    z = np.full(rgb.shape[:2], -1, np.int8)
    blue = sat & (h >= 180) & (h < 245)
    green = sat & (h >= 85) & (h < 165)
    if side == "front":
        pink = sat & ((h >= 280) | (h < 10))
        z[pink & (ry < 0.42)] = CHEST
        z[pink & (ry >= 0.42) & (ry < 0.7)] = QUADS
        z[green & (ry < 0.6)] = ABS
        z[blue & (ry > 0.15) & (ry < 0.45)] = ARMS
        z[sat & (h >= 10) & (h < 60) & (ry > 0.6)] = CALVES
    else:
        z[sat & (h >= 42) & (h < 70) & (ry < 0.4)] = TRAPS
        z[green & (ry < 0.5)] = BACK
        z[sat & (h >= 245) & (h < 300) & (ry < 0.62)] = LOWBACK
        z[sat & ((h >= 330) | (h < 12)) & (ry > 0.3) & (ry < 0.64)] = GLUTES
        z[blue & (ry > 0.15) & (ry < 0.45)] = ARMS
        z[blue & (ry >= 0.48) & (ry < 0.75)] = HAMS
        z[sat & (h >= 12) & (h < 45) & (ry > 0.6)] = CALVES
    return z


def clean(m: np.ndarray, body: np.ndarray) -> np.ndarray:
    """One zone: whiskers off, holes filled, crumbs dropped, a smooth sub-pixel edge (0..1)."""
    m = ndimage.binary_opening(m, iterations=2)
    m = ndimage.binary_closing(m, iterations=3)
    m = ndimage.binary_fill_holes(m) & body
    lab, n = ndimage.label(m)
    if not n:
        return np.zeros(m.shape, np.float32)
    sizes = ndimage.sum(m, lab, range(1, n + 1))
    m = np.isin(lab, [i + 1 for i, s in enumerate(sizes) if s >= max(300, sizes.max() * 0.03)])
    soft = ndimage.gaussian_filter(m.astype(np.float32), 2.2)
    return np.clip((soft - 0.3) / 0.4, 0, 1)


def zones(rgb, al, side, layers):
    rules = hue_rules(rgb, al, side)
    body = al > 0.5
    cov = np.zeros((10,) + al.shape, np.float32)
    if layers is not None:
        for i in np.unique(layers):
            if i == 0:
                continue
            m = layers == i
            votes = rules[m]
            votes = votes[votes >= 0]
            if not len(votes):
                continue
            z = int(np.bincount(votes).argmax())
            # the layer bounds the muscle, its painted colour draws the exact edge
            cov[z] = np.maximum(cov[z], clean(ndimage.binary_dilation(m, iterations=4) & (rules == z), body))
    else:
        for z in range(10):
            if (rules == z).any():
                cov[z] = clean(rules == z, body)
    zone = np.where(cov.max(0) > 0.02, cov.argmax(0), -1)
    return zone, cov.max(0)


def smooth(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def build(rgb, al, side, layers):
    """Colour follows the painting itself (owner, 1.1.704 — "learn the muscles' anatomical shape": every morphology
    pass bent the painted muscle). In the painting a muscle is one saturated region with a smooth, anti-aliased
    outline; the creases between its heads and the lines between muscles are drawn INSIDE it as dark strokes of the
    same hue. So:
      outline  = the painted saturation (smooth, sub-pixel), on pixels connected to a hue core — nothing smoothed,
                 opened or closed: the edge is the artist's edge;
      zone     = the hue core nearest to the pixel (a dark stroke's hue is noise; its nearest core is not);
      relief   = the painted lightness: creases, heads and fibres stay dark lines exactly where they are drawn.
    Holes inside a region are filled only when small (highlights); a painted gap between muscles stays open."""
    lum = rgb @ np.array([0.3, 0.59, 0.11], np.float32)
    h, s, v = hsv(rgb)
    body_m = al > 0.5
    L = (rgb.max(-1) + rgb.min(-1)) / 2
    core_px = hue_rules(rgb, al, side, 0.5, 0.42)
    cores = np.full(al.shape, -1, np.int8)
    meds = np.ones(10, np.float32) * 0.5
    for k in range(10):
        m = core_px == k
        if not m.any():
            continue
        lab, n = ndimage.label(m)
        sizes = ndimage.sum(m, lab, range(1, n + 1))
        m = np.isin(lab, [i + 1 for i, sz in enumerate(sizes) if sz >= max(300, sizes.max() * 0.04)])
        cores[m] = k
        meds[k] = float(np.median(L[m & (v > 0.33)])) if (m & (v > 0.33)).any() else 0.5
    C = rgb.max(-1) - rgb.min(-1)              # chroma: the painted muscle; the grey suit (even its tinted shadow) has ~none
    ws = smooth(C, 0.12, 0.26) * body_m
    # the painted body of the muscle (strong chroma) grown from the hue cores; its anti-aliased edge = 2 px around it.
    # The neon glow the painting spills on the suit (knees, shins, forearm) is weak chroma further out: left out.
    # bright painted muscle, or its shadow side (dark but fully saturated — the glow on the suit is never above ~0.75);
    # the shadow's pixel noise evened by a 5×5 majority, so the dark side of a muscle keeps a clean edge too
    bright = (C > 0.26) & (v > 0.42)
    dark = ndimage.median_filter(((s > 0.82) & (v > 0.12) & ~bright).astype(np.uint8), 5) > 0
    # and in the muscle's own painted hue: the painting's neon rim / glow is a shifted hue (orange-red around the pink
    # thigh, owner 1.1.704 — "it goes out of the outline") — a pixel joins only within 22° of its nearest core's hue
    _, (iy, ix) = ndimage.distance_transform_edt(cores < 0, return_indices=True)
    near_k = cores[iy, ix]
    hue_k = np.zeros(10, np.float32)
    for k in range(10):
        if (cores == k).any():
            a_ = np.deg2rad(h[cores == k])
            hue_k[k] = np.rad2deg(np.arctan2(np.sin(a_).mean(), np.cos(a_).mean())) % 360
    dh = np.abs((h - hue_k[np.clip(near_k, 0, 9)] + 180) % 360 - 180)
    same = dh < 22
    cores = np.where(same, cores, -1).astype(np.int8)   # the cores too: a bright red rim is not the pink muscle
    strong = ndimage.binary_propagation(cores >= 0, mask=((bright | dark) & same & body_m) | (cores >= 0))
    near = ndimage.binary_dilation(strong, iterations=2)
    region = strong | (near & (ws > 0.02) & (dh < 40))
    ws = np.where(strong, np.maximum(ws, 0.999), ws)
    lab, n = ndimage.label(region)                     # crumbs of a stray core
    if n > 1:
        sizes = ndimage.sum(region, lab, range(1, n + 1))
        region = np.isin(lab, [i + 1 for i in range(n) if sizes[i] >= 300])
    w = np.where(region, ws, 0.0).astype(np.float32)
    # holes in the muscle: a highlight (bright, the painting's white shine) is inside it; a big dark hole is a painted
    # gap between muscles and stays out
    solid = w > 0.5
    holes = ndimage.binary_fill_holes(solid) & ~solid & body_m
    lab, n = ndimage.label(holes)
    if n:
        sizes = ndimage.sum(holes, lab, range(1, n + 1))
        bright = ndimage.mean(L, lab, range(1, n + 1))
        keep = [i + 1 for i in range(n) if (sizes[i] <= 250 and bright[i] >= 0.25) or (sizes[i] <= 4000 and bright[i] >= 0.5)]
        holes = np.isin(lab, keep)
    w[holes] = 1.0
    region |= holes
    _, (iy, ix) = ndimage.distance_transform_edt(cores < 0, return_indices=True)
    zone = np.where(region, cores[iy, ix], -1).astype(np.int8)
    # thin strands a muscle's zone caught from the painted rim light (a blue line up the deltoid from the biceps):
    # anything narrower than ~6 px is cut back to its 2 px base; the calves keep their painted pointed tails
    for k in range(10):
        if k == CALVES:
            continue
        m = zone == k
        if not m.any():
            continue
        op = ndimage.binary_opening(m, iterations=3)
        cut = m & ~(op | (ndimage.binary_dilation(op, iterations=2) & m))
        zone[cut] = -1
        w[cut] = 0
    med = meds[np.clip(zone, 0, 9)]
    shade = np.where(zone >= 0, np.clip(L * 0.5 / np.maximum(med, 1e-3), 0.06, 1), 0).astype(np.float32)
    w *= al
    body = (zone < 0) & (al > 0.9) & (s < 0.2)
    body_l = float(np.median(lum[body])) if body.any() else 0.25
    # neutral art: grey body as painted; coloured glow left on the skin loses its colour
    tinted = smooth(s, 0.12, 0.35)
    # the coloured glow on the skin loses its colour; never below the body's darker grey (1.1.700 — a saturated
    # painted edge's darkest channel is ~0: it drew a black rim around every muscle that the colour did not meet)
    base = lum * (1 - tinted) + np.maximum(rgb.min(-1) * 1.15, 0.72 * body_l) * tinted
    zgrey = body_l * (0.55 + 0.75 * shade)
    grey = base * (1 - w) + zgrey * w
    # isolated near-black specks of the painting's noise (dashes under the glutes) take their neighbours' grey
    med5 = ndimage.median_filter(grey, 9)
    grey = np.where((grey < 0.6 * med5) & (al > 0.5), med5, grey)
    tint = np.array([0.97, 0.99, 1.06], np.float32)
    art = np.clip(grey[..., None] * tint[None, None, :], 0, 1)
    art_rgba = np.dstack([art, al])
    zmap = np.zeros(al.shape + (3,), np.uint8)
    zmap[..., 0] = np.where(zone >= 0, zone + 1, 0)
    zmap[..., 1] = np.clip(shade * 255, 0, 255).astype(np.uint8)
    zmap[..., 2] = np.clip(w * 255, 0, 255).astype(np.uint8)
    art_im = Image.fromarray((art_rgba * 255).astype(np.uint8), "RGBA")
    return art_im, shapes(add_deltoid(art_im, Image.fromarray(zmap, "RGB")), al)


def _mirror_shift(f, g):
    """The (dy, dx) that lays g (a mirrored field) best over f: the painted figure stands a few px off its middle."""
    best, arg = -1.0, (0, 0)
    for dy in range(-6, 7, 2):
        for dx in range(-14, 15, 2):
            o = float((f * np.roll(g, (dy, dx), (0, 1))).sum())
            if o > best:
                best, arg = o, (dy, dx)
    y0, x0 = arg
    for dy in range(y0 - 1, y0 + 2):
        for dx in range(x0 - 1, x0 + 2):
            o = float((f * np.roll(g, (dy, dx), (0, 1))).sum())
            if o > best:
                best, arg = o, (dy, dx)
    return arg


def shapes(zim: Image.Image, al) -> Image.Image:
    """Every muscle one clean shape, the same on both sides (owner, 1.1.707 — "you go out of the outlines, the
    curves and the shapes are plainly off"): a pixel cut of the painting keeps its every flaw — a ragged edge where
    the neon glow fades, a one-sided spill, a notch where a highlight broke the hue. So each zone (the deltoid too)
    is the mean of its own cut and its mirror image laid over it, smoothed by ~3 px, kept where that is above half:
    a flaw on one side only falls below half and is gone, the edge is one smooth curve, both sides match. The zones
    then share the figure by the strongest field; the light (G) stays the painting's own."""
    z = np.array(zim.convert("RGB"))
    r, g, b = z[..., 0], z[..., 1].astype(np.float32), z[..., 2].astype(np.float32) / 255
    labels = [int(v) for v in np.unique(r) if v > 0]
    body = al > 0.5
    fields = np.zeros((len(labels),) + r.shape, np.float32)
    for i, lv in enumerate(labels):
        f = ndimage.gaussian_filter(np.where(r == lv, b, 0).astype(np.float32), 2.6)
        m = f[:, ::-1]
        dy, dx = _mirror_shift(f, m)
        fields[i] = (f + np.roll(m, (dy, dx), (0, 1))) / 2
    best = fields.argmax(0)
    top = fields.max(0)
    out_r = np.where((top > 0.5) & body, np.array(labels, np.uint8)[best], 0).astype(np.uint8)
    # coverage: a soft ~1.5 px edge on the 0.5 line, × the silhouette
    cov = np.clip((top - 0.5) / 0.18 + 0.5, 0, 1) * (out_r > 0) * np.clip(al, 0, 1)
    # the light of a pixel the shape took newly: its nearest painted light of the same muscle
    known = (r > 0) & (r == out_r)
    _, (iy, ix) = ndimage.distance_transform_edt(~known, return_indices=True)
    g2 = np.where(known, g, g[iy, ix])
    out = np.zeros_like(z)
    out[..., 0] = out_r
    out[..., 1] = np.where(out_r > 0, g2, 0).astype(np.uint8)
    out[..., 2] = (cov * 255).astype(np.uint8)
    return Image.fromarray(out, "RGB")


def uri(im: Image.Image, lossless: bool) -> str:
    buf = io.BytesIO()
    if lossless:
        im.save(buf, "WEBP", lossless=True, quality=100, method=6)
    else:
        im.save(buf, "WEBP", quality=90, method=6)
    return "data:image/webp;base64," + base64.b64encode(buf.getvalue()).decode()


def crop(a: np.ndarray, box):
    x0, y0, x1, y1 = box
    out = np.zeros((y1 - y0, x1 - x0) + a.shape[2:], a.dtype)
    sx0, sx1 = max(0, x0), min(a.shape[1], x1)
    out[:, sx0 - x0: sx1 - x0] = a[y0:y1, sx0:sx1]
    return out


def main() -> int:
    blocks = ""
    for sex in ("female", "male"):
        rgb = np.asarray(Image.open(SRC / f"{sex}.png").convert("RGB")).astype(np.float32) / 255
        lp = SRC / f"{sex}_layers.png"
        layers = np.asarray(Image.open(lp)) if lp.exists() else None
        al = silhouette(rgb)
        blocks += f"<!--FIG:{sex}-->"
        for side, box in zip(("front", "back"), views(al)):
            art, zmap = build(crop(rgb, box), crop(al, box), side, None if layers is None else crop(layers, box))
            key = f"{sex}_{side}"
            a, m = uri(art, False), uri(zmap, True)
            blocks += (f'<script type="text/plain" id="art-{key}">{a}</script>'
                       f'<script type="text/plain" id="fig-{key}">{m}</script>')
            print(f"{key}: {art.size} art {len(a) // 1024} KB, map {len(m) // 1024} KB"
                  + (" (layers)" if layers is not None else ""))
        blocks += f"<!--/FIG:{sex}-->\n"
    for page in (CARD, REPORT):                 # the client card and the tablet report share them
        html = page.read_text(encoding="utf-8")
        i = html.index("<!--FIG:female-->")
        j = html.index("<!--/FIG:male-->") + len("<!--/FIG:male-->")
        tail = "\n" if html[j:j + 1] == "\n" else ""
        page.write_text(html[:i] + blocks.rstrip("\n") + tail + html[j + len(tail):], encoding="utf-8")
        print(f"{page.relative_to(ROOT)} updated")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
