import com.isaigu.gymapp.wearable.bluetens.BluetensAdvert;
import com.isaigu.gymapp.wearable.bluetens.BluetensBeat;
import com.isaigu.gymapp.wearable.bluetens.BluetensGroove;
import com.isaigu.gymapp.wearable.bluetens.BluetensLibrary;
import com.isaigu.gymapp.wearable.bluetens.BluetensLive;
import com.isaigu.gymapp.wearable.bluetens.BluetensLok;
import com.isaigu.gymapp.wearable.bluetens.BluetensMaps;
import com.isaigu.gymapp.wearable.bluetens.BluetensMusic;
import com.isaigu.gymapp.wearable.bluetens.BluetensProgram;
import com.isaigu.gymapp.wearable.bluetens.BluetensPrograms;
import com.isaigu.gymapp.wearable.bluetens.BluetensShell;
import com.isaigu.gymapp.wearable.bluetens.BluetensSyncCheck;

import java.io.File;
import java.io.FileOutputStream;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * Offline test of the Bluetens module (no Android, no pad): the real BluetensShell talks to a simulated pad that
 * answers like the firmware the vendor app expects, and every XEMS program is checked against its length and the
 * safety limits. Run: bash scripts/bluetens/run.sh
 */
public final class BluetensSim {
    static int fails;

    static void check(boolean ok, String what) {
        if (!ok) {
            fails++;
            System.out.println("FAIL " + what);
        }
    }

    // ------------------------------------------------------------------ virtual clock

    static long now;
    static final List<long[]> due = new ArrayList<long[]>();
    static final List<Runnable> jobs = new ArrayList<Runnable>();

    static void later(Runnable r, long ms) {
        due.add(new long[] {now + ms, jobs.size()});
        jobs.add(r);
    }

    static void advance(long ms) {
        long end = now + ms;
        while (true) {
            int best = -1;
            for (int i = 0; i < due.size(); i++) {
                if (due.get(i)[0] <= end && (best < 0 || due.get(i)[0] < due.get(best)[0])) {
                    best = i;
                }
            }
            if (best < 0) {
                break;
            }
            long[] d = due.remove(best);
            now = d[0];
            jobs.get((int) d[1]).run();
        }
        now = end;
    }

    // ------------------------------------------------------------------ the simulated pad

    static final class Pad implements BluetensShell.Io {
        BluetensShell shell;
        final Map<String, byte[]> files = new HashMap<String, byte[]>();
        final StringBuilder in = new StringBuilder();
        String catName;
        int catLeft;
        java.io.ByteArrayOutputStream catBuf;
        String running;
        int strength;
        final List<String> log = new ArrayList<String>();
        boolean mute;
        /** Firmware variants we cannot rule out: no upload while running; a stop line when a new program starts. */
        boolean busyCat;
        /** Lose this many bytes of the next upload (a dropped BLE write): the pad then waits for them for ever. */
        int lose;
        /** Bytes the pad can hold (Duo 3.0.12: a new file past it → "1028: failure"). */
        int capacity = Integer.MAX_VALUE;

        int used() {
            int s = 0;
            for (byte[] f : files.values()) {
                s += f.length;
            }
            return s;
        }
        boolean stopOnSwitch;
        int stopsSent;
        final Random rnd = new Random(7);

        @Override
        public void send(byte[] data) {
            for (byte b : data) {
                if (catLeft > 0) {
                    if (lose > 0) {
                        lose--;                           // never arrives
                        continue;
                    }
                    catBuf.write(b);
                    if (--catLeft == 0) {
                        files.put(catName, catBuf.toByteArray());
                        answer("3: end of cat");
                    }
                    continue;
                }
                in.append((char) (b & 0xFF));
                int e = in.indexOf("\r\n");
                if (e >= 0) {
                    String cmd = in.substring(0, e);
                    in.delete(0, e + 2);
                    command(cmd);
                }
            }
        }

        @Override
        public void later(Runnable r, long delayMs) {
            BluetensSim.later(r, delayMs);
        }

        void command(String c) {
            if (c.trim().length() == 0) {
                return;                                   // an empty line: nothing (what the FLUSH relies on)
            }
            log.add(c);
            if (mute) {
                return;
            }
            String[] p = c.split(" ");
            String k = p[0];
            if (">ver".equals(k)) {
                answer("v.1.3.12");
            } else if (">bat".equals(k)) {
                answer("4120 mv");
            } else if (">stat".equals(k)) {
                answer("tick=0,str=0,md5=,dmd5=");
            } else if (">md5".equals(k)) {
                byte[] f = files.get(p[1]);
                answer(f == null ? "-2: no such file" : BluetensShell.md5(f).toLowerCase());
            } else if (">cat".equals(k) && busyCat && running != null) {
                answer("-5: busy");
            } else if (">cat".equals(k) && !files.containsKey(p[1])
                    && used() + Integer.parseInt(p[2].substring(3)) > capacity) {
                answer("1028: failure");                  // as the owner's Duo: a new file does not fit
            } else if (">ls".equals(k)) {
                for (Map.Entry<String, byte[]> f : files.entrySet()) {
                    answer(f.getKey() + " " + f.getValue().length);
                }
                answer("0: ok");
            } else if (">rm".equals(k)) {
                answer(files.remove(p[1]) != null ? "0: ok" : "1002: failure");
            } else if (">cat".equals(k)) {
                catName = p[1];
                catLeft = Integer.parseInt(p[2].substring(3));
                catBuf = new java.io.ByteArrayOutputStream();
            } else if (">ssta".equals(k)) {
                if (files.containsKey(p[1])) {
                    if (stopOnSwitch && running != null) {
                        stopsSent++;
                        answer("NOTIFY stop");
                    }
                    running = p[1];
                    strength = 1;
                    answer("0: ok");
                } else {
                    answer("-2: no such file");
                }
            } else if (">str".equals(k)) {
                strength = Integer.parseInt(p[1]);
                answer("str=" + strength);
            } else if (">osto".equals(k)) {
                running = null;
                answer("0: ok");
            } else {
                answer("-1: unknown");
            }
        }

        /** The answer comes back in random pieces, like BLE notifications. */
        void answer(String line) {
            byte[] b = BluetensShell.ascii(line + "\r\n");
            int i = 0;
            while (i < b.length) {
                int n = Math.min(b.length - i, 1 + rnd.nextInt(20));
                byte[] part = new byte[n];
                System.arraycopy(b, i, part, 0, n);
                later(new Deliver(this, part), 30);
                i += n;
            }
        }

        void push(String line) {
            answer(line);
        }
    }

    static final class Deliver implements Runnable {
        final Pad pad;
        final byte[] data;

        Deliver(Pad pad, byte[] data) {
            this.pad = pad;
            this.data = data;
        }

        @Override
        public void run() {
            pad.shell.onBytes(data);
        }
    }

    static final class Ev implements BluetensShell.Events {
        int strength = -1;
        boolean running;
        final List<Integer> notices = new ArrayList<Integer>();
        final List<String> failed = new ArrayList<String>();
        int uploads;
        boolean info;
        boolean fromPad;
        int stops;

        @Override
        public void onInfo(BluetensShell s) {
            info = true;
        }

        @Override
        public void onStrength(BluetensShell s, int value, boolean fromPad) {
            strength = value;
            this.fromPad = fromPad;
        }

        @Override
        public void onRunning(BluetensShell s, boolean running) {
            this.running = running;
            if (!running) {
                stops++;
            }
        }

        @Override
        public void onNotice(BluetensShell s, int notice) {
            notices.add(notice);
        }

        @Override
        public void onUpload(BluetensShell s, boolean busy) {
            if (busy) {
                uploads++;
            }
        }

        @Override
        public void onFailed(BluetensShell s, String what) {
            failed.add(what);
        }
    }

    // ------------------------------------------------------------------ tests

