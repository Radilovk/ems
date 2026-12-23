#!/usr/bin/env python3
"""Deep Wave's assets (docs/xems-deep-wave.md) → branding/deepwave/, shipped by apply-exercise-assets.py to
assets/xems/deepwave/:
- logo.txt — the owner's vector logo (branding/deepwave/deep-wave-logo.svg: letters, two magenta arcs, cyan waves) as
  path data the app draws itself (bodytech/DwArt.Logo): crisp at any size, letters in the theme's colour, the waves
  can move. Line 1 "vb x y w h", then "<role> <d>" (L letters, A arcs, W waves); absolute M L C Q Z only.
- <sex>_<side>-art.webp / -idx.webp — the report's full-size body figures, head to toe (owner, 1.1.649: the whole
  figure, not the hips band) (branding/report/session-report.html art-/fig-<key>). The art is re-made in Deep Wave's
  own material (owner, 1.1.650): fine slate-blue glass — the report's shading as its light, the muscles' forms and
  the fine separations kept as relief (grooves a touch deeper, ridges a thin cool light), a sheen on the brightest
  planes, a hair-thin fresnel edge instead of an outline, the background faintly through the dark parts, a very faint
  halo. The zones are coloured on top at runtime (DwArt.Body: the glass's own grey light × the client's colour).
- <sex>_<side>-classic.webp — the report's own art (anthracite), the other material (bodytech/FigureLook, owner
  1.1.651: hold a figure's head 3 s to switch).
- ../body/<sex>_<side>-glass.webp — the same glass at the focus board's size (gen-body-figures.py HEIGHT), the glass
  look of ai/AutoViews.BodyHeat.: idx R = suit channel + 1 (2 abdomen, 3 front thigh,
  4 calf, 9 glutes, 10 back thigh), B = coverage; R nearest, never blended.
Run after the logo or the report's figures change.
"""

from __future__ import annotations

import base64
import io
import re
from pathlib import Path

import numpy as np
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "branding" / "deepwave"
BODY = ROOT / "branding" / "body"
BODY_H = 640                         # gen-body-figures.py HEIGHT
SRC = ROOT / "branding" / "report" / "session-report.html"
KEYS = ("female_front", "female_back", "male_front", "male_back")
TOP, BOTTOM = 0.0, 1.0             # share of the figure's height: the whole figure (owner, 1.1.649)
ZONE_R = {2, 3, 4, 9, 10}           # idx R of the abdomen, front thigh, calf, glutes, back thigh
ROLES = {"#0B2348": "L", "#FFFFFF": "L", "#D61F8C": "A", "#00AEEF": "W"}


def num(m: re.Match) -> str:
    v = round(float(m.group(0)), 1)
    return str(int(v)) if v == int(v) else str(v)


