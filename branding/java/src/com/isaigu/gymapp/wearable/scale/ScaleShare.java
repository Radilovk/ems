package com.isaigu.gymapp.wearable.scale;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.util.Base64;
import android.view.View;

import com.isaigu.gymapp.wearable.WearableBleDiagLog;
import com.isaigu.gymapp.widget.XemsGuard;
import com.isaigu.gymapp.widget.XemsLang;
import com.isaigu.gymapp.widget.XemsUi;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Sharing the scale's result from the summary: as an image (the sheet as it is on the screen, PNG) or as one HTML
 * file that opens in any phone browser without the internet — the figure, the five values on their norm bars,
 * the change since the first measurement and the recommendations. Both through the Android share sheet (Viber,
 * mail, Drive…), the same FileProvider path as the session report (cache/xems_share, authority package.provider).
 */
public final class ScaleShare {
    private ScaleShare() {}

    static String tr(String bg, String en) {
        return XemsLang.tr(bg, en);
    }

    // ------------------------------------------------------------------ image

    /**
     * The upright export (ScaleScreen.exportImage: the summary stacked for a phone, + every value when detailed),
     * already measured and laid out off screen → PNG → share. Wide sheets are never sent as they are on the tablet.
     */
    public static void picture(Activity a, View root, String name, boolean full) {
        try {
            int w = root.getWidth(), h = root.getHeight();
            if (w <= 0 || h <= 0) {
                return;
            }
            // a phone-sized picture: at most ~1440 px across, and never so tall that the bitmap gets out of hand
            float k = Math.min(1440f / w, 1f);
            if (h * k > 9000) {
                k = 9000f / h;
            }
            Bitmap bm = Bitmap.createBitmap(Math.round(w * k), Math.round(h * k), Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bm);
            c.drawColor(XemsUi.BG);
            c.scale(k, k);
            root.draw(c);
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            bm.compress(Bitmap.CompressFormat.PNG, 100, out);
            bm.recycle();
            send(a, file(name + (full ? "-full" : ""), "png"), "image/png", out.toByteArray(),
                    tr("Анализ на тялото", "Body analysis"));
        } catch (Throwable t) {
            XemsGuard.report("ScaleShare.picture", t);
        }
    }

    // ------------------------------------------------------------------ html

    /** One self-contained HTML page of the measurement {@code at} (the client's phone, any browser). */
    public static void html(Activity a, String name, JSONArray hist, int at, boolean male, int age, int heightCm,
            Bitmap figure, boolean full) {
        try {
            String page = page(name, hist, at, male, age, heightCm, figure, full);
            send(a, file(name + (full ? "-full" : ""), "html"), "text/html", page.getBytes("UTF-8"), tr("Анализ на тялото", "Body analysis"));
        } catch (Throwable t) {
            XemsGuard.report("ScaleShare.html", t);
        }
    }

    static String file(String name, String ext) {
        String n = name != null && name.trim().length() > 0 ? name.trim() : "XEMS";
        return n.replaceAll("[\\\\/:*?\"<>|\\s]+", "_") + "-"
                + new SimpleDateFormat("yyyy-MM-dd", Locale.US).format(new Date()) + "." + ext;
    }

    static String esc(String s) {
        return s == null ? "" : s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
    }

    static String hex(int c) {
        return String.format("#%06X", c & 0xFFFFFF);
    }

    static String num(double v, int dec) {
        return Double.isNaN(v) ? "—" : dec == 0 ? String.valueOf(Math.round(v)) : String.format(Locale.US, "%." + dec + "f", v);
    }

