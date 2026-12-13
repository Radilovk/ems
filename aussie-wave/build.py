#!/usr/bin/env python3
"""Aussie Wave site generator: template.html + i18n/<lang>.json -> site/<lang>/index.html.

English lives at the site root, the other languages in /de/, /fr/, /es/, /ru/, /bg/;
each language also has /privacy/ and /legal/.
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
LANGS = ["en", "de", "fr", "es", "ru", "bg"]  # first = default, served at /
LANG_LABEL = {"en": "English", "de": "Deutsch", "fr": "Français", "es": "Español", "ru": "Русский", "bg": "Български"}
CONTACT_API = "/api/contact"  # Cloudflare Worker (aussie-wave/worker), same origin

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


import art  # noqa: E402  (why-section illustrations)


PAGES = [("", "template.html"), ("privacy/", "legal.html"), ("legal/", "legal.html")]
OG_LOCALE = {"en": "en_AU", "de": "de_DE", "ru": "ru_RU", "fr": "fr_FR", "es": "es_ES", "bg": "bg_BG"}


def mark_symbol():
    """The brand mark (traced from the logo banner) as an inline <symbol>, used by header and footer."""
    svg = (SITE / "assets" / "img" / "logo-mark.svg").read_text(encoding="utf-8")
    inner = svg[svg.index(">") + 1: svg.rindex("</svg>")]
    return ('<svg width="0" height="0" style="position:absolute" aria-hidden="true">'
            f'<symbol id="aw-mark" viewBox="0 0 124 34">{inner}</symbol></svg>')


MARK_SYMBOL = mark_symbol()


def page_url(lang, page):
    return url_for(lang) + page


def build():
    for page, tpl_name in PAGES:
        tpl = (ROOT / tpl_name).read_text(encoding="utf-8")
        for lang in LANGS:
            t = json.loads((ROOT / "i18n" / f"{lang}.json").read_text(encoding="utf-8"))
            depth = (0 if lang == LANGS[0] else 1) + page.count("/")
            root = "../" * depth                       # relative path to the site root
            lroot = root + ("" if lang == LANGS[0] else lang + "/")  # to this language's home
            alt = "\n".join(f'<link rel="alternate" hreflang="{l}" href="{DOMAIN}{page_url(l, page)}">' for l in LANGS)
            alt += f'\n<link rel="alternate" hreflang="x-default" href="{DOMAIN}/{page}">'
            switch = "\n".join(
                f'<li><a href="{root}{"" if l == LANGS[0] else l + "/"}{page}" hreflang="{l}" lang="{l}" data-lang="{l}"'
                f'{" aria-current=\"true\"" if l == lang else ""}>{LANG_LABEL[l]}</a></li>' for l in LANGS)
            pubs = "\n".join(
                f'<li><span class="pub-a">{html.escape(a)}</span> <span class="pub-t">{html.escape(ti)}</span> '
                f'<em>{html.escape(j)}</em>, {y}.</li>' for a, ti, j, y in PUBS)
            ci = "\n".join(f"<li>{t[k]}</li>" for k in sorted(k for k in t if re.fullmatch(r"ci\d+", k)))
            ctx = dict(t)
            ctx.update({f"co_{k}": v for k, v in COMPANY.items()})
            ctx.update({
                "lang": lang, "base": root, "home": lroot or "./", "canonical": DOMAIN + page_url(lang, page),
                "hreflang": alt, "lang_switch": switch, "lang_current": LANG_LABEL[lang], "pubs": pubs, "ci_list": ci,
                "wave_svg": wave_svg(t), "depth_ems_svg": art.depth_col("ems", t), "depth_hifem_svg": art.depth_col("hifem", t), "depth_aw_svg": art.depth_col("aw", t), "domain": DOMAIN, "year": "2026", "og_locale": OG_LOCALE[lang],
                "lang_code": lang.upper(), "redirect": "1" if (lang == LANGS[0] and page == "") else "0",
                "privacy_url": lroot + "privacy/", "legal_url": lroot + "legal/", "api": CONTACT_API,
            })
            ctx["mark_symbol"] = MARK_SYMBOL
            if page:  # legal pages: pick the right title/body
                key = page.strip("/")
                ctx["doc_title"], ctx["doc_body"] = t[key + "_title"], t[key + "_body"]
                ctx["meta_title"] = f'{t[key + "_title"]} — Aussie Wave'
            # two passes: values may themselves contain {{co_*}} / {{privacy_url}} placeholders
            sub = lambda txt: re.sub(r"\{\{(\w+)\}\}", lambda m: ctx[m.group(1)], txt)
            out = sub(sub(tpl))
            dst = SITE / (("" if lang == LANGS[0] else lang + "/") + page) / "index.html"
            dst.parent.mkdir(parents=True, exist_ok=True)
            dst.write_text(out, encoding="utf-8")
            left = re.findall(r"\{\{\w+\}\}", out)
            assert not left, (lang, page, left)
        print("wrote", page or "home", "x", len(LANGS))
    sm = "".join(
        f"<url><loc>{DOMAIN}{page_url(l, p)}</loc>"
        + "".join(f'<xhtml:link rel="alternate" hreflang="{a}" href="{DOMAIN}{page_url(a, p)}"/>' for a in LANGS)
        + "</url>" for p, _ in PAGES for l in LANGS)
    (SITE / "sitemap.xml").write_text(
        '<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" '
        f'xmlns:xhtml="http://www.w3.org/1999/xhtml">{sm}</urlset>\n', encoding="utf-8")
    (SITE / "robots.txt").write_text(f"User-agent: *\nAllow: /\nSitemap: {DOMAIN}/sitemap.xml\n", encoding="utf-8")


TEXT_EXT = {".html": "text/html; charset=utf-8", ".css": "text/css; charset=utf-8",
            ".js": "text/javascript; charset=utf-8", ".svg": "image/svg+xml", ".xml": "application/xml",
            ".txt": "text/plain; charset=utf-8"}
BIN_EXT = {".webp": "image/webp", ".jpg": "image/jpeg", ".png": "image/png", ".woff2": "font/woff2"}


def write_worker_manifest():
    """worker/src/assets.js: every file of site/ inlined into the Worker bundle (text as strings, binary as base64)."""
    import base64
    entries = []
    for f in sorted(p for p in SITE.rglob("*") if p.is_file()):
        ext = f.suffix.lower()
        rel = "/" + f.relative_to(SITE).as_posix()
        if ext in TEXT_EXT:
            entries.append(f"  {json.dumps(rel)}: [{json.dumps(f.read_text(encoding='utf-8'), ensure_ascii=False)}, {json.dumps(TEXT_EXT[ext])}, 0],")
        elif ext in BIN_EXT:
            entries.append(f"  {json.dumps(rel)}: [{json.dumps(base64.b64encode(f.read_bytes()).decode())}, {json.dumps(BIN_EXT[ext])}, 1],")
    out = "// generated by build.py from site/ - do not edit\n// [body, content-type, isBase64]\nexport default {\n" + "\n".join(entries) + "\n};\n"
    (ROOT / "worker" / "src" / "assets.js").write_text(out, encoding="utf-8")


if __name__ == "__main__":
    # every language must have exactly the English keys
    en = set(json.loads((ROOT / "i18n" / "en.json").read_text(encoding="utf-8")))
    for l in LANGS[1:]:
        other = set(json.loads((ROOT / "i18n" / f"{l}.json").read_text(encoding="utf-8")))
        assert en == other, (l, sorted(en ^ other))
    build()
    write_worker_manifest()
