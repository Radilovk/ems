package com.isaigu.gymapp.wearable.vr;

/**
 * The headset's sound → what the body feels (owner, 2026-12: "the sound in the ears and the feeling on the body as
 * one, the widest rhythm one can feel; the strong hits a little stronger, within limits"). The listener on the headset
 * (bhaptics-spy SoundTap) sends eight bands every 10 ms with the moment they were captured; this is XEMS's music
 * engine (MusicPlayerEngine / MusicSync) made live, plus what a live stream needs:
 * <ul>
 * <li><b>Strength</b> = loudness (relative to the last seconds' peak, MusicSync's dB map) mixed with the rhythm —
 * band onsets (bass 50 %, mids 35 %, highs 15 %, each against its own slow level, so a sustained voice or engine does
 * not hide the hits), normalised by the strong hits of the last second. A rhythmic track leans on the beat (65 %).</li>
 * <li><b>On the beat, not after it</b>: the tempo (autocorrelation of the onsets, 65–210 BPM) and its phase (each hit
 * on the beat corrects it) predict the next beat; its pulse is sent early by exactly the way to the body minus the
 * way to the ears, so the suit and the ears meet. Hits off the beat (a punch, an explosion, a fill) come at once.</li>
 * <li><b>Accent</b>: a hit among the strongest of the moment while the sound is loud gets a short extra on top of the
 * trainer's ceiling ({@link VrDrive}: ≤ 10 % of it, ≤ 8 points, ≤ 3 a second; the absolute limits stay).</li>
 * <li><b>Impulse frequency by tone</b>: bass-heavy → the row's low Hz (a thump), bright → the high Hz (a buzz),
 * as the music player does; the treble-vs-bass balance against this sound's own range.</li>
 * </ul>
 * Pure Java (scripts/vr-sound-sim). The receiver thread feeds it; VrDrive reads it every 10 ms.
 */
public final class VrSound implements VrSoundSink {
    public static final VrSound INSTANCE = new VrSound();

    /** Captured → in the ears (headset mixer → speakers), ms. Estimated; the trainer's nudge corrects the sum. */
    public static final int EAR_MS = 35;
    /** Tablet write → felt on the body (BLE command + the suit), ms. */
    public static final int BODY_MS = 45;
    static final long FRAME_NS = 10000000L;
    static final long STALE_NS = 300000000L;
    private static final int RING = 600;                 // 6 s of onsets for the tempo
    private static final int LAG_MIN = 28, LAG_MAX = 92;  // frames: 214 … 65 BPM
    private static final long HOLD_NS = 50000000L;       // a pulse holds full this long, then decays
    private static final float DECAY = 0.85f;            // per 10 ms after the hold (= the player's 0.72 / 20 ms)

    // ---------------------------------------------------------------- live state (synchronized)
    private long lastArrive;
    private long lastCap;
    private float lagMsEma = -1;
    private int source;
    private double peakDb = -30;
    private float loud;
    private double slowB = -60, slowM = -60, slowH = -60;
    private boolean slowInit;
    private double follow = 1, global = 1;
    private float prevOnset;
    private long lastEventNs;
    private final float[] env = new float[RING];
    private int envN;
    private long frames;
    // tempo + phase
    private double periodFrames;
    private double lastPf;
    private int stable;
    private double conf;
    private boolean locked;
    private long nextBeat;
    private long beatIdx;
    private long firedIdx = -1;
    private long matchedIdx = -1;
    private int misses;
    private float beatStrength = 0.7f;
    // pulses: reactive and predicted
    private float rxAmp;
    private long rxAt;
    private float pdAmp;
    private long pdAt;
    // accent
    private long accentUntil;
    private float accentAmt;
    private long lastAccent;
    // tone
    private double toneMean, toneDev = 6;
    private boolean toneInit;
    private float tone = 0.5f;
    // stats
    private int predicted;
    private int reactive;
    private volatile int nudgeMs;

    /** The trainer's "earlier / later" (VrSettings), ms: + = the body later. */
    public void setNudgeMs(int ms) {
        nudgeMs = Math.max(-120, Math.min(120, ms));
    }

    @Override
    public void onVrSound(long captureNs, long arriveNs, int src, long index, float[] bands, float total, float peak) {
        feed(captureNs, arriveNs, src, bands, total);
    }

    private static double db(double p) {
        return 10 * Math.log10(Math.max(p, 1e-12));
    }