    /** A 5-sector norm bar in plain HTML / CSS (the same as ScaleViews.NormBar). */
    static String bar(String title, ScaleInsight.Norm n) {
        StringBuilder b = new StringBuilder();
        int now = n.sector();
        b.append("<div class=\"nb").append(now >= 0 && warm(n.colors[now]) ? " loud" : "").append("\" style=\"--c:")
                .append(now >= 0 ? hex(n.colors[now]) : "#999").append("\"><div class=nt><span>").append(esc(title)).append("</span><b style=\"color:")
                .append(now >= 0 ? hex(n.colors[now]) : "#999").append("\">").append(num(n.value, n.decimals))
                .append(esc(n.unit)).append(now >= 0 ? " · " + esc(n.names[now]) : "").append("</b></div><div class=bar>");
        for (int i = 0; i < 5; i++) {
            b.append("<i").append(i == now ? " class=on" : "").append(" style=\"background:").append(hex(n.colors[i])).append("\"></i>");
        }
        if (!Double.isNaN(n.value)) {
            double[] e = n.edges;
            double cl = Math.max(e[0], Math.min(e[5], n.value));
            int s = 4;
            for (int i = 1; i < 6; i++) {
                if (cl < e[i]) {
                    s = i - 1;
                    break;
                }
            }
            double pos = (s + (cl - e[s]) / Math.max(1e-9, e[s + 1] - e[s])) / 5 * 100;
            b.append("<em style=\"left:").append(String.format(Locale.US, "%.1f", pos)).append("%;background:")
                    .append(now >= 0 ? hex(n.colors[now]) : "#999").append("\"></em>");
        }
        b.append("</div><div class=nl>");
        for (int i = 0; i < 5; i++) {
            b.append("<span").append(i == now ? " class=on" : "").append(">").append(esc(n.names[i])).append("</span>");
        }
        b.append("</div></div>");
        return b.toString();
    }

