# Aussie Wave — brand site (aussie-wave.com)

Static, multilingual site for the Aussie Wave™ technology brand (B2B: studios, clinics, distributors).
Languages: EN at `/`, then `/de/ /fr/ /es/ /ru/ /bg/`; each with `privacy/` and `legal/` pages.

- Text: `i18n/<lang>.json` (all languages must have the same keys; values may hold inline HTML and
  `{{co_*}}` / `{{privacy_url}}` placeholders).
- Layout: `template.html` (home), `legal.html` (privacy / legal notice); styles/JS in `site/assets/`.
- Company details: `COMPANY` in `build.py` — **placeholders, replace before launch**.
- Build: `python3 aussie-wave/build.py` → `site/**/index.html`, `sitemap.xml`, `robots.txt`.
- Hosting: one Cloudflare Worker `aussie-wave` (`worker/`) serves the whole site — `build.py` inlines `site/` into
  `worker/src/assets.js` (gitignored) — plus `POST /api/contact`, which mails the enquiry to the owner
  (`send_email` binding, Reply-To = the enquirer). Live preview: https://aussie-wave.radilov-k.workers.dev
- Deploy: `python3 aussie-wave/build.py && cd aussie-wave/worker && npx wrangler deploy` (run inside `worker/`).
- Once aussie-wave.com is on Cloudflare (Email Routing on, destination verified): uncomment `routes` and
  `[[send_email]]` in `worker/wrangler.toml` and deploy again. Until then the form falls back to a mail link.
- Test: `node aussie-wave/worker/test.mjs`.
- Fonts: Inter (SIL OFL), self-hosted subset (Latin + Cyrillic) — no third-party requests, no cookies.
