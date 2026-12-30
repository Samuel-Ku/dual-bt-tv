# Firmware changes on the TV

Exact description of what was changed on the tested TV and how to repeat or
adapt it. Read the safety rules in `AGENTS.md` first.

Tested device: **Philips 55PUS7956/12**, board `PH0M_EA_T32`, platform
`m7332`, Android 11, build `RTM2.210929.098` (`200683`), kernel
`4.19.195-ab200683`, AOSP 11 Bluetooth stack, 32-bit ARM.

> All offsets below are specific to this firmware build. On another build the
> functions must be located again and the original bytes verified before
> patching.

## 1. A2DP limit: persistent property = 2

Android TV settings on this firmware have no "Maximum connected Bluetooth
audio devices" option. With root:

```sh
setprop persist.bluetooth.maxconnectedaudiodevices 2
```

The property is stored in `/data/property/persistent_properties` and survives
reboot. The Android 11 `AdapterProperties.init()` reads it and clamps the
limit. After a reboot check:

```sh
adb shell dumpsys bluetooth_manager | grep MaxConnectedAudioDevices
# MaxConnectedAudioDevices: 2
```

Note: after reboot under SELinux enforcing, reading the property from `adb
shell` may be denied; check `dumpsys` instead.

## 2. Native Bluetooth stack: dual A2DP stream

Target: `/system/lib/libbluetooth.so` (AOSP 11 `system/bt`, armv7).

The AOSP 11 stack already contains the code to duplicate encoded SBC frames to
a second receiver (`bta_av_dup_audio_buf`, `co_started`, `audio_open_cnt`), but
the trigger `bta_av_chk_2nd_start()` is never called and the source branch of
`bta_av_str_opened()` does not start a second stream. To enable it, use
[`root/ghostlock/patch_lib3.py`](../root/ghostlock/patch_lib3.py) against the
original library from the TV (`libbluetooth.so.orig`). The script checks every
original byte sequence and exits on mismatch: it is a template for your build,
not a blind patcher for arbitrary files.

Summary of the patches (VA = virtual address; file offsets are computed by the
script):

1. `btif_av_source_execute_service`: set `BTA_AV_FEAT_ACP_START` bit
   (`0x825b` → `0x8a5b` at `0x15cdc2`) so the TV can auto-start the new stream
   for an incoming (ACP) connection.
2. `BTA_AV_START_EVT` handler: the suspend dispatch (`0x15b712`) is replaced
   with two NOPs. This is an experimental unconditional patch;
   remote-initiated-start regressions must be re-tested (see below).
3. `bta_av_str_opened` source branch (`0xda044`): call `bta_av_chk_start()` and
   fix the `open.sep` byte.
4. `bta_av_chk_2nd_start` (`0xdcf84`, `0xdcf88`, `0xdcfe8`, `0xdcff4`): rewrite
   the loop to start the other SCB whose `co_started == 0`.
5. State table row `STR_START_OK_EVT` in `.rodata`: action2 `SIGNORE` → `CHK_2ND_START`
   (file offset `0x9bc0e`, byte `0x32` → `0x28`).

Apply with a temporary root exploit:

```sh
mount --bind /data/local/tmp/libbluetooth_patched3.so /system/lib/libbluetooth.so
kill $(pidof com.android.bluetooth)
```

The Bluetooth process restarts automatically. Verify in logs:

```sh
adb logcat -s bt_bta_av btif_av
# features:0x8e5b (ACP_START set)
# bta_av_chk_2nd_start: starting new stream for peer ...
```

## 3. Java layer: active device and per-pair volume

Target: `/system/app/Bluetooth/Bluetooth.apk` (decompile with apktool, edit
smali, rebuild and sign; never overwrite the original file).

### 3.1 Active device fix

In `smali/com/android/bluetooth/btservice/ActiveDeviceManager$ActiveDeviceManagerHandler.smali`,
in the `MESSAGE_A2DP_ACTION_CONNECTION_STATE_CHANGED` branch, the check before
`setA2dpActiveDevice(device)` used `access$300` (field
`mHearingAidActiveDevice`). Replace it with `access$500` (field
`mA2dpActiveDevice`). This stops switching the active device when the second
A2DP pair connects, so both streams stay open.