    /**
     * The web page. Short: profile, figure, the four values, the zones, the change since the first and at most three
     * recommendations. Detailed (full): + what the weight is made of, every value as a tile, all recommendations,
     * the scientific basis and the raw readings.
     */
    static String page(String name, JSONArray hist, int at, boolean male, int age, int heightCm, Bitmap figure,
            boolean full) {
        boolean bg = XemsLang.tr("б", "e").equals("б");
        JSONObject m = hist.optJSONObject(at);
        ScaleInsight.Body b = ScaleInsight.body(m, male, heightCm);
        StringBuilder h = new StringBuilder(32 * 1024);
        h.append("<!doctype html><html lang=").append(bg ? "bg" : "en").append("><head><meta charset=utf-8>")
                .append("<meta name=viewport content=\"width=device-width,initial-scale=1\"><title>")
                .append(esc(tr("Анализ на тялото", "Body analysis"))).append(name.length() > 0 ? " · " + esc(name) : "").append("</title><style>")
                .append(":root{--bg:#121212;--card:#1e1e1e;--t:#e8e8e8;--m:#9ca3af;--s:#2a2a2a}")
                .append("@media (prefers-color-scheme:light){:root{--bg:#f4f5f7;--card:#fff;--t:#111827;--m:#6b7280;--s:#eef0f3}}")
                .append("*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--t);font:15px/1.45 system-ui,")
                .append("-apple-system,Roboto,sans-serif}main{max-width:980px;margin:0 auto;padding:16px}")
                .append(".card{background:var(--card);border-radius:18px;padding:16px;margin:12px 0}")
                .append("h1{font-size:22px;margin:4px 0}h2{font-size:12px;letter-spacing:.06em;text-transform:uppercase;")
                .append("color:var(--m);margin:0 0 8px}.chip{display:inline-block;padding:7px 14px;border-radius:16px;")
                .append("font-weight:700;margin:6px 0}.grid{display:grid;grid-template-columns:1fr;gap:12px}")
                .append("@media(min-width:760px){.grid{grid-template-columns:minmax(0,1.1fr) 1fr}}.fig{width:100%;max-width:460px;")
                .append("height:auto;border-radius:14px;display:block;margin:auto}.age{font-size:44px;font-weight:800;line-height:1}")
                .append(".nb{margin:14px 0 6px}.nt{display:flex;justify-content:space-between;color:var(--m)}")
                .append(".nt b{font-size:16px}.bar{position:relative;display:flex;gap:3px;margin:8px 0 4px}")
                .append(".bar i{flex:1;height:12px;border-radius:6px}.bar em{position:absolute;top:-5px;width:22px;")
                .append("height:22px;margin-left:-11px;border-radius:50%;border:4px solid var(--t)}")
                .append(".nl{display:flex;font-size:10px;color:var(--m);gap:3px}.nl span{flex:1;text-align:center;overflow-wrap:anywhere}")
                .append(".nl .on{color:var(--t);font-weight:700}.ad{display:flex;gap:10px;background:var(--s);")
                .append("border-radius:14px;padding:12px 14px;margin:10px 0}.ad i{width:5px;border-radius:3px;flex:none}")
                .append(".k{font-size:11px;font-weight:800}.ad b{display:block;font-size:16px;margin:2px 0}")
                .append(".ad span{color:var(--m)}.d{display:flex;gap:16px;flex-wrap:wrap;font-size:20px;font-weight:800}")
                .append(".cb{display:flex;gap:3px;height:30px;margin:6px 0 8px}.cb i{border-radius:9px;min-width:6px}")
                .append(".cl{display:flex;gap:3px;flex-wrap:wrap}.cl span{min-width:72px}.cl b{display:block;font-size:17px}.cl em{font-style:normal;")
                .append("font-size:12px;font-weight:700}.tg{display:grid;grid-template-columns:repeat(auto-fit,minmax(96px,1fr));gap:10px}")
                .append(".gg{display:grid;grid-template-columns:1fr;gap:12px;margin:12px 0}.gg .card{margin:0}")
                .append("@media(min-width:760px){.gg{grid-template-columns:1fr 1fr}}")
                .append(".tl{background:var(--s);border-radius:14px;padding:10px 12px;border:1px solid transparent}")
                .append(".tl[open]{border-color:#22C55E;grid-column:1/-1}.tl summary{list-style:none;cursor:pointer;display:block}")
                .append(".tl summary::-webkit-details-marker{display:none}.tn{display:block;color:var(--m);font-size:12px;line-height:1.25;min-height:2.5em;overflow-wrap:anywhere;hyphens:auto}")
                .append(".tv{display:block;font-size:22px;font-weight:800;white-space:nowrap}.tv small{font-size:12px;color:var(--m);margin-left:2px}")
                .append(".ts{display:block;font-size:12px;font-weight:700}.mn{position:relative;display:flex;gap:2px;margin:8px 4px 2px}")
                .append(".mn i{flex:1;height:6px;border-radius:3px}.mn em{position:absolute;top:-4px;width:14px;height:14px;")
                .append("margin-left:-7px;border-radius:50%;border:3px solid var(--t)}.tl p{margin:10px 0 2px;color:var(--m)}")
                .append(".zt{width:100%;border-collapse:collapse}.src{padding:10px 0;border-top:1px solid var(--s)}")
                .append(".src em{font-style:normal;font-size:11px;font-weight:700;border:1px solid;border-radius:10px;")
                .append("padding:1px 8px;margin-left:6px}.src p{margin:4px 0}.src i{color:var(--m);font-size:13px}")
                .append(".src small{color:var(--m)}.src a{color:#38BDF8;font-size:12px}summary{cursor:pointer}")
                .append(".zt th{color:var(--m);font-size:12px;text-align:left;padding:6px}.zt td{padding:8px 6px;")
                .append("border-top:1px solid var(--s);font-weight:700}")
                .append("footer{color:var(--m);font-size:12px;text-align:center;margin:18px 0}")
                .append(MOTION).append("</style></head><body><main>");
        // header
        h.append("<h1>").append(esc(name.length() > 0 ? name : tr("Телесен анализ", "Body analysis"))).append("</h1><div style=\"color:var(--m)\">")
                .append(esc((male ? tr("Мъж", "Male") : tr("Жена", "Female")) + " · " + age + tr(" г.", " y") + " · "
                        + heightCm + tr(" см", " cm") + " · " + num(m.optDouble("w"), 1) + tr(" кг", " kg") + " · "
                        + new SimpleDateFormat("d.MM.yyyy", Locale.US).format(new Date(m.optLong("t")))))
                .append("</div>");
        // profile + figure
        h.append("<div class=grid>");
        if (figure != null) {
            h.append("<div class=card>");
            ByteArrayOutputStream out = new ByteArrayOutputStream();
            figure.compress(Bitmap.CompressFormat.PNG, 100, out);
            h.append("<img class=fig alt=\"\" src=\"data:image/png;base64,")
                    .append(Base64.encodeToString(out.toByteArray(), Base64.NO_WRAP)).append("\"></div>");
        }
        h.append("<div class=\"card").append(figure == null ? " solo" : "").append("\"><h2>").append(esc(tr("Профил", "Profile"))).append("</h2>");
        String[] type = typeName(b);
        h.append("<span class=chip style=\"color:").append(type[1]).append(";background:").append(type[1])
                .append("22\">").append(esc(type[0])).append("</span>");
        if (!Double.isNaN(b.physicalAge)) {
            h.append("<div style=\"margin-top:10px\"><span class=age style=\"color:")
                    .append(b.physicalAge <= age - 3 ? "#22C55E" : b.physicalAge >= age + 3 ? "#F59E0B" : "inherit")
                    .append("\">").append(Math.round(b.physicalAge)).append("</span> <span style=\"color:var(--m)\">")
                    .append(esc(tr("възраст на тялото · реална ", "body age · actual ") + age)).append("</span></div>");
        }
        // the five values
        String[] fatN = bg ? new String[] {"много ниски", "ниски", "норма", "повишени", "високи"}
                : new String[] {"very low", "lean", "normal", "overweight", "obese"};
        String[] five = bg ? new String[] {"много ниско", "ниско", "норма", "високо", "много високо"}
                : new String[] {"very low", "low", "normal", "high", "very high"};
        String[] mus = bg ? new String[] {"много ниска", "ниска", "норма", "атлетична", "много висока"}
                : new String[] {"very low", "low", "normal", "athletic", "very high"};
        h.append(bar(tr("Мазнини", "Body fat"), ScaleInsight.fatNorm(m.optDouble("fat", Double.NaN), male, age, fatN)));
        h.append(bar(tr("Мускулна маса", "Muscle mass"), ScaleInsight.forAge(ScaleInsight.muscleNorm(b.ffmi, male, mus), age)));
        h.append(bar(tr("Вода", "Water"), ScaleInsight.forAge(ScaleInsight.waterNorm(m, male,
                bg ? ScaleInsight.WATER_BG : ScaleInsight.WATER_EN), age)));
        h.append(bar(tr("Висцерални мазнини", "Visceral fat"), ScaleInsight.forAge(ScaleInsight.visceralNorm(m.optDouble("visc", Double.NaN),
                five), age)));
        h.append("</div></div>");
        if (full) {
            // what the weight is made of, then every value as a tile (tap = what it means)
            double w = m.optDouble("w"), fatKg = m.optDouble("fatKg", Double.NaN), lean = m.optDouble("lean", Double.NaN);
            double water = w * m.optDouble("water", Double.NaN) / 100, bone = m.optDouble("bone", Double.NaN);
            double[] part = {fatKg, water, lean - water - bone, bone};
            String[] pn = {tr("Мазнини", "Fat"), tr("Вода", "Water"), tr("Белтък", "Protein"), tr("Минерали", "Minerals")};
            String[] pc = {"#F59E0B", "#38BDF8", "#22C55E", "#A78BFA"};
            boolean okPart = true;
            for (double x : part) {
                okPart &= !Double.isNaN(x) && x >= 0;
            }
            h.append("<div class=card><h2>").append(esc(tr("Състав на тялото", "Body composition")))
                    .append("</h2>");
            if (okPart) {
                h.append("<div class=cb>");
                for (int i = 0; i < 4; i++) {
                    h.append("<i style=\"flex:").append(num(part[i], 2)).append(";background:").append(pc[i])
                            .append("\"></i>");
                }
                h.append("</div><div class=cl>");
                for (int i = 0; i < 4; i++) {
                    h.append("<span style=\"flex:").append(num(part[i], 2)).append("\"><b>").append(num(part[i], 1)).append(esc(tr(" кг", " kg"))).append("</b><em style=\"color:")
                            .append(pc[i]).append("\">").append(esc(pn[i])).append(" · ").append(Math.round(part[i] / w * 100))
                            .append(" %</em></span>");
                }
                h.append("</div>");
            }
            h.append("</div>");
            List<ScaleDetail.Metric> ms = ScaleDetail.metrics(m, male, age, heightCm, bg);
            h.append("<div class=gg>");
            for (int g = 0; g < 4; g++) {
                h.append("<div class=card><h2>").append(esc(bg ? ScaleDetail.groupBg(g) : ScaleDetail.groupEn(g)))
                        .append("</h2><div class=tg>");
                for (ScaleDetail.Metric x : ms) {
                    if (x.group != g) {
                        continue;
                    }
                    String col = hex(ScaleDetail.statusColor(x.status));
                    boolean loudT = x.status == ScaleDetail.S_VERY_HIGH || x.status == ScaleDetail.S_HIGH
                            || (x.status == ScaleDetail.S_LOW && warm(ScaleDetail.statusColor(x.status)));
                    h.append("<details class=\"tl").append(loudT ? " loud" : "").append("\" style=\"--c:").append(col)
                            .append("\"><summary><span class=tn>").append(esc(bg ? x.bg : x.en))
                            .append("</span><span class=tv>").append(esc(x.text())).append("<small>").append(esc(x.unit))
                            .append("</small></span><span class=ts style=\"color:").append(col).append("\">")
                            .append(esc(x.status >= 0 ? (bg ? ScaleDetail.statusBg(x.status) : ScaleDetail.statusEn(x.status))
                                    : (bg ? x.subBg : x.subEn))).append("</span>");
                    if (x.norm != null) {
                        h.append(mini(x.norm));
                    }
                    h.append("</summary><p>");
                    String sub = bg ? x.subBg : x.subEn;
                    if (x.status >= 0 && sub.length() > 0) {
                        h.append("<b>").append(esc(sub)).append("</b> · ");
                    }
                    h.append(esc(bg ? x.whatBg : x.whatEn)).append("</p>");
                    for (ScaleExplain.Block k : ScaleExplain.of(x.key, hist, at, male, age, heightCm, bg)) {
                        h.append("<p><b>").append(esc(k.head)).append("</b><br>").append(esc(k.body)).append("</p>");
                    }
                    h.append("</details>");
                }
                h.append("</div></div>");
            }
            h.append("</div>");
        }
        h.append("<div class=card><h2>").append(esc(tr("Сегментен анализ", "Segmental analysis"))).append("</h2><table class=zt><tr><th></th><th>")
                .append(esc(tr("Мазнини", "Fat"))).append("</th><th>").append(esc(tr("Мускулна маса", "Muscle mass")))
                .append("</th></tr>");
        ScaleDetail.Zone[] zs = ScaleDetail.zones(m, male, age, heightCm);
        for (int seg : ScaleDetail.ORDER) {
            ScaleDetail.Zone z = zs[seg];
            h.append("<tr><td>").append(esc(bg ? ScaleDetail.zoneBg(seg) : ScaleDetail.zoneEn(seg))).append("</td>")
                    .append(zoneTd(z.fatKg, z.fatPct, z.fatStatus)).append(zoneTd(z.musKg, z.musPct, z.musStatus))
                    .append("</tr>");
        }
        h.append("</table>");
        ScaleDetail.Control c = ScaleDetail.control(m, male, age, heightCm);
        if (!Double.isNaN(c.target)) {
            h.append("<h2 style=\"margin-top:16px\">").append(esc(tr("Контрол на теглото", "Weight control")))
                    .append("</h2><div class=d><span>").append(num(c.target, 1)).append(esc(tr(" кг здравословно тегло",
                            " kg healthy"))).append("</span><span style=\"color:var(--m)\">")
                    .append(esc(tr("тегло ", "weight ") + signed(c.total) + " · " + tr("мазнини ", "fat ")
                            + signed(c.fat) + " · " + tr("мускулна маса ", "muscle mass ") + signed(c.muscle)))
                    .append("</span></div>");
        }
        h.append("</div>");
        // change since the first
        JSONObject first = at > 0 ? hist.optJSONObject(0) : null;
        if (first != null && first.has("muscle")) {
            double dm = m.optDouble("muscle") - first.optDouble("muscle");
            double df = m.optDouble("fatKg") - first.optDouble("fatKg");
            long days = Math.round((m.optLong("t") - first.optLong("t")) / 86400000.0);
            h.append("<div class=card><h2>").append(esc(tr("От първото измерване · ", "Since the first measurement · ") + days
                    + tr(" дни", " days"))).append("</h2><div class=d><span style=\"color:")
                    .append(dm >= 0 ? "#22C55E" : "#F59E0B").append("\">").append(dm >= 0 ? "+" : "−")
                    .append(num(Math.abs(dm), 1)).append(esc(tr(" кг мускулна маса", " kg muscle mass"))).append("</span><span style=\"color:")
                    .append(df <= 0 ? "#22C55E" : "#F59E0B").append("\">").append(df >= 0 ? "+" : "−")
                    .append(num(Math.abs(df), 1)).append(esc(tr(" кг мазнини", " kg fat"))).append("</span></div></div>");
        }
        // recommendations
        h.append("<div class=card><h2>").append(esc(tr("Препоръки", "Recommendations"))).append("</h2>");
        String[] kinds = bg ? new String[] {"ДНЕС", "ТРЕНИРОВКА", "ТЯЛО", "НАВИЦИ"} : new String[] {"TODAY", "EMS", "BODY", "HABIT"};
        String[] tones = {"#22C55E", "#38BDF8", "#F59E0B", "#EF4444"};
        List<ScaleInsight.Advice> adv = ScaleInsight.advice(hist, at, male, age, heightCm);
        int shownAdv = 0;
        for (ScaleInsight.Advice x : adv) {
            if (!full && shownAdv++ >= 3) {
                break;
            }
            h.append("<div class=ad><i style=\"background:").append(tones[x.tone]).append("\"></i><div><div class=k style=\"color:")
                    .append(tones[x.tone]).append("\">").append(kinds[x.kind]).append("</div><b>")
                    .append(esc(bg ? x.titleBg : x.titleEn)).append("</b><span>").append(esc(bg ? x.textBg : x.textEn))
                    .append("</span></div></div>");
        }
        h.append("</div>");
        if (full) {
            // where the numbers come from — every source with its tier, what we take, who was measured
            int[] sc = ScaleSources.counts();
            h.append("<details class=card><summary><h2 style=\"display:inline\">").append(esc(tr("Научна основа",
                    "Scientific basis"))).append("</h2> <span style=\"color:var(--m)\">· ").append(sc[0])
                    .append(esc(tr(" рецензирани научни публикации", " peer-reviewed publications")))
                    .append("</span></summary><ol style=\"color:var(--m);padding-left:20px\">");
            for (int i = 0; i < 4; i++) {
                h.append("<li>").append(esc(bg ? ScaleSources.HOW_BG[i] : ScaleSources.HOW_EN[i])).append("</li>");
            }
            h.append("</ol>");
            for (ScaleSources.Source x : ScaleSources.all()) {
                String col = hex(ScaleSources.tierColor(x.tier));
                h.append("<div class=src><b>").append(esc(bg ? x.topicBg : x.topicEn)).append("</b> <em style=\"color:")
                        .append(col).append(";border-color:").append(col).append("\">")
                        .append(esc(bg ? ScaleSources.tierBg(x.tier) : ScaleSources.tierEn(x.tier))).append("</em><p>")
                        .append(esc(bg ? x.useBg : x.useEn)).append("</p><i>").append(esc(x.cite)).append("</i>");
                String who = bg ? x.whoBg : x.whoEn;
                if (who.length() > 0) {
                    h.append("<small> · ").append(esc(who)).append("</small>");
                }
                if (x.doi.length() > 0) {
                    h.append(" <a href=\"https://doi.org/").append(esc(x.doi)).append("\">DOI ").append(esc(x.doi))
                            .append("</a>");
                }
                h.append("</div>");
            }
            h.append("<p style=\"color:var(--m)\">").append(esc(bg ? ScaleSources.LIMITS_BG : ScaleSources.LIMITS_EN))
                    .append("</p></details>");
            // the raw readings (impedances) of the last weigh-ins — to recompute or calibrate later; not shown
            h.append("<script type=\"application/json\" id=xems-raw>[");
            int from = Math.max(0, at - 9);
            for (int i = from; i <= at; i++) {
                JSONObject r = hist.optJSONObject(i);
                if (r == null) {
                    continue;
                }
                JSONObject o = new JSONObject();
                try {
                    o.put("t", r.optLong("t"));
                    o.put("w", r.optDouble("w"));
                    if (r.has("z20")) {
                        o.put("z20", r.optJSONArray("z20"));
                        o.put("z100", r.optJSONArray("z100"));
                    }
                    if (r.has("sfat")) {
                        o.put("sfat", r.optDouble("sfat"));
                    }
                    if (r.optInt("f1") == 1) {
                        o.put("f1", 1);
                    }
                    o.put("male", male).put("age", age).put("h", heightCm).put("v", r.optInt("v"));
                } catch (Exception ignored) {
                }
                h.append(i > from ? "," : "").append(o.toString().replace("</", "<\\/"));
            }
            h.append("]</script>");
        }
        h.append("<footer>XEMS · ").append(esc(tr("8-електроден биоимпедансен анализ · не е медицинска диагноза",
                "8-electrode bioimpedance analysis · not a medical diagnosis"))).append("</footer></main></body></html>");
        return h.toString();
    }

