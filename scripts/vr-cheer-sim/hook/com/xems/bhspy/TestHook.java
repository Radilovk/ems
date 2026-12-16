package com.xems.bhspy;

import java.net.InetAddress;
import java.util.List;

/** The sim's door into the package-private TabletLink. */
public final class TestHook {
    public interface Commands extends TabletLink.Commands {
    }

    public static Object start(InetAddress target, int port, Commands c) throws java.io.IOException {
        TabletLink t = new TabletLink(target, port);
        t.setCommands(c);
        t.start();
        return t;
    }

    public static void tick(Object o, List<String> games, String now) {
        TabletLink t = (TabletLink) o;
        if (!t.linked()) return;
        t.now(0x07, now);
        t.apps(games);
    }

    public static boolean linked(Object o) {
        return ((TabletLink) o).linked();
    }

    public static void stop(Object o) {
        ((TabletLink) o).stop();
    }
}
