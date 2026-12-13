# Aussie Wave — brand site (aussie-wave.com)

Static, multilingual (EN at `/`, `/de/`, `/ru/`, `/fr/`) site for the Aussie Wave™ brand.

- Edit text: `i18n/<lang>.json` (all languages must have the same keys; values may contain inline HTML).
- Edit layout: `template.html`; styles/scripts: `site/assets/css/site.css`, `site/assets/js/site.js`.
- Company details (address, phone, email): `COMPANY` in `build.py` — **placeholders, replace before launch**.
- Build: `python3 aussie-wave/build.py` → regenerates `site/**/index.html`, `sitemap.xml`, `robots.txt`.
- Deploy: upload `site/` to any static host (e.g. Cloudflare Pages), domain `aussie-wave.com`.
- Fonts: Inter (SIL OFL), self-hosted subset (Latin + Cyrillic) — no third-party requests.
