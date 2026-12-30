package com.gathin.autopatch;

import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.Service;
import android.content.Intent;
import android.os.IBinder;
import android.util.Log;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.util.Map;

public class AutoPatchService extends Service {
    static final String TAG = "AutoPatch";
    static final String APPLY_SCRIPT = "/data/local/tmp/gl/autopatch_apply.sh";
    private Thread worker;

    @Override
    public int onStartCommand(Intent intent, int flags, int startId) {
        startForeground(1, buildNotification("AutoPatch: застосовую патч…"));
        final boolean boot = intent != null && intent.getBooleanExtra("boot", false);
        final boolean sysTest = intent != null && intent.getBooleanExtra("systest", false);
        if (worker == null || !worker.isAlive()) {
            worker = new Thread(new Runnable() {
                @Override public void run() {
                    try {
                        if (boot) Thread.sleep(25000);
                        if (sysTest) doSysTest();
                        else doWork();
                    } catch (Throwable t) {
                        log("worker threw: " + t);
                    } finally {
                        stopSelf();
                    }
                }
            });
            worker.start();
        }
        return START_NOT_STICKY;
    }

    private Notification buildNotification(String text) {
        String ch = "autopatch";
        NotificationManager nm = getSystemService(NotificationManager.class);
        NotificationChannel c = new NotificationChannel(ch, "AutoPatch", NotificationManager.IMPORTANCE_LOW);
        nm.createNotificationChannel(c);
        return new Notification.Builder(this, ch)
                .setContentTitle("AutoPatch")
                .setContentText(text)
                .setSmallIcon(android.R.drawable.stat_notify_sync)
                .build();
    }

    private void log(String s) {
        Log.i(TAG, s);
        try {
            File f = new File(getFilesDir(), "autopatch.log");
            FileOutputStream fos = new FileOutputStream(f, true);
            fos.write((System.currentTimeMillis() + " " + s + "\n").getBytes("UTF-8"));
            fos.close();
        } catch (Throwable ignored) {
        }
    }

    private String readFile(File f) {
        try {
            if (!f.exists()) return "";
            StringBuilder sb = new StringBuilder();
            BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f), "UTF-8"));
            String line;
            while ((line = r.readLine()) != null) sb.append(line).append('\n');
            r.close();
            return sb.toString();
        } catch (Throwable t) {
            return "read error: " + t;
        }
    }

    private String glv8() {
        return getApplicationInfo().nativeLibraryDir + "/libglv8.so";
    }

    private String prepareProfile() throws Exception {
        File out = new File(getFilesDir(), "ph0m_200683.conf");
        InputStream is = getAssets().open("ph0m_200683.conf");
        FileOutputStream fos = new FileOutputStream(out);
        byte[] buf = new byte[4096];
        int n;
        while ((n = is.read(buf)) > 0) fos.write(buf, 0, n);
        fos.close();
        is.close();
        return out.getAbsolutePath();
    }

    private void doSysTest() throws Exception {
        log("systest start");
        File f = new File(getFilesDir(), "run_systest.log");
        f.delete();
        Process p = startGlv8("run_systest.log", "", true);
        p.waitFor();
        log("systest done rc=" + p.exitValue());
        log("systest.log:\n" + readFile(f));
    }

    private Process startGlv8(String logName, String conf, boolean sysTest) throws Exception {
        ProcessBuilder pb = sysTest
                ? new ProcessBuilder(glv8(), "--systest")
                : new ProcessBuilder(glv8(), "--profile", conf, "--tries", "1",
                        "--exec", APPLY_SCRIPT);
        pb.directory(getFilesDir());
        pb.redirectErrorStream(true);
        pb.redirectOutput(ProcessBuilder.Redirect.appendTo(new File(getFilesDir(), logName)));
        Map<String, String> env = pb.environment();
        env.put("GL_NO_PRE_SU", "1");
        env.put("GL_SKIP_MOUNT_SU", "1");
        env.put("GL_SKIP_OTA", "1");
        env.put("GL_PRE_OBJS", "2");
        env.put("GL_RECLAIM_PAGES", "2048");
        env.put("GL_FAST", "1");
        env.put("GL_NO_PROBES", "1");
        env.put("GL_NO_RETRY_EXEC", "1");
        env.put("GL_NO_SYNC", "1");
        env.put("GL_NO_DLOG_HOT", "1");
        env.put("GL_HB_MS", "100");
        env.put("GL_NO_FOPSDUMP", "1");
        env.put("GL_CONSUMER_DELAY_US", "45000");
        env.put("GL_CONSUMER_TAIL_US", "0");
        env.put("GL_SCAN_EARLY", "1");
        env.put("GL_MAIN_CORE", "1");
        env.put("GL_OWNER_CORE", "0");
        env.put("GL_HB_CORE", "2");
        env.put("GL_NO_HOT_PIN", "1");
        env.put("GL_SS_TRACE", "1");
        env.put("GL_FILE_WARM", "128");
        return pb.start();
    }

    private void doWork() throws Exception {
        log("doWork start glv8=" + glv8());
        String conf = prepareProfile();
        File applied = new File(getFilesDir(), "applied.txt");
        File applyLog = new File(getFilesDir(), "apply.log");
        applied.delete();
        applyLog.delete();
        for (int attempt = 1; attempt <= 6; attempt++) {
            applied.delete();
            log("exploit attempt " + attempt + " start");
            Process p = startGlv8("run_normal_" + attempt + ".log", conf, false);
            boolean ok = false;
            boolean exited = false;
            int exitRc = -1;
            for (int i = 0; i < 75 && !ok; i++) {
                Thread.sleep(2000);
                if (applied.exists()) { ok = true; break; }
                if (!p.isAlive() && i > 1) {
                    exited = true;
                    exitRc = p.exitValue();
                    if (applied.exists()) ok = true;
                    break;
                }
            }
            log("attempt " + attempt + " finished ok=" + ok + " exited=" + exited
                    + " rc=" + exitRc + " alive=" + p.isAlive());
            if (ok) {
                log("apply.log: " + readFile(applyLog).replace('\n', '|'));
                log("APPLY OK");
                return;
            }
            if (p.isAlive()) {
                log("glv8 still alive without marker; stopping retries");
                break;
            }
            Thread.sleep(3000);
        }
        log("APPLY FAILED");
    }

    @Override public IBinder onBind(Intent intent) { return null; }
}