    /** Red, orange or amber: a value that needs attention (the page makes it loud). */
    static boolean warm(int c) {
        int r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, bl = c & 0xFF;
        return r > 200 && bl < 120 && g < 200;
    }

    /**
     * The page comes alive with CSS only (the server serves it with no script): the cards rise one after another, the
     * markers slide to their place, the composition fills, the values that need attention glow in their colour.
     */
    static final String MOTION = "@keyframes up{from{opacity:0;transform:translateY(14px)}to{opacity:1;transform:none}}"
            + "@keyframes slide{from{left:0}}@keyframes grow{from{transform:scaleX(0)}to{transform:none}}"
            + "@keyframes pop{0%{opacity:0;transform:scale(.7)}70%{transform:scale(1.06)}100%{opacity:1;transform:none}}"
            + "@keyframes glow{0%{box-shadow:0 0 0 0 var(--c)}70%,100%{box-shadow:0 0 0 9px transparent}}"
            + "main>*,.gg>.card,.tg>.tl{animation:up .55s cubic-bezier(.2,.8,.2,1) both}"
            + "main>:nth-child(2){animation-delay:.05s}main>:nth-child(3){animation-delay:.12s}main>:nth-child(4){animation-delay:.2s}"
            + ".tg>.tl:nth-child(2){animation-delay:.06s}.tg>.tl:nth-child(3){animation-delay:.12s}.tg>.tl:nth-child(4){animation-delay:.18s}"
            + ".tg>.tl:nth-child(n+5){animation-delay:.24s}"
            + ".solo{grid-column:1/-1}.age{display:inline-block;animation:pop .8s .25s both}"
            + ".bar em,.mn em{animation:slide 1.3s .35s cubic-bezier(.2,.8,.2,1) both}"
            + ".bar i{opacity:.28;transition:opacity .3s}.bar i.on{opacity:1}"
            + ".cb{transform-origin:left;animation:grow 1.1s .3s cubic-bezier(.2,.8,.2,1) both}"
            + ".nb.loud .bar em{animation:slide 1.3s .35s cubic-bezier(.2,.8,.2,1) both,glow 2.2s 1.7s infinite;background:var(--c)!important}"
            + ".nb.loud .nt b{font-size:18px}"
            + ".tl.loud{border-color:var(--c);animation:up .55s both,glow 2.4s 1s infinite}"
            + ".tl.loud .ts{display:inline-block;background:var(--c);color:#fff!important;border-radius:8px;padding:1px 7px;margin-top:2px}"
            + ".tl summary{position:relative}.tl summary:after{content:'i';position:absolute;bottom:-4px;right:-2px;width:16px;height:16px;"
            + "border-radius:50%;border:1px solid var(--m);color:var(--m);font:italic 700 10px/14px serif;text-align:center;opacity:.6}"
            + ".tl .mn{margin-right:22px}.tl[open] summary:after{content:'×';font:700 12px/14px system-ui}"
            + "@media (prefers-reduced-motion:reduce){*{animation:none!important}}";