    /** A write lost in the middle of an upload leaves the pad deaf; the shell finishes it and the pad talks again. */
    static void stuck() {
        Pad pad = new Pad();
        Ev ev = new Ev();
        BluetensShell sh = new BluetensShell(pad, ev, false);
        pad.shell = sh;
        sh.hello();
        advance(1000);
        byte[] big = new byte[9000];
        java.util.Arrays.fill(big, (byte) '|');
        pad.lose = 20;
        sh.filesDone = 0;
        sh.upload("XM00", big);
        advance(120000);
        check(pad.catLeft == 0, "stuck upload finished by the shell (pad still waits for " + pad.catLeft + ")");
        check(sh.filesDone == 0, "a broken upload is not counted");
        sh.version = "";
        sh.hello();
        advance(3000);
        check("1.3.12".equals(sh.version), "the pad answers again after the unstick: " + sh.version);
        if (!"1.3.12".equals(sh.version)) {
            for (String l : sh.log) {
                System.out.println("LOG " + l);
            }
            System.out.println("PADLOG " + pad.log + " catLeft " + pad.catLeft + " in=" + pad.in.length());
        }
        sh.upload("XM00", big);
        advance(60000);
        check(sh.filesDone == 1 && java.util.Arrays.equals(pad.files.get("XM00"), big), "second upload whole");
        // a pad already stuck when we link (left so by an earlier session): the first >ver unsticks it
        Pad p2 = new Pad();
        Ev e2 = new Ev();
        BluetensShell s2 = new BluetensShell(p2, e2, false);
        p2.shell = s2;
        p2.catName = "OLD";
        p2.catLeft = 4000;
        p2.catBuf = new java.io.ByteArrayOutputStream();
        s2.hello();
        advance(90000);
        check("1.3.12".equals(s2.version) && p2.catLeft == 0, "stuck at link → unstuck, version " + s2.version);
        boolean noted = false;
        for (String l : s2.log) {
            noted |= l.contains("заклещ") || l.contains("довършвам");
        }
        check(noted, "the log says what happened");
    }

    /** A full pad (the owner's Duo): the shell clears our older files it does not use and uploads again. */
    static void full() {
        Pad pad = new Pad();
        Ev ev = new Ev();
        BluetensShell sh = new BluetensShell(pad, ev, false);
        pad.shell = sh;
        pad.capacity = 12000;
        byte[] old = new byte[5000];
        java.util.Arrays.fill(old, (byte) '|');
        pad.files.put("XM00", old);
        pad.files.put("XM01", old.clone());
        pad.files.put("AEB_A", new byte[1500]);              // the vendor's: must stay
        sh.hello();
        advance(1000);
        byte[] prog = BluetensShell.ascii(BluetensPrograms.build(BluetensPrograms.ACTIVATE, 10).build());
        byte[] big = new byte[3000];
        java.util.Arrays.fill(big, (byte) '|');
        sh.start("XACT10", big);
        advance(60000);
        check(java.util.Arrays.equals(pad.files.get("XACT10"), big), "full pad: uploaded after making room");
        check(pad.files.containsKey("AEB_A"), "the vendor's file stays");
        check(!pad.files.containsKey("XM00") || !pad.files.containsKey("XM01"), "our old files gave room");
        check("XACT10".equals(pad.running), "and it runs: " + pad.running);
        boolean early = true;
        for (String c : pad.log) {
            early &= !c.startsWith("V1D16") && !c.startsWith("|");
        }
        check(early, "no program bytes in the command line after a refusal: " + pad.log);
        // nothing of ours to remove: a clear failure, not a hang
        Pad p2 = new Pad();
        Ev e2 = new Ev();
        BluetensShell s2 = new BluetensShell(p2, e2, false);
        p2.shell = s2;
        p2.capacity = 1000;
        p2.files.put("AEB_A", new byte[900]);
        s2.hello();
        advance(1000);
        s2.start("XACT10", prog.length > 200 ? prog : big);
        advance(60000);
        check(e2.failed.contains("full"), "full and nothing to remove → 'full': " + e2.failed);
        check(p2.files.containsKey("AEB_A"), "vendor file kept");
        sh.stop();
        advance(2000);
        sh.clearMemory();
        advance(20000);
        check(pad.files.containsKey("AEB_A") && pad.files.containsKey("XACT10") == false, "clear: ours gone, vendor's kept "
                + pad.files.keySet());
    }

    /** "Ритъм" as a stream: two slots on the pad; the next 30 s go into the free one while the other plays. */
    static void stream() {
        Pad pad = new Pad();
        Ev ev = new Ev();
        BluetensShell sh = new BluetensShell(pad, ev, false);
        pad.shell = sh;
        pad.capacity = 7000;                                  // a small memory: two parts and a little
        sh.hello();
        advance(1000);
        float[][] s = live(180, 140, new Random(3));
        BluetensMusic.Song song = BluetensMusic.analyse(db(s[0]), s[1], s[2], s[0].length);
        java.util.List<byte[]> parts = new java.util.ArrayList<byte[]>();
        int max = 0;
        for (int from = 0; from < song.ms(); from += 30000) {
            BluetensMusic.Result r = BluetensMusic.part(song, from, Math.min(song.ms(), from + 30000), 1,
                    new BluetensMusic.Frame(from == 0 ? BluetensMusic.LEAD_MS : 0, from == 0 ? 0 : 300, 8000));
            parts.add(BluetensShell.ascii(r.text));
            max = Math.max(max, r.text.length());
        }
        check(max < 3500, "a 30 s part is small: " + max + " B");
        sh.upload("XMA", parts.get(0));
        sh.upload("XMB", parts.get(1));
        advance(30000);
        check(sh.has("XMA", parts.get(0)) && sh.has("XMB", parts.get(1)), "two parts before the start");
        sh.start("XMA", parts.get(0));
        advance(2000);
        check("XMA".equals(pad.running), "part 1 plays");
        for (int i = 1; i < parts.size(); i++) {
            String f = i % 2 == 0 ? "XMA" : "XMB";
            if (i >= 2) {
                sh.upload(f, parts.get(i));                    // while the other slot plays
                advance(15000);
            }
            check(sh.has(f, parts.get(i)), "part " + (i + 1) + " on the pad while part " + i + " plays");
            sh.play(f, 20);
            advance(2000);
            check(f.equals(pad.running) && pad.strength == 20, "part " + (i + 1) + " plays at the same strength");
        }
        check(pad.used() <= pad.capacity, "never more than the memory holds: " + pad.used());
        System.out.println("stream: " + parts.size() + " parts of ≤ " + max + " B through 2 slots");
    }

    /** "Ритъм" live: four sensations on the pad, the right one switched in before each hit, the strength per 20 ms. */
    static void liveDrive() {
        for (int k = 0; k < 4; k++) {
            String bt = BluetensLive.program(k).build();
            check(bt.length() < 60 && Math.abs(BluetensLok.parse(bt).ms() - 3600000) < 40000,
                    "sensation " + k + ": tiny, about an hour: " + bt + " " + BluetensLok.parse(bt).ms());
        }
        float[][] s = live(120, 140, new Random(5));
        BluetensMusic.Song song = BluetensMusic.analyse(db(s[0]), s[1], s[2], s[0].length);
        BluetensMusic.Result r = BluetensMusic.part(song, 0, song.ms(), 1, new BluetensMusic.Frame(0, 0, 0));
        BluetensLive.Drive d = BluetensLive.drive(r, 1);
        check(d.n == (song.ms() + 19) / 20, "a level per 20 ms: " + d.n);
        int[] kinds = new int[4];
        int onsets = 0, onBeat = 0;
        for (int w = 1; w < d.n; w++) {
            if (d.level[w] >= 60 && d.level[w - 1] < 60) {
                onsets++;
                kinds[d.kind[w]]++;
                double eighths = w * 20 / (30000.0 / 140);
                onBeat += Math.abs(eighths - Math.round(eighths)) * (30000.0 / 140) < 45 ? 1 : 0;
            }
        }
        check(kinds[BluetensLive.K_BASS] > 50 && kinds[BluetensLive.K_MID] > 50, "bass and punch both: "
                + java.util.Arrays.toString(kinds));
        check(onBeat > onsets * 0.7, "hits start on the beat grid (eighths, ±45 ms): " + onBeat + "/" + onsets);
        int strong = 0;
        for (int w = 0; w < d.n; w++) {
            if (w >= 50 && d.level[w - 50] >= 60) {
                strong--;
            }
            strong += d.level[w] >= 60 ? 1 : 0;
            check(strong <= 20, "fatigue: ≤ 400 ms strong a second, at " + w);
            if (strong > 20) {
                break;
            }
        }
        // the switch before a hit: the next hit and its sensation are found in the quiet before it
        int switches = 0, kindNow = -1;
        for (int ms = 0; ms < song.ms(); ms += 20) {
            int[] nx = BluetensLive.nextHit(d, ms, 700);
            if (BluetensLive.level(d, ms) < BluetensLive.STRONG && nx != null && nx[1] != kindNow && nx[0] - ms >= 260) {
                kindNow = nx[1];
                switches++;
            }
        }
        check(switches > 40, "the sensation follows the music: " + switches + " switches in 2 min");
        check(BluetensLive.strength(0, 30) == 1 && BluetensLive.strength(100, 30) == 30
                && BluetensLive.strength(50, 30) == 15 && BluetensLive.strength(100, 80) == 60, "strength under the maximum");
        System.out.println("live: " + onsets + " hits (" + onBeat + " on the beat), sensations " + java.util.Arrays.toString(kinds)
                + ", " + switches + " switches");
    }

