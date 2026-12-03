package com.isaigu.gymapp.wearable.bluetens;

import com.isaigu.gymapp.wearable.face.FaceArt;
import com.isaigu.gymapp.wearable.face.FaceDevice;
import com.isaigu.gymapp.wearable.face.FaceProgram;
import com.isaigu.gymapp.wearable.face.FaceTimeline;

/**
 * The Bluetens pads as a face device (docs/xems-face.md §9): up to three devices, each on its own site of the
 * procedure ({@link FaceProgram#bluetensSites}, in the order they connected), each with its own file and strength —
 * separate batteries, so nothing flows between them. The studio's picture follows every device's own file
 * ({@link FaceTimeline#of}). The page ({@link BluetensScreen.Page}) keeps the links; this only drives it.
 */
public final class BluetensFace implements FaceDevice {
    private final BluetensScreen.Page page;
    private final FaceTimeline[] timeline = new FaceTimeline[BluetensScreen.MAX_PADS];
    private int program = FaceProgram.LIFT;
    private boolean begun;
    private boolean ended;
    private long endedAt;
    /** The width chosen in the studio (0 = each file's own) and which of two file names runs (a swap needs a new one). */
    private int widthUs;
    private boolean altName;
    private int minutes = 10;
    /**
     * Face Sculpt keeps its own clock (docs/xems-face.md §15): the cheek pads end at minute 15 while the mask works on,
     * so "the pads stopped" is not "the procedure ended". {@code sculptAt} = its start, {@code stopped} = ■ pressed.
     */
    private long sculptAt;
    private boolean stopped;

    BluetensFace(BluetensScreen.Page page) {
        this.page = page;
    }

    /** The file a device runs (BluetensPrograms.faceFile — one place, also exported for XBody). */
    static int padProgram(int program, int site, int devices) {
        return BluetensPrograms.faceFile(program, site, devices);
    }

    /** The widest pulse of a file (its "full" level on the picture). */
    static int fullUs(int file) {
        switch (file) {
            case BluetensPrograms.CHIN: return BluetensPrograms.CHIN_US;
            case BluetensPrograms.FACE_RELAX: return BluetensPrograms.RELAX_US;
            case BluetensPrograms.JAW: return BluetensPrograms.JAW_US;
            case BluetensPrograms.AUSSIE: return BluetensPrograms.AUSSIE_US * BluetensPrograms.AUSSIE_MS_MAX;
            default: return BluetensPrograms.FACE_US;
        }
    }

    /** Is this page program one of the face ones (they live in the studio, not in the list). */
    static boolean isFace(int p) {
        return p == BluetensPrograms.FACE || p == BluetensPrograms.FACE_TONE || p == BluetensPrograms.CHIN
                || p == BluetensPrograms.FACE_DRAIN || p == BluetensPrograms.FACE_DRAIN_B
                || p == BluetensPrograms.FACE_RELAX || p == BluetensPrograms.JAW || p == BluetensPrograms.AUSSIE
                || p == BluetensPrograms.SCULPT_CHEEK || p == BluetensPrograms.SCULPT_CHEEK_B || p == BluetensPrograms.SCULPT_CHIN;
    }

    public int kind() {
        return BLUETENS;
    }

    public int[] programs() {
        return FaceProgram.BLUETENS;
    }

    public String courseKey() {
        return "bt";
    }

    public String clientName() {
        return "";
    }

    private int ready() {
        int k = 0;
        for (BluetensScreen.Pad p : page.pads) {
            if (p.link.state == BluetensLink.READY) {
                k++;
            }
        }
        return k;
    }

    private BluetensScreen.Pad pad(int ch) {
        int k = 0;
        for (BluetensScreen.Pad p : page.pads) {
            if (p.link.state == BluetensLink.READY) {
                if (k == ch) {
                    return p;
                }
                k++;
            }
        }
        return null;
    }

    private int[] sites() {
        return FaceProgram.get(program).bluetensSites();
    }

    public int channels() {
        return Math.min(sites().length, ready());
    }

    public int siteOf(int ch) {
        int[] s = sites();
        return s[Math.max(0, Math.min(s.length - 1, ch))];
    }

    public String socket(int ch) {
        return String.valueOf(ch + 1);
    }

    public String channelName(int ch, boolean bg) {
        return FaceProgram.siteName(siteOf(ch), bg);
    }

    public boolean hasMaster() {
        return false;
    }

    /** The studio picked another procedure (before the strength step). */
    public void select(int program) {
        this.program = program;
    }

    public String notReady(int program, boolean bg) {
        this.program = program;
        int k = ready();
        int need = sites().length;
        if (k == 0) {
            return bg ? "Включи устройство Bluetens — то се свързва само" : "Switch on a Bluetens pad — it connects by itself";
        }
        if (k < need) {
            return bg ? "Свързани " + k + " от " + need + " устройства: ще работят първите места. За всички — включи още."
                    : k + " of " + need + " pads connected: the first sites work. For all — switch on more.";
        }
        return null;
    }

