package com.isaigu.gymapp.wearable.bluetens;

import android.media.AudioManager;
import android.media.MediaPlayer;
import android.view.Surface;

import com.isaigu.gymapp.widget.XemsGuard;

/**
 * What plays an item of the Bluetens music playlist — the clock the pads follow: a file on the tablet
 * ({@link Local}, MediaPlayer) or a YouTube clip ({@link Tube}, the page's video).
 */
abstract class BluetensMedia {
    final BluetensMusicTab m;
    final BluetensMusicTab.Track track;

    BluetensMedia(BluetensMusicTab m, BluetensMusicTab.Track track) {
        this.m = m;
        this.track = track;
    }

    abstract void start();

    abstract void pause();

    abstract void seekTo(int ms);

    abstract int position();

    abstract int duration();

    abstract void release();

    /** Sounding now (a file playing; YouTube playing — not paused by the trainer in it, not buffering, not an ad). */
    abstract boolean playing();

    /** Play a little faster / slower (pitch kept): how the music follows the pad's clock. */
    abstract void rate(float r);

    /** Can start now (YouTube: the clip loaded, its start buffered). */
    boolean ready() {
        return true;
    }

    /** Stopped by itself mid-way (YouTube buffering / an ad that got through). */
    boolean stalled() {
        return false;
    }

    /** ms from {@link #start} to the content really moving (YouTube's own start, learned). */
    int startLatency() {
        return 0;
    }

    /** Chain {@code next} with no gap (both sound-only files). */
    boolean chain(BluetensMedia next) {
        return false;
    }

    void surface(Surface s) {}

    boolean video() {
        return track.video || track.yt.length() > 0;
    }

    static BluetensMedia open(BluetensMusicTab m, BluetensMusicTab.Track t) {
        if (t.yt.length() > 0) {
            Tube tube = new Tube(m, t);
            m.tube().load(t.yt);
            return tube;
        }
        Local l = new Local(m, t);
        return l.mp != null ? l : null;
    }

    // ------------------------------------------------------------------ a file

    static final class Local extends BluetensMedia {
        MediaPlayer mp;

        Local(BluetensMusicTab m, BluetensMusicTab.Track t) {
            super(m, t);
            try {
                MediaPlayer p = new MediaPlayer();
                p.setAudioStreamType(AudioManager.STREAM_MUSIC);
                p.setDataSource(m.app, t.uri);
                p.prepare();                                   // the picture: surface() once it is the one playing
                p.setOnCompletionListener(new Ends(this));
                mp = p;
            } catch (Throwable e) {
                XemsGuard.report("BluetensMedia.open", e);
            }
        }

        @Override
        void start() {
            mp.start();
        }

        @Override
        void pause() {
            if (mp.isPlaying()) {
                mp.pause();
            }
        }

        @Override
        void seekTo(int ms) {
            mp.seekTo(ms);
        }

        @Override
        int position() {
            return mp.getCurrentPosition();
        }

        @Override
        boolean playing() {
            try {
                return mp.isPlaying();
            } catch (Throwable e) {
                return false;
            }
        }

        @Override
        void rate(float r) {
            if (android.os.Build.VERSION.SDK_INT < 23) {
                return;
            }
            try {
                if (mp.isPlaying()) {                        // on a paused player a speed would start it
                    mp.setPlaybackParams(mp.getPlaybackParams().setSpeed(r));
                }
            } catch (Throwable ignored) {
            }
        }

        @Override
        int duration() {
            return mp.getDuration();
        }

        @Override
        void release() {
            try {
                mp.release();
            } catch (Throwable ignored) {
            }
        }

        @Override
        boolean chain(BluetensMedia next) {
            if (!(next instanceof Local) || track.video || next.track.video) {
                return false;
            }
            try {
                mp.setNextMediaPlayer(((Local) next).mp);
                return true;
            } catch (Throwable e) {
                XemsGuard.report("BluetensMedia.chain", e);
                return false;
            }
        }

        @Override
        void surface(Surface s) {
            if (track.video) {
                try {
                    mp.setSurface(s);
                } catch (Throwable ignored) {
                }
            }
        }

        int videoWidth() {
            return mp.getVideoWidth();
        }

        int videoHeight() {
            return mp.getVideoHeight();
        }
    }

    static final class Ends implements MediaPlayer.OnCompletionListener {
        final Local l;

        Ends(Local l) {
            this.l = l;
        }

        @Override
        public void onCompletion(MediaPlayer mp) {
            l.m.completed(l);
        }
    }

    // ------------------------------------------------------------------ a YouTube clip

    static final class Tube extends BluetensMedia {
        Tube(BluetensMusicTab m, BluetensMusicTab.Track t) {
            super(m, t);
        }

        BluetensTube t() {
            return m.tube();
        }

        @Override
        void start() {
            t().play();
        }

        @Override
        void pause() {
            t().pause();
        }

        @Override
        void seekTo(int ms) {
            t().seek(ms);
        }

        @Override
        int position() {
            return t().position();
        }

        @Override
        boolean playing() {
            return t().state == BluetensTube.S_PLAYING;
        }

        @Override
        void rate(float r) {
            t().speed(r);
        }

        @Override
        int duration() {
            int d = t().durationMs();
            return d > 0 ? d : track.song != null ? track.song.ms() : 0;
        }

        @Override
        void release() {
            t().pause();
        }

        @Override
        boolean ready() {
            return t().ready(track.yt);
        }

        @Override
        boolean stalled() {
            if (android.os.SystemClock.elapsedRealtime() - t().playAsked < 6000) {
                return false;                                 // YouTube's own start-up buffering
            }
            int s = t().state;
            return s == BluetensTube.S_BUFFERING || s == BluetensTube.S_AD;
        }

        @Override
        int startLatency() {
            return t().latencyMs;
        }
    }
}