    static void shellFlow() {
        Pad pad = new Pad();
        Ev ev = new Ev();
        BluetensShell sh = new BluetensShell(pad, ev, false);
        pad.shell = sh;
        sh.hello();
        advance(1000);
        check("1.3.12".equals(sh.version), "version " + sh.version);
        check(sh.batteryMv == 4120 && sh.batteryPct() == 50, "battery " + sh.batteryMv + " " + sh.batteryPct());

        byte[] prog = BluetensShell.ascii(BluetensPrograms.build(BluetensPrograms.RECOVER, 20).build());
        String name = BluetensPrograms.fileName(BluetensPrograms.RECOVER, 20);
        sh.start(name, prog);
        advance(3000);
        check(ev.uploads == 1, "first start uploads once, got " + ev.uploads);
        check(java.util.Arrays.equals(pad.files.get(name), prog), "pad holds the program byte for byte");
        check(name.equals(pad.running) && ev.running && ev.strength == 1, "running at 1");

        sh.strength(5);
        sh.strength(9);
        sh.strength(14);                                  // 5 in flight, 9 replaced by 14
        advance(1000);
        check(pad.strength == 14 && ev.strength == 14, "strength 14, pad " + pad.strength);
        int strs = 0;
        for (String c : pad.log) {
            if (c.startsWith(">str")) {
                strs++;
            }
        }
        check(strs == 2, "coalesced strength sends: " + strs);
        sh.strength(99);
        advance(500);
        check(pad.strength == 60, "strength capped at 60, pad " + pad.strength);

        pad.push("NOTIFY strength 12");                   // the pad's own button
        advance(200);
        check(ev.strength == 12 && ev.fromPad, "pad button strength");
        pad.push("NOTIFY noload");
        advance(200);
        check(ev.notices.contains(BluetensShell.NOTICE_NOLOAD) && ev.running, "electrodes off is a notice, not a stop");

        int before = pad.log.size();
        advance(BluetensShell.KEEP_ALIVE_MS + 500);
        check(pad.log.size() > before && pad.log.get(pad.log.size() - 1).equals(">bat"), "keep-alive >bat");

        sh.stop();
        advance(500);
        check(pad.running == null && !ev.running, "stopped");
        before = pad.log.size();
        advance(BluetensShell.KEEP_ALIVE_MS * 2);
        check(pad.log.size() == before, "no keep-alive after stop");

        sh.start(name, prog);                             // same program again: md5 matches → no upload
        advance(1000);
        check(ev.uploads == 1 && ev.running, "second start reuses the file");
        pad.push("NOTIFY stop");
        advance(200);
        check(!ev.running && ev.notices.contains(BluetensShell.NOTICE_STOP), "program ended on the pad");

        pad.mute = true;                                  // the pad stops answering
        sh.strength(3);
        advance(BluetensShell.TIMEOUT_MS + 100);
        check(ev.failed.contains("str") && ev.strength == 3, "timeout: strength assumed, reported");
        pad.mute = false;
        sh.start("NOPE", new byte[0]);
        pad.files.remove("NOPE");
        advance(1000);
        check(ev.failed.size() >= 1, "a start of nothing fails, no crash");
    }

    /** Real-time change: the running program is replaced and the strength comes back, on every firmware variant. */
    /**
     * The studio's face width (docs/xems-face.md §12): every face file at 20 … 150 µs keeps its rhythm and length to
     * the millisecond, no pulse over the chosen width or under 20 µs, and the soft rises stay rising.
     */
    static void faceWidth() {
        int[] files = {BluetensPrograms.FACE, BluetensPrograms.FACE_TONE, BluetensPrograms.CHIN, BluetensPrograms.FACE_DRAIN,
                BluetensPrograms.FACE_DRAIN_B, BluetensPrograms.FACE_RELAX, BluetensPrograms.JAW};
        for (int f : files) {
            int full = f == BluetensPrograms.CHIN ? BluetensPrograms.CHIN_US : f == BluetensPrograms.FACE_RELAX
                    ? BluetensPrograms.RELAX_US : f == BluetensPrograms.JAW ? BluetensPrograms.JAW_US : BluetensPrograms.FACE_US;
            for (int us = BluetensPrograms.FACE_PW_MIN; us <= BluetensPrograms.FACE_PW_MAX; us += BluetensPrograms.FACE_PW_STEP) {
                BluetensLok base = BluetensPrograms.build(f, 10);
                BluetensLok w = BluetensPrograms.withWidth(BluetensPrograms.build(f, 10), full, us);
                check(Math.abs(base.ms() - w.ms()) < 0.5, f + "@" + us + ": same length");
                int hi = 0;
                for (int i = 0; i < w.sections.size(); i++) {
                    for (int k = 0; k < w.sections.get(i).blocks.size(); k++) {
                        BluetensLok.Block b = w.sections.get(i).blocks.get(k);
                        BluetensLok.Block o = base.sections.get(i).blocks.get(k);
                        check(b.impulse >= BluetensPrograms.FACE_PW_MIN && b.impulse <= us, f + "@" + us + ": width " + b.impulse);
                        check(b.freq10 == o.freq10 && b.cluster == o.cluster && b.interval == o.interval, f + "@" + us + ": rhythm kept");
                        hi = Math.max(hi, b.impulse);
                    }
                }
                check(hi == us, f + "@" + us + ": the main pulse is the chosen one (" + hi + ")");
                BluetensLok back = BluetensLok.parse(w.build());
                check(back.build().equals(w.build()), f + "@" + us + ": the file reads back the same");
            }
        }
    }

    static void liveSwap() {
        for (int variant = 0; variant < 3; variant++) {
            Pad pad = new Pad();
            Ev ev = new Ev();
            BluetensShell sh = new BluetensShell(pad, ev, true);
            pad.shell = sh;
            String tag = "variant " + variant + ": ";
            byte[] a = BluetensShell.ascii(live(5, 0).toLok().build());
            sh.start("XLIVA", a);
            advance(2000);
            sh.strength(20);
            advance(500);
            check(pad.strength == 20 && ev.running, tag + "live running at 20");
            pad.stopOnSwitch = variant == 1;
            pad.busyCat = variant == 2;
            byte[] b = BluetensShell.ascii(live(50, 4).toLok().build());
            sh.swap("XLIVB", b);
            check(sh.swapping, tag + "swapping shown");
            advance(4000);
            check("XLIVB".equals(pad.running) && java.util.Arrays.equals(pad.files.get("XLIVB"), b),
                    tag + "new program runs: " + pad.running);
            check(pad.strength == 20 && ev.strength == 20, tag + "strength back to 20: " + pad.strength);
            check(ev.stops == 0 && ev.running && !sh.swapping, tag + "no stop seen by the page: " + ev.stops);
            check(ev.failed.isEmpty(), tag + "no failure " + ev.failed);
            if (variant == 2) {
                check(pad.log.contains(">osto"), tag + "busy pad: stop first");
            }

            byte[] c = BluetensShell.ascii(live(8, 0).toLok().build());
            byte[] d = BluetensShell.ascii(live(9, 0).toLok().build());
            sh.swap("XLIVA", c);
            sh.strength(25);                                       // turned while the swap is on its way
            sh.swap("XLIVB", d);                                   // a newer change replaces the waiting one
            advance(5000);
            check(java.util.Arrays.equals(pad.files.get(pad.running), d), tag + "the newest values win");
            check(pad.strength == 25, tag + "strength turned during the swap kept: " + pad.strength);
            check(ev.stops == 0 && ev.running, tag + "still running");

            sh.stop();
            advance(1000);
            check(pad.running == null && !ev.running && ev.stops == 1, tag + "■ still stops");
        }
    }