def logo() -> None:
    svg = (OUT / "deep-wave-logo.svg").read_text(encoding="utf-8")
    vb = re.search(r'viewBox="([^"]+)"', svg).group(1)
    lines = ["vb " + vb]
    for fill, d in re.findall(r'<path fill="([^"]+)" d="([^"]+)"', svg):
        d = re.sub(r"-?\d+\.\d+|-?\d+", num, d)
        lines.append(ROLES[fill.upper()] + " " + d)
    (OUT / "logo.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"logo.txt: {len(lines) - 1} paths, {(OUT / 'logo.txt').stat().st_size} B")


def grab(html: str, kind: str, key: str) -> Image.Image:
    m = re.search(r'id="%s-%s">data:image/webp;base64,([A-Za-z0-9+/=]+)' % (kind, key), html)
    if not m:
        raise SystemExit(f"{SRC.name}: no {kind}-{key}")
    return Image.open(io.BytesIO(base64.b64decode(m.group(1))))


# the glass (owner, 1.1.650): colours of the light ramp, relief and edge strengths
GLASS = dict(
    deep=(8, 20, 46), mid=(38, 72, 120), high=(104, 146, 198), top=(140, 176, 216),
    groove=0.45, ridge=0.22, fres=0.32, glow=0.10, alpha=0.80,
)


def blur(a: np.ndarray, r: float) -> np.ndarray:
    """Separable gaussian blur, sigma r, edges clamped (numpy only)."""
    n = int(3 * r + 1)
    k = np.exp(-0.5 * (np.arange(-n, n + 1) / r) ** 2)
    k /= k.sum()
    p = np.pad(a, ((n, n), (n, n)), mode="edge")
    t = np.zeros((p.shape[0], a.shape[1]))
    for i, w in enumerate(k):
        t += w * p[:, i:i + a.shape[1]]
    o = np.zeros(a.shape)
    for i, w in enumerate(k):
        o += w * t[i:i + a.shape[0], :]
    return o


def ramp(x: np.ndarray, stops) -> np.ndarray:
    x = np.clip(x, 0, 1)
    out = np.zeros(x.shape + (3,))
    for (p0, c0), (p1, c1) in zip(stops, stops[1:]):
        m = (x >= p0) & (x <= p1)
        t = ((x - p0) / max(1e-6, p1 - p0))[..., None]
        out[m] = ((np.array(c0) * (1 - t) + np.array(c1) * t) / 255)[m]
    return out


def glass(art: Image.Image) -> Image.Image:
    """The report's figure (grey shading) → Deep Wave's glass figure (RGBA, translucent)."""
    p = GLASS
    a = np.asarray(art, dtype=float) / 255
    al = a[..., 3]
    lum = a[..., :3].mean(2)
    lo, hi = np.percentile(lum[al > 0.8], [2, 99.6])
    lum = np.clip((lum - lo) / (hi - lo), 0, 1) * al
    # relief (owner, 1.1.665: the glass looked homogeneous inside, the muscles' volumes lost): the art's own
    # shading nearly at full detail + a local-contrast boost, the broad light only a third of it
    form = blur(lum, 7)                         # the broad light
    det = blur(lum, 1.3)                        # the art's shading, without its pen hatching (owner, 1.1.670: smooth)
    loc = det - blur(lum, 5)                    # each muscle's volume against its surroundings
    fine = blur(lum, 0.9) - blur(lum, 2.6)      # the muscle separations, not the pen strokes
    shade = np.clip(1.3 * (0.65 * det + 0.35 * form) + 0.9 * loc, 0, 1) ** 0.9
    rgb = ramp(shade, [(0, p["deep"]), (0.45, p["mid"]), (0.8, p["high"]), (1, p["top"])])
    groove = np.clip(-fine * 3.2, 0, 1)[..., None]
    ridge = np.clip(fine * 3.0, 0, 1)
    # on the lit tops the ridge is the glare streak: dimmed there only, the lines in the body kept (1.1.669)
    ridge = (ridge * (1 - 0.75 * np.clip((shade - 0.72) / 0.22, 0, 1)))[..., None]
    rgb = rgb * (1 - p["groove"] * groove) + np.array([0.80, 0.92, 1.0]) * p["ridge"] * ridge
    spec = np.clip((lum - 0.82) / 0.18, 0, 1)[..., None] ** 1.5
    # matte glare (owner, 1.1.669): the shading and the lines as before, only the shine dimmed
    rgb = rgb + np.array([0.75, 0.9, 1.0]) * 0.0 * spec
    edge = np.clip((al - blur(al, 1.4)) * 2.0, 0, 1)
    rgb = rgb + np.array([0.55, 0.88, 1.0]) * p["fres"] * edge[..., None]
    alpha = al * np.clip(p["alpha"] + 0.18 * shade + edge * 0.5, 0, 1)
    halo = np.clip(blur(al, 9) - al, 0, 1) * p["glow"]
    out = np.zeros(a.shape)
    out[..., :3] = np.where((al < 0.02)[..., None], np.array([0.35, 0.8, 1.0]), np.clip(rgb, 0, 1))
    out[..., 3] = np.maximum(alpha, halo)
    return Image.fromarray((out * 255 + 0.5).astype(np.uint8), "RGBA")


def fill_holes(m: np.ndarray) -> np.ndarray:
    """Binary mask → the same with every enclosed hole filled (flood from the border)."""
    from collections import deque
    h, w = m.shape
    pad = np.zeros((h + 2, w + 2), bool)
    pad[1:-1, 1:-1] = m
    out = np.zeros_like(pad)
    out[0, 0] = True
    q = deque([(0, 0)])
    while q:
        y, x = q.popleft()
        for ny, nx in ((y + 1, x), (y - 1, x), (y, x + 1), (y, x - 1)):
            if 0 <= ny < h + 2 and 0 <= nx < w + 2 and not out[ny, nx] and not pad[ny, nx]:
                out[ny, nx] = True
                q.append((ny, nx))
    return ~out[1:-1, 1:-1]


def mirror(m: np.ndarray, ax: float) -> np.ndarray:
    xs = np.arange(m.shape[1])
    src = np.round(2 * ax - xs).astype(int)
    ok = (src >= 0) & (src < m.shape[1])
    out = np.zeros_like(m)
    out[:, ok] = m[:, src[ok]]
    return out


def zones_map(idx: Image.Image) -> Image.Image:
    """The zone map Deep Wave draws (owner, 1.1.652): each zone whole — the grooves between the muscles filled (the
    relief comes from the figure's own light, not from holes), the abdomen mirror-symmetric about its own axis (the
    report's map reached the ribs on one side only); soft edges. R = channel + 1, B = coverage, G = the report's own
    muscle shading (0.5 neutral, darker toward the edges, lighter on the volumes — what the focus board colours the
    anthracite with, owner 1.1.680), the filled grooves taking their neighbours' shade a touch darker."""
    a = np.asarray(idx.convert("RGB")).astype(int)
    out = np.zeros(a.shape, np.uint8)
    for rs in ((2,), (9,), (3,), (10,), (4,)):
        m = np.isin(a[..., 0], rs) & (a[..., 2] > 8)
        if m.sum() < 50:
            continue
        g = a[..., 1].astype(float)
        gm, mm = blur(g * m, 2.0), blur(m.astype(float), 2.0)
        shade = np.where(m, g, np.where(mm > 0.01, gm / np.maximum(mm, 1e-3) * 0.85, 96))
        f = fill_holes(m)
        if rs == (2,):
            ax = float(np.median([(np.nonzero(r)[0].min() + np.nonzero(r)[0].max()) / 2 for r in f if r.any()]))
            f = f & mirror(f, ax)
        cov = np.clip(blur(f.astype(float), 0.8), 0, 1)
        sel = cov > 0.03
        out[..., 0][sel] = rs[0]
        out[..., 1][sel] = np.clip(shade[sel], 0, 255).astype(np.uint8)
        out[..., 2][sel] = np.maximum(out[..., 2][sel], (cov[sel] * 255).astype(np.uint8))
    return Image.fromarray(out, "RGB")


def figures() -> None:
    html = SRC.read_text(encoding="utf-8")
    for key in KEYS:
        art = grab(html, "art", key).convert("RGBA")
        idx = grab(html, "fig", key).convert("RGB")
        box = (0, round(art.height * TOP), art.width, round(art.height * BOTTOM))
        g = glass(art.crop(box))
        g.save(OUT / f"{key}-art.webp", "WEBP", quality=92, method=6)
        art.crop(box).save(OUT / f"{key}-classic.webp", "WEBP", quality=90, method=6)
        small = g.resize((round(g.width * BODY_H / g.height), BODY_H), Image.LANCZOS)
        small.save(BODY / f"{key}-glass.webp", "WEBP", quality=92, method=6)
        # only Deep Wave's zones stay in the map (the rest of the body is plain art): a smaller asset
        keep = ZONE_R
        px = idx.load()
        for y in range(idx.height):
            for x in range(idx.width):
                if px[x, y][0] not in keep:
                    px[x, y] = (0, 0, 0)
        zones_map(idx.crop(box)).save(OUT / f"{key}-idx.webp", "WEBP", lossless=True, method=6)
        print(f"{key}: {box[2]}×{box[3] - box[1]}")


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    logo()
    figures()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
