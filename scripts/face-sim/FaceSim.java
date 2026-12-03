import com.isaigu.gymapp.wearable.face.FaceArt;
import com.isaigu.gymapp.wearable.face.FaceProgram;
import com.isaigu.gymapp.wearable.face.MaskMap;

import java.io.File;
import java.io.FileOutputStream;
import java.util.List;
import java.util.Locale;

/**
 * Offline test of the face studio's pure parts (docs/xems-face.md): the drawing (FaceArt → SVG, so the picture is
 * looked at without a tablet), the anatomy distances it promises, the course and the timeline.
 * usage: java FaceSim <out dir>
 */
public class FaceSim {
    static int fails;

    static void check(boolean ok, String what) {
        if (!ok) {
            fails++;
            System.out.println("FAIL " + what);
        }
    }

    public static void main(String[] args) throws Exception {
        File out = new File(args.length > 0 ? args[0] : "face-sim-out");
        out.mkdirs();
        picture = args.length > 1 ? args[1] : null;
        anatomy();
        timeline();
        course();
        for (int id : FaceProgram.XEMS) {
            FaceProgram fp = FaceProgram.get(id);
            FaceArt.Scene s = scene(fp, true);
            s.nogo = true;
            svg(new File(out, "xems-" + id + "-place.svg"), s, true);
            s = scene(fp, true);
            s.outline = true;
            s.t = 0.3f;
            for (int site : fp.xemsSites()) {
                s.level[site] = 1f;
            }
            svg(new File(out, "xems-" + id + "-run.svg"), s, true);
        }
        for (int id : FaceProgram.BLUETENS) {
            FaceArt.Scene s = scene(FaceProgram.get(id), false);
            s.nogo = true;
            svg(new File(out, "blt-" + id + "-place.svg"), s, true);
        }
        mask(out);
        maskMap(out);
        if (fails > 0) {
            System.out.println("face sim FAILED: " + fails);
            System.exit(1);
        }
        System.out.println("face sim OK");
    }

    /**
     * What the picture promises (FaceArt.CM px = 1 cm): pads 2–3.5 cm apart on the muscle line, the upper one ≥ 2 cm
     * from the outer eye corner and outside the eye zone, clear of the nerve trunk (in projection — the side of the
     * face is foreshortened in a front view, so the real distance is larger), the chin pads ≥ 2 cm from the side of
     * the neck, the lower pad not on the lip.
     */
    static void anatomy() {
        float cm = FaceArt.CM;
        for (int site = 0; site < FaceArt.SITES; site++) {
            float[][] p = FaceArt.pads(site);
            float d = dist(p[0], p[1]) / cm;
            check(d >= 1.5f && d <= 3.6f, "site " + site + ": pads " + d + " cm apart");
            for (int k = 0; k < 2; k++) {
                for (int side = 0; side < 2; side++) {
                    float ex = Math.abs(p[k][0] - (side == 0 ? 2 * FaceArt.AXIS - FaceArt.EYE[0] : FaceArt.EYE[0])) / FaceArt.EYE_RX;
                    float ey = Math.abs(p[k][1] - FaceArt.EYE[1]) / FaceArt.EYE_RY;
                    check(ex * ex + ey * ey > 1, "site " + site + " pad " + k + " outside the eye zone");
                    float[] can = {side == 0 ? 2 * FaceArt.AXIS - FaceArt.CANTHUS[0] : FaceArt.CANTHUS[0], FaceArt.CANTHUS[1]};
                    check(dist(p[k], can) / cm >= 2.0f, "site " + site + " pad " + k + " ≥ 2 cm from the eye corner");
                    float[] tr = {side == 0 ? 2 * FaceArt.AXIS - FaceArt.TRUNK[0] : FaceArt.TRUNK[0], FaceArt.TRUNK[1]};
                    check(dist(p[k], tr) / cm >= 1.5f, "site " + site + " pad " + k + " clear of the nerve trunk " + dist(p[k], tr) / cm);
                    float[] nk = {side == 0 ? 2 * FaceArt.AXIS - FaceArt.NECK[0] : FaceArt.NECK[0], FaceArt.NECK[1]};
                    check(dist(p[k], nk) / cm >= 2.0f, "site " + site + " pad " + k + " ≥ 2 cm from the side of the neck");
                    for (float[] f : FaceArt.FORAMINA) {
                        float[] fo = {side == 0 ? 2 * FaceArt.AXIS - f[0] : f[0], f[1]};
                        check(dist(p[k], fo) / cm >= 1.5f, "site " + site + " pad " + k + " on a sensory nerve exit " + dist(p[k], fo) / cm);
                    }
                    float[] mo = {side == 0 ? 2 * FaceArt.AXIS - FaceArt.MOUTH[0] : FaceArt.MOUTH[0], FaceArt.MOUTH[1]};
                    check(site == FaceArt.CHIN || dist(p[k], mo) / cm >= 0.9f, "site " + site + " pad " + k + " not on the lip " + dist(p[k], mo) / cm);
                }
            }
        }
        // the sites a procedure uses together never overlap (the connector's 12 × 16 mm pads; Bluetens 16 × 19 mm)
        for (int id : FaceProgram.XEMS) {
            pads(FaceProgram.get(id).xemsSites(), true, "xems " + id);
            pads(FaceProgram.get(id).bluetensSites(), false, "bluetens " + id);
        }
        check((470 - FaceArt.pads(FaceArt.FOREHEAD)[0][1]) / cm >= 2.0f, "forehead pads 2 cm above the brows");
        float len = dist(FaceArt.ZM_O, FaceArt.ZM_I) / cm;
        check(len > 4.0f && len < 7.5f, "zygomaticus " + len + " cm");
    }

