package com.gathin.volmixer;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;

/** Large remote-friendly volume slider with D-pad and hardware volume-key support. */
public class VolumeSliderView extends View {
    public interface OnVolumeChangeListener {
        void onVolumeChanged(int progress);
    }

    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final RectF rect = new RectF();
    private final float density;
    private int progress = 50;
    private boolean highlighted;
    private boolean interactive = true;
    private OnVolumeChangeListener listener;

    public VolumeSliderView(Context context) {
        super(context);
        density = context.getResources().getDisplayMetrics().density;
        setFocusable(true);
        setFocusableInTouchMode(false);
        setClickable(true);
        setSaveEnabled(false);
    }

    public void setOnVolumeChangeListener(OnVolumeChangeListener l) {
        listener = l;
    }

    public int getProgress() {
        return progress;
    }

    public void setProgress(int value) {
        value = VolumeState.clamp(value);
        if (progress != value) {
            progress = value;
            invalidate();
        }
    }

    /** Used by the non-focusable overlay copies to mark the selected row. */
    public void setHighlighted(boolean value) {
        if (highlighted != value) {
            highlighted = value;
            invalidate();
        }
    }

    public void setInteractive(boolean value) {
        interactive = value;
        if (!value) {
            setFocusable(false);
            setClickable(false);
        }
    }

    private float dp(float value) {
        return value * density;
    }

    private boolean isActive() {
        return highlighted || isFocused();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float w = getWidth();
        float h = getHeight();
        if (w <= 0 || h <= 0) return;

        float pad = dp(4);
        float thumbR = Math.min(dp(14), h * 0.40f);
        float trackH = Math.min(dp(14), h * 0.32f);
        float cy = h / 2f;
        float left = pad;
        float right = w - pad;
        boolean active = isActive();

        paint.setStyle(Paint.Style.FILL);
        paint.setColor(active ? Color.parseColor("#4A3A24") : Color.parseColor("#303030"));
        rect.set(left, cy - trackH / 2f, right, cy + trackH / 2f);
        canvas.drawRoundRect(rect, trackH / 2f, trackH / 2f, paint);

        float startCx = left + thumbR;
        float endCx = right - thumbR;
        float cx = startCx + (progress / 100f) * (endCx - startCx);

        paint.setColor(active ? Color.parseColor("#FF9800") : Color.parseColor("#8A8A8A"));
        rect.set(left, cy - trackH / 2f, Math.max(left + trackH / 2f, cx), cy + trackH / 2f);
        canvas.drawRoundRect(rect, trackH / 2f, trackH / 2f, paint);

        paint.setColor(Color.BLACK);
        paint.setAlpha(90);
        canvas.drawCircle(cx, cy + dp(2), thumbR + dp(1), paint);
        paint.setAlpha(255);

        paint.setColor(active ? Color.WHITE : Color.parseColor("#E6E6E6"));
        canvas.drawCircle(cx, cy, thumbR, paint);
        if (active) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dp(2.5f));
            paint.setColor(Color.parseColor("#FF9800"));
            canvas.drawCircle(cx, cy, thumbR + dp(1), paint);
            paint.setStyle(Paint.Style.FILL);
        }

        if (isFocused()) {
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(dp(1.5f));
            paint.setColor(Color.parseColor("#66FF9800"));
            rect.set(dp(1), dp(1), w - dp(1), h - dp(1));
            canvas.drawRoundRect(rect, dp(12), dp(12), paint);
            paint.setStyle(Paint.Style.FILL);
        }
    }

    private static boolean isAdjustKey(int keyCode) {
        return keyCode == KeyEvent.KEYCODE_DPAD_LEFT
                || keyCode == KeyEvent.KEYCODE_DPAD_RIGHT
                || keyCode == KeyEvent.KEYCODE_VOLUME_UP
                || keyCode == KeyEvent.KEYCODE_VOLUME_DOWN;
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        if (!isEnabled()) return super.onKeyDown(keyCode, event);
        int dir = 0;
        if (keyCode == KeyEvent.KEYCODE_DPAD_RIGHT || keyCode == KeyEvent.KEYCODE_VOLUME_UP) {
            dir = 1;
        } else if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT || keyCode == KeyEvent.KEYCODE_VOLUME_DOWN) {
            dir = -1;
        }
        if (dir != 0) {
            setProgressFromUser(progress + dir * VolumeState.stepForRepeat(event.getRepeatCount()));
            return true;
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        if (isEnabled() && isAdjustKey(keyCode)) return true;
        return super.onKeyUp(keyCode, event);
    }

    private void setProgressFromUser(int value) {
        value = VolumeState.clamp(value);
        if (value == progress) return;
        progress = value;
        invalidate();
        if (listener != null) listener.onVolumeChanged(progress);
    }

    @Override
    public boolean onTouchEvent(MotionEvent event) {
        if (!interactive || !isEnabled()) return false;
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_MOVE) {
            if (action == MotionEvent.ACTION_DOWN) {
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                requestFocus();
            }
            updateFromX(event.getX());
            return true;
        }
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
            return true;
        }
        return super.onTouchEvent(event);
    }

    private void updateFromX(float x) {
        float pad = dp(4);
        float thumbR = Math.min(dp(14), getHeight() * 0.40f);
        float left = pad + thumbR;
        float right = getWidth() - pad - thumbR;
        if (right <= left) return;
        float fraction = (x - left) / (right - left);
        setProgressFromUser(Math.round(Math.max(0f, Math.min(1f, fraction)) * 100f));
    }

    @Override
    protected void onFocusChanged(boolean gainFocus, int direction, Rect previouslyFocusedRect) {
        super.onFocusChanged(gainFocus, direction, previouslyFocusedRect);
        invalidate();
    }

    @Override
    public void setEnabled(boolean enabled) {
        super.setEnabled(enabled);
        invalidate();
    }
}
