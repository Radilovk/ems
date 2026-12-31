#!/usr/bin/env python3
"""The figures' material: the owner's settings from the figure tuner (owner, 1.1.720 — "I set the material myself").

The same steps as the tuner page and the tablet's own settings screen (bodytech/FigureMaterial.java): from the drawing's
lightness L, its two blurs (b1 = the forms, b2 = the broad light) and alpha → the body's colour and alpha; the working
zones' colour formula (zone_rgb) follows the zone-* values. Blur sizes are relative to the figure's height (the tuner
works at 760 px). DEFAULT is the factory look; keep it in step with FigureMaterial.DEFAULTS.
"""
from __future__ import annotations

import colorsys

import numpy as np
from scipy import ndimage

DEFAULT = {
    "exposure": -0.02, "contrast": 1.15, "pivot": 0.215, "gamma": 1.1, "shadows": 0.12, "highlights": -1.0,
    "blacks": 0.0, "whites": 0.925, "fine": 1.25, "broad": 1.29,
    "temp": -1.0, "tint": 0.39, "toneHue": 360.0, "toneAmt": 0.0,
    "gloss": 0.0, "glossFrom": 0.26, "glossSharp": 0.65, "rim": 0.14, "rimHue": 195.0,
    "opacity": 0.9, "edgeOpacity": 0.91, "glassDark": 0.12,
    "zBright": 0.0, "zContrast": 1.0, "zSmooth": 0.39,
    "zDepth": 0.5, "zRelief": 1.39, "zSheen": 0.34, "zSheenSharp": 1.45, "zOpacity": 0.98,
}
TUNER_H = 760.0


def hsl(h: float, s: float, l: float):
    r, g, b = colorsys.hls_to_rgb((h % 360) / 360.0, l, s)
    return np.array([r, g, b], np.float32)


def sm(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0), 0, 1)
    return t * t * (3 - 2 * t)


def channels(L: np.ndarray, al: np.ndarray):
    """b1, b2, rim, fr of one view (L, al: float 0…1, same size)."""
    h = L.shape[0]
    k = h / TUNER_H
    la = L * al

    def nb(sig):
        return ndimage.gaussian_filter(la, sig) / np.maximum(ndimage.gaussian_filter(al, sig), 1e-3)

    b1, b2 = nb(0.006 * h), nb(0.025 * h)

    def edge(r, gain):
        bl = ndimage.uniform_filter(al, size=2 * max(1, round(r * k)) + 1, mode="nearest")
        return np.clip(al * (1 - bl) * gain, 0, 1)

    return b1.astype(np.float32), b2.astype(np.float32), edge(4, 2.6), edge(16, 2.2)


def sources(L, al, cov, zone):
    """The tablet's inputs (bodytech/FigureMaterial.render): mat = (L, b1, b2, alpha), edge = (zone cover, rim, fr)."""
    from PIL import Image
    b1, b2, rim, fr = channels(L, al)
    zc = np.where(zone >= 0, cov, 0)

    def u8(x):
        return np.clip(np.asarray(x) * 255 + 0.5, 0, 255).astype(np.uint8)

    return (Image.fromarray(np.dstack([u8(L), u8(b1), u8(b2), u8(al)]), "RGBA"),
            Image.fromarray(np.dstack([u8(zc), u8(rim), u8(fr)]), "RGB"))


def body(L, al, cov, zone, P=DEFAULT):
    """The body's RGBA (float 0…1): the tuner's render without the working colour."""
    b1, b2, rim, fr = channels(L, al)
    x = b2 + (b1 - b2) * P["broad"] + (L - b1) * P["fine"]
    zc = np.where(zone >= 0, cov, 0).astype(np.float32)
    xz = x + (b1 - x) * P["zSmooth"]
    xz = b2 + (xz - b2) * P["zContrast"] + P["zBright"]
    x = x * (1 - zc) + xz * zc
    x = x + P["exposure"]
    x = P["pivot"] + (x - P["pivot"]) * P["contrast"]
    x = np.clip(x, 0, 1) ** (1 / P["gamma"])
    x = x + P["shadows"] * 0.22 * (1 - sm(0, 0.45, x))
    x = x + P["highlights"] * 0.35 * sm(0.25, 1, x) * x
    x = np.clip(x, 0, 1)
    x = P["blacks"] + x * (P["whites"] - P["blacks"])
    t = np.array([1 + P["temp"] * 0.16 + P["tint"] * 0.05, 1 - P["tint"] * 0.09,
                  1 - P["temp"] * 0.16 + P["tint"] * 0.05], np.float32)
    rgb = x[..., None] * t
    rgb = rgb * (1 - P["glassDark"] * 0.85)
    if P["toneAmt"] > 0:
        tone = hsl(P["toneHue"], 0.55, 0.5)
        rgb = rgb + (x[..., None] * tone * 2 - rgb) * P["toneAmt"]
    gs = 0
    if P["gloss"] > 0:
        gs = (np.maximum(0, (x - P["glossFrom"]) / (1 - P["glossFrom"])) ** P["glossSharp"]) * P["gloss"]
        rgb = rgb + gs[..., None]
    rs = rim * P["rim"] * 0.6
    rgb = rgb + hsl(P["rimHue"], 0.8, 0.65) * rs[..., None]
    a = np.minimum(1, P["opacity"] + (1 - P["opacity"]) * P["edgeOpacity"] * fr + gs + rs)
    return np.dstack([np.clip(rgb, 0, 1), al * a]).astype(np.float32)


def zone_rgb(c, l, P=DEFAULT):
    """A working zone's colour at shade l (0…1, 0.5 = the colour): the reference for the tablet, report, band."""
    l = np.clip(0.5 + (l - 0.5) * P["zRelief"], 0, 1)
    k = P["zDepth"] + (1 - P["zDepth"]) * 2 * np.minimum(l, 0.5)
    w = np.where(l > 0.5, P["zSheen"] * np.clip((l - 0.5) / 0.5, 0, 1) ** P["zSheenSharp"], 0)
    return c * k * (1 - w) + 255 * w
