package com.isaigu.gymapp.widget;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.net.Uri;
import android.text.TextUtils;
import android.widget.Toast;

import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.isaigu.gymapp.BaseActivity;
import com.isaigu.gymapp.BaseDialogFragment;
import com.isaigu.gymapp.bean.DeviceBean;
import com.isaigu.gymapp.bean.ProgramDataBean;
import com.isaigu.gymapp.bean.TrainProgram;
import com.isaigu.gymapp.bean.TrainUser;
import com.isaigu.gymapp.bean.vo.RegisterProtocolVO;
import com.isaigu.gymapp.dialog.ActivePauseStorage;
import com.isaigu.gymapp.dialog.EditUserPersonalDataDialog;
import com.isaigu.gymapp.dialog.EditUserProgramDataDialog;
import com.isaigu.gymapp.fragment.MainFragment;
import com.isaigu.gymapp.mgr.DataMgr;
import com.isaigu.gymapp.message.MessageDispatcher;
import com.isaigu.gymapp.utils.FileUtils;

import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/**
 * Local-only data layer: users, programs, training history and suits stay on the tablet.
 * Cloud sync to xemsplus.com is bypassed after login (see {@link XemsLocalApi}).
 *
 * <p>Roles: a new tablet starts in the admin setup ({@link XemsLicense#isSetupMode()}): every
 * module is open and any EMS suit found over BLE can be paired. The admin then ends the setup
 * (Settings → Tablet and data); from then on only the allowed suits are shown: the ones paired
 * in the setup plus the ones the licence server lists for the customer's key.
 */
public final class XemsLocalStore {
    private static final String PREFS = "xems_local_store";
    /** Read by XemsLicenseClient too (reported to the server as ems_local). */
    private static final String KEY_PAIRED_MACS = "paired_macs";
    private static final String KEY_NEXT_USER_ID = "next_user_id";
    private static final String KEY_NEXT_PROGRAM_ID = "next_program_id";
    private static final String KEY_NEXT_DEVICE_ID = "next_device_id";
    private static final String KEY_MIGRATED = "migrated_v1";
    /** Programs deleted on the tablet: a cloud sync in the setup must not bring them back. */
    private static final String KEY_DELETED_PROGRAMS = "deleted_program_ids";

    static final String FILE_USERS = "file_name_user_data";
    static final String FILE_OFFLINE_USERS = "file_name_offline_user_data";
    static final String FILE_DEVICES = "file_name_device_data";
    static final String FILE_PROGRAMS = "file_name_train_data";
    /** The programs that came from the vendor's cloud, put aside (owner, 1.1.263): kept, not shown. */
    static final String FILE_HIDDEN_PROGRAMS = "xems_hidden_programs";
    private static final String KEY_HID_CLOUD_PROGRAMS = "hid_cloud_programs_v1";
    private static final String KEY_HIDDEN_PROGRAM_NAMES = "hidden_program_names";
    private static final String FILE_PROTOCOL = "file_name_register_protocol_data";

    private static final long FIRST_USER_ID = 100000L;

    private XemsLocalStore() {}

    // ================================================================ roles

    /** Admin setup of a new tablet: pairs any suit, imports backups, ends the setup. */
    public static boolean isAdminSession() {
        Context ctx = getAppContext();
        if (ctx != null) {
            XemsLicense.init(ctx);
        }
        return XemsLicense.isSetupMode();
    }

    public static boolean isUserSession() {
        return !isAdminSession();
    }

    /**
     * Any suit found may be paired: the admin's setup, or the studio's Deep Wave tablet (owner, 1.1.683 — set on the
     * tablet, the suit it connects is allowed at once, nothing on the server).
     */
    static boolean pairsAny() {
        if (isAdminSession()) return true;
        try {
            Context ctx = getAppContext();
            if (ctx == null) return false;
            int m = XemsDwMode.mode(ctx);
            return m == XemsDwMode.ONLY || m == XemsDwMode.STUDIO;   // and the studio's tablet (1.1.685)
        } catch (Throwable t) {
            return false;
        }
    }

    /** Ends the admin setup: the customer's profile with the allowed suits only. */
    public static void finishSetup() {
        XemsLicense.finishSetup();
    }

    // ================================================================ start