    /** A tile's 5-segment norm with the marker (HTML). */
    static String mini(ScaleInsight.Norm n) {
        StringBuilder b = new StringBuilder("<div class=mn>");
        int now = n.sector();
        for (int i = 0; i < 5; i++) {
            b.append("<i style=\"background:").append(hex(n.colors[i])).append(i == now ? "" : ";opacity:.28")
                    .append("\"></i>");
        }
        if (now >= 0) {
            double[] e = n.edges;
            double cl = Math.max(e[0], Math.min(e[5], n.value));
            double pos = (now + (cl - e[now]) / Math.max(1e-9, e[now + 1] - e[now])) / 5 * 100;
            b.append("<em style=\"left:").append(String.format(Locale.US, "%.1f", pos)).append("%;background:")
                    .append(hex(n.colors[now])).append("\"></em>");
        }
        return b.append("</div>").toString();
    }

    static String zoneTd(double kg, double pct, int status) {
        return "<td>" + (Double.isNaN(kg) ? "—" : num(kg, 1) + esc(tr(" кг", " kg"))) + (Double.isNaN(pct) ? ""
                : " <span style=\"color:" + hex(ScaleDetail.statusColor(status)) + "\">" + Math.round(pct) + " %</span>")
                + "</td>";
    }

    static String signed(double v) {
        return Double.isNaN(v) ? "—" : (v >= 0 ? "+" : "−") + num(Math.abs(v), 1) + tr(" кг", " kg");
    }