    public int strength(int ch) {
        BluetensScreen.Pad p = pad(ch);
        return p != null && p.link.shell.running ? p.link.shell.strength : 0;
    }

    public int maxStrength() {
        return BluetensShell.MAX_STRENGTH;
    }

    public int battery(int ch) {
        BluetensScreen.Pad p = pad(ch);
        return p != null ? p.link.shell.batteryPct() : -1;
    }

    public void step(int ch, int dir) {
        BluetensScreen.Pad p = pad(ch);
        if (p != null) {
            page.step(p, dir);
        }
    }

    public String prepare(int program, int minutes, boolean bg) {
        this.program = program;
        this.minutes = minutes;
        widthUs = 0;
        int n = channels();
        if (n == 0) {
            return notReady(program, bg);
        }
        if (page.running) {
            // the page's start toggles: a running program must end first (the pads confirm it)
            page.stopAll();
            return bg ? "На устройството вървеше друга програма — спряна е. Натисни „Назад“ и пак „към силата“."
                    : "Another program was running on the pad — it is stopped. Tap Back, then to the strength again.";
        }
        page.mine = false;
        page.live = false;
        page.libTab = false;
        int first = padProgram(program, siteOf(0), n);
        page.program = first;
        page.minutes = minutes;
        page.prefs.edit().putInt("program", page.program).putInt("minutes", minutes).putBoolean("mine", false)
                .putBoolean("live", false).putBoolean("lib", false).apply();
        begun = false;
        ended = false;
        stopped = false;
        sculptAt = 0;
        long longest = 0;
        // each device its own file, on its own site
        for (int ch = 0; ch < n; ch++) {
            BluetensScreen.Pad pad = pad(ch);
            int file = padProgram(program, siteOf(ch), n);
            BluetensLok l = BluetensPrograms.build(file, minutes);
            timeline[ch] = timelineOf(l, file, fullUs(file));
            longest = Math.max(longest, (long) l.ms());
            if (pad != null) {
                pad.link.shell.start(BluetensPrograms.fileName(file, minutes), BluetensShell.ascii(l.build()));
            }
        }
        for (int ch = n; ch < timeline.length; ch++) {
            timeline[ch] = null;
        }
        page.lengthMs = longest;
        page.finished = false;
        page.render();
        return null;
    }

    private boolean sculpt() {
        return program == FaceProgram.SCULPT;
    }

    /** The timeline of a file: Face Sculpt's are cut into its stages by time. */
    private static FaceTimeline timelineOf(BluetensLok l, int file, int full) {
        boolean sc = file == BluetensPrograms.SCULPT_CHEEK || file == BluetensPrograms.SCULPT_CHEEK_B
                || file == BluetensPrograms.SCULPT_CHIN;
        return FaceTimeline.of(l, full, sc ? FaceProgram.SCULPT_STAGES : null);
    }

    private boolean carrier() {
        return FaceProgram.get(program).carrier();
    }

    /** The pulse, µs — or, for the Aussie current, the burst, µs (2000–4000). */
    public int width() {
        if (carrier()) {
            return widthUs > 0 ? widthUs : BluetensPrograms.AUSSIE_MS_MAX * 1000;
        }
        return widthUs > 0 ? widthUs : fullUs(padProgram(program, siteOf(0), Math.max(1, channels())));
    }

    /**
     * A new width on every device before the start (the warm-up, where the comfortable one is found): each file is
     * rebuilt at that width and swapped in — the pad keeps its strength and begins the file again.
     */
    public void setWidth(int us) {
        int n = channels();
        if (begun || !page.running || n == 0) {
            return;
        }
        widthUs = Math.max(widthMin(), Math.min(widthMax(), us));
        altName = !altName;
        for (int ch = 0; ch < n; ch++) {
            BluetensScreen.Pad pad = pad(ch);
            int file = padProgram(program, siteOf(ch), n);
            BluetensLok l;
            if (file == BluetensPrograms.AUSSIE) {
                l = BluetensPrograms.aussie(minutes, widthUs / 1000);
                timeline[ch] = FaceTimeline.of(l, fullUs(file));
            } else {
                l = BluetensPrograms.withWidth(BluetensPrograms.build(file, minutes), fullUs(file), widthUs);
                timeline[ch] = timelineOf(l, file, widthUs);
            }
            if (pad != null && pad.link.shell.running) {
                pad.link.shell.swap("XF" + (altName ? "A" : "B") + widthUs, BluetensShell.ascii(l.build()));
            }
        }
        page.startedAt = System.currentTimeMillis();       // the files begin again: so does the picture
    }

    public int widthMin() {
        return carrier() ? BluetensPrograms.AUSSIE_MS_MIN * 1000 : BluetensPrograms.FACE_PW_MIN;
    }

