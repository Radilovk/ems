#!/usr/bin/env python3
"""Deep Wave's assets (docs/xems-deep-wave.md) → branding/deepwave/, shipped by apply-exercise-assets.py to
assets/xems/deepwave/:
- logo.txt — the owner's vector logo (branding/deepwave/deep-wave-logo.svg: letters, two magenta arcs, cyan waves) as
  path data the app draws itself (bodytech/DwArt.Logo): crisp at any size, letters in the theme's colour, the waves
  can move. Line 1 "vb x y w h", then "<role> <d>" (L letters, A arcs, W waves); absolute M L C Q Z only.
- <sex>_<side>-art.webp / -idx.webp — the report's full-size body figures, head to toe (owner, 1.1.649: the whole
  figure, not the hips band) (branding/report/session-report.html art-/fig-<key>): idx R = suit channel + 1 (2 abdomen, 3 front thigh,
  9 glutes, 10 back thigh), B = coverage; R nearest, never blended.
Run after the logo or the report's figures change.
"""

from __future__ import annotations

import base64
import io
import re
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "branding" / "deepwave"
SRC = ROOT / "branding" / "report" / "session-report.html"
KEYS = ("female_front", "female_back", "male_front", "male_back")
TOP, BOTTOM = 0.0, 1.0             # share of the figure's height: the whole figure (owner, 1.1.649)
ZONE_R = {2, 3, 9, 10}              # idx R of the abdomen, front thigh, glutes, back thigh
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


def figures() -> None:
    html = SRC.read_text(encoding="utf-8")
    for key in KEYS:
        art = grab(html, "art", key).convert("RGBA")
        idx = grab(html, "fig", key).convert("RGB")
        box = (0, round(art.height * TOP), art.width, round(art.height * BOTTOM))
        art.crop(box).save(OUT / f"{key}-art.webp", "WEBP", quality=90, method=6)
        # only Deep Wave's zones stay in the map (the rest of the body is plain art): a smaller asset
        keep = ZONE_R
        px = idx.load()
        for y in range(idx.height):
            for x in range(idx.width):
                if px[x, y][0] not in keep:
                    px[x, y] = (0, 0, 0)
        idx.crop(box).save(OUT / f"{key}-idx.webp", "WEBP", lossless=True, method=6)
        print(f"{key}: {box[2]}×{box[3] - box[1]}")


def main() -> int:
    OUT.mkdir(parents=True, exist_ok=True)
    logo()
    figures()
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
