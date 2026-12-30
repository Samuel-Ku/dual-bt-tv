#!/usr/bin/env bash
set -eu
SDK=$HOME/Library/Android/sdk
BT=$SDK/build-tools/34.0.0
S="${ADB_SERIAL:-127.0.0.1:15555}"
HERE="$(cd "$(dirname "$0")" && pwd)"
cd "$HERE"

mkdir -p classes dex
cat > AndroidManifest.xml <<'EOF'
<?xml version="1.0" encoding="utf-8"?>
<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="com.example.a2dpconnect" android:versionCode="1" android:versionName="1.0">
    <uses-sdk android:minSdkVersion="26" android:targetSdkVersion="30" />
    <uses-permission android:name="android.permission.BLUETOOTH" />
    <uses-permission android:name="android.permission.BLUETOOTH_ADMIN" />
    <application android:label="A2dpConnect" android:debuggable="true">
        <activity android:name=".MainActivity" android:exported="true">
            <intent-filter>
                <action android:name="android.intent.action.MAIN" />
                <category android:name="android.intent.category.LAUNCHER" />
            </intent-filter>
        </activity>
    </application>
</manifest>
EOF

javac --release 8 -cp "$SDK/platforms/android-34/android.jar" -d classes src/com/example/a2dpconnect/MainActivity.java 2>&1 | grep -v warning || true
"$BT/d8" --lib "$SDK/platforms/android-34/android.jar" --output dex classes/com/example/a2dpconnect/*.class
"$BT/aapt2" link -o base.apk -I "$SDK/platforms/android-34/android.jar" --manifest AndroidManifest.xml
python3 - <<'PYEOF'
import zipfile, shutil
shutil.copyfile("base.apk", "unsigned.apk")
with zipfile.ZipFile("unsigned.apk", "a", zipfile.ZIP_STORED) as z:
    z.write("dex/classes.dex", "classes.dex")
print("dex inserted")
PYEOF
"$BT/zipalign" -f 4 unsigned.apk aligned.apk
"$BT/apksigner" sign --ks "$HOME/.android/debug.keystore" --ks-pass pass:android --key-pass pass:android --ks-key-alias androiddebugkey --out a2dpconnect.apk aligned.apk
"$BT/apksigner" verify a2dpconnect.apk && echo "signed ok"
adb -s $S install -r a2dpconnect.apk 2>&1 | tail -3
adb -s $S shell pm list packages | grep a2dpconnect
adb -s $S shell dumpsys package com.example.a2dpconnect | grep -E "granted=true" | head -8
