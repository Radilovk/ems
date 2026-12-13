// Aussie Wave enquiry form: POST /api/contact (JSON) -> email to the owner's inbox, Reply-To = the enquirer.
import { EmailMessage } from "cloudflare:email";
import FILES from "./assets.js";

const SEC_HEADERS = {
  "x-content-type-options": "nosniff",
  "referrer-policy": "strict-origin-when-cross-origin",
  "x-frame-options": "SAMEORIGIN",
  "permissions-policy": "camera=(), microphone=(), geolocation=()",
  "strict-transport-security": "max-age=31536000",
};

const BIN = new Map();
function b64bytes(key, b64) {
  let v = BIN.get(key);
  if (!v) {
    const s = atob(b64); v = new Uint8Array(s.length);
    for (let i = 0; i < s.length; i++) v[i] = s.charCodeAt(i);
    BIN.set(key, v);
  }
  return v;
}

function serveFile(request, url) {
  let path = decodeURIComponent(url.pathname);
  if (!path.includes(".") && !path.endsWith("/")) {
    if (FILES[path + "/index.html"]) return Response.redirect(url.origin + path + "/" + url.search, 301);
  }
  if (path.endsWith("/")) path += "index.html";
  let hit = FILES[path], status = 200;
  if (!hit) { hit = FILES["/index.html"]; status = 404; }
  const [raw, type, isB64] = hit;
  const body = isB64 ? b64bytes(path, raw) : raw;
  const immutable = /\/assets\//.test(path) && status === 200;
  const headers = { "content-type": type, "cache-control": immutable ? "public, max-age=604800" : "public, max-age=300", ...SEC_HEADERS };
  if (url.hostname.startsWith("www.")) return Response.redirect(url.href.replace("://www.", "://"), 301);
  return new Response(request.method === "HEAD" ? null : body, { status, headers });
}

const INTEREST = { studio: "Studio partnership", distributor: "Distribution", find: "Finding a studio", other: "Other" };
const LIMITS = { name: 120, company: 160, email: 160, phone: 40, country: 80, message: 4000, lang: 5, page: 300 };

const json = (status, body) => new Response(JSON.stringify(body), {
  status, headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store" },
});
const clean = (v, n) => String(v ?? "").replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F]/g, "").trim().slice(0, n);
const oneLine = (v) => v.replace(/[\r\n]+/g, " ");
const b64 = (s) => {
  const bytes = new TextEncoder().encode(s);
  let bin = "";
  for (let i = 0; i < bytes.length; i++) bin += String.fromCharCode(bytes[i]);
  return btoa(bin);
};
const wrap = (s) => s.replace(/.{1,76}/g, "$&\r\n");
const encWord = (s) => `=?UTF-8?B?${b64(s)}?=`;

export function buildMime({ from, to, replyTo, replyName, subject, text, domain }) {
  const id = `<${crypto.randomUUID()}@${domain}>`;
  return [
    `From: ${encWord("Aussie Wave Website")} <${from}>`,
    `To: <${to}>`,
    `Reply-To: ${encWord(replyName)} <${replyTo}>`,
    `Subject: ${encWord(subject)}`,
    `Message-ID: ${id}`,
    `Date: ${new Date().toUTCString()}`,
    "MIME-Version: 1.0",
    "Content-Type: text/plain; charset=UTF-8",
    "Content-Transfer-Encoding: base64",
    "",
    wrap(b64(text)),
  ].join("\r\n");
}

export function parseEnquiry(raw) {
  const d = {};
  for (const k of Object.keys(LIMITS)) d[k] = clean(raw?.[k], LIMITS[k]);
  d.interest = INTEREST[raw?.interest] ? raw.interest : "other";
  if (clean(raw?.website, 200)) return { spam: true };                 // honeypot
  if (Number(raw?.elapsed) > 0 && Number(raw.elapsed) < 2500) return { spam: true }; // filled by a bot
  if (d.name.length < 2) return { error: "name" };
  if (!/^[^\s@<>"]+@[^\s@<>"]+\.[^\s@<>"]{2,}$/.test(d.email)) return { error: "email" };
  d.name = oneLine(d.name); d.company = oneLine(d.company); d.country = oneLine(d.country); d.phone = oneLine(d.phone);
  return { data: d };
}

export function renderText(d, meta) {
  return [
    `New enquiry from aussie-wave.com`,
    ``,
    `Interest:  ${INTEREST[d.interest]}`,
    `Name:      ${d.name}`,
    `Company:   ${d.company || "-"}`,
    `Email:     ${d.email}`,
    `Phone:     ${d.phone || "-"}`,
    `Country:   ${d.country || "-"}`,
    `Language:  ${d.lang || "-"}`,
    ``,
    `Message:`,
    d.message || "-",
    ``,
    `--`,
    `Page: ${d.page || "-"}`,
    `IP country: ${meta.country || "-"} · ${meta.time}`,
    `Reply to this email to answer ${d.name} directly.`,
  ].join("\n");
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (!url.pathname.startsWith("/api/")) return serveFile(request, url);
    if (url.pathname !== "/api/contact") return json(404, { ok: false });
    if (request.method !== "POST") return json(405, { ok: false });
    const origin = request.headers.get("origin");
    const allowed = String(env.ALLOWED_ORIGINS || "").split(",").map((s) => s.trim()).filter(Boolean);
    if (origin && allowed.length && !allowed.includes(origin)) return json(403, { ok: false });
    if ((request.headers.get("content-type") || "").indexOf("application/json") < 0) return json(415, { ok: false });
    let raw;
    try { raw = await request.json(); } catch { return json(400, { ok: false }); }
    const r = parseEnquiry(raw);
    if (r.spam) return json(200, { ok: true });          // look successful, send nothing
    if (r.error) return json(422, { ok: false, field: r.error });
    const d = r.data;
    const text = renderText(d, { country: request.cf?.country, time: new Date().toISOString() });
    const subject = `[Aussie Wave] ${INTEREST[d.interest]} — ${d.name}${d.company ? ", " + d.company : ""}`;
    const mime = buildMime({ from: env.FROM, to: env.TO, replyTo: d.email, replyName: d.name, subject, text, domain: "aussie-wave.com" });
    if (!env.MAIL) return json(503, { ok: false, reason: "mail-not-configured" }); // page falls back to mailto
    try {
      await env.MAIL.send(new EmailMessage(env.FROM, env.TO, mime));
    } catch (e) {
      console.error("send failed", e && e.message);
      return json(502, { ok: false });
    }
    return json(200, { ok: true });
  },
};
