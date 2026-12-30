package com.gathin.autopatch;

import android.app.Activity;
import android.content.Intent;
import android.graphics.Color;
import android.os.Bundle;
import android.os.Handler;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.InputStreamReader;

public class MainActivity extends Activity {
    private TextView status;
    private final Handler h = new Handler();

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setBackgroundDrawable(new android.graphics.drawable.ColorDrawable(Color.BLACK));
        getWindow().getDecorView().setBackgroundColor(Color.BLACK);

        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(60, 40, 60, 40);

        status = new TextView(this);
        status.setTextColor(Color.WHITE);
        status.setTextSize(20);
        ScrollView sv = new ScrollView(this);
        sv.addView(status);
        root.addView(sv, new LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));

        Button btn = new Button(this);
        btn.setText("Застосувати патч зараз");
        btn.setTextSize(24);
        btn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                Intent i = new Intent(MainActivity.this, AutoPatchService.class);
                startForegroundService(i);
                h.postDelayed(new Runnable() { @Override public void run() { refresh(); } }, 1500);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.topMargin = 20;
        root.addView(btn, lp);

        setContentView(root);
        refresh();
    }

    private String readLog() {
        try {
            File f = new File(getFilesDir(), "autopatch.log");
            if (!f.exists()) return "(порожньо)";
            StringBuilder sb = new StringBuilder();
            BufferedReader r = new BufferedReader(new InputStreamReader(new FileInputStream(f)));
            String l;
            while ((l = r.readLine()) != null) sb.append(l).append('\n');
            r.close();
            // last ~30 lines
            String[] lines = sb.toString().split("\n");
            StringBuilder out = new StringBuilder();
            int from = Math.max(0, lines.length - 30);
            for (int i = from; i < lines.length; i++) out.append(lines[i]).append('\n');
            return out.toString();
        } catch (Throwable t) {
            return "log error: " + t;
        }
    }

    private void refresh() {
        status.setText(readLog());
        h.postDelayed(new Runnable() { @Override public void run() { refresh(); } }, 4000);
    }

    @Override protected void onDestroy() {
        super.onDestroy();
        h.removeCallbacksAndMessages(null);
    }
}
