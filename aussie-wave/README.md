# Aussie Wave — brand site (aussie-wave.com)

Static, multilingual site for the Aussie Wave™ technology brand (B2B: studios, clinics, distributors).
Languages: EN at `/`, then `/de/ /fr/ /es/ /ru/ /bg/`; each with `privacy/` and `legal/` pages.

- Text: `i18n/<lang>.json` (all languages must have the same keys; values may hold inline HTML and
  `{{co_*}}` / `{{privacy_url}}` placeholders).
- Layout: `template.html` (home), `legal.html` (privacy / legal notice); styles/JS in `site/assets/`.
- Company details: `COMPANY` in `build.py` — **placeholders, replace before launch**.
- Build: `python3 aussie-wave/build.py` → `site/**/index.html`, `sitemap.xml`, `robots.txt`.
- Enquiry form → `POST /api/contact` → `worker/` (Cloudflare Worker, `send_email` binding) → owner's inbox,
  Reply-To = the enquirer. Needs the zone on Cloudflare with Email Routing on and a verified destination.
  Test: `node aussie-wave/worker/test.mjs`. Deploy: `cd aussie-wave/worker && npx wrangler deploy`.
- Hosting: Cloudflare Pages, project `aussie-wave`, output dir `aussie-wave/site`.
- Fonts: Inter (SIL OFL), self-hosted subset (Latin + Cyrillic) — no third-party requests, no cookies.