    public synchronized void feed(long capNs, long arriveNs, int src, float[] b, float total) {
        if (lastArrive == 0 || arriveNs - lastArrive > STALE_NS) {
            reset();
        }
        lastArrive = arriveNs;
        lastCap = capNs;
        source = src;
        frames++;
        float lag = (arriveNs - capNs) / 1e6f;
        lagMsEma = lagMsEma < 0 ? lag : lagMsEma + 0.05f * (lag - lagMsEma);

        // loudness against the last seconds' peak (MusicSync's dB map, sensitivity ~30)
        double d = db(total);
        peakDb = d > peakDb ? d : Math.max(-45, peakDb - 0.015);
        float target = 0;
        if (d > -70) {
            double floorDb = -43.4;
            double n = (d - peakDb - floorDb) / -floorDb;
            target = (float) Math.pow(Math.max(0, Math.min(1, n)), 1.12);
        }
        loud += (target - loud) * (target > loud ? 0.9f : 0.5f);

        // onsets per band group against their own slow level
        double bass = db(b[0] + b[1] + b[2]);
        double mid = db(b[3] + b[4] + b[5]);
        double high = db(b[6] + b[7]);
        if (!slowInit) {
            slowB = bass;
            slowM = mid;
            slowH = high;
            slowInit = true;
        }
        double flux = target <= 0 ? 0 : 0.50 * Math.max(0, bass - slowB) + 0.35 * Math.max(0, mid - slowM)
                + 0.15 * Math.max(0, high - slowH);
        slowB += 0.106 * (bass - slowB);
        slowM += 0.106 * (mid - slowM);
        slowH += 0.106 * (high - slowH);
        follow = Math.max(flux, follow * 0.985);
        global = Math.max(flux, global * 0.9995);
        double strong = Math.max(0.5, Math.max(follow, global * 0.08));
        float on = (float) Math.min(1, flux / strong);
        env[(int) (envN++ % RING)] = on;

        // tone: bright vs bass against this sound's own range
        if (target > 0) {
            double diff = db(b[5] + b[6] + b[7]) - bass;
            if (!toneInit) {
                toneMean = diff;
                toneInit = true;
            }
            toneMean += 0.004 * (diff - toneMean);
            toneDev += 0.004 * (Math.abs(diff - toneMean) - toneDev);
            float raw = (float) Math.max(0, Math.min(1, 0.5 + (diff - toneMean) / (2.5 * Math.max(2, toneDev))));
            tone += (raw - tone) * 0.08f;
        }

        if (frames % 50 == 0 && envN >= 300) {
            tempo();
        }
        advance(capNs);

        // an onset: on the predicted beat (already on the body / about to be) or a hit of its own → at once
        long t = capNs - FRAME_NS / 2;
        if (on >= 0.3f && on > prevOnset && t - lastEventNs > 90000000L) {
            lastEventNs = t;
            boolean onBeat = false;
            if (locked && nextBeat > 0) {
                long p = periodNs();
                long k = Math.round((t - nextBeat) / (double) p);
                long bt = nextBeat + k * p;
                long err = t - bt;
                if (Math.abs(err) < 0.18 * p) {
                    onBeat = true;
                    nextBeat += (long) (0.35 * err);
                    if (k <= 0) matchedIdx = beatIdx + k;
                    beatStrength += 0.3f * (on - beatStrength);
                    misses = 0;
                }
            } else if (periodFrames > 0) {
                nextBeat = t + periodNs();                 // the phase starts on the first clear hit
                beatIdx++;
            }
            if (!onBeat && (!locked || on >= 0.35f)) {
                pulse(false, on, arriveNs);
            }
        }
        prevOnset = on;
    }

    private long periodNs() {
        return (long) (periodFrames * FRAME_NS);
    }

    /** Beats whose time has passed in the captured sound move on; a beat with no hit near it is a miss. */
    private void advance(long capNow) {
        if (nextBeat <= 0 || periodFrames <= 0) {
            return;
        }
        long p = periodNs();
        while (nextBeat + p / 2 < capNow) {
            if (locked && matchedIdx != beatIdx) {
                misses++;
            }
            nextBeat += p;
            beatIdx++;
        }
        if (misses >= 4) {
            locked = false;
            stable = 0;
            misses = 0;
        }
    }

