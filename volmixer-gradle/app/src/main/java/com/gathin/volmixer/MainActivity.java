package com.gathin.volmixer;

import android.app.Activity;
import android.app.AlertDialog;
import android.bluetooth.BluetoothAdapter;
import android.bluetooth.BluetoothA2dp;
import android.bluetooth.BluetoothClass;
import android.bluetooth.BluetoothDevice;
import android.bluetooth.BluetoothProfile;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.ParcelUuid;
import android.os.SystemClock;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Set;
import java.util.UUID;

public class MainActivity extends Activity {
    private static final String TAG = "BtVolumeAdd";
    private static final UUID A2DP_SINK_UUID = UUID.fromString("0000110A-0000-1000-8000-00805F9B34FB");
    private static final int MAX_PAIRS = 2;
    private static final long POLL_MS = 400;
    private static final long TIMEOUT_MS = 40000;

    private final Handler handler = new Handler(Looper.getMainLooper());
    private final List<VolumeRow> rows = new ArrayList<>();
    private BluetoothAdapter adapter;
    private BluetoothA2dp a2dp;
    private Button addButton;
    private Button quickKeyButton;
    private TextView quickStatusView;
    private TextView statusView;
    private BluetoothDevice adding;
    private final List<BluetoothDevice> beforeDevices = new ArrayList<>();
    private long addStartedAt;
    private boolean sawConnecting;
    private boolean proxyRequested;
    private boolean destroyed;

    private final BluetoothProfile.ServiceListener profileListener = new BluetoothProfile.ServiceListener() {
        @Override
        public void onServiceConnected(int profile, BluetoothProfile proxy) {
            if (profile != BluetoothProfile.A2DP) return;
            proxyRequested = false;
            if (destroyed) {
                if (adapter != null) adapter.closeProfileProxy(BluetoothProfile.A2DP, proxy);
                return;
            }
            a2dp = (BluetoothA2dp) proxy;
            Log.i(TAG, "A2DP proxy connected");
            if (adding == null) refreshSummary();
        }

        @Override
        public void onServiceDisconnected(int profile) {
            if (profile == BluetoothProfile.A2DP) {
                a2dp = null;
                proxyRequested = false;
            }
        }
    };

    private final Runnable pollAdd = new Runnable() {
        @Override
        public void run() {
            pollAddState();
        }
    };

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setBackgroundDrawable(new ColorDrawable(Color.BLACK));
        getWindow().getDecorView().setBackgroundColor(Color.BLACK);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(dp(30), dp(18), dp(30), dp(18));

        TextView title = new TextView(this);
        title.setText(R.string.title_volume);
        title.setTextColor(Color.WHITE);
        title.setTextSize(32);
        title.setTypeface(null, Typeface.BOLD);
        root.addView(title);

        TextView hint = new TextView(this);
        hint.setText(R.string.hint_remote);
        hint.setTextColor(Color.parseColor("#AAAAAA"));
        hint.setTextSize(15);
        hint.setPadding(0, dp(4), 0, 0);
        root.addView(hint);

        addRow(root, 0);
        addRow(root, 1);

        LinearLayout actions = new LinearLayout(this);
        actions.setOrientation(LinearLayout.HORIZONTAL);
        actions.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams actionsLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        actionsLp.topMargin = dp(12);
        actions.setLayoutParams(actionsLp);

