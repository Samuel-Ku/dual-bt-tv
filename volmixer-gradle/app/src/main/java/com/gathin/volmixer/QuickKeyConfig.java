package com.gathin.volmixer;

import android.content.ComponentName;
import android.content.Context;
import android.provider.Settings;
import android.view.KeyEvent;

/** Trigger-key selection and accessibility-service status for the quick panel. */
final class QuickKeyConfig {
    private static final String PREFS = "quick_panel";
    private static final String KEY_TRIGGER = "trigger_keycode";
    private static final int DEFAULT_TRIGGER = KeyEvent.KEYCODE_PROG_RED;

    static final int[] OPTIONS = {
            KeyEvent.KEYCODE_PROG_RED,
            KeyEvent.KEYCODE_PROG_GREEN,
            KeyEvent.KEYCODE_PROG_YELLOW,
            KeyEvent.KEYCODE_PROG_BLUE,
            KeyEvent.KEYCODE_INFO,
            KeyEvent.KEYCODE_GUIDE,
            KeyEvent.KEYCODE_MENU,
            KeyEvent.KEYCODE_CAPTIONS,
            KeyEvent.KEYCODE_SETTINGS
    };

    private QuickKeyConfig() { }

    static int getTrigger(Context context) {
        return context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getInt(KEY_TRIGGER, DEFAULT_TRIGGER);
    }

    static void setTrigger(Context context, int keyCode) {
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putInt(KEY_TRIGGER, keyCode).apply();
    }

    static String label(Context context, int keyCode) {
        switch (keyCode) {
            case KeyEvent.KEYCODE_PROG_RED: return context.getString(R.string.key_red);
            case KeyEvent.KEYCODE_PROG_GREEN: return context.getString(R.string.key_green);
            case KeyEvent.KEYCODE_PROG_YELLOW: return context.getString(R.string.key_yellow);
            case KeyEvent.KEYCODE_PROG_BLUE: return context.getString(R.string.key_blue);
            case KeyEvent.KEYCODE_INFO: return context.getString(R.string.key_info);
            case KeyEvent.KEYCODE_GUIDE: return context.getString(R.string.key_guide);
            case KeyEvent.KEYCODE_MENU: return context.getString(R.string.key_menu);
            case KeyEvent.KEYCODE_CAPTIONS: return context.getString(R.string.key_captions);
            case KeyEvent.KEYCODE_SETTINGS: return context.getString(R.string.key_settings);
            default: return context.getString(R.string.key_default, keyCode);
        }
    }

    static boolean isServiceEnabled(Context context) {
        try {
            int enabled = Settings.Secure.getInt(context.getContentResolver(), "accessibility_enabled", 0);
            if (enabled == 0) return false;
            String services = Settings.Secure.getString(
                    context.getContentResolver(), Settings.Secure.ENABLED_ACCESSIBILITY_SERVICES);
            if (services == null || services.isEmpty()) return false;
            ComponentName wanted = new ComponentName(context, QuickPanelService.class);
            for (String token : services.split(":")) {
                ComponentName cn = ComponentName.unflattenFromString(token);
                if (wanted.equals(cn)) return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }
}
