package com.example.a2dpconnect;

import android.app.Activity;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothA2dp;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothProfile;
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
                    String mName = "disconnect".equals(mode) ? "disconnect" : "connect";
                    Method m = proxy.getClass().getMethod(mName, BluetoothDevice.class);
                    Object r = m.invoke(proxy, dev);
                    log(mName + "(" + dev.getName() + ") -> " + r);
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
