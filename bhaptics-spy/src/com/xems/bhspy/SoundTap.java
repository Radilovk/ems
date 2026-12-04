package com.xems.bhspy;

import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioPlaybackCaptureConfiguration;
import android.media.AudioRecord;
import android.media.AudioTimestamp;
import android.media.MediaRecorder;
import android.media.projection.MediaProjection;
import android.os.Process;

/**
 * The headset's own sound → the tablet, as eight bands every 10 ms (T_AUDIO, {@link TabletLink#audio}). Owner,
 * 2026-12: "the sound in the ears and the feeling on the body as one, the widest rhythm one can feel".
 * Source: the game's playback (Android's playback capture: media, game, unknown usages — a game may forbid it) with the
 * user's one "start" on the system's capture question; without that, the headset's microphone (it hears the speakers,
 * and the player). Each frame carries the moment it was captured (AudioRecord's timestamp, not the read time), so the
 * tablet knows exactly how late it is and can put predicted beats on the body together with the ears.
 */
final class SoundTap implements Runnable {
    static final int RATE = 48000;
    static final int SRC_PLAYBACK = 1, SRC_MIC = 2;

    private final TabletLink link;
    private final MediaProjection projection;
    private volatile boolean running = true;
    private Thread thread;
    volatile int source;
    volatile long frames;
    volatile String error = "";
    volatile float level;

    SoundTap(TabletLink link, MediaProjection projection) {
        this.link = link;
        this.projection = projection;
    }

    void start() {
        thread = new Thread(this, "xems-sound");
        thread.start();
    }

    void stop() {
        running = false;
        Thread t = thread;
        if (t != null) t.interrupt();
    }

    private AudioRecord open() {
        AudioFormat f = new AudioFormat.Builder().setEncoding(AudioFormat.ENCODING_PCM_16BIT).setSampleRate(RATE)
            .setChannelMask(AudioFormat.CHANNEL_IN_STEREO).build();
        int min = AudioRecord.getMinBufferSize(RATE, AudioFormat.CHANNEL_IN_STEREO, AudioFormat.ENCODING_PCM_16BIT);
        int buf = Math.max(min, RATE / 25 * 4);           // 40 ms of stereo 16-bit: small = early
        if (projection != null) {
            try {
                AudioPlaybackCaptureConfiguration cfg = new AudioPlaybackCaptureConfiguration.Builder(projection)
                    .addMatchingUsage(AudioAttributes.USAGE_GAME).addMatchingUsage(AudioAttributes.USAGE_MEDIA)
                    .addMatchingUsage(AudioAttributes.USAGE_UNKNOWN).build();
                AudioRecord r = new AudioRecord.Builder().setAudioFormat(f).setBufferSizeInBytes(buf)
                    .setAudioPlaybackCaptureConfig(cfg).build();
                if (r.getState() == AudioRecord.STATE_INITIALIZED) {
                    source = SRC_PLAYBACK;
                    return r;
                }
                r.release();
            } catch (Throwable t) {
                error = "playback " + t.getClass().getSimpleName();
            }
        }
        try {
            AudioRecord r = new AudioRecord(MediaRecorder.AudioSource.UNPROCESSED, RATE, AudioFormat.CHANNEL_IN_STEREO,
                AudioFormat.ENCODING_PCM_16BIT, buf);
            if (r.getState() != AudioRecord.STATE_INITIALIZED) {
                r.release();
                r = new AudioRecord(MediaRecorder.AudioSource.MIC, RATE, AudioFormat.CHANNEL_IN_STEREO,
                    AudioFormat.ENCODING_PCM_16BIT, buf);
            }
            if (r.getState() == AudioRecord.STATE_INITIALIZED) {
                source = SRC_MIC;
                return r;
            }
            r.release();
        } catch (Throwable t) {
            error = error + " mic " + t.getClass().getSimpleName();
        }
        return null;
    }

    @Override
    public void run() {
        Process.setThreadPriority(Process.THREAD_PRIORITY_URGENT_AUDIO);
        AudioRecord r = open();
        if (r == null) {
            if (error.isEmpty()) error = "no audio source";
            return;
        }
        Bands bands = new Bands(RATE);
        short[] pcm = new short[bands.frame * 2];
        AudioTimestamp ts = new AudioTimestamp();
        long read = 0;                                    // frames read so far
        long index = 0;
        try {
            r.startRecording();
            while (running) {
                int got = r.read(pcm, 0, pcm.length);
                if (got <= 0) {
                    error = "read " + got;
                    break;
                }
                for (int i = 0; i + 1 < got; i += 2) {
                    float x = (pcm[i] + pcm[i + 1]) * (0.5f / 32768f);
                    read++;
                    if (bands.add(x)) {
                        long capNs;
                        if (r.getTimestamp(ts, AudioTimestamp.TIMEBASE_MONOTONIC) == AudioRecord.SUCCESS) {
                            capNs = ts.nanoTime + (read - ts.framePosition) * 1000000000L / RATE;
                        } else {
                            capNs = System.nanoTime() - (long) (got / 2 - (i / 2 + 1)) * 1000000000L / RATE;
                        }
                        level = bands.outTotal;
                        frames++;
                        link.audio(capNs, ++index, source, bands.out, bands.outTotal, bands.outPeak);
                    }
                }
            }
        } catch (Throwable t) {
            error = t.getClass().getSimpleName();
        } finally {
            try {
                r.stop();
            } catch (Throwable ignored) {
            }
            r.release();
        }
    }
}
