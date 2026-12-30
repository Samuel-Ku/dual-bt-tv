#!/system/bin/sh
umount /system/app/Bluetooth/Bluetooth.apk 2>/dev/null
mount --bind /data/local/tmp/Bluetooth.patched2.apk /system/app/Bluetooth/Bluetooth.apk
echo "mount exit=$?"
sha256sum /system/app/Bluetooth/Bluetooth.apk
BTPID=$(pidof com.android.bluetooth)
echo "btpid before: $BTPID"
kill $BTPID
sleep 10
BTPID2=$(pidof com.android.bluetooth)
echo "btpid after: $BTPID2"
sha256sum /proc/$BTPID2/root/system/app/Bluetooth/Bluetooth.apk