    static void pads(int[] sites, boolean small, String tag) {
        for (int a = 0; a < sites.length; a++) {
            for (int b = a; b < sites.length; b++) {
                for (int ka = 0; ka < 2; ka++) {
                    for (int kb = 0; kb < 2; kb++) {
                        if (a == b && ka >= kb) {
                            continue;
                        }
                        check(!overlap(corners(sites[a], ka, small), corners(sites[b], kb, small)),
                                tag + ": pads of sites " + sites[a] + "/" + ka + " and " + sites[b] + "/" + kb + " overlap");
                    }
                }
            }
        }
    }

    /** The Bluetens lift file read as a timeline: phases in order, holds ≈ 3 s, rests ≈ 6 s, the length exact. */
    static void timeline() {
        com.isaigu.gymapp.wearable.bluetens.BluetensLok lok =
                com.isaigu.gymapp.wearable.bluetens.BluetensPrograms.build(com.isaigu.gymapp.wearable.bluetens.BluetensPrograms.FACE, 10);
        com.isaigu.gymapp.wearable.face.FaceTimeline t = com.isaigu.gymapp.wearable.face.FaceTimeline.of(lok, 100);
        check(Math.abs(t.totalMs() - lok.ms()) < 2, "timeline length " + t.totalMs());
        int lastPhase = 0;
        boolean was = false;
        long since = 0;
        int holds = 0;
        for (long ms = 0; ms < t.totalMs(); ms += 50) {
            com.isaigu.gymapp.wearable.face.FaceTimeline.State st = t.at(ms);
            check(st.phase >= lastPhase, "phases go forward at " + ms);
            lastPhase = st.phase;
            check(!st.on || (st.level > 0 && st.level <= 1.0001f), "level " + st.level);
            check(!st.on || st.hz >= 20, "a hold under 20 Hz at " + ms);
            if (st.on != was) {
                long len = ms - since;
                if (was && st.phase == 1 && lastPhase == 1) {
                    holds++;
                    check(len >= 2800 && len <= 3300, "lift hold " + len + " ms");
                } else if (!was && st.phase == 1 && since > 0 && t.at(since).phase == 1) {
                    check(len >= 5800 && len <= 6200, "lift rest " + len + " ms");
                }
                was = st.on;
                since = ms;
            }
        }
        check(holds > 20, "lift holds " + holds);
        com.isaigu.gymapp.wearable.face.FaceTimeline.State c = com.isaigu.gymapp.wearable.face.FaceTimeline.cycle(1500, 3, 6, 500, 500, 70);
        check(c.on && c.level == 1f && c.leftMs == 1500, "suit cycle mid-hold");
        c = com.isaigu.gymapp.wearable.face.FaceTimeline.cycle(4000, 3, 6, 500, 500, 70);
        check(!c.on && c.leftMs == 5000, "suit cycle rest");
    }

