package com.isaigu.gymapp.wearable.bluetens;

import android.os.Build;
import android.webkit.WebView;

import java.lang.reflect.InvocationHandler;

/**
 * A script into every page of one origin <b>before the page's own code</b> — what androidx.webkit's
 * {@code WebViewCompat.addDocumentStartJavaScript} does (YT Контрол uses it), without androidx (the vendor app has
 * none): the same handshake with the WebView's own support-library glue, by reflection. Needs a WebView (Chromium)
 * with the DOCUMENT_START_SCRIPT feature (≈ 2020 on); false = not available, inject at page start instead.
 */
final class BluetensDocStart {
    static final String GLUE = "org.chromium.support_lib_glue.SupportLibReflectionUtil";
    static final String FACTORY = "org.chromium.support_lib_boundary.WebViewProviderFactoryBoundaryInterface";
    static final String PROVIDER = "org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface";

    private BluetensDocStart() {}

    static boolean add(WebView w, String script, String origin) {
        try {
            ClassLoader cl = loader();
            Object f = Class.forName(GLUE, false, cl).getDeclaredMethod("createWebViewProviderFactory").invoke(null);
            if (!(f instanceof InvocationHandler)) {
                return false;
            }
            InvocationHandler factory = (InvocationHandler) f;
            Class<?> fi = Class.forName(FACTORY, false, cl);
            Object feats = factory.invoke(null, fi.getMethod("getSupportedFeatures"), new Object[0]);
            boolean has = false;
            if (feats instanceof String[]) {
                for (String s : (String[]) feats) {
                    has |= s != null && s.startsWith("DOCUMENT_START_SCRIPT");
                }
            }
            if (!has) {
                return false;
            }
            Object p = factory.invoke(null, fi.getMethod("createWebView", WebView.class), new Object[] {w});
            if (!(p instanceof InvocationHandler)) {
                return false;
            }
            Class<?> wi = Class.forName(PROVIDER, false, cl);
            Object h = ((InvocationHandler) p).invoke(null, wi.getMethod("addDocumentStartJavaScript", String.class,
                    String[].class), new Object[] {script, new String[] {origin}});
            return h != null;
        } catch (Throwable t) {
            android.util.Log.w("xems", "BluetensDocStart: " + t);
            return false;
        }
    }

    static ClassLoader loader() throws Exception {
        if (Build.VERSION.SDK_INT >= 28) {
            return WebView.getWebViewClassLoader();
        }
        Object provider = Class.forName("android.webkit.WebViewFactory").getMethod("getProvider").invoke(null);
        return provider.getClass().getClassLoader();
    }
}