    static BluetensProgram live(int hz, int burst) {
        BluetensProgram p = BluetensProgram.fresh("live", "");
        BluetensProgram.Step st = p.steps.get(0);
        st.hz = hz;
        st.burstMs = burst;
        st.us = 200;
        st.seconds = 600;
        BluetensProgram.safe(st);
        return p;
    }

    /** Australian current: 1 kHz pulses in bursts, the burst rate as the frequency, the pad's 1200 Hz ceiling. */
    static void aussie(File out) throws Exception {
        BluetensProgram p = BluetensProgram.fresh("au", "Австралийски");
        BluetensProgram.Step st = p.steps.get(0);
        st.seconds = 600; st.hz = 50; st.us = 300; st.burstMs = 4; st.workS = 0; st.restS = 8; st.riseMs = 1000;
        String[] why = BluetensProgram.safe(st);
        check(st.us == BluetensProgram.BURST_US_MAX && why[0].contains("Австралийски"), "aussie width capped: " + st.us);
        check(!st.continuous() && st.workS == 4, "50 bursts/s is tetanic → impulse " + st.workS);
        BluetensProgram.Step slow = new BluetensProgram.Step();
        slow.seconds = 300; slow.hz = 10; slow.us = 200; slow.burstMs = 2;
        BluetensProgram.safe(slow);
        check(slow.continuous(), "10 bursts/s may run continuously");
        p.steps.add(slow);
        BluetensProgram.Step pause = new BluetensProgram.Step();
        pause.seconds = 120; pause.hz = 100; pause.us = 150; pause.burstMs = 4; pause.workS = 3; pause.restS = 6;
        pause.restHz = 4;
        BluetensProgram.safe(pause);
        p.steps.add(pause);

        BluetensLok lok = p.toLok();
        String text = lok.build();
        BluetensLok back = BluetensLok.parse(text);
        check(back.sections.size() == 3, "aussie: one section per step");
        double[] want = {600000, 300000, 120000};
        for (int i = 0; i < 3; i++) {
            double ms = back.sections.get(i).ms();
            check(Math.abs(ms - want[i]) < want[i] * 0.03, "aussie step " + (i + 1) + " length " + ms);
        }
        int bursts = 0;
        for (BluetensLok.Section sec : back.sections) {
            for (BluetensLok.Block k : sec.blocks) {
                check(k.freq10 <= BluetensLok.MAX_FREQ * 10, "aussie within the pad's 1200 Hz");
                if (k.freq10 == BluetensProgram.CARRIER_HZ * 10) {
                    bursts++;
                    check(k.impulse <= BluetensProgram.BURST_US_MAX, "aussie pulse width " + k.impulse);
                    check(k.cluster >= 1 && k.cluster <= BluetensProgram.BURST_MAX_MS, "burst pulses " + k.cluster);
                }
            }
        }
        check(bursts > 0, "aussie bursts present");
        // step 1 hold block: 4 pulses at 1 kHz then 16 ms → 50 bursts a second
        BluetensLok.Block hold = null;
        for (BluetensLok.Block k : back.sections.get(0).blocks) {
            if (k.freq10 == 10000 && k.impulse == BluetensProgram.BURST_US_MAX) {
                hold = k;
                break;
            }
        }
        check(hold != null && hold.cluster == 4 && hold.interval == 16, "50 Hz × 4 ms bursts: "
                + (hold == null ? "none" : hold.cluster + " pulses + " + hold.interval + " ms"));
        BluetensProgram d = BluetensProgram.decode(p.encode());
        check(d != null && d.steps.get(0).burstMs == 4 && d.steps.get(1).burstMs == 2, "burst kept in storage");
        BluetensProgram old = BluetensProgram.decode("x\tOld\t600,5,250,0,4,0,0");
        check(old != null && old.steps.get(0).burstMs == 0, "old 7-number lines still read");
        FileOutputStream f = new FileOutputStream(new File(out, "XAUS.lok"));
        f.write(BluetensShell.ascii(text));
        f.close();
    }

    static void parsing() {
        check(BluetensShell.status("0: ok") == 0 && BluetensShell.status("-2: x") == -2
                && BluetensShell.status("str=3") == Integer.MIN_VALUE, "status");
        check(BluetensShell.strengthOf("str=7") == 7 && BluetensShell.strengthOf("11") == 11
                && BluetensShell.strengthOf("v.1.2") == -1, "strength parse");
        check(BluetensShell.batteryOf("32769: charging", false) == 5000 && BluetensShell.batteryOf("3900 mv", true) == 3900
                && BluetensShell.batteryOf("0: ok", false) == -1, "battery parse");
        check("1.3.12".equals(BluetensShell.versionOf("ver=1.3.12")), "version parse");
    }

    static byte[] advert(int id, String project) {
        byte[] name = BluetensShell.ascii(project);
        int len = 1 + 2 + 2 + 6 + name.length + 1;
        byte[] a = new byte[3 + len + 1];
        a[0] = 2; a[1] = 1; a[2] = 6;                      // flags
        a[3] = (byte) len;
        a[4] = (byte) 0xFF;
        a[5] = (byte) (id >> 8);
        a[6] = (byte) id;
        System.arraycopy(name, 0, a, 5 + 10, name.length);
        return a;
    }

    static void adverts() {
        int f = BluetensAdvert.FOUND, d = BluetensAdvert.DUO, v = BluetensAdvert.V2;
        check(BluetensAdvert.classify("Test.BLT", advert(0xFFBD, "bst")) == (f | d), "bst = duo");
        check(BluetensAdvert.classify(null, advert(0xFFBE, "duosport2")) == (f | d | v), "duosport2 = duo v2");
        check(BluetensAdvert.classify(null, advert(0xFFBD, "bluetens")) == f, "bluetens = classic");
        check(BluetensAdvert.classify(null, advert(0xFFBD, "pkt")) == (f | v), "pkt = classic v2");
        check(BluetensAdvert.classify("Bluetens", null) == f, "by name");
        check(BluetensAdvert.classify("Mi Band", advert(0x1234, "bst")) == 0, "other maker");
        check(BluetensAdvert.classify("JBL Flip", null) == 0, "not a pad");
    }