    /** The lift course: 2 weeks × 3 then × 5 reaches the 56 planned; a 3-week break starts anew; never twice in 20 h. */
    static void course() {
        com.isaigu.gymapp.wearable.face.FaceProgram lift = com.isaigu.gymapp.wearable.face.FaceProgram.get(com.isaigu.gymapp.wearable.face.FaceProgram.LIFT);
        java.util.List<Long> t = new java.util.ArrayList<Long>();
        long day = com.isaigu.gymapp.wearable.face.FaceCourse.DAY;
        long now = 1_800_000_000_000L;
        for (int w = 0; w < 12; w++) {
            int per = w < 2 ? 3 : 5;
            for (int k = 0; k < per; k++) {
                t.add(now + w * 7 * day + k * (w < 2 ? 2 : 1) * day + 10 * 3600_000L);
            }
        }
        long end = t.get(t.size() - 1) + 3600_000L;
        com.isaigu.gymapp.wearable.face.FaceCourse.Stats st = com.isaigu.gymapp.wearable.face.FaceCourse.stats(t, lift, end);
        check(st.done == 56 && st.finished, "course " + st.done + " finished " + st.finished);
        check(st.nextMs - st.lastMs >= com.isaigu.gymapp.wearable.face.FaceCourse.MIN_GAP, "next ≥ 20 h later");
        java.util.List<Long> back = com.isaigu.gymapp.wearable.face.FaceCourse.decode(com.isaigu.gymapp.wearable.face.FaceCourse.encode(t));
        check(back.size() == t.size() && Math.abs(back.get(3) - t.get(3)) < 60000, "course round trip");
        st = com.isaigu.gymapp.wearable.face.FaceCourse.stats(t, lift, end + 30 * day);
        check(st.done == 0, "a break starts a new course");
        java.util.List<Long> one = new java.util.ArrayList<Long>();
        one.add(now);
        st = com.isaigu.gymapp.wearable.face.FaceCourse.stats(one, lift, now + 3600_000L);
        check(st.done == 1 && st.week == 1 && st.nextMs >= now + 2 * day - 4 * 3600_000L, "early weeks: every 2 days");
    }

    /**
     * Face Sculpt's light stage (docs/xems-face.md §15): the mask's LEDs sit inside its outline, never in the eye's
     * keep-out zone, the nose or the mouth, the chin pad shows under it; an SVG of the scene to look at.
     */
    /**
     * Stage B's map: for a hidden wiring (several plausible ones), answer the studio's questions as the multimeter
     * would — the nets found must be exactly the wiring's, in fewer tests than all pairs; pins, undo, save/load, the
     * channels and the plan follow.
     */
    static int lines(int[] wire) {
        int n = 0;
        for (int x : wire) {
            n = Math.max(n, x + 1);
        }
        return n;
    }

