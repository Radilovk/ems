package com.isaigu.gymapp.wearable.face;

import java.util.ArrayList;
import java.util.List;

/**
 * The Silk'n mask's wiring, found with a multimeter (Face Sculpt stage B — docs/xems-face.md §17) — pure Java.
 * <p>
 * The studio asks one pair of contacts at a time ("put the probes on 3 and 11 — does it beep?"); every answer joins
 * two contacts into one net or keeps them apart, and a contact is only ever compared with one contact of each net
 * found so far (connection is transitive), so 16 contacts take far fewer than the 120 pairs. Then, per net, which pin
 * of the mask's plug it reaches. From the nets the plan follows: the mask's own pairs (the two electrodes of a zone)
 * give the channels an outside generator can drive; ≤ 3 channels → stage B (one Bluetens each through the adapter),
 * more → stage C (the XEMS face connector, 10 channels).
 * <p>
 * Contacts: 0–7 the person's left side, 8–15 the right, each in {@link FaceArt#MASK_EMS_PTS} order; shown as 1–16.
 * The whole state is the list of answers (replayed), so "back" is exact and the map is saved as one short string.
 */
public final class MaskMap {
    public static final int N = 16;
    public static final int PLUG_USBC = 0, PLUG_MICRO = 1;
    /** Pin answer: the net reaches no pin (or none was found). */
    public static final int NO_PIN = -1;

    private int plug = PLUG_USBC;
    private final List<Integer> events = new ArrayList<Integer>();

    // replayed state
    private final int[] net = new int[N];
    private final int[] first = new int[N];
    private int nets;
    private int cur;
    private int[] order = new int[0];
    private int cand;
    private int tests;
    private final int[] pin = new int[N];
    private int pinNet;

    public MaskMap() {
        replay();
    }

    // ---------------------------------------------------------------- the questions

    /** The pair to test now ({contact, contact}), or null when every contact has its net. */
    public int[] pair() {
        if (cur >= N) {
            return null;
        }
        return new int[]{cur, first[order[cand]]};
    }

    /** The net whose plug pin is asked now, or −1 when all are known (or the contacts are not done yet). */
    public int pinAsk() {
        return cur >= N && pinNet < nets ? pinNet : -1;
    }

    public boolean done() {
        return cur >= N && pinNet >= nets;
    }

    /** One beep / silence for {@link #pair()}. */
    public void answer(boolean beep) {
        if (cur < N) {
            events.add(beep ? 1 : 0);
            apply(beep ? 1 : 0);
        }
    }

    /** The plug pin of {@link #pinAsk()} ({@link #NO_PIN} = none). */
    public void pin(int p) {
        if (pinAsk() >= 0) {
            events.add(100 + p);
            apply(100 + p);
        }
    }

    /** Back one answer. */
    public boolean undo() {
        if (events.isEmpty()) {
            return false;
        }
        events.remove(events.size() - 1);
        replay();
        return true;
    }

    public void reset() {
        events.clear();
        replay();
    }

    public void setPlug(int p) {
        plug = p == PLUG_MICRO ? PLUG_MICRO : PLUG_USBC;
    }

    public int plug() {
        return plug;
    }

    public boolean started() {
        return !events.isEmpty();
    }

    // ---------------------------------------------------------------- the machine

    private void replay() {
        for (int i = 0; i < N; i++) {
            net[i] = -1;
            first[i] = -1;
            pin[i] = -2;
        }
        net[0] = 0;
        first[0] = 0;
        nets = 1;
        cur = 1;
        tests = 0;
        pinNet = 0;
        order();
        for (int e : events) {
            apply(e);
        }
    }

    private void apply(int e) {
        if (e >= 100 + NO_PIN) {                               // a pin answer (NO_PIN → 99)
            if (pinAsk() >= 0) {
                pin[pinNet] = e - 100;
                pinNet++;
            }
            return;
        }
        if (cur >= N) {
            return;
        }
        tests++;
        if (e == 1) {
            net[cur] = order[cand];
            next();
            return;
        }
        cand++;
        if (cand >= order.length) {
            net[cur] = nets;            // apart from every net found so far: a new one
            first[nets] = cur;
            nets++;
            next();
        }
    }

