package com.example.a2dpconnect;

import android.app.Activity;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothA2dp;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothProfile;
import android.content.Context;
import android.media.AudioDeviceInfo;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.Handler;
import android.util.Log;

import java.io.FileOutputStream;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.List;

public class MainActivity extends Activity {
    private static final String TAG = "A2dpConnect";
    private StringBuilder sb = new StringBuilder();

    private void log(String s) {
        sb.append(s).append("\n");
        Log.i(TAG, s);
    }

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(android.graphics.Color.BLACK));
        getWindow().getDecorView().setBackgroundColor(android.graphics.Color.BLACK);
        final String mac = getIntent().getStringExtra("mac");
        final String mode = getIntent().getStringExtra("mode");
        log("start mac=" + mac + " mode=" + mode);
        BluetoothAdapter adapter = BluetoothAdapter.getDefaultAdapter();
        if (adapter == null || !adapter.isEnabled()) {
            log("adapter unavailable/disabled");
            saveAndFinish();
            return;
        }
        boolean ok = adapter.getProfileProxy(this, new BluetoothProfile.ServiceListener() {
            @Override
            public void onServiceConnected(int profile, BluetoothProfile proxy) {
                if (profile != BluetoothProfile.A2DP) return;
                log("A2DP proxy connected: " + proxy);
                try {
                    BluetoothA2dp a2dp = (BluetoothA2dp) proxy;
                    List<BluetoothDevice> conn = a2dp.getConnectedDevices();
                    StringBuilder names = new StringBuilder("connectedBefore:");
                    for (BluetoothDevice d : conn) names.append(" [").append(d.getName()).append("]");
                    log(names.toString());
                    BluetoothDevice dev = adapter.getRemoteDevice(mac);
                    if ("pin".equals(mode)) {
                        pinSequence(proxy, dev, mac);
                    } else {
                        String mName = "disconnect".equals(mode) ? "disconnect" : "connect";
                        Method m = proxy.getClass().getMethod(mName, BluetoothDevice.class);
                        Object r = m.invoke(proxy, dev);
                        log(mName + "(" + dev.getName() + ") -> " + r);
                    }
                } catch (Throwable t) {
                    log("call threw: " + t);
                    if (t instanceof InvocationTargetException) {
                        log("cause: " + ((InvocationTargetException) t).getTargetException());
                    }
                }
            }

            @Override
            public void onServiceDisconnected(int profile) {
                log("A2DP proxy disconnected profile=" + profile);
            }
        }, BluetoothProfile.A2DP);
        log("getProfileProxy=" + ok);
        new Handler().postDelayed(new Runnable() {
            @Override public void run() { saveAndFinish(); }
        }, 20000);
    }

    private void pinSequence(Object proxy, BluetoothDevice dev, final String mac) {
        try {
            Method setActive = proxy.getClass().getMethod("setActiveDevice", BluetoothDevice.class);
            Object r = setActive.invoke(proxy, dev);
            log("setActiveDevice(" + dev.getName() + ") -> " + r);
        } catch (Throwable t) {
            log("setActiveDevice threw: " + t);
            if (t instanceof InvocationTargetException) {
                log("cause: " + ((InvocationTargetException) t).getTargetException());
            }
        }
        new Handler().postDelayed(new Runnable() {
            @Override public void run() { doPin(mac); }
        }, 3000);
    }

    private void doPin(String mac) {
        try {
            AudioManager am = (AudioManager) getSystemService(Context.AUDIO_SERVICE);
            AudioDeviceInfo[] outs = am.getDevices(AudioManager.GET_DEVICES_OUTPUTS);
            log("outputs count=" + outs.length);
            AudioDeviceInfo target = null;
            for (AudioDeviceInfo info : outs) {
                log("output: id=" + info.getId() + " type=" + info.getType() + " name=" + info.getProductName());
                if (info.getType() == AudioDeviceInfo.TYPE_BLUETOOTH_A2DP && mac.equals(info.getAddress())) {
                    target = info;
                }
            }
            if (target == null) {
                log("Major AudioDeviceInfo not found in outputs");
                return;
            }
            Object strategy = null;
            try {
                Object strategies = am.getClass().getMethod("getStrategies").invoke(am);
                for (Object st : (List<?>) strategies) {
                    int[] legacy = (int[]) st.getClass().getMethod("getLegacyStreamTypes").invoke(st);
                    for (int t : legacy) if (t == 3) strategy = st;
                }
            } catch (Throwable t) {
                log("getStrategies failed: " + t);
            }
            Class<?> ada = Class.forName("android.media.AudioDeviceAttributes");
            Object attrs = ada.getConstructor(AudioDeviceInfo.class).newInstance(target);
            if (strategy == null) {
                log("music strategy not found via AudioManager, trying binder int-id path");
                try {
                    Class<?> sm = Class.forName("android.os.ServiceManager");
                    Object binder = sm.getMethod("getService", String.class).invoke(null, "audio");
                    Class<?> ifc = Class.forName("android.media.IAudioService");
                    Object svc = Class.forName("android.media.IAudioService$Stub")
                            .getMethod("asInterface", android.os.IBinder.class).invoke(null, binder);
                    Method setPref = ifc.getMethod("setPreferredDeviceForStrategy", int.class, ada);
                    Method getPref = ifc.getMethod("getPreferredDeviceForStrategy", int.class);
                    Method remPref = null;
                    try {
                        remPref = ifc.getMethod("removePreferredDeviceForStrategy", int.class);
                    } catch (Throwable ignored) {
                    }
                    for (int sid = 0; sid <= 10; sid++) {
                        Object r = setPref.invoke(svc, sid, attrs);
                        Object cur = getPref.invoke(svc, sid);
                        boolean match = cur != null && String.valueOf(cur).contains(mac);
                        log("binder strategy " + sid + " set -> " + r + " preferredSet=" + (cur != null) + " match=" + match);
                        if (match) break;
                        if (remPref != null) {
                            try { remPref.invoke(svc, sid); } catch (Throwable ignored2) {}
                        }
                    }
                } catch (Throwable t) {
                    log("binder pin failed: " + t);
                    if (t instanceof InvocationTargetException) {
                        log("cause: " + ((InvocationTargetException) t).getTargetException());
                    }
                }
                return;
            }
            Method setPref = am.getClass().getMethod("setPreferredDeviceForStrategy", strategy.getClass(), ada);
            Object r = setPref.invoke(am, strategy, attrs);
            log("setPreferredDeviceForStrategy -> " + r);
            Method getPref = am.getClass().getMethod("getPreferredDeviceForStrategy", strategy.getClass());
            Object cur = getPref.invoke(am, strategy);
            log("preferred set=" + (cur != null));
            if (cur != null) {
                try {
                    Object addr = ada.getMethod("getAddress").invoke(cur);
                    log("preferred addr match=" + mac.equals(addr));
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable t) {
            log("doPin threw: " + t);
            if (t instanceof InvocationTargetException) {
                log("cause: " + ((InvocationTargetException) t).getTargetException());
            }
        }
    }

    private void saveAndFinish() {
        try {
            FileOutputStream fos = openFileOutput("result.txt", MODE_PRIVATE);
            fos.write(sb.toString().getBytes("UTF-8"));
            fos.close();
        } catch (Exception ignored) {
        }
        finish();
    }
}
