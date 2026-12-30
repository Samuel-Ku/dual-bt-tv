package com.gathin.autopatch;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.util.Log;

public class BootReceiver extends BroadcastReceiver {
    @Override
    public void onReceive(Context context, Intent intent) {
        Log.i("AutoPatch", "BootReceiver: " + intent.getAction());
        Intent svc = new Intent(context, AutoPatchService.class);
        svc.putExtra("boot", true);
        if (Build.VERSION.SDK_INT >= 26) context.startForegroundService(svc);
        else context.startService(svc);
    }
}