    /** The manual module: limits, conversion to the pad's file, storage line. */
    static void manual(File out) throws Exception {
        BluetensProgram p = BluetensProgram.fresh("t1", "Тест\tс|знаци");
        BluetensProgram.Step a = p.steps.get(0);                // 10 min · 5 Hz · 250 µs continuous
        BluetensProgram.Step b = new BluetensProgram.Step();
        b.seconds = 300; b.hz = 80; b.us = 350; b.workS = 9; b.restS = 1; b.restHz = 30; b.riseMs = 0;
        p.steps.add(b);
        BluetensProgram.Step c = new BluetensProgram.Step();
        c.seconds = 120; c.hz = 40; c.us = 300; c.workS = 0;   // continuous at 40 Hz: not allowed
        p.steps.add(c);
        String[] why = BluetensProgram.safe(b.copy());
        check(why[0].length() > 0 && why[1].length() > 0, "corrections are explained");
        BluetensProgram.Step bs = b.copy();
        BluetensProgram.safe(bs);
        check(bs.hz == 80 && bs.us == 350 && bs.workS == 6 && bs.restS >= 3 && bs.restHz == 10 && bs.riseMs >= 300,
                "80 Hz step held in limits: " + bs.workS + "s/" + bs.restS + "s " + bs.restHz + "Hz rise " + bs.riseMs);
        BluetensProgram.Step cs = c.copy();
        BluetensProgram.safe(cs);
        check(!cs.continuous(), "40 Hz cannot run continuously");
        BluetensProgram.Step hs = new BluetensProgram.Step();
        hs.hz = 110; hs.us = 400; hs.workS = 3; hs.restS = 5;
        BluetensProgram.safe(hs);
        check(hs.us == 300, "≥100 Hz → at most 300 µs");
        BluetensProgram.Step as = a.copy();
        check(BluetensProgram.safe(as)[0].length() == 0 && as.continuous(), "5 Hz continuous untouched");

        BluetensLok lok = p.toLok();
        BluetensLok back = BluetensLok.parse(lok.build());
        check(back.sections.size() == 3, "one section per step");
        check(Math.abs(back.sections.get(0).ms() - 600000) < 1, "step 1 = 10 min: " + back.sections.get(0).ms());
        check(Math.abs(back.sections.get(1).ms() - 300000) < 15000, "step 2 ≈ 5 min: " + back.sections.get(1).ms());
        check(Math.abs(back.sections.get(2).ms() - 120000) < 15000, "step 3 ≈ 2 min: " + back.sections.get(2).ms());
        for (BluetensLok.Section sec : back.sections) {
            for (BluetensLok.Block k : sec.blocks) {
                check(k.impulse <= 400 && k.freq10 <= 1200 && (k.freq10 < 1000 || k.impulse <= 300), "manual block in limits");
            }
        }
        FileOutputStream f = new FileOutputStream(new File(out, "XMINE.lok"));
        f.write(BluetensShell.ascii(lok.build()));
        f.close();

        BluetensProgram d = BluetensProgram.decode(p.encode());
        check(d != null && d.id.equals("t1") && d.steps.size() == 3 && d.steps.get(1).restHz == 30
                && d.name.indexOf('\t') < 0 && d.name.indexOf('|') < 0, "storage line round trip");
        check(BluetensProgram.decode("junk") == null && BluetensProgram.decode(null) == null, "bad lines ignored");
    }

    static void programs(File out) throws Exception {
        for (int p : BluetensPrograms.ALL) {
            for (int m : BluetensPrograms.MINUTES) {
                BluetensLok lok = BluetensPrograms.build(p, m);
                String text = lok.build();
                BluetensLok back = BluetensLok.parse(text);
                double ms = back.ms();
                String tag = BluetensPrograms.fileName(p, m);
                check(Math.abs(ms - lok.ms()) < 1, tag + " round trip");
                check(Math.abs(ms - m * 60000.0) <= 60000, tag + " length " + ms / 60000 + " min for " + m);
                check(tag.length() <= 8, tag + " file name length");
                check(text.length() < 2000, tag + " small file " + text.length());
                double fused = 0;
                for (BluetensLok.Section s : back.sections) {
                    for (BluetensLok.Block b : s.blocks) {
                        double hz = b.freq10 / 10.0;
                        check(b.impulse >= 50 && b.impulse <= 400, tag + " P " + b.impulse);
                        check(hz <= 120, tag + " Hz " + hz);
                        check(hz < 100 || b.impulse <= 300, tag + " 100 Hz+ at most 300 us");
                        double onMs = 1000.0 / hz * b.cluster;
                        boolean face = p == BluetensPrograms.FACE || p == BluetensPrograms.FACE_TONE
                                || p == BluetensPrograms.FACE_DRAIN || p == BluetensPrograms.FACE_DRAIN_B;
                        int maxUs = face ? BluetensPrograms.FACE_US : p == BluetensPrograms.CHIN ? BluetensPrograms.CHIN_US
                                : p == BluetensPrograms.FACE_RELAX ? BluetensPrograms.RELAX_US
                                : p == BluetensPrograms.JAW ? BluetensPrograms.JAW_US : 400;
                        boolean anyFace = maxUs < 400;
                        if (anyFace && !(p == BluetensPrograms.FACE_DRAIN_B && b.cluster == 1 && b.interval == 1500)) {
                            check(hz >= BluetensPrograms.FACE_HZ_MIN, tag + " ≥ 20 Hz on the face (" + hz + ")");
                        }
                        check(b.impulse <= maxUs, tag + " width " + b.impulse + " ≤ " + maxUs);
                        if (hz >= 20) {
                            fused += onMs;
                            check(b.interval > 0 || fused <= 6000, tag + " fused impulse " + fused + " ms");
                            if (b.interval > 0) {
                                if ((p == BluetensPrograms.FACE_DRAIN || p == BluetensPrograms.FACE_DRAIN_B) && fused > 900 && fused < 1200) {
                                    check(b.interval >= 2 * fused - 100, tag + " pump release ≥ 2× the hold (" + fused + " / " + b.interval + ")");
                                }
                                if (p == BluetensPrograms.FACE && fused > 2500) {
                                    check(b.interval >= 2 * fused - 100, tag + " lift rest ≥ 2× the hold (" + fused + " / " + b.interval + ")");
                                }
                                if (p == BluetensPrograms.FACE_TONE || p == BluetensPrograms.CHIN) {
                                    check(b.interval >= fused - 100, tag + " rest ≥ the hold (" + fused + " / " + b.interval + ")");
                                }
                                fused = 0;
                            }
                        } else {
                            fused = 0;
                        }
                    }
                }
                FileOutputStream f = new FileOutputStream(new File(out, tag + ".lok"));
                f.write(BluetensShell.ascii(text));
                f.close();
            }
        }
    }

    /** The Bluetens library shipped in XEMS (branding/bluetens/programs.json): every program reads, every part has some. */
    static void library(File repo) throws Exception {
        File f = new File(repo, "branding/bluetens/programs.json");
        String json = new String(java.nio.file.Files.readAllBytes(f.toPath()), "UTF-8");
        BluetensLibrary.Lib lib = BluetensLibrary.parse(json);
        org.json.JSONObject root = new org.json.JSONObject(json);
        int all = root.getJSONArray("programs").length();
        check(lib.progs.size() == all, "library: all " + all + " programs read, got " + lib.progs.size());
        check(lib.progs.size() >= 200, "library: 200+ programs");
        check(lib.parts.size() >= 15, "library: 15+ body parts");
        for (String[] part : lib.parts) {
            int n = 0;
            for (BluetensLibrary.Prog p : lib.progs) {
                n += p.on(part[0]) ? 1 : 0;
            }
            check(n > 0, "library: programs for " + part[0]);
            check(BluetensLibrary.placement(part[0], true).length() > 0, "library: placement for " + part[0]);
            check(!part[1].matches("[A-Za-z ]+"), "library: Bulgarian name for " + part[0]);
        }
        for (BluetensLibrary.Prog p : lib.progs) {
            check(p.secs > 0 && p.usHi <= 400, "library: " + p.file + " time / width");
            check(p.nameBg.length() > 0 && p.cat.length() > 0, "library: " + p.file + " name + category");
            check(BluetensShell.ascii(p.lok).length == p.lok.length(), "library: " + p.file + " is plain ASCII");
        }
        BluetensLibrary.Prog abs = lib.find("AEB_A");
        check(abs != null && abs.on("abdomen") && "Тонизиране на корема".equals(abs.nameBg), "library: AEB_A = belly toning");
        check(lib.desc.get("abdominal_tonicity") != null, "library: description kept");
    }

    // ------------------------------------------------------------------ music → hits (BluetensMusic)

