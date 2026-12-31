#!/usr/bin/env python3
"""Client card figures from the illustrated art in branding/report/figures/.

Sources (one canvas each, front view left, back view right, figure on black):
  <sex>.png          the illustration: the grey suit, every muscle painted (it gives the art and the light; the
                     owner's mask canvas is the same figure at 2100 px)
  <sex>_mask.png     the owner's drawn muscle outlines (1.1.708 — "the shapes are wrong": computed cuts of the
                     painting inherited its glows, the gaps between muscles, the sternum's tendons). Same canvas,
                     flat colours on black, one per zone (MASK_RULES); its thin fibre strokes are filled, the wider
                     painted gaps between muscles (sternum, linea alba, the heads' seams) stay out. It is the ONLY
                     source of the shapes; the painting gives just the light inside them.
Both are scaled to WIDTH. The art, its light, relief and colour treatment are as before (1.1.707); only the shapes
and the deltoid come from the mask.

Writes into branding/report/client-card.html and session-report.html, per view (<sex>_<side>):
  art-…  WebP with alpha: the neutral figure
  fig-…  lossless WebP map: R = zone + 1 (0 = none; 13 = the deltoid, from the mask),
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
import figure_material  # noqa: E402


ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "branding" / "report" / "figures"
CARD = ROOT / "branding" / "report" / "client-card.html"
REPORT = ROOT / "branding" / "report" / "session-report.html"

CHEST, ABS, QUADS, CALVES, ARMS, TRAPS, BACK, LOWBACK, GLUTES, HAMS = range(10)
DELTOID_R = 13  # the deltoid's R in the maps: the suit has no channel there, the exercises alone colour it
DELTOID = DELTOID_R - 1
FIGMAT = ROOT / "branding" / "figmat"   # the material's sources for the tablet's own tuning (1.1.720)
LAST = {}
WIDTH = 1536   # the canvas the figures are cut from (the owner's canvases are larger; one scale for every view)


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


def mask_zones(mask: np.ndarray, al: np.ndarray, boxes) -> tuple[np.ndarray, np.ndarray]:
    """The owner's mask → (zone per pixel at the mask's size, -1 none). Its colours (hue, value):
      magenta 300 chest · bright green abs (front) / green back (back) · pink 315–345 quads · red 345–12 glutes
      orange 12–40 calves · yellow 45–70 traps · light blue 180–202 arms · blue 202–230 hamstrings
      violet 255–290: dark (v < 0.7) = the deltoid on the shoulders (on the woman's front, the breast under the
      pectoral: not a muscle, left out), bright = the lower back."""
    h, s, v = hsv(mask)
    col = (s > 0.45) & (v > 0.25)
    z = np.full(mask.shape[:2], -1, np.int8)
    for vi, (x0, _, x1, _) in enumerate(boxes):
        sl = np.zeros(mask.shape[:2], bool)
        sl[:, max(0, x0):x1] = True
        c = col & sl
        front = vi == 0
        z[c & (h >= 285) & (h < 312)] = CHEST if front else GLUTES
        z[c & ((h >= 345) | (h < 12))] = GLUTES if not front else QUADS
        z[c & (h >= 312) & (h < 345)] = QUADS if front else GLUTES
        z[c & (h >= 12) & (h < 42)] = CALVES
        z[c & (h >= 42) & (h < 72)] = TRAPS
        z[c & (h >= 72) & (h < 170)] = ABS if front else BACK
        z[c & (h >= 170) & (h < 202)] = ARMS
        z[c & (h >= 202) & (h < 240)] = HAMS if not front else ARMS
        z[c & (h >= 255) & (h < 290) & (v >= 0.7)] = LOWBACK
        dark = c & (h >= 240) & (h < 290) & (v < 0.7)
        # the deltoid: the dark violet beside the arm; a dark violet patch inside the chest (the breast) is none
        lab, n = ndimage.label(ndimage.binary_closing(dark, iterations=2))
        chest_x = np.nonzero((z == CHEST) & sl)[1]
        cx_mid = (x0 + x1) / 2
        half = (np.abs(chest_x - cx_mid).max() if chest_x.size else 1e9)
        for i in range(1, n + 1):
            m = (lab == i) & dark
            if m.sum() < 200:
                continue
            ys, xs = np.nonzero(m)
            if front and abs(xs.mean() - cx_mid) < 0.75 * half:
                continue
            z[m] = DELTOID
    # the mask's fibre strokes (1–3 px) belong to the muscle; the painted gaps between muscles (8+ px) do not
    out = np.full_like(z, -1)
    for k in [int(q) for q in np.unique(z) if q >= 0]:
        m = z == k
        # (1.1.714: no closing — the masks are the owner's solid coloured areas now; closing joined the two
        # pectorals over the sternum's gap)
        lab, n = ndimage.label(~m)
        if n > 1:   # small enclosed holes (a nipple's circle, a stroke's end)
            sizes = ndimage.sum(~m, lab, range(1, n + 1))
            m |= np.isin(lab, [i + 1 for i in range(n) if sizes[i] < 600])
        lab, n = ndimage.label(m)
        if n > 1:
            sizes = ndimage.sum(m, lab, range(1, n + 1))
            m = np.isin(lab, [i + 1 for i in range(n) if sizes[i] >= 400])
        out[m & (out < 0)] = k
    return out


def scaled(z: np.ndarray, size) -> tuple[np.ndarray, np.ndarray]:
    """The zone map at the figure's scale: (zone, coverage) — each zone's area averaged down, so the edge is soft."""
    labels = [int(q) for q in np.unique(z) if q >= 0]
    cov = np.stack([np.asarray(Image.fromarray(((z == k) * 255).astype(np.uint8)).resize(size, Image.BOX),
                               np.float32) / 255 for k in labels])
    best = cov.argmax(0)
    # coverage is the muscles' together: where two zones touch, the seam between them is fully covered (the
    # larger one's share alone halves it there, and the art drew the seam as a dotted grey line)
    top = np.clip(cov.sum(0), 0, 1)
    return np.where(top > 0.02, np.array(labels, np.int8)[best], -1).astype(np.int8), top


def smooth(x, a, b):
    t = np.clip((x - a) / (b - a), 0, 1)
    return t * t * (3 - 2 * t)


def build(rgb, al, zone, cov):
    """The neutral art and the zone map of one view: the shapes are the mask's (zone, cov); the painting gives the
    light inside them (its lightness over the muscle's own median: 0.5 = the colour) and the grey suit outside."""
    lum = rgb @ np.array([0.3, 0.59, 0.11], np.float32)
    h, s, v = hsv(rgb)
    body_m = al > 0.5
    L = (rgb.max(-1) + rgb.min(-1)) / 2
    w = (cov * np.clip(al, 0, 1)).astype(np.float32)
    zone = np.where(w > 0.02, zone, -1).astype(np.int8)
    # the light: the painting's lightness over the muscle's own median. A drawn zone can hold both painted muscle
    # (bright colour) and the plain grey suit (the man's inner thigh, the deltoid): each kind has its own median,
    # so both come out the same solid colour with their own relief (owner, 1.1.709 — "not pale, the same solid
    # colour, with its curve and light and shade")
    painted = ndimage.gaussian_filter(np.clip((s - 0.25) / 0.3, 0, 1), 2.5)
    med_p = np.ones(13, np.float32) * 0.5
    med_g = np.ones(13, np.float32) * 0.5
    for k in np.unique(zone[zone >= 0]):
        m = (zone == k) & (w > 0.5)
        mp, mg = m & (painted > 0.6) & (v > 0.2), m & (painted < 0.4)
        if mp.sum() > 50:
            med_p[k] = float(np.median(L[mp]))
        if mg.sum() > 50:
            med_g[k] = float(np.median(L[mg]))
        if mp.sum() <= 50:
            med_p[k] = med_g[k]
        if mg.sum() <= 50:
            med_g[k] = med_p[k]
    zi = np.clip(zone, 0, 12)
    med = med_p[zi] * painted + med_g[zi] * (1 - painted)
    # the light over the muscle's own mid tone, both sides of it stretched to the full range (1.1.716 — the owner's
    # figures: their deep shade and bright gloss kept; a plain ratio squeezed the gloss into a flat top)
    lo = L * 0.5 / np.maximum(med, 1e-3)
    # the top: the zone's own brightest gloss (its 99.5th percentile) reaches 1 — a dark model's glints are white
    # again on the colour (1.1.719 — the black model's highlights sit far under 1: the colour lost its shine)
    top = np.ones(13, np.float32)
    for k in np.unique(zone[zone >= 0]):
        m = (zone == k) & (w > 0.5)
        if m.sum() > 50:
            top[k] = max(float(np.percentile(L[m], 99.5)), float(med[m].mean()) + 0.05)
    hi = 0.5 + 0.5 * (L - med) / np.maximum(top[zi] - med, 1e-3)
    shade = np.where(zone >= 0, np.clip(np.where(L < med, lo, hi), 0.06, 1), 0).astype(np.float32)
    # a soft inner shadow along the zone's edge (≈ 2.5 px): the colour sits in the body, not on it (1.1.719)
    inside = ndimage.distance_transform_edt(zone >= 0)
    shade = shade * (0.72 + 0.28 * np.clip(inside / 2.5, 0, 1)).astype(np.float32)
    body = (w < 0.05) & (al > 0.9) & (s < 0.2)
    body_l = float(np.median(lum[body])) if body.any() else 0.25
    # neutral art: grey body as painted; coloured glow left on the skin loses its colour; never below the body's
    # darker grey (1.1.700 — a saturated painted edge's darkest channel is ~0: a black rim around every muscle)
    tinted = smooth(s, 0.12, 0.35)
    base = lum * (1 - tinted) + np.maximum(rgb.min(-1) * 1.15, 0.72 * body_l) * tinted
    # the resting muscle a touch lighter than the suit around it, its relief clear (1.1.716 — darker than the suit it
    # read as a hollow, a missing piece)
    zgrey = body_l * (0.62 + 1.05 * shade)
    grey = base * (1 - w) + zgrey * w
    # isolated near-black specks of the painting's noise take their neighbours' grey
    med5 = ndimage.median_filter(grey, 9)
    grey = np.where((grey < 0.6 * med5) & (al > 0.5), med5, grey)
    if float((painted > 0.6).mean()) < 0.002:
        # a plain model without colour (the owner's black figure, 1.1.718): the art is the drawing itself, one even
        # material — the zones show only when they work
        # the material is the owner's own, set in the figure tuner (1.1.720 — scripts/figure_material.py)
        art_rgba = figure_material.body(lum, np.clip(al, 0, 1), w, zone)
        LAST["mat"] = figure_material.sources(lum, np.clip(al, 0, 1), w, zone)
        art = None
    else:
        tint = np.array([0.97, 0.99, 1.06], np.float32)
        art = np.clip(grey[..., None] * tint[None, None, :], 0, 1)
        art_rgba = np.dstack([art, al])
    zmap = np.zeros(al.shape + (3,), np.uint8)
    zmap[..., 0] = np.where(zone >= 0, zone + 1, 0)
    zmap[..., 1] = np.clip(shade * 255, 0, 255).astype(np.uint8)
    zmap[..., 2] = np.clip(w * 255, 0, 255).astype(np.uint8)
    return Image.fromarray((art_rgba * 255).astype(np.uint8), "RGBA"), Image.fromarray(zmap, "RGB")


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


def figures(sex: str):
    """(side, art, zone map) of both views of one figure — the report, the card and the band use these."""
    img = Image.open(SRC / f"{sex}.png")
    src = img.convert("RGB")
    size = (WIDTH, round(src.height * WIDTH / src.width))
    rgb = np.asarray(src.resize(size, Image.LANCZOS)).astype(np.float32) / 255
    if img.mode == "RGBA":
        # the owner's own alpha (1.1.718 — the black model: its darkest hair and creases are not background)
        al = np.asarray(img.getchannel("A").resize(size, Image.LANCZOS)).astype(np.float32) / 255
        rgb = rgb * (al[..., None] > 0)
    else:
        al = silhouette(rgb)
    boxes = views(al)
    mask = Image.open(SRC / f"{sex}_mask.png").convert("RGB")
    k = mask.width / WIDTH        # the views' boxes on the mask's own canvas
    zn = mask_zones(np.asarray(mask).astype(np.float32) / 255, al,
                    [tuple(round(c * k) for c in b) for b in boxes])
    zone, cov = scaled(zn, size)
    for side, box in zip(("front", "back"), boxes):
        art, zmap = build(crop(rgb, box), crop(al, box), crop(zone, box), crop(cov, box))
        yield side, art, zmap


def main() -> int:
    blocks = ""
    for sex in ("female", "male"):
        blocks += f"<!--FIG:{sex}-->"
        for side, art, zmap in figures(sex):
            key = f"{sex}_{side}"
            a, m = uri(art, False), uri(zmap, True)
            blocks += (f'<script type="text/plain" id="art-{key}">{a}</script>'
                       f'<script type="text/plain" id="fig-{key}">{m}</script>')
            if "mat" in LAST:
                FIGMAT.mkdir(parents=True, exist_ok=True)
                ma, mb = LAST.pop("mat")
                ma.save(FIGMAT / f"{key}-mat.webp", "WEBP", lossless=True, exact=True, method=6)
                mb.save(FIGMAT / f"{key}-edge.webp", "WEBP", lossless=True, method=6)
            print(f"{key}: {art.size} art {len(a) // 1024} KB, map {len(m) // 1024} KB")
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
