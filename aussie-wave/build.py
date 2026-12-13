#!/usr/bin/env python3
"""Aussie Wave site generator: template.html + i18n/<lang>.json -> site/<lang>/index.html.

English lives at the site root, the other languages in /de/, /ru/, /fr/.
Run:  python3 aussie-wave/build.py   (then serve aussie-wave/site/ as static files)
"""
import html
import json
import math
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent
SITE = ROOT / "site"
DOMAIN = "https://aussie-wave.com"
LANGS = ["en", "de", "ru", "fr"]  # first = default, served at /
LANG_LABEL = {"en": "English", "de": "Deutsch", "ru": "Русский", "fr": "Français"}

# ---- Company details. PLACEHOLDERS: replace with the registered details before launch. ----
COMPANY = {
    "name": "Aussie Wave Pty Ltd",
    "street": "Suite 4.02, 55 Southbank Boulevard",
    "city": "Southbank VIC 3006",
    "country": "Australia",
    "email": "hello@aussie-wave.com",
    "email_partners": "partners@aussie-wave.com",
    "phone": "+61 3 7010 4821",        # ACMA fictitious-use range (03 7010 xxxx) - replace
    "phone_href": "+61370104821",
    "abn": "ABN 00 000 000 000",       # placeholder
}

PUBS = [
    ("Ward AR, Robertson VJ.", "Variation in motor threshold with frequency using kHz frequency alternating current.", "Muscle & Nerve", "2001"),
    ("Ward AR, Oliver WG, Buccella D.", "Wrist extensor torque production and discomfort associated with low-frequency and burst-modulated kilohertz-frequency currents.", "Physical Therapy", "2006"),
    ("Ward AR, Lucas-Toumbourou S.", "Lowering of sensory, motor, and pain-tolerance thresholds with burst duration using kilohertz-frequency alternating current electric stimulation.", "Archives of Physical Medicine and Rehabilitation", "2007"),
    ("Ward AR.", "Electrical stimulation using kilohertz-frequency alternating current.", "Physical Therapy", "2009"),
]


def url_for(lang):
    return "/" if lang == LANGS[0] else f"/{lang}/"


def wave_svg(t):
    """Schematic comparison of the three waveforms over a 40 ms window."""
    W, lane, x0, pxms = 600, 104, 0, 15.0  # 40 ms * 15 = 600 px
    amp = 22

    def path_burst(carrier_khz, burst_ms, period_ms=20.0):
        pts = []
        n = int(round(burst_ms * carrier_khz * 24))  # 24 samples per carrier cycle
        for p0 in (0.0, period_ms):
            for i in range(n + 1):
                ms = burst_ms * i / n
                pts.append((x0 + (p0 + ms) * pxms, -amp * math.sin(2 * math.pi * carrier_khz * ms)))
        pts.append((x0 + 40 * pxms, 0.0))
        return "M" + " L".join(f"{x:.1f},{y:.1f}" for x, y in pts)

    def path_pulses():
        d, pw = [f"M{x0},0"], 3.0  # px per phase (0.25 ms visually widened)
        for start in (2.0, 22.0):
            x = x0 + start * pxms
            d.append(f"L{x:.1f},0 L{x:.1f},{-amp} L{x+pw:.1f},{-amp} L{x+pw:.1f},{amp} L{x+2*pw:.1f},{amp} L{x+2*pw:.1f},0")
        d.append(f"L{x0+40*pxms:.1f},0")
        return " ".join(d)

    rows = [
        ("conv", t["wave_conv_t"], t["wave_conv_d"], path_pulses()),
        ("rus", t["wave_rus_t"], t["wave_rus_d"], path_burst(2.5, 10.0)),
        ("aus", t["wave_aus_t"], t["wave_aus_d"], path_burst(1.0, 2.0)),
    ]
    out = [f'<svg class="wave-svg" viewBox="0 0 {W} {lane*3+40}" role="img" aria-label="{html.escape(t["wave_aria"])}">',
           '<defs><filter id="glow" x="-20%" y="-50%" width="140%" height="200%"><feGaussianBlur stdDeviation="3" result="b"/>'
           '<feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge></filter></defs>']
    for i, (cls, title, desc, d) in enumerate(rows):
        cy = 58 + i * lane
        out.append(f'<g class="lane lane-{cls}" transform="translate(0,{cy})">')
        out.append(f'<text class="lane-t" x="0" y="-38">{html.escape(title)}</text>')
        out.append(f'<text class="lane-d" x="{W}" y="-38" text-anchor="end">{html.escape(desc)}</text>')
        out.append(f'<line class="axis" x1="{x0}" y1="0" x2="{x0+40*pxms}" y2="0"/>')
        out.append(f'<path class="trace" pathLength="1" d="{d}"/>')
        out.append("</g>")
    yb = 58 + 3 * lane - 46
    for ms in (0, 10, 20, 30, 40):
        x = x0 + ms * pxms
        out.append(f'<line class="tick" x1="{x}" y1="{yb-6}" x2="{x}" y2="{yb}"/><text class="tick-t" x="{x}" y="{yb+16}" text-anchor="{'start' if ms == 0 else 'end' if ms == 40 else 'middle'}">{ms} ms</text>')
    out.append("</svg>")
    return "\n".join(out)