    /** The tempo from the onsets' autocorrelation (mean removed), weighted towards ~120 BPM. */
    private void tempo() {
        int n = Math.min(RING, envN);
        float[] x = new float[n];
        double mean = 0;
        for (int i = 0; i < n; i++) {
            x[i] = env[(int) ((envN - n + i) % RING)];
            mean += x[i];
        }
        mean /= n;
        double r0 = 0;
        for (int i = 0; i < n; i++) {
            x[i] -= mean;
            r0 += x[i] * x[i];
        }
        if (r0 < 1e-6) {
            conf = 0;
            locked = false;
            return;
        }
        double[] r = new double[LAG_MAX + 2];
        for (int l = LAG_MIN - 1; l <= LAG_MAX + 1; l++) {
            double s = 0;
            for (int i = l; i < n; i++) s += x[i] * x[i - l];
            r[l] = s / r0;
        }
        int best = -1;
        double bestW = -1;
        for (int l = LAG_MIN; l <= LAG_MAX; l++) {
            if (r[l] < r[l - 1] || r[l] < r[l + 1]) continue;          // peaks only
            double o = Math.log(l / 50.0) / Math.log(2);
            double w = r[l] * Math.exp(-0.5 * (o / 0.9) * (o / 0.9));
            if (w > bestW) {
                bestW = w;
                best = l;
            }
        }
        if (best < 0) {
            conf = 0;
            locked = false;
            return;
        }
        double a = r[best - 1], c = r[best + 1], m = r[best];
        double den = a - 2 * m + c;
        double pf = best + (Math.abs(den) > 1e-9 ? 0.5 * (a - c) / den : 0);
        conf = m;
        stable = lastPf > 0 && Math.abs(pf - lastPf) / pf < 0.04 ? stable + 1 : 0;
        lastPf = pf;
        if (conf < 0.12) {
            locked = false;
            return;
        }
        if (!locked && stable >= 2 && conf > 0.2) {
            locked = true;
            misses = 0;
            if (periodFrames <= 0 || nextBeat <= 0) {
                nextBeat = 0;
            }
        }
        periodFrames = locked ? pf : (periodFrames <= 0 ? pf : periodFrames + 0.5 * (pf - periodFrames));
        if (locked) {
            periodFrames = pf;
        }
    }

    private void pulse(boolean pred, float amp, long at) {
        if (pred) {
            pdAmp = amp;
            pdAt = at;
            predicted++;
        } else {
            rxAmp = amp;
            rxAt = at;
            reactive++;
        }
        if (amp >= 0.8f && loud >= 0.65f && at - lastAccent > 300000000L) {
            lastAccent = at;
            accentUntil = at + 110000000L;
            accentAmt = Math.max(0.3f, Math.min(1f, (amp - 0.8f) / 0.2f));
        }
    }

    private static float shape(float amp, long at, long now) {
        if (at <= 0 || now < at) {
            return 0;
        }
        long dt = now - at;
        if (dt < HOLD_NS) {
            return amp;
        }
        return amp * (float) Math.pow(DECAY, (dt - HOLD_NS) / (double) FRAME_NS);
    }

    /** The predicted beat goes out when its time comes: beat (captured) + ears − body + the trainer's nudge. */
    private void firePredicted(long now) {
        if (!locked || nextBeat <= 0 || firedIdx == beatIdx) {
            return;
        }
        long sendAt = nextBeat + (EAR_MS - BODY_MS + nudgeMs) * 1000000L;
        if (now >= sendAt && now - sendAt < 60000000L) {
            firedIdx = beatIdx;
            pulse(true, Math.max(0.45f, beatStrength), now);
        }
    }

    // ---------------------------------------------------------------- read (VrDrive, every 10 ms)

    public synchronized boolean active(long now) {
        return lastArrive > 0 && now - lastArrive < STALE_NS;
    }

    /** 0 … 1: what the body should feel now. */
    public synchronized float level(long now) {
        if (!active(now)) {
            return 0;
        }
        firePredicted(now);
        if (loud <= 0.001f) {
            return 0;
        }
        float rhythm = Math.max(shape(rxAmp, rxAt, now), shape(pdAmp, pdAt, now));
        float mix = locked ? 0.65f : 0.5f;
        float l = (1 - mix) * loud + mix * rhythm;
        return Math.max(0.01f, Math.min(1, l));
    }

    /** 0 … 1 while an accent runs (a strongest hit while loud), else 0. */
    public synchronized float accent(long now) {
        return active(now) && now < accentUntil ? accentAmt : 0;
    }

    /** 0 = bass-heavy … 1 = bright. */
    public synchronized float tone() {
        return tone;
    }

    public synchronized int bpm() {
        return locked && periodFrames > 0 ? (int) Math.round(6000.0 / periodFrames) : 0;
    }

    public synchronized boolean locked() {
        return locked;
    }

    /** Captured → arrived on the tablet, ms (−1 unknown). */
    public synchronized int lagMs() {
        return Math.round(lagMsEma);
    }

    public synchronized int source() {
        return source;
    }

    public synchronized int predictedCount() {
        return predicted;
    }

    public synchronized int reactiveCount() {
        return reactive;
    }

    private void reset() {
        peakDb = -30;
        loud = 0;
        slowInit = false;
        follow = 1;
        global = 1;
        envN = 0;
        frames = 0;
        periodFrames = 0;
        lastPf = 0;
        stable = 0;
        locked = false;
        nextBeat = 0;
        beatIdx = 0;
        firedIdx = -1;
        matchedIdx = -1;
        misses = 0;
        rxAmp = 0;
        pdAmp = 0;
        accentUntil = 0;
        toneInit = false;
        tone = 0.5f;
        lagMsEma = -1;
    }
}
