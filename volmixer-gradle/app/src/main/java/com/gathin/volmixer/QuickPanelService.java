package com.gathin.volmixer;

import android.accessibilityservice.AccessibilityService;
import android.content.Context;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.HashSet;

/**
 * Accessibility key filter that shows a small volume panel over any app
 * (including the TV/HDMI input) and adjusts the selected pair via gathin.SETVOL.
 */
public class QuickPanelService extends AccessibilityService {
    private static final String TAG = "BtVolumeQuick";
    private static final long AUTO_HIDE_MS = 6000;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final HashSet<Integer> consumedDown = new HashSet<>();
    private final LinearLayout[] cards = new LinearLayout[2];
    private final TextView[] values = new TextView[2];
    private final VolumeSliderView[] sliders = new VolumeSliderView[2];

    private WindowManager windowManager;
    private LinearLayout panel;
    private WindowManager.LayoutParams panelParams;
    private boolean panelVisible;
    private int selected;

    private final Runnable hideRunnable = new Runnable() {
        @Override
        public void run() {
            hidePanel("timeout");
        }
    };

    @Override
    protected void onServiceConnected() {
        super.onServiceConnected();
        windowManager = (WindowManager) getSystemService(WINDOW_SERVICE);
        Log.i(TAG, "service connected trigger="
                + QuickKeyConfig.label(this, QuickKeyConfig.getTrigger(this)));
    }

    @Override
    public void onAccessibilityEvent(AccessibilityEvent event) {
        // Key filtering only; window content is not inspected.
    }

    @Override
    public void onInterrupt() {
        hidePanel("interrupt");
    }

    @Override
    public void onDestroy() {
        hidePanel("destroy");
        consumedDown.clear();
        super.onDestroy();
    }

