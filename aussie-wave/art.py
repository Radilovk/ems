#!/usr/bin/env python3
"""Illustrations of the "Why Aussie Wave" section.

depth_col(kind, t) -> inline SVG: one tissue cross-section (skin / fat / muscle) and what each
technology class reaches in it. kind = "ems" | "hifem" | "aw". Layer labels come from the language file.

"""
import html
import math
import random
from pathlib import Path

ROOT = Path(__file__).resolve().parent
IMG = ROOT / "site" / "assets" / "img"

CY = "#2ee6f2"
HOT = "#ff9466"
MAG = "#8c7bff"

# ---- tissue cross-section -------------------------------------------------------------------
W, SK0, SK1, FAT1, MU1 = 360, 74, 112, 188, 360


def _fibres(color, op, x0=0, x1=W, y0=FAT1 + 10, y1=MU1 - 6, step=11, seed=1):
    rnd = random.Random(seed)
    out = []
    y = y0
    while y < y1:
        a = rnd.uniform(1.2, 2.6)
        ph = rnd.uniform(0, 6.28)
        pts = " ".join(f"{x:.0f},{y + a * math.sin(x / 38 + ph):.1f}" for x in range(x0, x1 + 1, 12))
        out.append(f'<polyline points="{pts}" fill="none" stroke="{color}" stroke-opacity="{op}" stroke-width="1.3"/>')
        y += step
    return "".join(out)


def _fat(seed=3, color="#f5d58c", op=0.2):
    rnd = random.Random(seed)
    out, x = [], 8
    for row, y in enumerate((SK1 + 20, SK1 + 46, SK1 + 70)):
        x = 6 + (row % 2) * 13
        while x < W - 6:
            r = rnd.uniform(10, 14)
            out.append(f'<ellipse cx="{x + r:.0f}" cy="{y + rnd.uniform(-3, 3):.0f}" rx="{r:.0f}" ry="{r * 0.86:.0f}" '
                       f'fill="{color}" fill-opacity="{op * 0.25}" stroke="{color}" stroke-opacity="{op}" stroke-width="1"/>')
            x += 2 * r + 3
    return "".join(out)


def _layers(t, uid):
    lab = lambda y, k: (f'<text x="12" y="{y}" class="dl">{html.escape(t[k])}</text>')
    return (
        f'<defs><linearGradient id="sk{uid}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#f3c9bd" stop-opacity=".2"/>'
        f'<stop offset="1" stop-color="#f3c9bd" stop-opacity=".08"/></linearGradient>'
        f'<linearGradient id="mu{uid}" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#e2566f" stop-opacity=".13"/>'
        f'<stop offset="1" stop-color="#e2566f" stop-opacity=".05"/></linearGradient>'
        f'<filter id="gl{uid}" x="-30%" y="-30%" width="160%" height="160%"><feGaussianBlur stdDeviation="4"/></filter></defs>'
        f'<rect x="0" y="{SK0}" width="{W}" height="{SK1 - SK0}" fill="url(#sk{uid})"/>'
        f'<line x1="0" y1="{SK0}" x2="{W}" y2="{SK0}" stroke="#f3c9bd" stroke-opacity=".35"/>'
        f'<rect x="0" y="{SK1}" width="{W}" height="{FAT1 - SK1}" fill="#f5d58c" fill-opacity=".035"/>{_fat()}'
        f'<rect x="0" y="{FAT1}" width="{W}" height="{MU1 - FAT1}" fill="url(#mu{uid})"/>{_fibres("#e2566f", .22)}'
        f'<line x1="0" y1="{SK1}" x2="{W}" y2="{SK1}" stroke="#fff" stroke-opacity=".08"/>'
        f'<line x1="0" y1="{FAT1}" x2="{W}" y2="{FAT1}" stroke="#fff" stroke-opacity=".08"/>'
        + lab(SK0 + 24, "lay_skin") + lab(SK1 + 22, "lay_fat") + lab(FAT1 + 24, "lay_muscle")
    )


def _meter(y0, y1, color, uid):
    """Depth reached: a bar on the right edge."""
    return (f'<rect x="{W - 12}" y="{SK0}" width="4" height="{MU1 - SK0}" rx="2" fill="#fff" fill-opacity=".06"/>'
            f'<rect class="dm" x="{W - 12}" y="{y0}" width="4" height="{y1 - y0}" rx="2" fill="{color}" filter="url(#gl{uid})"/>'
            f'<rect class="dm" x="{W - 12}" y="{y0}" width="4" height="{y1 - y0}" rx="2" fill="{color}"/>')


