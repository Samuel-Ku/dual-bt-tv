#!/system/bin/sh
mount --bind /data/local/tmp/libbluetooth_patched.so /system/lib/libbluetooth.so
echo "mount exit=$?"
sha256sum /system/lib/libbluetooth.so
BTPID=$(pidof com.android.bluetooth)
echo "btpid before: $BTPID"
kill $BTPID
sleep 6
BTPID2=$(pidof com.android.bluetooth)
echo "btpid after: $BTPID2"
sha256sum /proc/$BTPID2/root/system/lib/libbluetooth.so
grep -m3 libbluetooth /proc/$BTPID2/maps