    private int dp(float value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private boolean isInteractive() {
        PowerManager pm = (PowerManager) getSystemService(Context.POWER_SERVICE);
        return pm != null && pm.isInteractive();
    }

    @Override
    protected boolean onKeyEvent(KeyEvent event) {
        int code = event.getKeyCode();
        int action = event.getAction();
        int trigger = QuickKeyConfig.getTrigger(this);

        if (action == KeyEvent.ACTION_UP) {
            if (consumedDown.remove(code)) return true;
            return false;
        }
        if (action != KeyEvent.ACTION_DOWN) return false;

        if (!panelVisible && consumedDown.contains(code)) {
            // Repeat of a key that was consumed while the panel was open
            // (for example trigger or BACK that closed the panel).
            // Swallow the repeats until the matching UP arrives.
            return true;
        }

        if (panelVisible) {
            boolean handled = true;
            if (code == KeyEvent.KEYCODE_BACK || code == trigger) {
                // Only the first press closes the panel. Repeats from a held
                // key are consumed but must not close the panel again.
                if (event.getRepeatCount() == 0) {
                    hidePanel("key " + keyName(code));
                }
            } else if (code == KeyEvent.KEYCODE_DPAD_UP) {
                selectRow(selected - 1);
            } else if (code == KeyEvent.KEYCODE_DPAD_DOWN) {
                selectRow(selected + 1);
            } else if (code == KeyEvent.KEYCODE_DPAD_LEFT || code == KeyEvent.KEYCODE_VOLUME_DOWN) {
                adjustVolume(-1, event.getRepeatCount(), code);
            } else if (code == KeyEvent.KEYCODE_DPAD_RIGHT || code == KeyEvent.KEYCODE_VOLUME_UP) {
                adjustVolume(1, event.getRepeatCount(), code);
            } else if (code == KeyEvent.KEYCODE_DPAD_CENTER || code == KeyEvent.KEYCODE_ENTER) {
                // Consume OK so it cannot activate anything in the app underneath.
            } else {
                handled = false;
            }
            if (handled) {
                consumedDown.add(code);
                scheduleHide();
                return true;
            }
            hidePanel("other key " + keyName(code));
            return false;
        }

        if (code == trigger) {
            if (event.getRepeatCount() == 0 && isInteractive()) {
                showPanel();
            }
            if (panelVisible) consumedDown.add(code);
            return panelVisible;
        }
        return false;
    }

    private static String keyName(int code) {
        return KeyEvent.keyCodeToString(code);
    }

    private void showPanel() {
        if (panelVisible) return;
        if (windowManager == null) {
            windowManager = (WindowManager) getSystemService(WINDOW_SERVICE);
        }
        if (windowManager == null) return;
        if (panel == null) buildPanel();
        if (panel == null) return;
        selected = VolumeState.getSelected();
        refreshPanel();
        try {
            windowManager.addView(panel, panelParams);
        } catch (Throwable t) {
            Log.e(TAG, "addView failed", t);
            return;
        }
        panelVisible = true;
        scheduleHide();
        Log.i(TAG, "open trigger=" + QuickKeyConfig.label(this, QuickKeyConfig.getTrigger(this))
                + " row=" + VolumeState.NAMES[selected]
                + " vols=[" + VolumeState.get(0) + "," + VolumeState.get(1) + "]");
    }

    private void hidePanel(String reason) {
        handler.removeCallbacks(hideRunnable);
        if (!panelVisible) return;
        panelVisible = false;
        try {
            if (windowManager != null && panel != null) windowManager.removeView(panel);
        } catch (Throwable ignored) {
        }
        Log.i(TAG, "close reason=" + reason);
    }

    private void scheduleHide() {
        handler.removeCallbacks(hideRunnable);
        handler.postDelayed(hideRunnable, AUTO_HIDE_MS);
    }

    private void selectRow(int index) {
        index = Math.max(0, Math.min(1, index));
        if (index == selected) return;
        selected = index;
        VolumeState.setSelected(selected);
        refreshPanel();
        Log.i(TAG, "select row=" + VolumeState.NAMES[selected]
                + " vol=" + VolumeState.get(selected));
    }

    private void adjustVolume(int dir, int repeatCount, int keyCode) {
        int step = VolumeState.stepForRepeat(repeatCount);
        int before = VolumeState.get(selected);
        int after = VolumeState.adjust(selected, dir * step);
        if (after == before) return;
        VolumeState.send(this, selected);
        refreshPanel();
        Log.i(TAG, "adjust pair=" + VolumeState.NAMES[selected]
                + " vol=" + after + " step=" + step
                + " repeat=" + repeatCount + " key=" + keyName(keyCode));
    }

    private void buildPanel() {
        panel = new LinearLayout(this);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(dp(18), dp(12), dp(18), dp(12));

        GradientDrawable bg = new GradientDrawable();
        bg.setShape(GradientDrawable.RECTANGLE);
        bg.setCornerRadius(dp(16));
        bg.setColor(Color.parseColor("#F0141414"));
        bg.setStroke(dp(2), Color.parseColor("#FF9800"));
        panel.setBackground(bg);

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        TextView title = new TextView(this);
        title.setText(R.string.title_volume);
        title.setTextColor(Color.WHITE);
        title.setTextSize(22);
        title.setTypeface(null, Typeface.BOLD);
        header.addView(title, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

        TextView closeHint = new TextView(this);
        closeHint.setText(R.string.panel_close_hint);
        closeHint.setTextColor(Color.parseColor("#AAAAAA"));
        closeHint.setTextSize(13);
        header.addView(closeHint, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        panel.addView(header);

        for (int i = 0; i < 2; i++) {
            final LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(12), dp(8), dp(12), dp(10));
            LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            cardLp.topMargin = dp(8);
            card.setLayoutParams(cardLp);

            LinearLayout rowHeader = new LinearLayout(this);
            rowHeader.setOrientation(LinearLayout.HORIZONTAL);
            rowHeader.setGravity(Gravity.CENTER_VERTICAL);

            TextView name = new TextView(this);
            name.setText(VolumeState.NAMES[i]);
            name.setTextColor(Color.WHITE);
            name.setTextSize(20);
            name.setTypeface(null, Typeface.BOLD);
            rowHeader.addView(name, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

            TextView value = new TextView(this);
            value.setTextColor(Color.parseColor("#FFB74D"));
            value.setTextSize(22);
            value.setTypeface(null, Typeface.BOLD);
            rowHeader.addView(value, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));
            card.addView(rowHeader);

            VolumeSliderView slider = new VolumeSliderView(this);
            slider.setInteractive(false);
            slider.setProgress(VolumeState.get(i));
            LinearLayout.LayoutParams sliderLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, dp(40));
            sliderLp.topMargin = dp(2);
            slider.setLayoutParams(sliderLp);
            card.addView(slider);

            cards[i] = card;
            values[i] = value;
            sliders[i] = slider;
            panel.addView(card);
        }

        TextView footer = new TextView(this);
        footer.setText(R.string.panel_footer);
        footer.setTextColor(Color.parseColor("#BBBBBB"));
        footer.setTextSize(13);
        footer.setPadding(0, dp(8), 0, 0);
        panel.addView(footer);

        DisplayMetrics metrics = new DisplayMetrics();
        if (windowManager != null && windowManager.getDefaultDisplay() != null) {
            windowManager.getDefaultDisplay().getRealMetrics(metrics);
        } else {
            metrics = getResources().getDisplayMetrics();
        }
        int width = Math.min(dp(470), metrics.widthPixels - dp(48));
        int x = Math.max(dp(16), metrics.widthPixels - width - dp(28));
        int y = dp(110);

        panelParams = new WindowManager.LayoutParams(
                width, WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.TYPE_ACCESSIBILITY_OVERLAY,
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT);
        panelParams.gravity = Gravity.TOP | Gravity.START;
        panelParams.x = x;
        panelParams.y = y;
    }

    private void refreshPanel() {
        for (int i = 0; i < 2; i++) {
            int volume = VolumeState.get(i);
            values[i].setText(volume + "%");
            sliders[i].setProgress(volume);
            boolean isSelected = (i == selected);
            sliders[i].setHighlighted(isSelected);

            GradientDrawable bg = new GradientDrawable();
            bg.setShape(GradientDrawable.RECTANGLE);
            bg.setCornerRadius(dp(10));
            bg.setColor(isSelected ? Color.parseColor("#332B1B") : Color.parseColor("#1F1F1F"));
            bg.setStroke(dp(2), isSelected ? Color.parseColor("#FF9800") : Color.parseColor("#3A3A3A"));
            cards[i].setBackground(bg);
        }
    }
}