    private void next() {
        cur++;
        order();
    }

    /**
     * The nets to compare {@link #cur} with, likeliest first: its mirror on the other side (Silk'n drives both sides
     * the same), then the nets of its own side, then the rest. Only the number of beeps changes, never the result.
     */
    private void order() {
        cand = 0;
        if (cur >= N) {
            order = new int[0];
            return;
        }
        int[] o = new int[nets];
        boolean[] used = new boolean[nets];
        int k = 0;
        int mirror = cur < 8 ? cur + 8 : cur - 8;
        if (net[mirror] >= 0) {
            o[k++] = net[mirror];
            used[net[mirror]] = true;
        }
        for (int pass = 0; pass < 2; pass++) {
            for (int g = 0; g < nets; g++) {
                if (used[g]) {
                    continue;
                }
                boolean same = (first[g] < 8) == (cur < 8);
                if ((pass == 0) == same) {
                    o[k++] = g;
                    used[g] = true;
                }
            }
        }
        order = o;
    }

    // ---------------------------------------------------------------- the result

    public int nets() {
        return nets;
    }

    /** The net of a contact (−1 = not known yet). */
    public int netOf(int contact) {
        return net[contact];
    }

    /** The plug pin of a net: index into {@link #pins()}, {@link #NO_PIN}, or −2 not asked yet. */
    public int pinOf(int n) {
        return pin[n];
    }

    public int tests() {
        return tests;
    }

    /** Contacts known so far (for the progress bar). */
    public int known() {
        return Math.min(cur, N);
    }

    /** The plug's pins, as printed on a breakout board. */
    public String[] pins() {
        if (plug == PLUG_MICRO) {
            return new String[]{"VBUS", "D−", "D+", "ID", "GND"};
        }
        String[] p = new String[24];
        for (int i = 0; i < 12; i++) {
            p[i] = "A" + (i + 1);
            p[12 + i] = "B" + (i + 1);
        }
        return p;
    }

    /** The zone of a contact: 0 eye · 1 cheekbone · 2 masseter · 3 mouth corner. */
    public static int zoneOf(int contact) {
        return FaceArt.MASK_EMS_ZONE[contact % 8];
    }

    /** Both sides in one net somewhere: the two sides cannot be driven apart. */
    public boolean sidesJoined() {
        for (int c = 0; c < 8; c++) {
            for (int d = 8; d < N; d++) {
                if (net[c] >= 0 && net[c] == net[d]) {
                    return true;
                }
            }
        }
        return false;
    }

    /**
     * The channels an outside generator can drive: one per distinct pair of nets that a zone's two electrodes sit on
     * ({net a, net b}, a &lt; b). A zone whose electrodes share a net cannot be driven (they are shorted).
     */
    public List<int[]> channels() {
        List<int[]> out = new ArrayList<int[]>();
        if (cur < N) {
            return out;
        }
        for (int c = 0; c < N; c += 2) {
            int a = net[c];
            int b = net[c + 1];
            if (a == b) {
                continue;
            }
            int lo = Math.min(a, b);
            int hi = Math.max(a, b);
            boolean seen = false;
            for (int[] ch : out) {
                seen |= ch[0] == lo && ch[1] == hi;
            }
            if (!seen) {
                out.add(new int[]{lo, hi});
            }
        }
        return out;
    }

    /** Zones (both sides) a channel reaches: "ляво око, дясно око". */
    public String channelZones(int[] ch, boolean bg) {
        StringBuilder sb = new StringBuilder();
        for (int c = 0; c < N; c += 2) {
            int lo = Math.min(net[c], net[c + 1]);
            int hi = Math.max(net[c], net[c + 1]);
            if (lo == ch[0] && hi == ch[1]) {
                if (sb.length() > 0) {
                    sb.append(", ");
                }
                sb.append(where(c, bg));
            }
        }
        return sb.toString();
    }

    /** "лява скула", "ляв ъгъл на устата" — the side agreed with the zone's word. */
    public static String where(int c, boolean bg) {
        boolean left = c < 8;
        int z = zoneOf(c);
        if (!bg) {
            return (left ? "left " : "right ") + zoneName(z, false);
        }
        String side = z == 0 ? (left ? "ляво" : "дясно") : z == 1 ? (left ? "лява" : "дясна") : (left ? "ляв" : "десен");
        return side + " " + zoneName(z, true);
    }

