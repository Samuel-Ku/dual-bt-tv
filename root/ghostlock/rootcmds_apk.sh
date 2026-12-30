#!/system/bin/sh
mount --bind /data/local/tmp/Bluetooth.patched.apk /system/app/Bluetooth/Bluetooth.apk
echo "mount apk exit=$?"
sha256sum /system/app/Bluetooth/Bluetooth.apk
BTPID=$(pidof com.android.bluetooth)
echo "btpid before: $BTPID"
kill $BTPID
sleep 10
BTPID2=$(pidof com.android.bluetooth)
echo "btpid after: $BTPID2"
sha256sum /proc/$BTPID2/root/system/app/Bluetooth/Bluetooth.apk
ls /data/dalvik-cache/ 2>/dev/null | grep -i blue | head -5
