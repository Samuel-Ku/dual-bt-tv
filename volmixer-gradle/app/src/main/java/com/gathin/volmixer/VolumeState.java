package com.gathin.volmixer;

import android.content.Context;
import android.content.Intent;

/** Shared requested volume state for the main screen and the quick panel. */
final class VolumeState {
    static final String ACTION_SET_VOL = "gathin.SETVOL";
    static final String[] NAMES = {BuildConfig.BT_NAME_0, BuildConfig.BT_NAME_1};
    static final String[] MACS = {BuildConfig.BT_MAC_0, BuildConfig.BT_MAC_1};

    private static final int[] volumes = {50, 50};
    private static int selectedRow = 0;

    private VolumeState() { }

    static synchronized int get(int index) {
        return volumes[index];
    }

    static synchronized void set(int index, int volume) {
        volumes[index] = clamp(volume);
    }

    static synchronized int adjust(int index, int delta) {
        int next = clamp(volumes[index] + delta);
        volumes[index] = next;
        return next;
    }

    static synchronized int getSelected() {
        return selectedRow;
    }

    static synchronized void setSelected(int index) {
        if (index >= 0 && index < volumes.length) selectedRow = index;
    }

    static synchronized void send(Context context, int index) {
        Intent intent = new Intent(ACTION_SET_VOL);
        intent.putExtra("mac", MACS[index]);
        intent.putExtra("vol", volumes[index]);
        context.sendBroadcast(intent);
    }

    /**
     * One tap changes 5%. Holding a D-pad/volume key accelerates after the
     * system starts sending repeated key-down events.
     */
    static int stepForRepeat(int repeatCount) {
        if (repeatCount <= 4) return 5;
        if (repeatCount <= 9) return 10;
        return 20;
    }

    static int clamp(int volume) {
        return Math.max(0, Math.min(100, volume));
    }
}
