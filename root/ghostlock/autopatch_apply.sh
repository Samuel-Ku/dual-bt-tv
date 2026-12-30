#!/system/bin/sh
APPF=/data/user/0/com.gathin.autopatch/files
mkdir -p "$APPF" 2>/dev/null
exec > /data/local/tmp/gl/apply.log 2>&1 </dev/null
echo "apply start uid=$(id) mnt=$(readlink /proc/self/ns/mnt)"
echo "/data/vendor/tmp/Coredump.%p.%e" > /proc/sys/kernel/core_pattern 2>/dev/null
mount --bind /data/local/tmp/libbluetooth_patched3.so /system/lib/libbluetooth.so
echo "lib mount=$?"
sha256sum /system/lib/libbluetooth.so
umount /system/app/Bluetooth/Bluetooth.apk 2>/dev/null
mount --bind /data/local/tmp/Bluetooth.patched2.apk /system/app/Bluetooth/Bluetooth.apk
echo "apk mount=$?"
sha256sum /system/app/Bluetooth/Bluetooth.apk
OLD=$(pidof com.android.bluetooth)
echo "btpid old=$OLD"
[ -n "$OLD" ] && kill $OLD
sleep 5
NEW=$(pidof com.android.bluetooth)
echo "btpid new=$NEW"
if [ -n "$NEW" ]; then
  sha256sum /proc/$NEW/root/system/lib/libbluetooth.so /proc/$NEW/root/system/app/Bluetooth/Bluetooth.apk 2>&1
fi
cp /data/local/tmp/gl/apply.log "$APPF/apply.log" 2>/dev/null
echo "DONE" > "$APPF/applied.txt"
chmod 644 "$APPF/applied.txt" "$APPF/apply.log" 2>/dev/null