    /** A synthetic song: kick on every beat (bass), snare on 2 and 4 (mid), hi-hat on the off-beats (high). */
    static float[][] song(int seconds, int bpm, boolean sixteenths) {
        int n = seconds * 50;
        float[] loud = new float[n], rhythm = new float[n], tone = new float[n];
        int beat = 60000 / bpm;
        int sub = sixteenths ? beat / 4 : beat / 2;
        float held = 0f;
        for (int i = 0; i < n; i++) {
            int ms = i * 20;
            float sec = ms / 1000f;
            float lvl = sec < 20 ? 0.35f : sec > seconds - 10 ? 0.0f : (sec / 30) % 2 < 1 ? 0.6f : 0.95f;
            loud[i] = lvl;
            float onset = 0f;
            float tn = 0.5f;
            int inBeat = ms % beat;
            if (inBeat < 20) {
                int k = ms / beat % 4;
                onset = 1f;
                tn = k == 1 || k == 3 ? 0.55f : 0.15f;
            } else if (ms % sub < 20) {
                onset = 0.5f;
                tn = 0.9f;
            }
            if (lvl <= 0f) {
                onset = 0f;
            }
            held = Math.max(onset, held * 0.72f);
            rhythm[i] = held < 0.15f ? 0f : held;
            tone[i] = onset > 0 ? tn : tone[Math.max(0, i - 1)];
        }
        return new float[][] {loud, rhythm, tone};
    }

    static float[][] live(int seconds, int bpm, Random rnd) {
        int n = seconds * 50;
        float[] loud = new float[n], rhythm = new float[n], tone = new float[n];
        float beat = 60000f / bpm / 20f;                       // buckets per beat
        float held = 0f;
        float tn = 0.5f;
        int nextHit = 0;
        int k = 0;
        for (int i = 0; i < n; i++) {
            float sec = i / 50f;
            loud[i] = Math.max(0f, Math.min(1f, (sec < 15 ? 0.3f : 0.75f) + 0.15f * (float) Math.sin(sec / 7)
                    + 0.05f * (float) rnd.nextGaussian()));
            float onset = 0f;
            if (i >= nextHit) {
                boolean on = k % 2 == 0;
                onset = on ? 0.6f + 0.4f * rnd.nextFloat() : 0.25f + 0.4f * rnd.nextFloat();
                tn = on ? (k % 4 == 0 ? 0.1f + 0.2f * rnd.nextFloat() : 0.45f + 0.2f * rnd.nextFloat())
                        : 0.75f + 0.2f * rnd.nextFloat();
                k++;
                nextHit = Math.round(k * beat / 2) + rnd.nextInt(3) - 1;
            }
            held = Math.max(onset, held * 0.72f);
            rhythm[i] = held < 0.15f ? 0f : held;
            tone[i] = Math.max(0f, Math.min(1f, tn + 0.05f * (float) rnd.nextGaussian()));
        }
        return new float[][] {loud, rhythm, tone};
    }

    static void music(File out) throws Exception {
        for (int feel = 0; feel <= 1; feel++) {
            float[][] s = song(200, 120, false);
            int n = s[0].length;
            BluetensMusic.Result r = BluetensMusic.build(db(s[0]), s[1], s[2], n, feel);
            musicChecks(r, "music feel " + feel);
            check(r.bass >= 150 && r.mid >= 70, "kicks / snares found: bass " + r.bass + " mid " + r.mid);
            check(r.high >= 150, "hi-hats found: " + r.high);
            check(feel == 0 ? r.melody == 0 : r.melody > 100, "melody only in the full feel: " + r.melody);
            check(r.coarse == 0, "a normal song fits in full detail (coarse " + r.coarse + ", " + r.text.length() + " B)");
            write(out, "MUSIC" + feel + ".lok", r.text);
            System.out.println("music feel " + feel + ": " + r.text.length() + " B, bass " + r.bass + " mid " + r.mid
                    + " high " + r.high + " melody " + r.melody + ", " + r.perMinute + "/min");
        }
        // a dense, long song: 16ths at 150 bpm for 7 minutes must still fit the pad
        float[][] d = song(420, 150, true);
        BluetensMusic.Result r = BluetensMusic.build(db(d[0]), d[1], d[2], d[0].length, BluetensMusic.FEEL_FULL);
        musicChecks(r, "dense song");
        check(r.text.length() <= BluetensMusic.MAX_BYTES, "dense song fits: " + r.text.length() + " B");
        System.out.println("dense song: " + r.text.length() + " B, coarse " + r.coarse);
        write(out, "MUSICD.lok", r.text);
        // a live recording: every hit a bit early / late and of its own strength, loudness breathing
        for (int sec = 120; sec <= 360; sec += 120) {
            float[][] lv = live(sec, 128, new Random(sec));
            BluetensMusic.Result l = BluetensMusic.build(db(lv[0]), lv[1], lv[2], lv[0].length, BluetensMusic.FEEL_FULL);
            musicChecks(l, "live " + sec + " s");
            check(l.text.length() <= BluetensMusic.MAX_BYTES, "live song fits: " + l.text.length() + " B");
            check(sec > 120 || l.coarse <= 1, "a 2-minute live song keeps its detail: coarse " + l.coarse);
            System.out.println("live " + sec + " s: " + l.text.length() + " B, coarse " + l.coarse + ", bass " + l.bass
                    + " mid " + l.mid + " high " + l.high + " melody " + l.melody + ", sections " + l.lok.sections.size());
        }
        // silence only: lead-in, faint ticks, still the exact length
        int n = 50 * 90;
        BluetensMusic.Result q = BluetensMusic.build(db(new float[n]), new float[n], new float[n], n, 1);
        musicChecks(q, "silence");
    }

    static float[] db(float[] level) {
        float[] o = new float[level.length];
        for (int i = 0; i < o.length; i++) {
            o[i] = level[i] > 0 ? (float) (20 * Math.log10(level[i])) : -100f;
        }
        return o;
    }

    /** The processor: a quiet verse (−24 dB) is still felt (and at its own lower level), silence is not. */
    static void normalising(File out) throws Exception {
        float[][] s = song(120, 120, false);
        float[] loud = s[0];
        for (int i = 0; i < loud.length; i++) {
            float sec = i / 50f;
            loud[i] = sec < 60 ? 0.063f : sec < 110 ? 1f : 0f;              // −24 dB verse, chorus, silence
        }
        BluetensMusic.Song sg = BluetensMusic.analyse(db(loud), s[1], s[2], loud.length);
        sg.beat = null;                                       // the analysis grid: lead checked to the bucket
        BluetensMusic.Result r = BluetensMusic.part(sg, 0, sg.ms(), BluetensMusic.FEEL_FULL,
                new BluetensMusic.Frame(BluetensMusic.LEAD_MS, 0, 0));
        musicChecks(r, "verse / chorus");
        double qv = 0, qc = 0;
        int nv = 0, nc = 0, after = 0;
        for (BluetensMusic.Hit h : r.hits) {
            if (h.kind != BluetensMusic.KIND_BASS) {
                continue;
            }
            int t = h.startMs - r.songStartMs + BluetensMusic.lead(h.kind);
            check(t % 20 == 0, "bass hit leads the sound by " + BluetensMusic.lead(h.kind) + " ms: " + t);
            if (t < 55000 && t > 5000) {
                qv += h.pw;
                nv++;
            } else if (t > 65000 && t < 105000) {
                qc += h.pw;
                nc++;
            } else if (t > 111000) {
                after++;
            }
        }
        qv /= Math.max(1, nv);
        qc /= Math.max(1, nc);
        check(nv > 40 && nc > 30, "hits felt in the quiet verse too: " + nv + " / " + nc);
        check(qv / qc > 0.7 && qv / qc < 0.97, "verse width " + Math.round(qv) + " µs vs chorus " + Math.round(qc)
                + " — up, but still under (ratio " + Math.round(qv / qc * 100) + " %)");
        check(after == 0, "nothing in the silence: " + after);
        check(qc <= BluetensMusic.PW_BASS, "bass width ≤ " + BluetensMusic.PW_BASS + ": " + qc);
        // in a playlist: the song after a short silence, a tail, the file still lasts exactly its frame
        BluetensMusic.Result p = BluetensMusic.build(db(loud), s[1], s[2], loud.length, 1,
                new BluetensMusic.Frame(0, 300, 3000));
        musicChecks(p, "playlist frame");
        check(p.songStartMs == 300 && p.totalMs == 300 + loud.length * 20 + 3000, "frame: " + p.songStartMs + " / "
                + p.totalMs);
        System.out.println("verse / chorus: bass " + Math.round(qv) + " / " + Math.round(qc) + " µs");
    }