    public static String zoneName(int z, boolean bg) {
        switch (z) {
            case 0: return bg ? "око" : "eye";
            case 1: return bg ? "скула" : "cheekbone";
            case 2: return bg ? "дъвкателен мускул" : "masseter";
            default: return bg ? "ъгъл на устата" : "mouth corner";
        }
    }

    /** 0 = no channel (check again), 1 = stage B (≤ 3 Bluetens), 2 = stage C (the XEMS face connector). */
    public int stage() {
        int n = channels().size();
        return n == 0 ? 0 : n <= 3 ? 1 : 2;
    }

    /** The plan in two lines, for the result card and the handbook. */
    public String plan(boolean bg) {
        List<int[]> ch = channels();
        int n = ch.size();
        if (cur < N) {
            return "";
        }
        if (n == 0) {
            return bg ? "Няма двойка контакти на отделни линии — провери сондите и мини картата отново."
                    : "No pair of contacts on separate lines — check the probes and map again.";
        }
        String sides = sidesJoined()
                ? (bg ? "Двете страни са на общи линии — вървят заедно." : "Both sides share lines — they run together.")
                : (bg ? "Лявата и дясната страна са отделни — силата се настройва за всяка." : "Left and right are separate — each side its own strength.");
        if (n <= 3) {
            return (bg ? "Етап B: " + n + (n == 1 ? " Bluetens" : " Bluetens-а") + " през преходника, по един на канал. "
                    : "Stage B: " + n + " Bluetens through the adapter, one per channel. ") + sides;
        }
        return (bg ? "Етап C: " + n + " канала — буксата за лице на костюма XEMS (до 10). Bluetens стигат за 3 от тях. "
                : "Stage C: " + n + " channels — the XEMS suit's face connector (up to 10). Bluetens cover 3 of them. ") + sides;
    }

    /** The full map as text (nets with contacts and pins, channels) — for the result card and to send. */
    public String report(boolean bg) {
        StringBuilder sb = new StringBuilder();
        String[] pins = pins();
        for (int g = 0; g < nets; g++) {
            sb.append(bg ? "Линия " : "Line ").append(g + 1).append(": ");
            boolean firstC = true;
            for (int c = 0; c < N; c++) {
                if (net[c] == g) {
                    sb.append(firstC ? "" : ", ").append(c + 1);
                    firstC = false;
                }
            }
            int p = pin[g];
            sb.append("  →  ").append(p >= 0 && p < pins.length ? pins[p] : p == NO_PIN ? (bg ? "без пин" : "no pin") : "?");
            sb.append('\n');
        }
        List<int[]> ch = channels();
        for (int i = 0; i < ch.size(); i++) {
            sb.append(bg ? "Канал " : "Channel ").append(i + 1).append(": ")
                    .append(bg ? "линия " : "line ").append(ch.get(i)[0] + 1).append(" ↔ ").append(ch.get(i)[1] + 1)
                    .append("  (").append(channelZones(ch.get(i), bg)).append(")\n");
        }
        return sb.toString().trim();
    }

    // ---------------------------------------------------------------- saved

    /** "1;0;1,0,0,1,…,105" — version, plug, the answers. */
    public String save() {
        StringBuilder sb = new StringBuilder("1;").append(plug).append(';');
        for (int i = 0; i < events.size(); i++) {
            sb.append(i == 0 ? "" : ",").append(events.get(i));
        }
        return sb.toString();
    }

    public static MaskMap load(String s) {
        MaskMap m = new MaskMap();
        if (s == null) {
            return m;
        }
        try {
            String[] p = s.split(";", -1);
            if (p.length < 3 || !"1".equals(p[0])) {
                return m;
            }
            m.setPlug(Integer.parseInt(p[1]));
            if (p[2].length() > 0) {
                for (String e : p[2].split(",")) {
                    m.events.add(Integer.parseInt(e.trim()));
                }
            }
            m.replay();
        } catch (RuntimeException e) {
            return new MaskMap();
        }
        return m;
    }
}