```sh
grep -n "access\$300\|access\$500" ActiveDeviceManager\$ActiveDeviceManagerHandler.smali
# replace the access$300 call in the A2DP connection-state handler
```

### 3.2 VolHook: per-device AVRCP absolute volume

Sources: [`root/ghostlock/volhook/`](../root/ghostlock/volhook/)
(`com/android/bluetooth/avrcp/VolHook.java`, `VolReceiver.java`) and the
already decompiled smali in
[`root/ghostlock/bt_smali/smali/com/android/bluetooth/avrcp/`](../root/ghostlock/bt_smali/smali/com/android/bluetooth/avrcp/).

Add `VolHook` and `VolReceiver` into `com.android.bluetooth.avrcp`, then add
one call at the end of the `AvrcpVolumeManager` constructor:

```smali
invoke-static {p0}, Lcom/android/bluetooth/avrcp/VolHook;->init(Ljava/lang/Object;)V
```

`VolHook`:

- registers a receiver for broadcast `gathin.SETVOL` (`mac` String, `vol` int
  0..100);
- finds `AvrcpVolumeManager.sendVolumeChanged(BluetoothDevice, int)` via
  reflection and invokes it for the given MAC;
- Android's AVRCP native code then sends absolute volume to that specific
  pair only.

Logs on success:

```sh
adb logcat -s VolHook
# VolHook : registered ...
# VolHook : handle mac=<MAC> vol=<0..100>
```

## 4. AutoPatch: apply after every cold boot

[`autopatch-gradle/`](../autopatch-gradle/) is a small app
(`com.gathin.autopatch`). On `BOOT_COMPLETED` it starts the GhostLock binary
(bundled as `libglv8.so`) with the profile
[`root/ghostlock/ph0m_200683.conf`](../root/ghostlock/ph0m_200683.conf),
retries up to 6 times and, after root, runs
[`root/ghostlock/autopatch_apply.sh`](../root/ghostlock/autopatch_apply.sh):

1. bind-mount `/data/local/tmp/libbluetooth_patched3.so` over
   `/system/lib/libbluetooth.so`;
2. bind-mount `/data/local/tmp/Bluetooth.patched2.apk` over
   `/system/app/Bluetooth/Bluetooth.apk`;
3. restart `com.android.bluetooth`;
4. verify hashes through `/proc/<pid>/root/...` and write
   `/data/user/0/com.gathin.autopatch/files/applied.txt`.

The script expects these files in `/data/local/tmp/` and the GhostLock files
in `/data/local/tmp/gl/`.

Notes:

- Patched APK and library are **not included** in this repository because
  they contain vendor code. Build them from your own TV's files with the
  scripts/instructions above.
- Rollback = reboot. After a reboot the exploit re-applies the patches.
- The temporary exploit sets kernel/SELinux permissive until reboot. Do not
  store secrets and do not leave the TV in this state unnecessarily.

## 5. Regression checks

After every change, check with logs and on the user's ears:

1. One pair: play → pause → stop → resume → disconnect → reconnect.
2. Both pairs connected → play: both `mIsPlaying: true`, audio audible in
   both.
3. Second pair joins during playback: first stream continues, second starts.
4. Volume for pair A changes only pair A; pair B stays the same. Repeat in the
   other direction.
5. Disconnect one pair during playback: the other continues without restart.
6. Cold boot without a PC: after ~30–60 s both pairs work again and per-pair
   volume works.
7. HDMI input and built-in apps (e.g. YouTube) are checked separately.

If something fails, capture `dumpsys bluetooth_manager`, `dumpsys audio`,
`dumpsys media.audio_flinger`, and `logcat -s bt_bta_av btif_av VolHook
BtVolumeQuick` before retrying.

## 6. Rollback

Reboot the TV. Bind-mounts and temporary root disappear. The persistent
property `persist.bluetooth.maxconnectedaudiodevices=2` remains, but without
the stack patches it just raises the connection limit. To disable AutoPatch,
run `pm disable-user --user 0 com.gathin.autopatch` or uninstall the app.