    static String[] typeName(ScaleInsight.Body b) {
        switch (b.type) {
            case ScaleInsight.T_ATHLETIC:
                return new String[] {tr("Атлетично телосложение", "Athletic build"), "#22C55E"};
            case ScaleInsight.T_BALANCED:
                return new String[] {tr("Балансирано телосложение", "Balanced build"), "#22C55E"};
            case ScaleInsight.T_STRONG_FAT:
                return new String[] {tr("Мускулесто, с повишени мазнини", "Muscular, elevated fat"), "#F59E0B"};
            case ScaleInsight.T_FAT:
                return b.fatCls >= 3 ? new String[] {tr("Затлъстяване", "Obese"), "#EF4444"}
                        : new String[] {tr("Повишени мазнини", "Elevated fat"), "#F59E0B"};
            case ScaleInsight.T_FAT_LOW_MUSCLE:
                return new String[] {tr("Повишени мазнини, ниска мускулна маса", "Elevated fat, low muscle mass"), "#EF4444"};
            case ScaleInsight.T_LEAN_LOW_MUSCLE:
                return new String[] {tr("Слабо телосложение, ниска мускулна маса", "Slim, low muscle mass"), "#F59E0B"};
            case ScaleInsight.T_VERY_LEAN:
                return new String[] {tr("Много ниски мазнини", "Very low fat"), "#38BDF8"};
            default:
                return new String[] {"—", "#9CA3AF"};
        }
    }

