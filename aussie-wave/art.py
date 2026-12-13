#!/usr/bin/env python3
"""Illustrations of the "Why Aussie Wave" section.

depth_col(kind, t) -> inline SVG: one tissue cross-section (skin / fat / muscle) and what each
technology class reaches in it. kind = "ems" | "hifem" | "aw". Layer labels come from the language file.

`python3 art.py` writes the language-free card art to site/assets/img/why-*.svg.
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
        # two small pads; the current crowds into the skin between them and stings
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


# ---- card art (language-free) ---------------------------------------------------------------
HEAD = ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 270"><defs>'
        '<radialGradient id="bg" cx="50%" cy="45%" r="75%"><stop offset="0" stop-color="#0f2a40"/><stop offset="1" stop-color="#050d19"/></radialGradient>'
        '<filter id="g" x="-50%" y="-50%" width="200%" height="200%"><feGaussianBlur stdDeviation="6"/></filter>'
        '<filter id="g2" x="-50%" y="-50%" width="200%" height="200%"><feGaussianBlur stdDeviation="2.2"/></filter>'
        '<style>.f{stroke-dasharray:8 10;animation:m 1.6s linear infinite}@keyframes m{to{stroke-dashoffset:-36}}'
        '.p{animation:pu 2.4s ease-in-out infinite;transform-origin:center;transform-box:fill-box}'
        '@keyframes pu{0%,100%{transform:scaleX(1)}45%{transform:scaleX(.9)}}'
        '.up{animation:up 2.2s linear infinite}@keyframes up{from{transform:translateY(10px);opacity:0}30%{opacity:1}to{transform:translateY(-26px);opacity:0}}'
        '@media (prefers-reduced-motion:reduce){*{animation:none!important}}</style></defs>'
        '<rect width="480" height="270" fill="url(#bg)"/>')


def sine(x0, x1, y, a, per, step=2):
    return " ".join(f"{x:.1f},{y + a * math.sin((x - x0) / per * 2 * math.pi):.1f}" for x in range(x0, x1 + 1, step))


def art_depth():
    # low-frequency pulses stop at the skin barrier; the kHz wave passes and lights the deep muscle
    o = [HEAD]
    o.append('<rect x="200" y="0" width="46" height="270" fill="#f3c9bd" fill-opacity=".10"/>'
             '<line x1="200" y1="0" x2="200" y2="270" stroke="#f3c9bd" stroke-opacity=".35"/>'
             '<line x1="246" y1="0" x2="246" y2="270" stroke="#f3c9bd" stroke-opacity=".18"/>')
    o.append('<rect x="246" y="0" width="234" height="270" fill="#e2566f" fill-opacity=".05"/>')
    o.append(_fibres_v())
    # pulses (top lane) bounce
    d = "M20,82 " + " ".join(f"L{x},82 L{x},58 L{x + 7},58 L{x + 7},106 L{x + 14},106 L{x + 14},82" for x in (50, 110, 170))
    o.append(f'<path d="{d} L196,82" fill="none" stroke="{HOT}" stroke-width="2.4" stroke-linejoin="round"/>')
    o.append(f'<ellipse cx="204" cy="82" rx="16" ry="30" fill="{HOT}" opacity=".55" filter="url(#g)"/>')
    o.append(f'<path d="M232,82 L262,82" stroke="{HOT}" stroke-opacity=".25" stroke-width="2" stroke-dasharray="3 5"/>')
    # kHz wave (bottom lane) passes through
    o.append(f'<polyline points="{sine(20, 470, 186, 15, 20)}" fill="none" stroke="{CY}" stroke-width="5" opacity=".35" filter="url(#g2)"/>')
    o.append(f'<polyline class="f" points="{sine(20, 470, 186, 15, 20)}" fill="none" stroke="{CY}" stroke-width="2.4" style="stroke-dasharray:none"/>')
    o.append(f'<ellipse cx="380" cy="186" rx="100" ry="62" fill="{CY}" opacity=".20" filter="url(#g)"/>')
    o.append("</svg>")
    return "".join(o)


def _fibres_v():
    rnd = random.Random(11)
    out = []
    for y in range(14, 270, 13):
        ph = rnd.uniform(0, 6)
        pts = " ".join(f"{x},{y + 2 * math.sin(x / 30 + ph):.1f}" for x in range(250, 481, 10))
        out.append(f'<polyline points="{pts}" fill="none" stroke="#e2566f" stroke-opacity=".2" stroke-width="1.2"/>')
    return "".join(out)


def art_comfort():
    # a muscle contracting strongly (big cyan bar) while the sensation stays low (small bar)
    o = [HEAD]
    o.append(f'<g class="p"><path d="M70,135 C110,78 230,72 270,135 C230,198 110,192 70,135Z" fill="{CY}" fill-opacity=".10" stroke="{CY}" stroke-opacity=".6" stroke-width="1.6"/>')
    for k in range(-4, 5):
        o.append(f'<path d="M78,135 C118,{135 + k * 13} 222,{135 + k * 13} 262,135" fill="none" stroke="{CY}" stroke-opacity="{.75 - abs(k) * .12:.2f}" stroke-width="1.3"/>')
    o.append('</g>')
    o.append(f'<path d="M30,135 H72 M268,135 H300" stroke="#9fb6c4" stroke-width="5" stroke-linecap="round" opacity=".5"/>')
    o.append(f'<ellipse cx="170" cy="135" rx="90" ry="50" fill="{CY}" opacity=".16" filter="url(#g)"/>')
    # bars: force vs sensation
    o.append(f'<rect x="338" y="40" width="34" height="190" rx="10" fill="#fff" fill-opacity=".05"/>'
             f'<rect x="338" y="58" width="34" height="172" rx="10" fill="{CY}" opacity=".5" filter="url(#g)"/>'
             f'<rect x="338" y="58" width="34" height="172" rx="10" fill="{CY}"/>'
             f'<rect x="396" y="40" width="34" height="190" rx="10" fill="#fff" fill-opacity=".05"/>'
             f'<rect x="396" y="186" width="34" height="44" rx="10" fill="#8fa6b5"/>')
    # glyphs under the bars: a bolt (force) and a feather (soft)
    o.append(f'<path d="M357,244 l-8,13 h7 l-3,10 10,-14 h-7 z" fill="{CY}"/>'
             '<path d="M404,266 c4,-14 14,-22 24,-24 -2,10 -10,20 -24,24z M404,266 l14,-14" fill="none" stroke="#c7d6df" stroke-width="1.6" stroke-linecap="round"/>')
    o.append("</svg>")
    return "".join(o)


def art_drainage():
    # a leg in profile; vessels glow and the flow goes upward along the whole length
    o = [HEAD]
    leg = "M168,6 C170,58 192,112 200,150 C190,178 190,204 208,234 C212,246 208,256 212,262 L302,262 C306,253 296,247 274,243 L248,234 C264,204 270,178 258,150 C268,110 298,58 314,6Z"
    o.append(f'<path d="{leg}" fill="{CY}" fill-opacity=".05" stroke="{CY}" stroke-opacity=".45" stroke-width="1.6"/>')
    o.append(f'<clipPath id="leg"><path d="{leg}"/></clipPath><g clip-path="url(#leg)">')
    vs = ["M226,258 C220,214 206,186 214,150 C220,104 206,60 204,0", "M240,258 C248,214 250,186 240,150 C232,104 252,60 262,0",
          "M214,200 C200,176 200,160 212,140", "M244,130 C262,100 276,70 284,30", "M230,150 C228,100 234,50 236,0"]
    for v in vs:
        o.append(f'<path d="{v}" fill="none" stroke="{CY}" stroke-width="6" opacity=".25" filter="url(#g2)"/>'
                 f'<path class="f" d="{v}" fill="none" stroke="{CY}" stroke-width="2" style="animation-direction:reverse"/>')
    o.append('</g>')
    for i, (x, y) in enumerate(((130, 220), (130, 150), (130, 80), (360, 200), (360, 130), (360, 60))):
        o.append(f'<path class="up" style="animation-delay:{i * .35:.2f}s" d="M{x - 10},{y + 8} l10,-10 10,10" fill="none" stroke="{CY}" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"/>')
    o.append(f'<ellipse cx="236" cy="140" rx="70" ry="120" fill="{CY}" opacity=".10" filter="url(#g)"/>')
    o.append("</svg>")
    return "".join(o)


def art_collagen():
    # a wavy collagen network with glowing fibroblasts, energised by the wave
    o = [HEAD]
    rnd = random.Random(21)
    for _ in range(26):
        y = rnd.uniform(10, 260); a = rnd.uniform(5, 12); per = rnd.uniform(46, 80); ang = rnd.uniform(-16, 16)
        o.append(f'<polyline transform="rotate({ang:.0f} 240 135)" points="{sine(-40, 520, y, a, per, 4)}" fill="none" '
                 f'stroke="#cfefff" stroke-opacity="{rnd.uniform(.12, .32):.2f}" stroke-width="{rnd.uniform(1.4, 3.2):.1f}"/>')
    for x, y, r in ((120, 92, 1), (300, 70, .8), (380, 180, 1.1), (200, 196, .9)):
        o.append(f'<g transform="translate({x} {y}) scale({r})"><ellipse rx="34" ry="15" transform="rotate(-18)" fill="{CY}" opacity=".35" filter="url(#g)"/>'
                 f'<path d="M-34,4 C-20,-16 18,-18 34,-6 C22,12 -14,18 -34,4Z" fill="{CY}" fill-opacity=".22" stroke="{CY}" stroke-opacity=".8" stroke-width="1.3"/>'
                 f'<ellipse cx="-2" cy="-1" rx="8" ry="5.5" fill="#dffcff" opacity=".9"/></g>')
    o.append(f'<polyline points="{sine(0, 480, 135, 10, 26)}" fill="none" stroke="{CY}" stroke-width="5" opacity=".3" filter="url(#g2)"/>'
             f'<polyline class="f" points="{sine(0, 480, 135, 10, 26)}" fill="none" stroke="{CY}" stroke-width="1.8" opacity=".9"/>')
    o.append("</svg>")
    return "".join(o)


def art_scale():
    # one tablet runs several clients: rows of zones, each sending the wave to its own garment
    o = [HEAD]
    o.append(f'<rect x="40" y="38" width="200" height="194" rx="18" fill="#0a1a2a" stroke="{CY}" stroke-opacity=".5" stroke-width="1.6"/>'
             f'<rect x="52" y="52" width="176" height="166" rx="10" fill="#0e2336"/>')
    for i, y in enumerate((66, 118, 170)):
        o.append(f'<circle cx="72" cy="{y + 18}" r="11" fill="{CY}" fill-opacity=".25" stroke="{CY}" stroke-opacity=".7"/>')
        for k in range(3):
            lvl = (0.8, 0.55, 0.7, 0.6, 0.9, 0.45, 0.75, 0.65, 0.5)[i * 3 + k]
            o.append(f'<rect x="92" y="{y + 7 + k * 9}" width="124" height="4" rx="2" fill="#fff" fill-opacity=".08"/>'
                     f'<rect x="92" y="{y + 7 + k * 9}" width="{124 * lvl:.0f}" height="4" rx="2" fill="{CY}" fill-opacity=".85"/>')
    for y0, y1 in ((84, 66), (136, 134), (188, 202)):
        o.append(f'<path class="f" d="M244,{y0} C300,{y0} 296,{y1} 346,{y1}" fill="none" stroke="{CY}" stroke-opacity=".6" stroke-width="1.5"/>')
    # three garments (shorts)
    for i, y in enumerate((52, 120, 188)):
        sh = f"M352,{y} h88 l6,46 h-38 l-6,-22 -6,22 h-38z"
        o.append(f'<path d="{sh}" fill="{CY}" fill-opacity=".10" stroke="{CY}" stroke-opacity=".75" stroke-width="1.5" stroke-linejoin="round"/>'
                 f'<path d="M360,{y + 12} h72" stroke="{CY}" stroke-opacity=".9" stroke-width="5" stroke-linecap="round" filter="url(#g2)"/>')
    o.append("</svg>")
    return "".join(o)


def main():
    for name, fn in (("depth", art_depth), ("comfort", art_comfort), ("drainage", art_drainage),
                     ("collagen", art_collagen), ("scale", art_scale)):
        (IMG / f"why-{name}.svg").write_text(fn(), encoding="utf-8")
        print("wrote", f"why-{name}.svg")


if __name__ == "__main__":
    main()