    static void maskMap(File out) throws Exception {
        int[][] wirings = {
                // a: 4 zones × 2 poles, both sides on the same lines (8 lines: zone z → lines 2z, 2z+1)
                {0, 1, 2, 3, 4, 5, 6, 7, 0, 1, 2, 3, 4, 5, 6, 7},
                // b: one channel for the whole mask (2 lines)
                {0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1},
                // c: a common return, one live line per zone, sides together (5 lines)
                {0, 4, 1, 4, 2, 4, 3, 4, 0, 4, 1, 4, 2, 4, 3, 4},
                // d: every electrode its own line (16 lines; each side its own)
                {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15},
                // e: left and right separate, 2 lines each
                {0, 1, 0, 1, 0, 1, 0, 1, 2, 3, 2, 3, 2, 3, 2, 3}};
        int[] wantCh = {4, 1, 4, 8, 2};
        int[] wantStage = {2, 1, 2, 2, 1};
        boolean[] wantJoined = {true, true, true, false, false};
        for (int w = 0; w < wirings.length; w++) {
            int[] wire = wirings[w];
            MaskMap m = new MaskMap();
            int guard = 0;
            int[] pr;
            while ((pr = m.pair()) != null && guard++ < 200) {
                m.answer(wire[pr[0]] == wire[pr[1]]);
            }
            check(m.pair() == null, "map " + w + ": the contacts end");
            check(m.tests() <= (lines(wire) == 16 ? 120 : 60), "map " + w + ": tests within bounds (" + m.tests() + ")");
            // the nets are the wiring's: same net ⇔ same line
            boolean same = true;
            for (int a = 0; a < 16; a++) {
                for (int b = 0; b < 16; b++) {
                    same &= (m.netOf(a) == m.netOf(b)) == (wire[a] == wire[b]);
                }
            }
            check(same, "map " + w + ": the nets match the wiring");
            int lines = 0;
            for (int x : wire) {
                lines = Math.max(lines, x + 1);
            }
            check(m.nets() == lines, "map " + w + ": " + lines + " lines found (" + m.nets() + ")");
            // pins: net g on pin g (USB-C A1…), the last one none
            int g;
            while ((g = m.pinAsk()) >= 0) {
                m.pin(g == m.nets() - 1 ? MaskMap.NO_PIN : g);
            }
            check(m.done(), "map " + w + ": done after the pins");
            check(m.pinOf(0) == 0 && m.pinOf(m.nets() - 1) == MaskMap.NO_PIN, "map " + w + ": pins kept");
            check(m.channels().size() == wantCh[w], "map " + w + ": " + wantCh[w] + " channels (" + m.channels().size() + ")");
            check(m.stage() == wantStage[w], "map " + w + ": stage " + wantStage[w] + " (" + m.stage() + ")");
            check(m.sidesJoined() == wantJoined[w], "map " + w + ": sides joined = " + wantJoined[w]);
            check(m.plan(true).startsWith(wantStage[w] == 1 ? "Етап B" : "Етап C"), "map " + w + ": the plan says the stage");
            // saved and loaded: the same map
            MaskMap back = MaskMap.load(m.save());
            check(back.done() && back.report(true).equals(m.report(true)), "map " + w + ": save → load keeps it");
            // undo walks back exactly one answer
            String before = m.report(true);
            m.pin(0);                                                       // done: no question, ignored
            check(m.report(true).equals(before), "map " + w + ": an answer after the end changes nothing");
            m.undo();
            check(m.pinAsk() == m.nets() - 1, "map " + w + ": undo reopens the last pin");
            m.pin(MaskMap.NO_PIN);
            check(m.report(true).equals(before), "map " + w + ": undo + the same answer = the same map");
            if (w == 0) {
                System.out.println("  mask map a: " + m.tests() + " tests\n" + m.report(true).replace("\n", "\n    ") + "\n  " + m.plan(true));
            }
        }
        // a shorted zone (both of its electrodes on one line) gives no channel; nothing at all → stage 0
        MaskMap m = new MaskMap();
        int[] pr;
        while ((pr = m.pair()) != null) {
            m.answer(true);
        }
        check(m.nets() == 1 && m.tests() == 15 && m.stage() == 0, "map: all shorted → 1 line, 15 tests, no stage");
        check(MaskMap.load("garbage").pair() != null && MaskMap.load(null).pair() != null, "map: a bad save → a fresh map");
        // the picture: the two probed contacts glow with their numbers; unknown ones faint
        FaceArt.Scene s = new FaceArt.Scene();
        s.light = 0.5f;
        s.muscle = false;
        s.pads = false;
        s.maskMark = new int[]{2, 10};
        s.maskKnown = new boolean[16];
        s.maskKnown[0] = s.maskKnown[1] = s.maskKnown[8] = true;
        int labels = 0;
        for (FaceArt.Prim p : FaceArt.compose(s)) {
            if (p.role == FaceArt.LABEL) {
                labels++;
                float[] c = FaceArt.maskContact(Integer.parseInt(p.text) - 1);
                check(Math.abs(c[0] - p.x) < 1 && Math.abs(c[1] - p.y) < 1, "map picture: label " + p.text + " on its contact");
            }
        }
        check(labels == 2, "map picture: two numbered contacts (" + labels + ")");
        svg(new File(out, "mask-map.svg"), s, true);
    }