    // ------------------------------------------------------------------ the share sheet

    static void send(Activity a, String name, String mime, byte[] bytes, String subject) {
        try {
            File dir = new File(a.getCacheDir(), "xems_share");
            if (!dir.isDirectory()) {
                dir.mkdirs();
            }
            File[] old = dir.listFiles();
            if (old != null) {
                for (File f : old) {
                    if (System.currentTimeMillis() - f.lastModified() > 86400000L) {
                        f.delete();
                    }
                }
            }
            File f = new File(dir, name);
            FileOutputStream out = new FileOutputStream(f);
            try {
                out.write(bytes);
            } finally {
                out.close();
            }
            android.net.Uri uri = android.support.v4.content.FileProvider.getUriForFile(a, a.getPackageName() + ".provider", f);
            android.content.Intent send = new android.content.Intent(android.content.Intent.ACTION_SEND);
            send.setType(mime);
            send.putExtra(android.content.Intent.EXTRA_STREAM, uri);
            send.putExtra(android.content.Intent.EXTRA_SUBJECT, subject);
            send.addFlags(android.content.Intent.FLAG_GRANT_READ_URI_PERMISSION);
            a.startActivity(android.content.Intent.createChooser(send, tr("Сподели", "Share")));
            WearableBleDiagLog.log("scale", "share " + name + " " + bytes.length + " B");
        } catch (Throwable t) {
            XemsGuard.report("ScaleShare.send", t);
        }
    }
}