def depth_col(kind, t):
    uid = kind
    o = [f'<svg class="depth-svg" viewBox="0 0 {W} {MU1 + 8}" role="img" aria-label="{html.escape(t["depth_" + kind])}">',
         _layers(t, uid)]
    if kind == "ems":
        # two small pads; the current crowds into the skin between them (pain, discomfort)
        for x in (96, 222):
            o.append(f'<rect x="{x}" y="{SK0 - 16}" width="42" height="14" rx="4" fill="#6f8494"/>'
                     f'<rect x="{x + 17}" y="{SK0 - 40}" width="8" height="24" rx="2" fill="#6f8494" opacity=".6"/>')
        o.append(f'<ellipse cx="180" cy="{SK0 + 18}" rx="120" ry="26" fill="{HOT}" opacity=".26" filter="url(#glems)"/>')
        for k, (dy, op) in enumerate(((10, .9), (22, .75), (34, .5), (52, .22))):
            o.append(f'<path class="flow" d="M117,{SK0} Q180,{SK0 + 2 * dy} 243,{SK0}" fill="none" stroke="{HOT}" '
                     f'stroke-opacity="{op}" stroke-width="2" stroke-dasharray="6 7"/>')
        rnd = random.Random(7)
        for _ in range(14):
            x, y = rnd.uniform(100, 260), rnd.uniform(SK0 + 4, SK1 - 6)
            o.append(f'<path d="M{x:.0f},{y - 4:.0f}l1.4,3.2 3.4,.8-3.4,.8-1.4,3.2-1.4-3.2-3.4-.8 3.4-.8z" fill="#ffd2b8" opacity=".85"/>')
        o.append(_meter(SK0, SK1 + 14, HOT, uid))
    elif kind == "hifem":
        # a small coil; the field passes skin and fat and hits one patch of muscle
        o.append(f'<rect x="136" y="{SK0 - 46}" width="88" height="40" rx="12" fill="#2a2f55" stroke="{MAG}" stroke-opacity=".6"/>')
        for r in (6, 11, 16):
            o.append(f'<ellipse cx="180" cy="{SK0 - 26}" rx="{r * 1.9}" ry="{r * 0.62}" fill="none" stroke="{MAG}" stroke-opacity=".7"/>')
        o.append(f'<defs><linearGradient id="cone" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{MAG}" stop-opacity=".22"/>'
                 f'<stop offset=".55" stop-color="{MAG}" stop-opacity=".07"/><stop offset="1" stop-color="{MAG}" stop-opacity="0"/></linearGradient></defs>'
                 f'<path d="M146,{SK0 - 6} L214,{SK0 - 6} L262,{MU1 - 20} L98,{MU1 - 20}Z" fill="url(#cone)"/>')
        for dx in (-30, -12, 12, 30):
            o.append(f'<path class="flow" d="M{180 + dx * .5},{SK0 - 4} Q{180 + dx * 1.6},{(SK0 + MU1) / 2} {180 + dx * 2.6},{MU1 - 30}" fill="none" '
                     f'stroke="{MAG}" stroke-opacity=".55" stroke-width="1.4" stroke-dasharray="3 7"/>')
        o.append(f'<ellipse cx="180" cy="{FAT1 + 78}" rx="74" ry="52" fill="{MAG}" opacity=".42" filter="url(#glhifem)"/>'
                 f'<clipPath id="hc"><ellipse cx="180" cy="{FAT1 + 78}" rx="74" ry="52"/></clipPath>'
                 f'<g clip-path="url(#hc)">{_fibres("#cfc6ff", .75, 100, 260, seed=1)}</g>')
        o.append(_meter(FAT1 + 26, MU1 - 30, MAG, uid))
    else:
        # one wide electrode; the current spreads through every layer of the whole zone
        o.append(f'<defs><linearGradient id="awg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="{CY}" stop-opacity=".30"/>'
                 f'<stop offset=".35" stop-color="{CY}" stop-opacity=".14"/><stop offset="1" stop-color="{CY}" stop-opacity=".10"/></linearGradient></defs>'
                 f'<rect x="0" y="{SK0}" width="{W - 18}" height="{MU1 - SK0}" fill="url(#awg)"/>'
                 f'<rect x="22" y="{SK0 - 18}" width="{W - 62}" height="16" rx="6" fill="{CY}" opacity=".5" filter="url(#glaw)"/>'
                 f'<rect x="22" y="{SK0 - 18}" width="{W - 62}" height="16" rx="6" fill="{CY}"/>'
                 f'<rect x="{(W - 18) / 2 - 4}" y="{SK0 - 42}" width="8" height="24" rx="2" fill="{CY}" opacity=".7"/>')
        for x in range(46, W - 40, 34):
            pts = " ".join(f"{x + 6 * math.sin((y - SK0) / 9):.1f},{y}" for y in range(SK0, MU1 - 8, 3))
            o.append(f'<polyline class="flow" points="{pts}" fill="none" stroke="{CY}" stroke-opacity=".55" stroke-width="1.4"/>')
        o.append(f'<g>{_fibres(CY, .55, 0, W - 18, seed=1)}</g>')
        # collagen in the skin, drainage arrows in the fat
        rnd = random.Random(5)
        for _ in range(7):
            x = rnd.uniform(30, W - 60)
            o.append(f'<path d="M{x:.0f},{SK1 - 10} q8,-10 16,0 t16,0" fill="none" stroke="#bff9ff" stroke-opacity=".8" stroke-width="1.4"/>')
        for x in range(40, W - 40, 56):
            for y in (SK1 + 54, SK1 + 30):
                o.append(f'<path d="M{x},{y + 7} l7,-7 7,7" fill="none" stroke="#bff9ff" stroke-opacity=".75" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>')
        o.append(_meter(SK0, MU1, CY, uid))
    o.append("</svg>")
    return "".join(o)