    /** A workout clip at 140 BPM played live (±20 ms): tempo found, the hits on its grid, a long clip in parts. */
    /**
     * The groove: a 140 BPM song folds onto one bar; its loop files are tiny, start on any beat, and their impulses —
     * replayed by the pad's clock alone — stay on the song's beats for 3 minutes (sound = firing + the muscle's lead).
     */
    static void groove() throws Exception {
        float[][] lv = live(240, 140, new Random(1400));
        int n = lv[0].length;
        BluetensMusic.Song s = BluetensMusic.analyse(db(lv[0]), lv[1], lv[2], n);
        BluetensGroove g = BluetensGroove.of(s, BluetensMusic.FEEL_FULL);
        check(g != null, "a groove from a 140 BPM song");
        if (g == null) {
            return;
        }
        System.out.println("groove: " + g.describe());
        check(Math.abs(60000f / g.beatMs - 140f) < 1.5f, "groove tempo " + 60000f / g.beatMs);
        int steps = 0;
        for (int st = 0; st < BluetensGroove.STEPS; st++) {
            steps += g.kind[st] >= 0 ? 1 : 0;
        }
        check(steps >= 4 && g.kind[0] >= 0, "the bar has its hits (" + steps + " of 16, the first beat among them)");
        int b0 = 40;
        for (int v = 0; v < 2; v++) {
            for (int rot = 0; rot < 4; rot++) {
                BluetensLok l = g.lok(v, rot);
                String text = l.build();
                check(text.length() <= 600, "loop file " + BluetensGroove.file(0, v, rot) + " small: " + text.length() + " B");
                BluetensLok back = BluetensLok.parse(text);
                check(back != null && Math.abs(back.ms() - l.ms()) < 1, "loop file parses back");
                check(l.ms() >= 3500000, "it runs an hour: " + (int) (l.ms() / 60000) + " min");
            }
        }
        // the pad plays XAF<b0 % 4> started at its time; every impulse + its lead vs the nearest 16th of the song
        BluetensLok l = g.lok(BluetensGroove.FULL, b0 % 4);
        double start = g.beats[b0] - BluetensGroove.LEAD_MS - BluetensGroove.EARLY_MS;
        double t = start;
        double worst = 0, drift = 0;
        int seen = 0;
        outer:
        for (int si = 0; si < l.sections.size(); si++) {
            BluetensLok.Section sec = l.sections.get(si);
            for (int r = 0; r < sec.repeat; r++) {
                for (BluetensLok.Block b : sec.blocks) {
                    for (int k = 0; k < b.repeat; k++) {
                        int hz = b.freq10 / 10;
                        if (si > 0) {
                            double sound = t + (hz == 50 ? 40 : hz == 100 ? 30 : 0);
                            if (sound > g.beats[g.count - 2]) {
                                break outer;
                            }
                            double near = 1e9;
                            for (int bi = 0; bi + 1 < g.count; bi++) {
                                for (int q = 0; q < 4; q++) {
                                    double gt = g.beats[bi] + q * (g.beats[bi + 1] - g.beats[bi]) / 4.0;
                                    near = Math.min(near, Math.abs(sound - gt));
                                }
                            }
                            if (sound - start <= 30000) {
                                worst = Math.max(worst, near);
                                seen++;
                            }
                            drift = Math.max(drift, near);
                        }
                        t += b.ms() / b.repeat;
                    }
                }
            }
        }
        check(seen > 100 && worst <= 25, "the pad's impulses stay on the song's 16ths for 30 s: " + seen + " hits, worst "
                + Math.round(worst) + " ms");
        System.out.println("groove: " + seen + " impulses in 30 s by the pad's clock, worst " + Math.round(worst)
                + " ms off the grid; over 3 min " + Math.round(drift) + " ms (the watch starts it again on the beat past 35)");
        BluetensMusic.Result vw = g.view(s.ms());
        check(vw.hits.size() > 300, "the picture has the impulses: " + vw.hits.size());
    }

    /** The automatic check: the pad's clock from >stat answers, and the map's offset from the live sound. */
    static void syncCheck() {
        Random rnd = new Random(617);
        // the pad started 137 ms after the tablet assumed; answers take 40..140 ms each way, asked every ~250 ms
        long assumed = 5_000_000_000L;
        long truth = assumed + 137_000_000L;
        BluetensSyncCheck.Clock c = new BluetensSyncCheck.Clock();
        long now = truth + 200_000_000L;
        for (int i = 0; i < 80; i++) {                       // 20 s
            long up = 20_000_000L + (long) (rnd.nextDouble() * 60_000_000L);
            long down = 20_000_000L + (long) (rnd.nextDouble() * 60_000_000L);
            long at = now + up;
            int tick = (int) ((at - truth) / 1_000_000_000L);
            c.sample(now, at + down, tick);
            now += 230_000_000L + (i * 7 % 41) * 1_000_000L;
        }
        int err = (int) ((c.centreNs() - truth) / 1_000_000L);
        check(c.conflicts == 0 && c.widthMs() <= 120 && Math.abs(err) <= 45,
                "pad clock: start found to " + err + " ms (window " + c.widthMs() + " ms, " + c.samples + " answers)");
        // the live sound of a 140 BPM clip against its map: off by +60 ms, then −100 ms, then right
        float[][] lv = live(120, 140, new Random(140));
        int n = lv[0].length;
        BluetensMusic.Song s = BluetensMusic.analyse(db(lv[0]), lv[1], lv[2], n);
        int[] shifts = {3, -5, 0};
        for (int sh : shifts) {
            BluetensSyncCheck h = new BluetensSyncCheck();
            for (int k = 1500; k < 2600; k++) {
                int m = k + sh;
                if (m < 0 || m >= n || rnd.nextInt(40) == 0) {
                    continue;                                 // a dropped block now and then
                }
                h.add(k, (0.3f + lv[1][m]) * lv[0][m] * 12000f * (0.9f + 0.2f * rnd.nextFloat()));  // a hit is louder
            }
            float lag = h.offset(s.felt, s.rhythm, s.n);
            check(!Float.isNaN(lag) && Math.abs(lag - sh * 20) <= 10,
                    "map vs sound: " + (sh * 20) + " ms read as " + lag + " (match " + h.quality + ")");
        }
        // silence: no verdict
        BluetensSyncCheck q = new BluetensSyncCheck();
        for (int k = 0; k < 900; k++) {
            q.add(k, 1f);
        }
        check(Float.isNaN(q.offset(s.felt, s.rhythm, s.n)), "silence gives no verdict");
    }

    static void tempo() throws Exception {
        float[][] lv = live(600, 140, new Random(140));
        int n = lv[0].length;
        BluetensMusic.Song s = BluetensMusic.analyse(db(lv[0]), lv[1], lv[2], n);
        check(s.beat.steady() && Math.abs(s.beat.bpm - 140f) < 1.5f, "tempo " + s.beat.bpm + " BPM, confidence "
                + s.beat.confidence);
        // a 10-minute clip in 2-minute parts: each fits, together they are the clip, to the millisecond
        int total = 0;
        int part = 120000;
        double spread = 0;
        int gaps = 0;
        for (int from = 0; from < s.ms(); from += part) {
            int to = Math.min(s.ms(), from + part);
            BluetensMusic.Result r = BluetensMusic.part(s, from, to, BluetensMusic.FEEL_FULL,
                    new BluetensMusic.Frame(from == 0 ? BluetensMusic.LEAD_MS : 0, from == 0 ? 0 : 300, 3000));
            musicChecks(r, "part " + from / 1000);
            check(r.text.length() <= BluetensMusic.MAX_BYTES, "part fits: " + r.text.length());
            check(r.coarse <= 1, "a 2-minute part keeps its detail: coarse " + r.coarse);
            total += r.musicMs;
            // kicks on the grid: the gaps between bass hits are whole beats (428.6 ms) within a few ms
            int last = -1;
            for (BluetensMusic.Hit h : r.hits) {
                if (h.kind != BluetensMusic.KIND_BASS) {
                    continue;
                }
                if (last >= 0) {
                    double beats = (h.startMs - last) / (60000.0 / 140);
                    spread += Math.abs(beats - Math.round(beats)) * 60000.0 / 140;
                    gaps++;
                }
                last = h.startMs;
            }
        }
        check(total == s.ms(), "parts add up to the clip: " + total + " vs " + s.ms());
        double off = spread / Math.max(1, gaps);
        double raw = gridOff(s);
        check(off < raw * 0.7, "hits on the beat grid: off by " + Math.round(off * 10) / 10.0 + " ms, without the grid "
                + Math.round(raw * 10) / 10.0 + " ms");
        System.out.println("tempo: " + s.beat.bpm + " BPM (" + Math.round(s.beat.confidence * 100) + " %), grid off "
                + Math.round(off * 10) / 10.0 + " ms");
    }

