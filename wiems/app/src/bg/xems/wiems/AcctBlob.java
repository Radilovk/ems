package bg.xems.wiems;

/**
 * The owner's own WiemsPro login for this personal-use app, kept XOR+base64 encoded (obfuscation, not security) and
 * decoded at run time, so every build carries it with no build secret. The build-secret {@link AcctSecret} and device
 * prefs still override it.
 */
final class AcctBlob {
    private static final String K = "xems-wiems-acct";
    private static final String E = "E1cPFkwCHRwtEk8XTQET";
    private static final String P = "GgYLFhRDUVddERkEAlQSG1cJQx5AWAQJFRtYAVZFTwQ=";

    private AcctBlob() {
    }

    static String email() {
        return dec(E);
    }

    static String passMd5() {
        return dec(P);
    }

    private static String dec(String s) {
        try {
            byte[] b = android.util.Base64.decode(s, android.util.Base64.DEFAULT);
            for (int i = 0; i < b.length; i++) b[i] = (byte) (b[i] ^ K.charAt(i % K.length()));
            return new String(b, "UTF-8");
        } catch (Throwable t) {
            return "";
        }
    }
}