def build():
    tpl = (ROOT / "template.html").read_text(encoding="utf-8")
    for lang in LANGS:
        t = json.loads((ROOT / "i18n" / f"{lang}.json").read_text(encoding="utf-8"))
        base = "" if lang == LANGS[0] else "../"
        alt = "\n".join(f'<link rel="alternate" hreflang="{l}" href="{DOMAIN}{url_for(l)}">' for l in LANGS)
        alt += f'\n<link rel="alternate" hreflang="x-default" href="{DOMAIN}/">'
        switch = "\n".join(
            f'<li><a href="{base}{"" if l == LANGS[0] else l + "/"}" hreflang="{l}" lang="{l}" data-lang="{l}"'
            f'{" aria-current=\"true\"" if l == lang else ""}>{LANG_LABEL[l]}</a></li>' for l in LANGS)
        pubs = "\n".join(
            f'<li><span class="pub-a">{html.escape(a)}</span> <span class="pub-t">{html.escape(ti)}</span> '
            f'<em>{html.escape(j)}</em>, {y}.</li>' for a, ti, j, y in PUBS)
        ci = "\n".join(f"<li>{t[k]}</li>" for k in sorted(k for k in t if re.fullmatch(r"ci\d+", k)))
        ctx = dict(t)
        ctx.update({
            "lang": lang, "base": base, "canonical": DOMAIN + url_for(lang), "hreflang": alt,
            "lang_switch": switch, "lang_current": LANG_LABEL[lang], "pubs": pubs, "ci_list": ci,
            "wave_svg": wave_svg(t), "domain": DOMAIN, "year": "2026",
            "og_locale": {"en": "en_AU", "de": "de_DE", "ru": "ru_RU", "fr": "fr_FR"}[lang],
            "home": base or "./", "lang_code": lang.upper(),
            "redirect": "1" if lang == LANGS[0] else "0",
        })
        ctx.update({f"co_{k}": v for k, v in COMPANY.items()})
        out = re.sub(r"\{\{(\w+)\}\}", lambda m: ctx[m.group(1)], tpl)
        dst = SITE / ("index.html" if lang == LANGS[0] else f"{lang}/index.html")
        dst.parent.mkdir(parents=True, exist_ok=True)
        dst.write_text(out, encoding="utf-8")
        left = re.findall(r"\{\{\w+\}\}", out)
        assert not left, (lang, left)
        print("wrote", dst.relative_to(ROOT))
    sm = "".join(
        f"<url><loc>{DOMAIN}{url_for(l)}</loc>"
        + "".join(f'<xhtml:link rel="alternate" hreflang="{a}" href="{DOMAIN}{url_for(a)}"/>' for a in LANGS)
        + "</url>" for l in LANGS)
    (SITE / "sitemap.xml").write_text(
        '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" '
        f'xmlns:xhtml="http://www.w3.org/1999/xhtml">{sm}</urlset>\n', encoding="utf-8")
    (SITE / "robots.txt").write_text(f"User-agent: *\nAllow: /\nSitemap: {DOMAIN}/sitemap.xml\n", encoding="utf-8")


if __name__ == "__main__":
    # every language must have exactly the English keys
    en = set(json.loads((ROOT / "i18n" / "en.json").read_text(encoding="utf-8")))
    for l in LANGS[1:]:
        other = set(json.loads((ROOT / "i18n" / f"{l}.json").read_text(encoding="utf-8")))
        assert en == other, (l, sorted(en ^ other))
    build()