    static void mask(File out) throws Exception {
        FaceArt.Scene s = scene(FaceProgram.get(FaceProgram.SCULPT), false);
        s.light = 1f;
        s.outline = true;
        s.t = 0.4f;
        s.level[FaceArt.CHIN] = 1f;
        java.util.List<FaceArt.Prim> prims = FaceArt.compose(s);
        int leds = 0;
        for (FaceArt.Prim p : prims) {
            if (p.role != FaceArt.LIGHT || !p.fill || p.path.length != 32) {
                continue;
            }
            leds++;
            float x = (p.path[1] + p.path[13]) / 2, y = p.path[2];               // circle(): M at the right, C … left
            float ex = (Math.abs(x - FaceArt.AXIS) - Math.abs(FaceArt.EYE[0] - FaceArt.AXIS)) / (FaceArt.EYE_RX - 2 * FaceArt.CM + 10);
            float ey = (y - FaceArt.EYE[1]) / (FaceArt.EYE_RY - 2 * FaceArt.CM + 30);
            check(ex * ex + ey * ey > 1f, "mask LED over the eye at " + x + "," + y);
            check(!FaceArt.openingAt(x, y), "mask LED in an opening at " + x + "," + y);
        }
        check(leds > 60, "mask: the LEDs are drawn (" + leds + ")");
        // the 16 EMS electrodes (Silk'n: 16, both sides; zones eye · cheekbone · masseter · mouth corner; no forehead)
        check(FaceArt.MASK_EMS_PTS.length * 2 == 16 && FaceArt.MASK_EMS_ZONE.length == FaceArt.MASK_EMS_PTS.length,
                "mask: 16 electrodes, 8 a side");
        int[] perZone = new int[FaceArt.MASK_ZONES];
        for (int i = 0; i < FaceArt.MASK_EMS_PTS.length; i++) {
            float[] e = FaceArt.MASK_EMS_PTS[i];
            perZone[FaceArt.MASK_EMS_ZONE[i]]++;
            check(FaceArt.inMask(e[0], e[1], 0.97f), "mask electrode inside the mask " + e[0] + "," + e[1]);
            check(e[0] > FaceArt.AXIS, "mask electrode on the person's left half (mirrored for the right)");
            check(!FaceArt.openingAt(e[0], e[1]), "mask electrode not over an opening " + e[0] + "," + e[1]);
            check(e[1] > FaceArt.EYE[1] - 2 * FaceArt.CM, "mask electrode not on the forehead " + e[1]);
        }
        for (int z = 0; z < FaceArt.MASK_ZONES; z++) {
            check(perZone[z] == 2, "mask zone " + z + ": one pair a side");
        }
        int rings = 0;
        for (FaceArt.Prim p : prims) {
            if (p.role == FaceArt.MASK_EMS) {
                rings++;
            }
            if (p.role == FaceArt.LIGHT && p.fill && p.path.length == 32) {
                float x = (p.path[1] + p.path[13]) / 2, y = p.path[2];
                check(!FaceArt.nearMaskEms(x, y, 20f), "mask: an LED drawn on an electrode " + x + "," + y);
            }
        }
        check(rings == 16, "mask: 16 rings drawn (" + rings + ")");
        check(FaceArt.maskZoneAt(0) == 0 && FaceArt.maskZoneAt(3200) == -1 && FaceArt.maskZoneAt(3600) == 1
                && FaceArt.maskZoneAt(4 * 3500 + 100) == 0, "mask: zones 3 s each, 0.5 s off, in turn");
        s.light = 0f;
        int none = 0;
        for (FaceArt.Prim p : FaceArt.compose(s)) {
            none += p.role == FaceArt.LIGHT ? 1 : 0;
        }
        check(none == 0, "mask: no light outside its stage");
        s.light = 1f;
        s.maskZone = 2;
        svg(new File(out, "sculpt-light.svg"), s, true);
    }