    /** The same measure with no grid (hits on the 20 ms analysis buckets). */
    static double gridOff(BluetensMusic.Song s) {
        BluetensBeat keep = s.beat;
        s.beat = null;
        BluetensMusic.Result r = BluetensMusic.part(s, 0, Math.min(s.ms(), 120000), BluetensMusic.FEEL_BEATS,
                new BluetensMusic.Frame(0, 0, 0));
        s.beat = keep;
        double spread = 0;
        int gaps = 0;
        int last = -1;
        for (BluetensMusic.Hit h : r.hits) {
            if (h.kind == BluetensMusic.KIND_BASS) {
                if (last >= 0) {
                    double beats = (h.startMs - last) / (60000.0 / 140);
                    spread += Math.abs(beats - Math.round(beats)) * 60000.0 / 140;
                    gaps++;
                }
                last = h.startMs;
            }
        }
        return spread / Math.max(1, gaps);
    }

    /** YouTube links → ids; a map on the tablet written and read back (4 bytes a bucket). */
    static void maps(File out) throws Exception {
        String[][] links = {
            {"https://www.youtube.com/watch?v=dQw4w9WgXcQ&t=42s", "dQw4w9WgXcQ"},
            {"https://youtu.be/dQw4w9WgXcQ?si=abc", "dQw4w9WgXcQ"},
            {"https://m.youtube.com/shorts/aBcD_eF-123", "aBcD_eF-123"},
            {"Виж това: https://youtube.com/live/aBcD_eF-123?feature=share", "aBcD_eF-123"},
            {"dQw4w9WgXcQ", "dQw4w9WgXcQ"},
            {"https://example.com/watch?v=short", ""},
            {"", ""},
        };
        for (String[] l : links) {
            check(BluetensMaps.youtubeId(l[0]).equals(l[1]), "youtube id of " + l[0] + " = " + BluetensMaps.youtubeId(l[0]));
        }
        check(BluetensMaps.key("yt:dQw4w9WgXcQ").equals("yt1x_dQw4w9WgXcQ"), "map key " + BluetensMaps.key("yt:dQw4w9WgXcQ"));
        check(BluetensMaps.key("content://x/1").startsWith("f_"), "file key " + BluetensMaps.key("content://x/1"));
        float[][] s = live(240, 140, new Random(9));
        float[] d = db(s[0]);
        File dir = new File(out, "maps");
        BluetensMaps.save(dir, "yt_test", "Тренировка 140", d, s[1], s[2], d.length);
        BluetensMaps.Map m = BluetensMaps.load(dir, "yt_test");
        check(m != null && m.n == d.length && "Тренировка 140".equals(m.name), "map read back");
        long size = new File(dir, "yt_test.map").length();
        check(size < d.length * 4 + 64, "4 bytes a bucket: " + size + " B for " + d.length / 50 + " s");
        double err = 0;
        for (int i = 0; i < d.length; i++) {
            err = Math.max(err, Math.abs(m.rhythm[i] - s[1][i]) + Math.abs(m.tone[i] - s[2][i])
                    + (d[i] > -90 ? Math.abs(m.db[i] - d[i]) / 10 : 0));
        }
        check(err < 0.02, "map values within rounding: " + err);
        // the map makes the same pads' programs as the original curves
        BluetensMusic.Result a = BluetensMusic.part(BluetensMusic.analyse(d, s[1], s[2], d.length), 0, 120000, 1,
                new BluetensMusic.Frame(0, 300, 3000));
        BluetensMusic.Result b = BluetensMusic.part(BluetensMusic.analyse(m.db, m.rhythm, m.tone, m.n), 0, 120000, 1,
                new BluetensMusic.Frame(0, 300, 3000));
        check(Math.abs(a.bass + a.mid + a.high - b.bass - b.mid - b.high) <= 3, "same hits from the map: "
                + (a.bass + a.mid + a.high) + " vs " + (b.bass + b.mid + b.high));
        check(BluetensMaps.load(dir, "missing") == null, "no map → null");
        System.out.println("maps: " + size + " B for " + d.length / 50 + " s (" + size * 60 / (d.length / 50) / 1024 + " KB a minute)");
    }

    static void musicChecks(BluetensMusic.Result r, String what) {
        BluetensLok back = BluetensLok.parse(r.text);
        check(Math.abs(r.lok.ms() - r.totalMs) < 0.001, what + ": program lasts the song exactly: " + r.lok.ms() + " vs "
                + r.totalMs);
        check(Math.abs(back.ms() - r.totalMs) < 0.001, what + ": re-read lasts the same: " + back.ms());
        int blocks = 0;
        double t = 0;
        List<Double> starts = new ArrayList<Double>();
        check(back.sections.size() <= 60, what + ": sections " + back.sections.size());
        for (BluetensLok.Section sec : back.sections) {
            check(sec.blocks.size() <= BluetensMusic.SECTION_BLOCKS, what + ": section of " + sec.blocks.size());
            for (int sr = 0; sr < sec.repeat; sr++)
            for (BluetensLok.Block b : sec.blocks) {
                blocks += sr == 0 ? 1 : 0;                    // blocks as written (a section's R repeats them)
                int hz = b.freq10 / 10;
                check(hz == 50 || hz == 100 || hz == 1000, what + ": Hz divides 1000: " + hz);
                check(b.impulse <= BluetensMusic.PW_MAX, what + ": width " + b.impulse);
                double on = 10000.0 / b.freq10 * b.cluster;
                check(on <= 80.001, what + ": a fused stretch ≤ 80 ms: " + on);
                check(b.interval <= 30000, what + ": pause " + b.interval);
                for (int k = 0; k < b.repeat; k++) {
                    starts.add(t);
                    t += on + b.interval;
                }
            }
        }
        check(blocks <= 2896, what + ": blocks " + blocks);
        int j = 0;
        for (BluetensMusic.Hit h : r.hits) {
            while (j < starts.size() && starts.get(j) < h.startMs - 0.001) {
                j++;                                          // faint gap ticks sit between hits
            }
            check(j < starts.size() && Math.abs(starts.get(j) - h.startMs) < 0.001, what + ": hit at " + h.startMs
                    + " ms lands at " + (j < starts.size() ? starts.get(j) : -1));
        }
    }

    static void write(File dir, String name, String text) throws Exception {
        java.io.FileOutputStream o = new java.io.FileOutputStream(new File(dir, name));
        o.write(text.getBytes("US-ASCII"));
        o.close();
    }

    public static void main(String[] a) throws Exception {
        parsing();
        adverts();
        shellFlow();
        stuck();
        full();
        stream();
        liveDrive();
        liveSwap();
        faceWidth();
        File out = new File(a.length > 0 ? a[0] : ".");
        programs(out);
        manual(out);
        aussie(out);
        music(out);
        normalising(out);
        tempo();
        maps(out);
        syncCheck();
        groove();
        library(new File(System.getProperty("repo", ".")));
        if (fails > 0) {
            System.out.println(fails + " FAILED");
            System.exit(1);
        }
        System.out.println("bluetens sim OK");
    }
}
