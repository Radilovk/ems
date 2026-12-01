package com.isaigu.gymapp.wearable.bluetens;

import android.app.Activity;
import android.app.Fragment;
import android.app.FragmentManager;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;

import com.isaigu.gymapp.dialog.MusicPlaylistEntry;
import com.isaigu.gymapp.dialog.MusicPlaylistStorage;
import com.isaigu.gymapp.dialog.MusicTrackLabel;

import java.util.List;

/**
 * "＋ Песни" on the Bluetens music tab: the system file picker (audio, several at once), with no hook in the
 * activity — a headless fragment gets the result (as {@code MiFitnessLogImport}). The songs join the music
 * player's own playlist ({@code MusicPlaylistStorage}), so both places share one list.
 */
public final class BluetensMusicPick {
    public interface Done {
        void onAdded(Uri last);
    }

    static final String TAG = "xems_bluetens_music_pick";
    static final int REQ = 0x4260;
    static Done pending;
    /** One file, only read (a YouTube clip's own copy for its map): not added to the library. */
    static boolean one;

    private BluetensMusicPick() {}

    public static void pick(Activity a, Done cb) {
        start(a, cb, false);
    }

    public static void pickOne(Activity a, Done cb) {
        start(a, cb, true);
    }

    static void start(Activity a, Done cb, boolean single) {
        try {
            pending = cb;
            one = single;
            FragmentManager fm = a.getFragmentManager();
            Fragment old = fm.findFragmentByTag(TAG);
            if (old != null) {
                fm.beginTransaction().remove(old).commitAllowingStateLoss();
                fm.executePendingTransactions();
            }
            fm.beginTransaction().add(new Host(), TAG).commitAllowingStateLoss();
            fm.executePendingTransactions();
        } catch (Throwable t) {
            android.util.Log.w("xems", "BluetensMusicPick.pick", t);
        }
    }

    static void add(Activity a, Intent data, Uri uri, List<MusicPlaylistEntry> list) {
        try {
            int flags = data.getFlags() & Intent.FLAG_GRANT_READ_URI_PERMISSION;
            if (flags != 0) {
                a.getContentResolver().takePersistableUriPermission(uri, flags);
            }
        } catch (Throwable ignored) {
        }
        for (MusicPlaylistEntry e : list) {
            if (uri.equals(e.uri)) {
                return;
            }
        }
        list.add(new MusicPlaylistEntry(uri, MusicTrackLabel.resolve(a, uri)));
    }

    public static final class Host extends Fragment {
        @Override
        public void onCreate(android.os.Bundle b) {
            super.onCreate(b);
            if (b != null) {
                return;
            }
            try {
                Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
                i.addCategory(Intent.CATEGORY_OPENABLE);
                i.setType("*/*");
                i.putExtra(Intent.EXTRA_MIME_TYPES, new String[] {"audio/*", "video/*"});   // songs and workout clips
                i.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, !one);
                i.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION);
                startActivityForResult(i, REQ);
            } catch (Throwable t) {
                android.util.Log.w("xems", "BluetensMusicPick.start", t);
                done();
            }
        }

        @Override
        public void onActivityResult(int req, int res, Intent data) {
            super.onActivityResult(req, res, data);
            Done cb = pending;
            pending = null;
            Uri last = null;
            Activity a = getActivity();
            if (req == REQ && res == Activity.RESULT_OK && data != null && a != null && one) {
                last = data.getData();
                if (last == null && data.getClipData() != null && data.getClipData().getItemCount() > 0) {
                    last = data.getClipData().getItemAt(0).getUri();
                }
            } else if (req == REQ && res == Activity.RESULT_OK && data != null && a != null) {
                try {
                    List<MusicPlaylistEntry> list = MusicPlaylistStorage.load(a);
                    ClipData clip = data.getClipData();
                    if (clip != null) {
                        for (int k = 0; k < clip.getItemCount(); k++) {
                            Uri u = clip.getItemAt(k).getUri();
                            if (u != null) {
                                add(a, data, u, list);
                                last = u;
                            }
                        }
                    } else if (data.getData() != null) {
                        last = data.getData();
                        add(a, data, last, list);
                    }
                    MusicPlaylistStorage.save(a, list);
                } catch (Throwable t) {
                    android.util.Log.w("xems", "BluetensMusicPick.result", t);
                }
            }
            if (cb != null) {
                cb.onAdded(last);
            }
            done();
        }

        void done() {
            try {
                getFragmentManager().beginTransaction().remove(this).commitAllowingStateLoss();
            } catch (Throwable ignored) {
            }
        }
    }
}