    /** The scene of a procedure: its sites on, labelled F1… (XEMS) or 1… (Bluetens devices). */
    static FaceArt.Scene scene(FaceProgram p, boolean xems) {
        FaceArt.Scene s = new FaceArt.Scene();
        s.small = xems;
        s.drain = p.id == FaceProgram.DRAIN;
        s.sensory = p.sensory;
        int[] sites = xems ? p.xemsSites() : p.bluetensSites();
        for (int k = 0; k < sites.length; k++) {
            s.on[sites[k]] = true;
            s.label[sites[k]] = xems ? "F" + (sites[k] + 1) : String.valueOf(k + 1);
        }
        return s;
    }

    /** The four corners of a pad (picture px). */
    static float[][] corners(int site, int k, boolean small) {
        float[] c = FaceArt.pads(site)[k];
        double a = Math.toRadians(FaceArt.padAngle(site));
        float ux = (float) Math.cos(a), uy = (float) Math.sin(a);
        float hh = FaceArt.padHh(small), hw = FaceArt.padHw(small);
        float[][] q = new float[4][];
        int n = 0;
        for (int sx = -1; sx <= 1; sx += 2) {
            for (int sy = -1; sy <= 1; sy += 2) {
                q[n++] = new float[] {c[0] + ux * hh * sx - uy * hw * sy, c[1] + uy * hh * sx + ux * hw * sy};
            }
        }
        return q;
    }

    /** Separating-axis test of two rectangles given by their corners. */
    static boolean overlap(float[][] a, float[][] b) {
        float[][][] polys = {a, b};
        for (float[][] poly : polys) {
            float[][] axes = {{poly[1][0] - poly[0][0], poly[1][1] - poly[0][1]}, {poly[2][0] - poly[0][0], poly[2][1] - poly[0][1]}};
            for (float[] ax : axes) {
                float amin = Float.MAX_VALUE, amax = -Float.MAX_VALUE, bmin = Float.MAX_VALUE, bmax = -Float.MAX_VALUE;
                for (float[] v : a) {
                    float d = v[0] * ax[0] + v[1] * ax[1];
                    amin = Math.min(amin, d);
                    amax = Math.max(amax, d);
                }
                for (float[] v : b) {
                    float d = v[0] * ax[0] + v[1] * ax[1];
                    bmin = Math.min(bmin, d);
                    bmax = Math.max(bmax, d);
                }
                if (amax < bmin || bmax < amin) {
                    return false;
                }
            }
        }
        return true;
    }

    static float dist(float[] a, float[] b) {
        float dx = a[0] - b[0];
        float dy = a[1] - b[1];
        return (float) Math.sqrt(dx * dx + dy * dy);
    }

    // ---------------------------------------------------------------- SVG (the same roles FaceView paints)

    static String picture;