    /** Replaces the cloud bootstrap in MainFragment.initData (with or without network). */
    public static void bootstrapOnline(MainFragment fragment) {
        try {
            Context ctx = fragment != null && fragment.getParentActivity() != null
                    ? fragment.getParentActivity() : getAppContext();
            loadDevices(ctx);
            loadProtocol();
            loadUsers();
            loadPrograms();
            migrateOnce(ctx);
            XemsDossier.init(ctx, new DossierSink());
            XemsDossier.changed();                     // clients not on the server yet go up (only what differs)
            XemsClientSync.start(ctx);
            MessageDispatcher.dispatchEventMessage((short) 0x69);
            MessageDispatcher.dispatchEventMessage((short) 0x6a);
            // No cloud merge in the admin setup any more (1.1.330): the coach's vendor-cloud customers never land on
            // a customer's tablet; the studio's clients come from the licence server (XemsDossier) only.
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "bootstrapOnline", t);
        }
    }

    private static Set<String> deletedPrograms() {
        Set<String> out = new HashSet<>();
        Context ctx = getAppContext();
        if (ctx == null) {
            return out;
        }
        for (String id : prefs(ctx).getString(KEY_DELETED_PROGRAMS, "").split(",")) {
            if (id.trim().length() > 0) {
                out.add(id.trim());
            }
        }
        return out;
    }

    private static void rememberDeletedProgram(long id) {
        Context ctx = getAppContext();
        if (ctx == null) {
            return;
        }
        Set<String> ids = deletedPrograms();
        if (ids.add(String.valueOf(id))) {
            StringBuilder b = new StringBuilder();
            for (String s : ids) {
                if (b.length() > 0) {
                    b.append(',');
                }
                b.append(s);
            }
            prefs(ctx).edit().putString(KEY_DELETED_PROGRAMS, b.toString()).apply();
        }
    }

    public static void loadUsers() {
        DataMgr dm = DataMgr.getInstance();
        List<TrainUser> users = readList(FILE_USERS, TrainUser.class);
        if (users == null) {
            users = new ArrayList<>();
        }
        // Users made offline by the old app never reached the cloud: take them in once.
        List<TrainUser> offline = readList(FILE_OFFLINE_USERS, TrainUser.class);
        if (offline != null && !offline.isEmpty()) {
            users.addAll(offline);
            FileUtils.saveListData(FILE_OFFLINE_USERS, TrainUser.class, new ArrayList<TrainUser>());
        }
        ensureSampleUser(users);
        followHiddenPrograms(users);
        dm.trainUsers = users;
        // Offline users of the old app all had id 0: give each its own id.
        for (int i = 0; i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (u != null && u.id == 0) {
                u.id = nextUserId();
            }
        }
        saveUsers();
    }

    /** Id of the sample client (local ids start at -100000, so it never meets one). */
    static final long SAMPLE_USER_ID = -1L;

    /** The demo client and training (1.1.198; before: "Примерен клиент", "Тренировка 1"). */
    static final String DEMO_NAME = "Demo";
    static final String DEMO_PROGRAM = "Main";
    /** The names the demo program had before: "Test" until 1.1.334, "Тренировка 1" / "Workout 1" before 1.1.198. */
    private static final String[] OLD_DEMO_PROGRAMS = {"Test", "Тренировка 1", "Workout 1"};
    /** The base settings of "Main" were put in (once per tablet; later edits stay). */
    private static final String KEY_BASE_MAIN = "base_main_v1";

    /**
     * A ready demo client is always on the list (put back if it was removed): a full profile, so the
     * manual defaults, the AI and the automatic mode all have something to work with.
     */
    private static void ensureSampleUser(List<TrainUser> users) {
        TrainUser s = null;
        for (int i = 0; i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (u != null && u.id == SAMPLE_USER_ID) {
                s = u;
                break;
            }
        }
        if (s == null) {
            s = new TrainUser();
            s.id = SAMPLE_USER_ID;
            s.gender = com.isaigu.gymapp.bean.Gender.Female;
            s.height = 168;
            s.weight = 64f;
            java.util.Calendar cal = java.util.Calendar.getInstance();
            cal.add(java.util.Calendar.YEAR, -38);
            s.birtyday = cal.getTime();
            s.createTime = new Date();
            users.add(0, s);
        }
        if (s.name == null || "Примерен клиент".equals(s.name) || "Sample client".equals(s.name)) {
            s.name = DEMO_NAME;
            s.nickName = DEMO_NAME;
        }
        if (s.trainName == null || s.trainName.length() == 0 || isOldDemoName(s.trainName)) {
            s.trainName = DEMO_PROGRAM;
        }
        demoProfile(s);
    }

    /** Goal, fitness, focus zones and state of the demo client — only where nothing is set yet. */
    private static void demoProfile(TrainUser s) {
        try {
            Context c = getAppContext();
            if (c == null) {
                return;
            }
            SharedPreferences p = XemsLocalUserForm.prefs(c);
            String id = String.valueOf(s.id);
            if (p.getString("u" + id, "").length() > 0) {
                return;                                    // edited by the trainer: theirs
            }
            p.edit().putString("u" + id, "tone|mid|").putString("focus" + id, "abs,glutes")
                    .putString("cond" + id, "desk,stress").apply();
            java.util.Set<String> none = new java.util.HashSet<String>();
            s.remark = XemsLocalUserForm.summaryOf("tone", "mid", none)
                    + XemsLocalUserForm.extras("abs,glutes", "desk,stress", "");
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "demo profile", t);
        }
    }

    public static void loadPrograms() {
        DataMgr dm = DataMgr.getInstance();
        List<TrainProgram> programs = readList(FILE_PROGRAMS, TrainProgram.class);
        if (programs == null) {
            programs = new ArrayList<>();
        }
        for (int i = 0; i < programs.size(); i++) {
            repairSeededProgram(programs.get(i));
        }
        dm.trainData = programs;
        renameSeededProgram(dm);
        hideCloudProgramsOnce(dm);
        seedDefaultProgramIfNeeded();
        applyBaseSettingsOnce(dm);
        ActivePauseStorage.mergeList(dm.trainData);
        savePrograms();
    }

    public static void loadDevices(Context ctx) {
        DataMgr dm = DataMgr.getInstance();
        List<DeviceBean> devices = readList(FILE_DEVICES, DeviceBean.class);
        if (devices == null) {
            devices = new ArrayList<>();
        }
        dm.deviceBeanList = devices;
    }

    private static void loadProtocol() {
        RegisterProtocolVO vo = (RegisterProtocolVO) FileUtils.getData(FILE_PROTOCOL, RegisterProtocolVO.class);
        if (vo != null) {
            DataMgr.getInstance().registerProtocolVO = vo;
        }
    }

    /**
     * First start of this version on a tablet already in use (locked at once by XemsLicense):
     * the suits it knew from the cloud stay allowed, so nobody loses a suit on update.
     */
    private static void migrateOnce(Context ctx) {
        if (ctx == null || prefs(ctx).getBoolean(KEY_MIGRATED, false)) {
            return;
        }
        if (!isAdminSession() && getPairedMacs(ctx).isEmpty()) {
            List<DeviceBean> devices = DataMgr.getInstance().deviceBeanList;
            Set<String> macs = new HashSet<>();
            for (int i = 0; devices != null && i < devices.size(); i++) {
                DeviceBean d = devices.get(i);
                if (d != null && !TextUtils.isEmpty(d.macAddress)) {
                    macs.add(macKey(d.macAddress));
                }
            }
            savePairedMacs(ctx, macs);
        }
        prefs(ctx).edit().putBoolean(KEY_MIGRATED, true).apply();
    }

    // ================================================================ suits

    /** Paired in the setup + listed by the licence server. */
    public static boolean isAllowed(Context ctx, String mac) {
        if (TextUtils.isEmpty(mac)) {
            return false;
        }
        String k = macKey(mac);
        if (getPairedMacs(ctx).contains(k)) {
            return true;
        }
        Iterator<String> it = XemsLicense.allowedEms().iterator();
        while (it.hasNext()) {
            if (k.equals(macKey(it.next()))) {
                return true;
            }
        }
        return false;
    }

    /**
     * Connect dialog device list: start empty — only BLE-discovered suits are added
     * ({@link #onDiscovered}). Registered devices stay in {@link DataMgr#deviceBeanList}.
     */
    public static List<DeviceBean> filterDevices(Context ctx, List<DeviceBean> source) {
        return new ArrayList<>();
    }

    private static final android.os.Handler MAIN = new android.os.Handler(android.os.Looper.getMainLooper());

    /** Names of the suits seen over BLE (MAC key → advertised name), shown instead of the MAC. */
    private static final java.util.Map<String, String> SEEN_NAMES =
            new java.util.concurrent.ConcurrentHashMap<String, String>();

    /**
     * BleMgr, for every BLE find: is it an EMS suit? Anything else (phones, headsets, TVs) is
     * never shown. A suit is: a name with "EMS" in it; a name starting "NBee" (the app's own
     * suit filter); the suit maker's advertising data (manufacturer 0xF0F1, what the app reads
     * from its suits); or a MAC the tablet already knows (paired, on the list, from the server).
     */
    public static boolean isEmsDevice(Object model, byte[] makerData) {
        try {
            String mac = (String) readField(model, "address");
            String name = (String) readField(model, "name");
            String n = name == null ? "" : name.trim();
            String up = n.toUpperCase();
            boolean ems = up.contains("EMS") || up.startsWith("NBEE")
                    || (makerData != null && makerData.length > 0)
                    || (mac != null && (knownDevice(mac) != null || isAllowed(getAppContext(), mac)));
            if (ems && mac != null && n.length() > 0) {
                SEEN_NAMES.put(macKey(mac), n);
            }
            return ems;
        } catch (Throwable t) {
            return true;                            // never hide a suit because of us
        }
    }

    /** The advertised name of a suit, else its MAC. */
    static String displayName(String mac) {
        String n = mac != null ? SEEN_NAMES.get(macKey(mac)) : null;
        return n != null && n.length() > 0 ? n : mac;
    }

    private static Object readField(Object o, String name) throws Exception {
        java.lang.reflect.Field f = o.getClass().getField(name);
        return f.get(o);
    }

    /**
     * BLE scan found a suit that is not in the dialog list yet (called from DeviceAdapter
     * .discoverDevice on the BLE thread). It is shown when it may be used: any suit in the setup,
     * an allowed one after (e.g. a suit the server just added). The list belongs to the
     * RecyclerView, so it only changes on the main thread. Kept on the tablet once it connects
     * ({@link #onDeviceConnected}).
     */
    public static void onDiscovered(final Object adapter, final String mac, final String sign) {
        try {
            if (adapter == null || TextUtils.isEmpty(mac) || TextUtils.isEmpty(sign)) {
                return;
            }
            if (!pairsAny() && !isAllowed(getAppContext(), mac)) {
                return;
            }
            MAIN.post(new Runnable() {
                @Override
                public void run() {
                    showDiscovered(adapter, mac, sign);
                }
            });
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "onDiscovered", t);
        }
    }

    /** BLE freshness timer expired — remove suit from the connect dialog list. */
    public static void onScanLost(final Object adapter, final String mac) {
        if (adapter == null || TextUtils.isEmpty(mac)) {
            return;
        }
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                removeFromAdapterList(adapter, mac);
            }
        });
    }

    @SuppressWarnings("unchecked")
    private static void removeFromAdapterList(Object adapter, String mac) {
        try {
            java.lang.reflect.Field f = adapter.getClass().getDeclaredField("list");
            f.setAccessible(true);
            List<DeviceBean> list = (List<DeviceBean>) f.get(adapter);
            if (list == null) {
                return;
            }
            String k = macKey(mac);
            synchronized (list) {
                for (int i = list.size() - 1; i >= 0; i--) {
                    DeviceBean d = list.get(i);
                    if (d != null && k.equals(macKey(d.macAddress))) {
                        list.remove(i);
                        // Per-row "selected" flags go by position: drop this row's flag too.
                        try {
                            java.lang.reflect.Field sf = adapter.getClass().getDeclaredField("selects");
                            sf.setAccessible(true);
                            List<Boolean> selects = (List<Boolean>) sf.get(adapter);
                            if (selects != null && i < selects.size()) {
                                selects.remove(i);
                            }
                        } catch (NoSuchFieldException ignored) {
                            // an adapter without per-row flags
                        }
                        break;
                    }
                }
            }
            adapter.getClass().getMethod("notifyDataSetChanged").invoke(adapter);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "onScanLost", t);
        }
    }

    private static void showDiscovered(Object adapter, String mac, String sign) {
        try {
            java.lang.reflect.Field f = adapter.getClass().getDeclaredField("list");
            f.setAccessible(true);
            List<DeviceBean> list = (List<DeviceBean>) f.get(adapter);
            if (list == null) {
                return;
            }
            String k = macKey(mac);
            synchronized (list) {
                for (int i = 0; i < list.size(); i++) {
                    DeviceBean d = list.get(i);
                    if (d != null && k.equals(macKey(d.macAddress))) {
                        return;                      // already there (the adapter keeps it fresh)
                    }
                }
                DeviceBean bean = knownDevice(mac);
                if (bean == null) {
                    bean = new DeviceBean();
                    bean.macAddress = mac;
                    bean.name = displayName(mac);
                    bean.id = Long.valueOf(nextDeviceId());
                } else if (bean.name == null || bean.name.equals(bean.macAddress)) {
                    bean.name = displayName(mac);
                }
                bean.connectedSign = sign;
                list.add(bean);
                // The adapter keeps a "selected" flag per row, by position: one more row, one more
                // flag (else onBindViewHolder reads past the end of it).
                try {
                    java.lang.reflect.Field sf = adapter.getClass().getDeclaredField("selects");
                    sf.setAccessible(true);
                    List<Boolean> selects = (List<Boolean>) sf.get(adapter);
                    if (selects != null) {
                        while (selects.size() < list.size()) {
                            selects.add(Boolean.FALSE);
                        }
                    }
                } catch (NoSuchFieldException ignored) {
                    // an adapter without per-row flags
                }
            }
            adapter.getClass().getMethod("notifyDataSetChanged").invoke(adapter);
            java.lang.reflect.Method timer = adapter.getClass().getDeclaredMethod("start_mac_address_timer", String.class);
            timer.setAccessible(true);
            timer.invoke(adapter, mac);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "showDiscovered", t);
        }
    }

    /**
     * A suit connected in a connect dialog. In the setup this pairs it to the tablet; either way
     * it is kept in the tablet's device list.
     */
    public static void onDeviceConnected(String mac) {
        try {
            Context ctx = getAppContext();
            if (ctx == null || TextUtils.isEmpty(mac)) {
                return;
            }
            if (pairsAny()) {
                Set<String> macs = getPairedMacs(ctx);
                if (macs.add(macKey(mac))) {
                    savePairedMacs(ctx, macs);
                }
            } else if (!isAllowed(ctx, mac)) {
                return;
            }
            ensureDeviceRecord(mac);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "onDeviceConnected", t);
        }
    }

    public static int pairedCount(Context ctx) {
        return getPairedMacs(ctx).size();
    }

    public static void autoSelectFirstProgram(Object dialog) {
        try {
            if (dialog == null) {
                return;
            }
            Class<?> cls = dialog.getClass();
            java.lang.reflect.Field f = cls.getDeclaredField("programDatas");
            f.setAccessible(true);
            List<?> programs = (List<?>) f.get(dialog);
            if (programs == null || programs.isEmpty()) {
                return;
            }
            TrainProgram first = (TrainProgram) programs.get(0);
            java.lang.reflect.Method m = cls.getDeclaredMethod("updateSelectedProgram", TrainProgram.class);
            m.setAccessible(true);
            m.invoke(dialog, first);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "autoSelectFirstProgram", t);
        }
    }

    // ================================================================ users / programs

    /** Save user locally — called instead of cloud submitUserData / updateUserData. */
    public static void saveUser(BaseActivity activity, TrainUser user, boolean isUpdate) {
        if (activity == null || user == null) {
            return;
        }
        DataMgr dm = DataMgr.getInstance();
        if (!isUpdate) {
            user.id = nextUserId();
            user.createTime = new Date();
            if (dm.trainUsers == null) {
                dm.trainUsers = new ArrayList<>();
            }
            dm.trainUsers.add(user);
        } else {
            dm.addOrUpdateTrainUser(user);
        }
        saveUsers();
        MessageDispatcher.dispatchEventMessage((short) 0x69);
        activity.showTips(tr("Потребителят е запазен локално", "User saved locally"));
    }

    /** Save a user without a dialog (the clients' own profiles, XemsClientSync). */
    static void saveUserQuiet(TrainUser user, boolean isUpdate) {
        DataMgr dm = DataMgr.getInstance();
        if (!isUpdate) {
            user.id = nextUserId();
            user.createTime = new Date();
            if (dm.trainUsers == null) {
                dm.trainUsers = new ArrayList<>();
            }
            dm.trainUsers.add(user);
        } else {
            dm.addOrUpdateTrainUser(user);
        }
        saveUsers();
        MessageDispatcher.dispatchEventMessage((short) 0x69);
    }

    public static void finishUserDialog(EditUserPersonalDataDialog dialog) {
        if (dialog == null) {
            return;
        }
        BaseActivity activity = dialog.getParentActivity();
        if (activity != null && dialog instanceof BaseDialogFragment) {
            activity.closeDialogFragment((BaseDialogFragment) dialog);
        }
    }

    /** Save program locally — called instead of cloud program API. */
    public static void saveProgram(BaseActivity activity, EditUserProgramDataDialog dialog,
                                   TrainProgram program, String name) {
        if (activity == null || dialog == null || program == null || TextUtils.isEmpty(name)) {
            return;
        }
        try {
            program.name = name;
            storeProgram(program);
            MessageDispatcher.dispatchEventMessage((short) 0x6a);
            activity.showTips(tr("Програмата е запазена локално", "Program saved locally"));
            activity.closeDialogFragment(dialog);
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "saveProgram", t);
            activity.showTips(tr("Грешка при запазване", "Save failed"));
        }
    }

    /** Add or replace a program in the tablet list (new id when it has none). */
    static void storeProgram(TrainProgram program) {
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainData == null) {
            dm.trainData = new ArrayList<>();
        }
        if (program.id == null || program.id.longValue() <= 0) {
            program.id = Long.valueOf(nextProgramId());
        }
        dm.addOrUpdateTrainProgram(program);
        savePrograms();
    }

    static void removeProgram(long id) {
        rememberDeletedProgram(id);
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainData == null) {
            return;
        }
        for (int i = dm.trainData.size() - 1; i >= 0; i--) {
            TrainProgram p = dm.trainData.get(i);
            if (p != null && p.id != null && p.id.longValue() == id) {
                dm.trainData.remove(i);
            }
        }
        savePrograms();
    }

    // ================================================================ backup

    public static boolean exportBackup(Activity activity, Uri dest) {
        if (activity == null || dest == null) {
            return false;
        }
        try {
            JSONObject root = new JSONObject();
            root.put("version", 1);
            root.put("exportedAt", System.currentTimeMillis());
            root.put("users", JSON.toJSON(dmList(FILE_USERS, TrainUser.class)));
            root.put("programs", JSON.toJSON(dmList(FILE_PROGRAMS, TrainProgram.class)));
            root.put("devices", JSON.toJSON(dmList(FILE_DEVICES, DeviceBean.class)));
            root.put("records", JSON.toJSON(XemsLocalApi.allRecords()));
            root.put("pairedMacs", JSON.toJSON(getPairedMacs(activity)));
            String json = root.toJSONString();
            OutputStream out = activity.getContentResolver().openOutputStream(dest);
            if (out == null) {
                return false;
            }
            out.write(json.getBytes("UTF-8"));
            out.flush();
            out.close();
            Toast.makeText(activity, tr("Данните са експортирани", "Data exported"), Toast.LENGTH_LONG).show();
            return true;
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "exportBackup", t);
            Toast.makeText(activity, tr("Експортът не успя", "Export failed"), Toast.LENGTH_LONG).show();
            return false;
        }
    }

    /** Only in the admin setup: a backup carries paired suits, so the customer cannot import. */
    public static boolean importBackup(Activity activity, Uri src) {
        if (activity == null || src == null) {
            return false;
        }
        if (!isAdminSession()) {
            Toast.makeText(activity, tr("Импорт има само при настройка на таблета",
                    "Import is only available in the tablet setup"), Toast.LENGTH_LONG).show();
            return false;
        }
        try {
            InputStream in = activity.getContentResolver().openInputStream(src);
            if (in == null) {
                return false;
            }
            BufferedReader reader = new BufferedReader(new InputStreamReader(in, "UTF-8"));
            StringBuilder sb = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                sb.append(line).append('\n');
            }
            reader.close();
            JSONObject root = JSON.parseObject(sb.toString());
            if (root == null) {
                return false;
            }
            List<TrainUser> users = parseList(root.getJSONArray("users"), TrainUser.class);
            List<TrainProgram> programs = parseList(root.getJSONArray("programs"), TrainProgram.class);
            List<DeviceBean> devices = parseList(root.getJSONArray("devices"), DeviceBean.class);
            if (users != null) {
                DataMgr.getInstance().trainUsers = users;
                FileUtils.saveListData(FILE_USERS, TrainUser.class, users);
            }
            if (programs != null) {
                DataMgr.getInstance().trainData = programs;
                ActivePauseStorage.mergeList(programs);
                FileUtils.saveListData(FILE_PROGRAMS, TrainProgram.class, programs);
            }
            if (devices != null) {
                DataMgr.getInstance().deviceBeanList = devices;
                FileUtils.saveListData(FILE_DEVICES, DeviceBean.class, devices);
            }
            if (root.containsKey("records")) {
                XemsLocalApi.replaceRecords(root.getJSONArray("records"));
            }
            if (root.containsKey("pairedMacs")) {
                Set<String> macs = new HashSet<>();
                List<String> list = JSON.parseArray(root.getJSONArray("pairedMacs").toJSONString(), String.class);
                if (list != null) {
                    for (int i = 0; i < list.size(); i++) {
                        macs.add(macKey(list.get(i)));
                    }
                }
                savePairedMacs(activity, macs);
            }
            // New ids must not collide with the imported ones.
            bumpCounters(activity);
            MessageDispatcher.dispatchEventMessage((short) 0x69);
            MessageDispatcher.dispatchEventMessage((short) 0x6a);
            Toast.makeText(activity, tr("Данните са импортирани", "Data imported"), Toast.LENGTH_LONG).show();
            return true;
        } catch (Throwable t) {
            android.util.Log.e("xems_local", "importBackup", t);
            Toast.makeText(activity, tr("Импортът не успя", "Import failed"), Toast.LENGTH_LONG).show();
            return false;
        }
    }

    // ================================================================ internals

    /**
     * A tablet with no program gets "Workout 1": the app's own factory template (its units: work
     * length in seconds, 1200 = 20 min), under our name and a tablet id.
     */
    private static void seedDefaultProgramIfNeeded() {
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainData != null && !dm.trainData.isEmpty()) {
            return;
        }
        TrainProgram p = TrainProgram.getTrainProgramTemplate1();
        p.id = Long.valueOf(nextProgramId());
        p.name = DEMO_PROGRAM;
        applyBaseSettings(p);
        try {
            ActivePauseStorage.save(p);
        } catch (Throwable ignored) {
        }
        Context ctx = getAppContext();
        if (ctx != null) {
            prefs(ctx).edit().putBoolean(KEY_BASE_MAIN, true).apply();
        }
        dm.trainData = new ArrayList<>();
        dm.trainData.add(p);
    }

    private static boolean isOldDemoName(String name) {
        for (String old : OLD_DEMO_PROGRAMS) {
            if (old.equals(name)) {
                return true;
            }
        }
        return false;
    }

    /**
     * The base settings of the program "Main" (owner, 1.1.334), per mode — strength and work length untouched:
     * <ul>
     *   <li>Основен: 40 Hz, 4 : 4 s, 350 µs, soft rise / fall 0.5 s, double impulse on (2nd impulse 7 Hz);</li>
     *   <li>Мускули: 80 Hz, 5 : 4 s with a plain pause, 350 µs, soft rise / fall 1 s;</li>
     *   <li>Кардио: 7 Hz, 350 µs, no second impulse, the shortest pause the limits allow (1 s);</li>
     *   <li>Масаж: 120 Hz, 1 : 1 s, 150 µs, no soft rise / fall set (the absolute limits still hold a 0.3 s rise).</li>
     * </ul>
     */
    static void applyBaseSettings(TrainProgram p) {
        if (p == null) {
            return;
        }
        base(p.programDataBean, 40, 350, 4, 4, 500, 500, true, 7);
        base(p.muscleTrainingProgramDataBean, 80, 350, 5, 4, 1000, 1000, false, 0);
        ProgramDataBean cardio = p.aerobicTrainingProgramDataBean;
        base(cardio, 7, 350, cardio != null && cardio.pulseContinue > 0 ? cardio.pulseContinue : 15, 1,
                cardio != null ? cardio.inputRamp : 0, cardio != null ? cardio.outputRamp : 0, false, 0);
        base(p.massageModeProgramDataBean, 120, 150, 1, 1, 0, 0, false, 0);
    }

    private static void base(ProgramDataBean b, int hz, int pw, int on, int off, int rampIn, int rampOut,
            boolean dbl, int hz2) {
        if (b == null) {
            return;
        }
        b.hz = hz;
        b.pulseWidth = pw;
        b.pulseContinue = on;
        b.pulsePause = off;
        b.inputRamp = rampIn;
        b.outputRamp = rampOut;
        b.activePause = dbl;
        if (dbl) {
            b.pauseHz = hz2;
            if (b.pauseStrenthPercent <= 0) {
                b.pauseStrenthPercent = 10;        // as the parameters dialog does when the switch goes on
            }
        } else {
            b.pauseHz = 0;
            b.pauseStrenthPercent = 0;
        }
    }

    /** Once per tablet: the base settings go into the stored program "Main" (a tablet already in use gets them too). */
    private static void applyBaseSettingsOnce(DataMgr dm) {
        Context ctx = getAppContext();
        if (ctx == null || prefs(ctx).getBoolean(KEY_BASE_MAIN, false) || dm.trainData == null) {
            return;
        }
        for (int i = 0; i < dm.trainData.size(); i++) {
            TrainProgram p = dm.trainData.get(i);
            if (p != null && DEMO_PROGRAM.equals(p.name)) {
                applyBaseSettings(p);
                try {
                    ActivePauseStorage.save(p);
                } catch (Throwable ignored) {
                }
                android.util.Log.i("xems_local", "base settings put into " + DEMO_PROGRAM);
                prefs(ctx).edit().putBoolean(KEY_BASE_MAIN, true).apply();
                return;
            }
        }
    }

    /**
     * Once (owner, 1.1.263): the home screen's program list keeps only the demo ("Test"); the vendor's programs
     * that came from its cloud (fitness, drainage, cardio, definition, resistance…) are put aside in
     * {@link #FILE_HIDDEN_PROGRAMS} — not deleted — and the cloud adds no more (XemsLocalApi). Programs made on the
     * tablet after this stay on the list.
     */
    private static void hideCloudProgramsOnce(DataMgr dm) {
        Context ctx = getAppContext();
        if (ctx == null || prefs(ctx).getBoolean(KEY_HID_CLOUD_PROGRAMS, false) || dm.trainData == null) {
            return;
        }
        List<TrainProgram> keep = new ArrayList<>();
        List<TrainProgram> hide = new ArrayList<>();
        for (int i = 0; i < dm.trainData.size(); i++) {
            TrainProgram p = dm.trainData.get(i);
            if (p == null) {
                continue;
            }
            if (DEMO_PROGRAM.equals(p.name)) {
                keep.add(p);
            } else {
                hide.add(p);
            }
        }
        if (!hide.isEmpty()) {
            List<TrainProgram> aside = readList(FILE_HIDDEN_PROGRAMS, TrainProgram.class);
            if (aside == null) {
                aside = new ArrayList<>();
            }
            aside.addAll(hide);
            FileUtils.saveListData(FILE_HIDDEN_PROGRAMS, TrainProgram.class, aside);
            StringBuilder names = new StringBuilder(prefs(ctx).getString(KEY_HIDDEN_PROGRAM_NAMES, ""));
            for (TrainProgram p : hide) {
                if (p.name != null) {
                    names.append(names.length() > 0 ? "\n" : "").append(p.name);
                }
            }
            prefs(ctx).edit().putString(KEY_HIDDEN_PROGRAM_NAMES, names.toString()).apply();
        }
        dm.trainData = keep;
        prefs(ctx).edit().putBoolean(KEY_HID_CLOUD_PROGRAMS, true).apply();
        android.util.Log.i("xems_local", "cloud programs put aside: " + hide.size());
    }

    /** A client whose program was put aside trains with the demo program (not with a name that is gone). */
    private static void followHiddenPrograms(List<TrainUser> users) {
        Context ctx = getAppContext();
        String all = ctx == null ? "" : prefs(ctx).getString(KEY_HIDDEN_PROGRAM_NAMES, "");
        if (all.length() == 0) {
            return;
        }
        Set<String> hidden = new HashSet<>(java.util.Arrays.asList(all.split("\n")));
        for (int i = 0; i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (u != null && u.trainName != null && hidden.contains(u.trainName)) {
                u.trainName = DEMO_PROGRAM;
            }
        }
    }

    /**
     * The demo program under an old name ("Test", "Тренировка 1", "Workout 1") becomes "Main"; the clients
     * pointing at it by name follow. Nothing happens once a "Main" exists.
     */
    private static void renameSeededProgram(DataMgr dm) {
        TrainProgram old = null;
        for (int i = 0; i < dm.trainData.size(); i++) {
            TrainProgram p = dm.trainData.get(i);
            if (p == null) {
                continue;
            }
            if (DEMO_PROGRAM.equals(p.name)) {
                return;
            }
            if (old == null && isOldDemoName(p.name)) {
                old = p;
            }
        }
        if (old == null) {
            return;
        }
        old.name = DEMO_PROGRAM;
        boolean users = false;
        if (dm.trainUsers != null) {
            for (int i = 0; i < dm.trainUsers.size(); i++) {
                TrainUser u = dm.trainUsers.get(i);
                if (u != null && isOldDemoName(u.trainName)) {
                    u.trainName = DEMO_PROGRAM;
                    users = true;
                }
            }
        }
        if (users) {
            saveUsers();
        }
    }

    /**
     * 1.1.86–1.1.89 seeded "Workout 1" with a work length of 20 — read by the app as 20 seconds,
     * so the training stopped by itself. Such a program gets the factory template's settings.
     */
    private static boolean repairSeededProgram(TrainProgram p) {
        if (p == null || p.programDataBean == null || p.massageModeProgramDataBean == null
                || !("Тренировка 1".equals(p.name) || "Workout 1".equals(p.name))) {
            return false;
        }
        if (p.programDataBean.workLength != 20 || p.programDataBean.hz != 85
                || p.programDataBean.pulseContinue != 4 || p.programDataBean.pulsePause != 4
                || p.massageModeProgramDataBean.workLength != 10) {
            return false;
        }
        TrainProgram t = TrainProgram.getTrainProgramTemplate1();
        p.useType = t.useType;
        p.programDataBean = t.programDataBean;
        p.muscleTrainingProgramDataBean = t.muscleTrainingProgramDataBean;
        p.aerobicTrainingProgramDataBean = t.aerobicTrainingProgramDataBean;
        p.massageModeProgramDataBean = t.massageModeProgramDataBean;
        return true;
    }

    static Context getAppContext() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            java.lang.reflect.Method m = at.getMethod("currentApplication");
            return (Context) m.invoke(null);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    private static DeviceBean knownDevice(String mac) {
        List<DeviceBean> list = DataMgr.getInstance().deviceBeanList;
        String k = macKey(mac);
        for (int i = 0; list != null && i < list.size(); i++) {
            DeviceBean d = list.get(i);
            if (d != null && k.equals(macKey(d.macAddress))) {
                return d;
            }
        }
        return null;
    }

    private static void ensureDeviceRecord(String mac) {
        if (knownDevice(mac) != null) {
            return;
        }
        DataMgr dm = DataMgr.getInstance();
        if (dm.deviceBeanList == null) {
            dm.deviceBeanList = new ArrayList<>();
        }
        DeviceBean bean = new DeviceBean();
        bean.macAddress = mac;
        bean.name = displayName(mac);
        bean.id = Long.valueOf(nextDeviceId());
        dm.deviceBeanList.add(bean);
        saveDevices();
    }

    private static Set<String> getPairedMacs(Context ctx) {
        Set<String> out = new HashSet<>();
        if (ctx == null) {
            return out;
        }
        String raw = prefs(ctx).getString(KEY_PAIRED_MACS, "");
        if (TextUtils.isEmpty(raw)) {
            return out;
        }
        String[] parts = raw.split(",");
        for (int i = 0; i < parts.length; i++) {
            String k = macKey(parts[i]);
            if (k.length() > 0) {
                out.add(k);
            }
        }
        return out;
    }

    private static void savePairedMacs(Context ctx, Set<String> macs) {
        if (ctx == null) {
            return;
        }
        StringBuilder sb = new StringBuilder();
        Iterator<String> it = macs.iterator();
        while (it.hasNext()) {
            if (sb.length() > 0) {
                sb.append(',');
            }
            sb.append(it.next());
        }
        prefs(ctx).edit().putString(KEY_PAIRED_MACS, sb.toString()).apply();
    }

    /** One spelling for a MAC: AA:BB:CC:DD:EE:FF, aabbccddeeff and AA-BB-… all match. */
    static String macKey(String mac) {
        if (mac == null) {
            return "";
        }
        StringBuilder b = new StringBuilder();
        String up = mac.trim().toUpperCase();
        int n = 0;
        for (int i = 0; i < up.length(); i++) {
            char c = up.charAt(i);
            if ((c >= '0' && c <= '9') || (c >= 'A' && c <= 'F')) {
                if (n > 0 && n % 2 == 0) {
                    b.append(':');
                }
                b.append(c);
                n++;
            }
        }
        return b.toString();
    }

    /** Local users get negative ids, so they never meet the positive ids of cloud users. */
    private static long nextUserId() {
        Context ctx = getAppContext();
        long id = ctx == null ? FIRST_USER_ID : prefs(ctx).getLong(KEY_NEXT_USER_ID, FIRST_USER_ID);
        List<TrainUser> users = DataMgr.getInstance().trainUsers;
        for (int i = 0; users != null && i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (u != null && -u.id >= id) {
                id = -u.id + 1;
            }
        }
        if (ctx != null) {
            prefs(ctx).edit().putLong(KEY_NEXT_USER_ID, id + 1).apply();
        }
        return -id;
    }

    /** Above every program id on the tablet (cached cloud programs keep their ids). */
    private static long nextProgramId() {
        Context ctx = getAppContext();
        long id = ctx == null ? 1L : prefs(ctx).getLong(KEY_NEXT_PROGRAM_ID, 1L);
        List<TrainProgram> programs = DataMgr.getInstance().trainData;
        for (int i = 0; programs != null && i < programs.size(); i++) {
            TrainProgram p = programs.get(i);
            if (p != null && p.id != null && p.id.longValue() >= id) {
                id = p.id.longValue() + 1;
            }
        }
        if (ctx != null) {
            prefs(ctx).edit().putLong(KEY_NEXT_PROGRAM_ID, id + 1).apply();
        }
        return id;
    }

    private static long nextDeviceId() {
        Context ctx = getAppContext();
        long id = ctx == null ? 1L : prefs(ctx).getLong(KEY_NEXT_DEVICE_ID, 1L);
        List<DeviceBean> devices = DataMgr.getInstance().deviceBeanList;
        for (int i = 0; devices != null && i < devices.size(); i++) {
            DeviceBean d = devices.get(i);
            if (d != null && d.id != null && d.id.longValue() >= id) {
                id = d.id.longValue() + 1;
            }
        }
        if (ctx != null) {
            prefs(ctx).edit().putLong(KEY_NEXT_DEVICE_ID, id + 1).apply();
        }
        return id;
    }

    /** After an import: the next ids start above the imported ones. */
    private static void bumpCounters(Context ctx) {
        prefs(ctx).edit()
                .remove(KEY_NEXT_USER_ID).remove(KEY_NEXT_PROGRAM_ID).remove(KEY_NEXT_DEVICE_ID)
                .apply();
        // Each call scans its list and stores the next free id.
        nextUserId();
        nextProgramId();
        nextDeviceId();
    }

    /**
     * Fields the app's own lists read without a null check: the user list compares every
     * client's inputId (null → the Users screen crashes). Local clients never had one.
     */
    private static void repairUsers(List<TrainUser> users) {
        if (users == null) {
            return;
        }
        for (int i = 0; i < users.size(); i++) {
            TrainUser u = users.get(i);
            if (u == null) {
                continue;
            }
            if (u.inputId == null || u.inputId.length() == 0) {
                u.inputId = String.valueOf(Math.abs(u.id));
            }
            if (u.name == null) {
                u.name = "";
            }
            if (u.nickName == null) {
                u.nickName = u.name;
            }
        }
    }

    private static void saveUsers() {
        repairUsers(DataMgr.getInstance().trainUsers);
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainUsers != null) {
            FileUtils.saveListData(FILE_USERS, TrainUser.class, dm.trainUsers);
        }
        XemsDossier.changed();                          // the server copy follows (only what changed)
    }

    /** Remove a client without a dialog (removed on another tablet of the studio). */
    static void removeUserQuiet(long id) {
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainUsers == null) {
            return;
        }
        for (int i = dm.trainUsers.size() - 1; i >= 0; i--) {
            TrainUser u = dm.trainUsers.get(i);
            if (u != null && u.id == id) {
                dm.trainUsers.remove(i);
            }
        }
        saveUsers();
        MessageDispatcher.dispatchEventMessage((short) 0x69);
    }

    /** How the client dossier (XemsDossier) writes the tablet list. */
    static final class DossierSink implements XemsDossier.Sink {
        @Override
        public void save(TrainUser u, boolean isUpdate) {
            saveUserQuiet(u, isUpdate);
        }

        @Override
        public void remove(long id) {
            removeUserQuiet(id);
        }
    }

    static void savePrograms() {
        DataMgr dm = DataMgr.getInstance();
        if (dm.trainData != null) {
            FileUtils.saveListData(FILE_PROGRAMS, TrainProgram.class, dm.trainData);
        }
    }

    private static void saveDevices() {
        DataMgr dm = DataMgr.getInstance();
        if (dm.deviceBeanList != null) {
            FileUtils.saveListData(FILE_DEVICES, DeviceBean.class, dm.deviceBeanList);
        }
    }

    @SuppressWarnings("unchecked")
    static <T> List<T> readList(String key, Class<T> clazz) {
        Object raw = FileUtils.getDataList(key, clazz);
        if (raw instanceof List) {
            return (List<T>) raw;
        }
        return null;
    }

    private static <T> List<T> dmList(String key, Class<T> clazz) {
        List<T> list = readList(key, clazz);
        return list != null ? list : new ArrayList<T>();
    }

    static <T> List<T> parseList(com.alibaba.fastjson.JSONArray arr, Class<T> clazz) {
        if (arr == null) {
            return null;
        }
        return JSON.parseArray(arr.toJSONString(), clazz);
    }

    static String tr(String bg, String en) {
        return XemsLang.isBg() ? bg : en;
    }
}
