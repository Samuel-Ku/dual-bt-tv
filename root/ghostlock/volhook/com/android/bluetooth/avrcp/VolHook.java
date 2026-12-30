package com.android.bluetooth.avrcp;

import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothDevice;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.Method;

public class VolHook {
    static Object sMgr;
    static boolean sRegistered;

    public static void init(Object mgr) {
        try {
            if (sRegistered) return;
            sMgr = mgr;
            Field f = mgr.getClass().getDeclaredField("mContext");
            f.setAccessible(true);
            Context ctx = (Context) f.get(mgr);
            ctx.registerReceiver(new VolReceiver(), new IntentFilter("gathin.SETVOL"));
            sRegistered = true;
            Log.i("VolHook", "registered mgr=" + mgr + " ctx=" + ctx);
        } catch (Throwable t) {
            Log.e("VolHook", "init failed", t);
        }
    }

    public static void handle(Intent intent) {
        try {
            String mac = intent.getStringExtra("mac");
            int vol = intent.getIntExtra("vol", -1);
            Log.i("VolHook", "handle mac=" + mac + " vol=" + vol);
            if (mac == null || vol < 0) return;
            BluetoothAdapter ad = BluetoothAdapter.getDefaultAdapter();
            if (ad == null) return;
            BluetoothDevice dev = ad.getRemoteDevice(mac);
            Method m = sMgr.getClass().getDeclaredMethod("sendVolumeChanged", BluetoothDevice.class, int.class);
            m.setAccessible(true);
            Object r = m.invoke(sMgr, dev, vol);
            Log.i("VolHook", "sendVolumeChanged invoked r=" + r);
        } catch (Throwable t) {
            Log.e("VolHook", "handle failed", t);
        }
    }
}