    public int widthMax() {
        return carrier() ? BluetensPrograms.AUSSIE_MS_MAX * 1000 : BluetensPrograms.FACE_PW_MAX;
    }

    public int widthStep() {
        return carrier() ? 1000 : BluetensPrograms.FACE_PW_STEP;
    }

    public boolean canStart() {
        return page.running && strength(0) > 0;
    }

    public void start(android.content.Context c) {
        begun = true;
        // Face Sculpt's clock starts with the files (the drainage already ran while the strength was found)
        sculptAt = page.startedAt > 0 ? page.startedAt : System.currentTimeMillis();
    }

    public boolean active() {
        return page.running || (sculpt() && begun && !finished());
    }

    public boolean running() {
        return begun && (page.running || (sculpt() && !finished()));
    }

    public boolean canPause() {
        return false;
    }

    public boolean paused() {
        return false;
    }

    public void pause() {
        // a Bluetens program has no pause: ■ ends it
    }

    public void stop() {
        stopped = true;
        page.stopAll();
    }

    public String stopLabel(boolean bg) {
        return bg ? "■  Край" : "■  End";
    }

    public boolean finished() {
        if (!ended && begun && sculpt() && sculptAt > 0) {
            long t = System.currentTimeMillis() - sculptAt;
            // the end of the light stage, ■, or the pads stopped before the cheeks' part was over (a pad's own button)
            boolean early = !page.running && t < FaceProgram.SCULPT_STAGES[0] + FaceProgram.SCULPT_STAGES[1] - 5000;
            if (t >= FaceProgram.sculptMs() || (stopped && !page.running) || early) {
                ended = true;
                endedAt = System.currentTimeMillis();
            }
            return ended;
        }
        if (!ended && begun && !page.running && page.startedAt > 0) {
            ended = true;
            endedAt = System.currentTimeMillis();
        }
        return ended;
    }

    public double doneShare() {
        if (sculpt()) {
            long end = ended ? endedAt : System.currentTimeMillis();
            return sculptAt <= 0 ? 0 : Math.min(1.0, (end - sculptAt) / (double) FaceProgram.sculptMs());
        }
        if (timeline[0] == null || page.startedAt <= 0) {
            return 0;
        }
        long end = ended ? endedAt : System.currentTimeMillis();
        return Math.min(1.0, (end - page.startedAt) / (double) Math.max(1, timeline[0].totalMs()));
    }

    public FaceTimeline.State state(long now) {
        if (sculpt() && begun && sculptAt > 0) {
            long t = now - sculptAt;
            int stage = FaceProgram.sculptStage(t);
            // the cheeks set the beat while they work; under the mask the chin does (if there is one)
            int ch = stage < FaceProgram.SCULPT_LIGHT ? 0 : chinChannel();
            FaceTimeline.State st = ch >= 0 ? stateOf(ch, now) : new FaceTimeline.State();
            if (ch < 0 || st.done) {
                st.on = false;
                st.level = 0;
                st.leftMs = FaceProgram.sculptStageLeft(t);
            }
            st.elapsedMs = t;
            st.totalMs = FaceProgram.sculptMs();
            st.phase = stage;
            st.done = t >= st.totalMs;
            return st;
        }
        return stateOf(0, now);
    }

    /** The device under the chin in Face Sculpt, −1 = none. */
    public int chinChannel() {
        for (int ch = 0; ch < channels(); ch++) {
            if (siteOf(ch) == FaceArt.CHIN) {
                return ch;
            }
        }
        return -1;
    }

    private FaceTimeline.State stateOf(int ch, long now) {
        FaceTimeline t = ch >= 0 && ch < timeline.length ? timeline[ch] : null;
        if (t != null && sculpt() && begun && sculptAt > 0) {
            return t.at(now - sculptAt);                                // its own clock: the cheeks end before the chin
        }
        if (t == null || !page.running || page.startedAt <= 0) {
            FaceTimeline.State st = new FaceTimeline.State();
            st.totalMs = t != null ? t.totalMs() : 0;
            return st;
        }
        return t.at(now - page.startedAt);
    }

    public float level(int ch, long now) {
        return strength(ch) > 0 ? stateOf(ch, now).level : 0f;
    }

    public long[] phases() {
        long[] out = new long[3];
        if (sculpt()) {
            for (int i = 0; i < 3; i++) {
                out[i] = FaceProgram.SCULPT_STAGES[i];
            }
            return out;
        }
        if (timeline[0] == null) {
            return out;
        }
        BluetensLok lok = BluetensPrograms.build(page.program, page.minutes);
        for (int i = 0; i < lok.sections.size(); i++) {
            int k = i == 0 ? 0 : i == lok.sections.size() - 1 ? 2 : 1;
            out[k] += Math.round(lok.sections.get(i).ms());
        }
        return out;
    }

    public void cancel() {
        if (page.running && !begun) {
            page.stopAll();
        }
    }
}