        addButton = new Button(this);
        addButton.setId(View.generateViewId());
        addButton.setText(R.string.btn_add);
        addButton.setTextSize(20);
        addButton.setAllCaps(false);
        addButton.setFocusable(true);
        addButton.setFocusableInTouchMode(false);
        addButton.setPadding(dp(16), dp(8), dp(16), dp(8));
        LinearLayout.LayoutParams addLp = new LinearLayout.LayoutParams(0, dp(52), 1f);
        addButton.setLayoutParams(addLp);
        addButton.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                onAddClicked();
            }
        });
        actions.addView(addButton);

        quickKeyButton = new Button(this);
        quickKeyButton.setId(View.generateViewId());
        quickKeyButton.setTextSize(17);
        quickKeyButton.setAllCaps(false);
        quickKeyButton.setFocusable(true);
        quickKeyButton.setFocusableInTouchMode(false);
        LinearLayout.LayoutParams quickLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, dp(52));
        quickLp.leftMargin = dp(10);
        quickKeyButton.setLayoutParams(quickLp);
        quickKeyButton.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showQuickKeyDialog();
            }
        });
        actions.addView(quickKeyButton);
        root.addView(actions);

        quickStatusView = new TextView(this);
        quickStatusView.setTextColor(Color.parseColor("#AAAAAA"));
        quickStatusView.setTextSize(14);
        quickStatusView.setPadding(0, dp(4), 0, 0);
        root.addView(quickStatusView);

        statusView = new TextView(this);
        statusView.setTextColor(Color.parseColor("#CCCCCC"));
        statusView.setTextSize(19);
        statusView.setPadding(0, dp(6), 0, 0);
        statusView.setText(R.string.initial_status);
        root.addView(statusView);

        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setBackgroundColor(Color.BLACK);
        scroll.addView(root);
        setContentView(scroll);

        if (rows.size() == 2) {
            VolumeSliderView first = rows.get(0).slider;
            VolumeSliderView second = rows.get(1).slider;
            first.setNextFocusDownId(second.getId());
            second.setNextFocusUpId(first.getId());
            second.setNextFocusDownId(addButton.getId());
            addButton.setNextFocusUpId(second.getId());
            addButton.setNextFocusDownId(quickKeyButton.getId());
            addButton.setNextFocusRightId(quickKeyButton.getId());
            quickKeyButton.setNextFocusUpId(second.getId());
            quickKeyButton.setNextFocusLeftId(addButton.getId());
            first.requestFocus();
        }

        quickKeyButton.setText(quickKeyButtonText());
        updateQuickStatus();

        adapter = BluetoothAdapter.getDefaultAdapter();
        if (adapter == null) {
            statusView.setText(R.string.bt_unavailable);
            addButton.setEnabled(false);
        } else {
            requestProxy();
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        for (VolumeRow row : rows) {
            int volume = VolumeState.get(row.index);
            row.slider.setProgress(volume);
            row.updateValue(volume);
        }
        if (quickKeyButton != null) {
            quickKeyButton.setText(quickKeyButtonText());
            updateQuickStatus();
        }
        if (a2dp != null && adding == null) refreshSummary();
    }

    @Override
    protected void onDestroy() {
        destroyed = true;
        handler.removeCallbacksAndMessages(null);
        if (adapter != null && a2dp != null) {
            try {
                adapter.closeProfileProxy(BluetoothProfile.A2DP, a2dp);
            } catch (Throwable ignored) {
            }
        }
        a2dp = null;
        super.onDestroy();
    }

    private int dp(float value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private GradientDrawable makeCardBackground(boolean focused) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.RECTANGLE);
        g.setCornerRadius(dp(12));
        g.setColor(focused ? Color.parseColor("#2B2114") : Color.parseColor("#181818"));
        g.setStroke(dp(2), focused ? Color.parseColor("#FF9800") : Color.parseColor("#333333"));
        return g;
    }

    private static final class VolumeRow {
        final MainActivity activity;
        final int index;
        final LinearLayout card;
        final TextView name;
        final TextView value;
        final VolumeSliderView slider;

        VolumeRow(MainActivity activity, int index, LinearLayout card, TextView name, TextView value, VolumeSliderView slider) {
            this.activity = activity;
            this.index = index;
            this.card = card;
            this.name = name;
            this.value = value;
            this.slider = slider;
        }

        void updateValue(int volume) {
            value.setText(volume + "%");
            slider.setContentDescription(activity.getString(
                    R.string.row_content_description, VolumeState.NAMES[index], volume));
        }
    }

    private void addRow(LinearLayout parent, final int index) {
        final LinearLayout card = new LinearLayout(this);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(dp(16), dp(10), dp(16), dp(12));
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cardLp.topMargin = dp(10);
        card.setLayoutParams(cardLp);
        card.setBackground(makeCardBackground(false));

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        TextView name = new TextView(this);
        name.setText(VolumeState.NAMES[index]);
        name.setTextColor(Color.WHITE);
        name.setTextSize(24);
        name.setTypeface(null, Typeface.BOLD);
        header.addView(name, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1f));

        TextView value = new TextView(this);
        value.setTextColor(Color.parseColor("#FFB74D"));
        value.setTextSize(28);
        value.setTypeface(null, Typeface.BOLD);
        header.addView(value, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        card.addView(header);

        final VolumeSliderView slider = new VolumeSliderView(this);
        slider.setId(View.generateViewId());
        slider.setProgress(VolumeState.get(index));
        LinearLayout.LayoutParams sliderLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, dp(52));
        sliderLp.topMargin = dp(4);
        slider.setLayoutParams(sliderLp);
        card.addView(slider);

        final VolumeRow row = new VolumeRow(this, index, card, name, value, slider);
        row.updateValue(VolumeState.get(index));
        slider.setOnVolumeChangeListener(new VolumeSliderView.OnVolumeChangeListener() {
            @Override
            public void onVolumeChanged(int progress) {
                VolumeState.set(index, progress);
                row.updateValue(progress);
                VolumeState.send(MainActivity.this, index);
            }
        });
        slider.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                card.setBackground(makeCardBackground(hasFocus));
                row.name.setTextColor(hasFocus ? Color.WHITE : Color.parseColor("#DDDDDD"));
            }
        });
        rows.add(row);
        parent.addView(card);
    }

    private String quickKeyButtonText() {
        return getString(R.string.panel_button,
                QuickKeyConfig.label(this, QuickKeyConfig.getTrigger(this)));
    }

    private void updateQuickStatus() {
        int key = QuickKeyConfig.getTrigger(this);
        if (QuickKeyConfig.isServiceEnabled(this)) {
            quickStatusView.setText(getString(R.string.quick_panel_on, QuickKeyConfig.label(this, key)));
        } else {
            quickStatusView.setText(R.string.quick_panel_off);
        }
    }

    private void showQuickKeyDialog() {
        final int[] options = QuickKeyConfig.OPTIONS;
        CharSequence[] labels = new CharSequence[options.length];
        int current = QuickKeyConfig.getTrigger(this);
        int checked = -1;
        for (int i = 0; i < options.length; i++) {
            labels[i] = QuickKeyConfig.label(this, options[i]);
            if (options[i] == current) checked = i;
        }
        new AlertDialog.Builder(this)
                .setTitle(R.string.quick_key_dialog_title)
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        QuickKeyConfig.setTrigger(MainActivity.this, options[which]);
                        quickKeyButton.setText(quickKeyButtonText());
                        updateQuickStatus();
                        dialog.dismiss();
                        quickKeyButton.post(new Runnable() {
                            @Override
                            public void run() {
                                quickKeyButton.requestFocus();
                            }
                        });
                    }
                })
                .setNegativeButton(R.string.btn_cancel, null)
                .show();
    }

    private void requestProxy() {
        if (adapter == null || proxyRequested || a2dp != null) return;
        proxyRequested = adapter.getProfileProxy(this, profileListener, BluetoothProfile.A2DP);
    }

    private void onAddClicked() {
        if (adding != null) return;
        if (adapter == null || !adapter.isEnabled()) {
            statusView.setText(R.string.bt_disabled);
            return;
        }
        if (a2dp == null) {
            statusView.setText(R.string.a2dp_not_ready);
            requestProxy();
            return;
        }
        List<BluetoothDevice> connected = a2dp.getConnectedDevices();
        if (connected.size() >= MAX_PAIRS) {
            statusView.setText(getString(R.string.already_connected, connected.size()));
            return;
        }
        final List<BluetoothDevice> candidates = getCandidates(connected);
        if (candidates.isEmpty()) {
            statusView.setText(R.string.no_paired);
            return;
        }
        if (candidates.size() == 1) {
            startAdd(candidates.get(0));
            return;
        }
        CharSequence[] names = new CharSequence[candidates.size()];
        for (int i = 0; i < candidates.size(); i++) names[i] = displayName(candidates.get(i));
        new AlertDialog.Builder(this)
                .setTitle(R.string.btn_add)
                .setItems(names, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        startAdd(candidates.get(which));
                    }
                })
                .setNegativeButton(R.string.btn_cancel, null)
                .show();
    }

    private List<BluetoothDevice> getCandidates(List<BluetoothDevice> connected) {
        List<BluetoothDevice> result = new ArrayList<>();
        Set<BluetoothDevice> bonded = adapter.getBondedDevices();
        if (bonded == null) return result;
        for (BluetoothDevice d : bonded) {
            if (connected.contains(d)) continue;
            if (isLikelyA2dpSink(d)) result.add(d);
        }
        Collections.sort(result, new Comparator<BluetoothDevice>() {
            @Override
            public int compare(BluetoothDevice a, BluetoothDevice b) {
                return MainActivity.this.displayName(a).compareToIgnoreCase(MainActivity.this.displayName(b));
            }
        });
        return result;
    }

    private boolean isLikelyA2dpSink(BluetoothDevice d) {
        ParcelUuid[] uuids = null;
        try {
            uuids = d.getUuids();
        } catch (Throwable ignored) {
        }
        if (uuids != null) {
            for (ParcelUuid p : uuids) {
                if (A2DP_SINK_UUID.equals(p.getUuid())) return true;
            }
        }
        BluetoothClass bc = d.getBluetoothClass();
        return bc != null && bc.getMajorDeviceClass() == BluetoothClass.Device.Major.AUDIO_VIDEO;
    }

    private String displayName(BluetoothDevice d) {
        String n = null;
        try {
            n = d.getName();
        } catch (Throwable ignored) {
        }
        return (n == null || n.trim().isEmpty()) ? getString(R.string.pair_default_name) : n;
    }

    private String namesOf(List<BluetoothDevice> devices) {
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < devices.size(); i++) {
            if (i > 0) sb.append(", ");
            sb.append(displayName(devices.get(i)));
        }
        return sb.append("]").toString();
    }

    private void refreshSummary() {
        if (a2dp == null) return;
        if (adding != null) return;
        List<BluetoothDevice> connected = a2dp.getConnectedDevices();
        statusView.setText(getString(R.string.connected_pairs,
                connected.size(), MAX_PAIRS, namesOf(connected)));
    }

    private void startAdd(final BluetoothDevice device) {
        if (adding != null) return;
        if (a2dp == null) {
            statusView.setText(R.string.a2dp_not_ready);
            return;
        }
        final String name = displayName(device);
        List<BluetoothDevice> before = a2dp.getConnectedDevices();
        beforeDevices.clear();
        beforeDevices.addAll(before);
        Log.i(TAG, "startAdd name=" + name + " connectedBefore=" + namesOf(before));
        adding = device;
        sawConnecting = false;
        addStartedAt = SystemClock.uptimeMillis();
        addButton.setEnabled(false);
        statusView.setText(getString(R.string.adding, name));

        boolean requested = false;
        try {
            // Same path as Connector app: BluetoothA2dp.connect(device) only.
            // Never call disconnect() or setActiveDevice() here.
            Method m = a2dp.getClass().getMethod("connect", BluetoothDevice.class);
            Object r = m.invoke(a2dp, device);
            requested = Boolean.TRUE.equals(r);
            Log.i(TAG, "connect(" + name + ") -> " + r);
        } catch (Throwable t) {
            Log.e(TAG, "connect(" + name + ") threw", t);
        }
        if (!requested) {
            finishAdd(false, getString(R.string.add_failed_first_kept, name));
            return;
        }
        handler.postDelayed(pollAdd, POLL_MS);
    }

    private void pollAddState() {
        if (adding == null) return;
        String name = displayName(adding);
        if (a2dp == null) {
            finishAdd(false, getString(R.string.a2dp_unavailable_first_kept));
            return;
        }
        List<BluetoothDevice> connected = a2dp.getConnectedDevices();
        if (connected.contains(adding)) {
            boolean firstKept = connected.containsAll(beforeDevices);
            Log.i(TAG, "add done name=" + name + " firstKept=" + firstKept + " connectedAfter=" + namesOf(connected));
            if (!firstKept) {
                finishAdd(false, getString(R.string.added_but_previous_lost, name, namesOf(connected)));
            } else {
                finishAdd(true, getString(R.string.add_success, name, connected.size(), namesOf(connected)));
            }
            return;
        }
        int state = BluetoothProfile.STATE_DISCONNECTED;
        try {
            state = a2dp.getConnectionState(adding);
        } catch (Throwable ignored) {
        }
        if (state == BluetoothProfile.STATE_CONNECTING) sawConnecting = true;
        Log.i(TAG, "poll name=" + name + " state=" + state + " connected=" + namesOf(connected));
        if (sawConnecting && state == BluetoothProfile.STATE_DISCONNECTED) {
            Log.i(TAG, "add failed name=" + name + " connectedAfter=" + namesOf(connected));
            finishAdd(false, getString(R.string.add_failed_unavailable, name));
            return;
        }
        if (SystemClock.uptimeMillis() - addStartedAt >= TIMEOUT_MS) {
            Log.i(TAG, "add timeout name=" + name + " connectedAfter=" + namesOf(connected));
            finishAdd(false, getString(R.string.add_failed_timeout, name));
            return;
        }
        handler.postDelayed(pollAdd, POLL_MS);
    }

    private void finishAdd(boolean ok, String message) {
        handler.removeCallbacks(pollAdd);
        adding = null;
        beforeDevices.clear();
        addButton.setEnabled(adapter != null);
        statusView.setText(message);
        if (addButton.isAttachedToWindow()) addButton.requestFocus();
        Log.i(TAG, (ok ? "SUCCESS " : "ERROR ") + message);
    }
}