    static void svg(File f, FaceArt.Scene s, boolean dark) throws Exception {
        String accent = "#5eeaff";
        String rose = "#ff6f91";
        String danger = "#ff5a5a";
        StringBuilder o = new StringBuilder();
        o.append("<svg xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' viewBox='0 0 ")
                .append(FaceArt.W).append(' ').append(FaceArt.H).append("' width='600' height='656'>");
        o.append("<defs><filter id='glow'><feGaussianBlur stdDeviation='14'/></filter></defs>");
        if (picture != null) {
            o.append("<image href='").append(picture).append("' x='0' y='0' width='").append(FaceArt.W).append("' height='")
                    .append(FaceArt.H).append("'/>");
        } else {
            o.append("<rect width='100%' height='100%' fill='#06121e'/>");
        }
        for (FaceArt.Prim p : FaceArt.compose(s)) {
            if (p.text != null) {
                o.append(String.format(Locale.US, "<text x='%.1f' y='%.1f' font-size='38' font-family='sans-serif' font-weight='700' "
                        + "text-anchor='middle' dominant-baseline='central' fill='#04222c' opacity='%.2f'>%s</text>", p.x, p.y, p.alpha, p.text));
                continue;
            }
            String fill = "none";
            String stroke = "none";
            float w = 4f * p.width;
            float op = p.alpha;
            String extra = "";
            switch (p.role) {
                case FaceArt.MUSCLE: fill = rose; op *= 0.9f; break;
                case FaceArt.FIBRE: stroke = "#ffe1e8"; w = 2.4f * p.width; break;
                case FaceArt.GLOW: fill = rose; op *= 0.8f; extra = " filter='url(#glow)'"; break;
                case FaceArt.NOGO: stroke = danger; w = 3.4f * p.width; break;
                case FaceArt.PAD: fill = accent; op *= 0.55f; break;
                case FaceArt.PAD_LINE: stroke = "#e8fbff"; w = 3f; break;
                case FaceArt.ARROW: stroke = accent; w = 5f; break;
                case FaceArt.SPARK: fill = "#ffffff"; break;
                case FaceArt.RIPPLE: stroke = accent; w = 3f; break;
                case FaceArt.FLOW: stroke = accent; fill = accent; w = 3f; break;
                case FaceArt.MASK_EMS: stroke = "#e9eef2"; w = 3.2f * p.width; break;
                case FaceArt.LIGHT: if (p.fill) { fill = "#ff3b4e"; } else { stroke = "#ff8a95"; w = 3f * p.width; } break;
                case FaceArt.CORNER: fill = "#ffffff"; extra = " filter='url(#glow)'"; break;
                default: stroke = "#ffffff"; break;
            }
            String dash = p.dashed ? " stroke-dasharray='14 10'" : "";
            o.append(String.format(Locale.US, "<path d='%s' fill='%s' stroke='%s' stroke-width='%.1f' stroke-linecap='round' "
                    + "stroke-linejoin='round' opacity='%.2f'%s%s/>", path(p.path), fill, stroke, w, Math.max(0, Math.min(1, op)), dash, extra));
        }
        o.append("</svg>");
        FileOutputStream fo = new FileOutputStream(f);
        fo.write(o.toString().getBytes("UTF-8"));
        fo.close();
    }

    static String path(float[] p) {
        StringBuilder b = new StringBuilder();
        int i = 0;
        while (i < p.length) {
            float op = p[i];
            if (op == FaceArt.M || op == FaceArt.L) {
                b.append(op == FaceArt.M ? "M" : "L").append(String.format(Locale.US, "%.1f %.1f ", p[i + 1], p[i + 2]));
                i += 3;
            } else if (op == FaceArt.C) {
                b.append(String.format(Locale.US, "C%.1f %.1f %.1f %.1f %.1f %.1f ", p[i + 1], p[i + 2], p[i + 3], p[i + 4], p[i + 5], p[i + 6]));
                i += 7;
            } else {
                b.append("Z ");
                i += 1;
            }
        }
        return b.toString();
    }
}
