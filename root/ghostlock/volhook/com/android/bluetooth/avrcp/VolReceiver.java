package com.android.bluetooth.avrcp;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;

public class VolReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context c, Intent i) {
        VolHook.handle(i);
    }
}
