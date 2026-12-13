// node aussie-wave/worker/test.mjs — offline checks of parsing and MIME building
import assert from "node:assert";
import { readFileSync } from "node:fs";
const src = readFileSync(new URL("./src/index.js", import.meta.url), "utf8").replace(/^import .*cloudflare:email.*$/m, "const EmailMessage = class {};").replace(/^import FILES.*$/m, "const FILES = {};");
const mod = await import("data:text/javascript," + encodeURIComponent(src));
const ok = mod.parseEnquiry({ name: "Анна\r\nBcc: x@y.z", email: "a@b.co", interest: "studio", elapsed: 9000, message: "Здравейте" });
assert.ok(ok.data && !ok.data.name.includes("\n"), "header injection stripped");
assert.deepEqual(mod.parseEnquiry({ name: "A", email: "a@b.co" }), { error: "name" });
assert.deepEqual(mod.parseEnquiry({ name: "Ann", email: "nope" }), { error: "email" });
assert.ok(mod.parseEnquiry({ name: "Ann", email: "a@b.co", website: "spam" }).spam);
assert.ok(mod.parseEnquiry({ name: "Ann", email: "a@b.co", elapsed: 300 }).spam);
const mime = mod.buildMime({ from: "website@aussie-wave.com", to: "me@example.com", replyTo: "a@b.co", replyName: "Анна", subject: "Тест — ü", text: mod.renderText(ok.data, {}), domain: "aussie-wave.com" });
assert.ok(/^Reply-To: =\?UTF-8\?B\?.+\?= <a@b\.co>$/m.test(mime));
const body = mime.split("\r\n\r\n")[1].replace(/\r\n/g, "");
assert.ok(Buffer.from(body, "base64").toString("utf8").includes("Здравейте"));
console.log("worker tests: ok");
