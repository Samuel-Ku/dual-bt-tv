# AGENTS.md — AI Agent Guide

Instructions for AI agents (and for people who want to give instructions to
their AI agent). This file explains what this repository does, what must be
changed on an Android TV, how to port the solution to another TV, and what
must not be done. If you found this project while searching for a way to
connect **two Bluetooth headphones to one Android TV with separate volume**,
read the whole file first.

## 1. Task in one paragraph

Implement simultaneous audio output from one Android TV to **two Bluetooth
A2DP headphones**, each with **independent volume**, with no PC and no extra
hardware during watching. The tested device is a Philips 55PUS7956/12
(`PH0M_EA_T32`, platform `m7332`, Android 11, build
`RTM2.210929.098`/200683, AOSP 11 Bluetooth stack). The solution uses a
temporary root exploit only to apply **bind-mount** patches:
`libbluetooth.so` (native dual-A2DP stream), `Bluetooth.apk` (active-device fix
and a `VolHook` receiver) and the persistent property
`persist.bluetooth.maxconnectedaudiodevices=2`. A `BT Volume` app controls each
pair through the `gathin.SETVOL` broadcast and AVRCP absolute volume.

## 2. Safety rules (non-negotiable)

- The user must get root/jailbreak on their **own** TV themselves. Do not
  claim a universal jailbreak exists. This repo has a GhostLock profile only
  for the exact Philips build above.
- **Never** run `adb reboot bootloader` on these Philips/MediaTek TVs; related
  models brick on it.
- Do not update TV firmware / OTA while patching. An update can close the root
  CVE and change patch offsets.
- Make a full backup and read original files before changing anything.
- Apply patches only as **bind-mount over `/system`** so that a reboot is the
  rollback. Do not write to `/system` directly.
- Patch offsets in `root/ghostlock/patch_lib3.py` are **specific to this exact
  firmware build**. On another build, re-locate the functions and verify the
  original bytes before patching. Never patch a different binary blindly.
- Do not publish personal MAC addresses or private audio. The app reads
  headphone MACs/names from `volmixer-gradle/bt-config.properties` (ignored by
  git; example in `bt-config.example.properties`).
- Sound verification is done by a **human**. You cannot hear. Report only what
  logs and `dumpsys` show, and say explicitly what is not verified.
- SELinux may become permissive while the temporary root exploit runs. That is
  a side effect until reboot. Do not try `setenforce` from shell before root.

## 3. What works (verified state of this project)

- `MaxConnectedAudioDevices: 2` (persistent property; survives reboot).
- Both headphones connected over A2DP at the same time and both
  `mIsPlaying: true`.
- Both pairs receive the same SBC stream. Native code duplicates already
  encoded SBC frames via `bta_av_dup_audio_buf()`.
- Each pair has independent volume via AVRCP absolute volume:
  `BT Volume` app → broadcast `gathin.SETVOL` (`mac` String, `vol` int 0..100)
  → `VolHook` in `Bluetooth.apk` → reflective
  `AvrcpVolumeManager.sendVolumeChanged(device, vol)`.
- **Not supported**: independent EQ/night mode/DSP per pair. Android 11 encodes
  one A2DP stream; a per-pair DSP would need two PCM paths and two encoders.
- **Not supported**: more than two pairs in the current app/UI.

## 4. Files to read first

| File | Use |
|---|---|
| `README.md` | User-facing overview, story, build/install, FAQ. |
| `docs/firmware-changes.md` | Exact firmware changes, byte patches, smali edits, verification. |
| `root/ghostlock/patch_lib3.py` | Native `libbluetooth.so` patch with byte assertions. |
| `root/ghostlock/volhook/` | `VolHook.java` / `VolReceiver.java` source. |
| `root/ghostlock/bt_smali/` | Patched smali examples (`VolHook.smali`, `VolReceiver.smali`, `AvrcpVolumeManager.smali`). |
| `root/ghostlock/autopatch_apply.sh` | Bind-mount and Bluetooth restart script. |
| `root/ghostlock/ph0m_200683.conf` | GhostLock profile for the tested Philips build. |
| `volmixer-gradle/` | BT Volume app source. |
| `autopatch-gradle/` | AutoPatch app (re-applies patches after boot). |

## 5. Porting checklist for another TV

1. Identify the device: `adb shell getprop ro.product.model`,
   `ro.board.platform`, `ro.build.version.release`,
   `ro.build.fingerprint`, `uname -r`. Confirm Android 11/AOSP 11 Bluetooth
   stack or adapt accordingly.
2. Check the existing stack: `dumpsys bluetooth_manager` (max connected audio
   devices, active device, codecs) and `libbluetooth.so` strings for
   `bta_av_dup_audio_buf`, `bta_av_chk_start`, `bta_av_chk_2nd_start`.
3. Find the patch sites for your build. Reuse the logic from
   `patch_lib3.py`, but locate addresses in your own `libbluetooth.so`
   (AOSP 11 `bta_av_main.cc` / `btif_av.cc` as reference) and assert the
   original bytes.
4. Decompile your `Bluetooth.apk` (apktool) and apply the Java-layer edits:
   - `ActiveDeviceManager` handler: do not call `setActiveDevice` when another
     A2DP pair is already active (in the tested build `access$300` →
     `access$500`).
   - Add `VolHook`/`VolReceiver` to `com.android.bluetooth.avrcp` and call
     `VolHook.init(this)` at the end of the `AvrcpVolumeManager` constructor.
   - Rebuild and sign the APK; do not overwrite the system file on disk.
5. Get root/jailbreak for the TV. Set the property with root privileges:
   `setprop persist.bluetooth.maxconnectedaudiodevices 2` (or the equivalent
   for the build). Reboot or restart Bluetooth and check `dumpsys` shows 2.
6. Bind-mount the patched library and APK, restart `com.android.bluetooth`, and
   check logs (`VolHook : registered`, features bit, max devices, both
   `mIsPlaying: true`).
7. Build and install the BT Volume app with the user's two headphone MACs in
   `volmixer-gradle/bt-config.properties`.
8. Run the regression checks in `docs/firmware-changes.md`: one pair normal
   play/pause, both pairs play, each pair volume changes the other not at all,
   disconnect/reconnect, cold boot without a PC.
9. Report honestly: what was checked by logs, what was confirmed by a human
   listening test, what was not tested.

## 6. Building

Use JDK 17 or 21 (not JDK 25) and Android SDK 34:

```bash
cd volmixer-gradle
cp bt-config.example.properties bt-config.properties  # then edit
JAVA_HOME=/path/to/jdk-21 ./gradlew :app:assembleDebug
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

AutoPatch and Connector have their own Gradle projects in `autopatch-gradle/`
and `connector-gradle/`.

## 7. Useful diagnostics

```bash
adb shell dumpsys bluetooth_manager | grep -A4 "A2dpStateMachine for"
adb shell dumpsys bluetooth_manager | grep MaxConnectedAudioDevices
adb shell dumpsys bluetooth_manager | grep mIsPlaying
adb logcat -s VolHook
adb logcat -s BtVolumeQuick
```

The quick panel uses an accessibility service to filter the remote key. Normal
`adb shell input keyevent` bypasses accessibility key filtering on Android 11;
for panel tests inject real input events (`sendevent` on the IR input device)
instead. Keep the TV screen awake (`input keyevent 224`) before testing.

## 8. Communication rules for agents

- Answer in the user's language.
- Be brief and concrete.
- Separate facts from assumptions. Do not claim a fix works unless you saw the
  result.
- Ask the user for listening confirmation when sound quality/volume is the
  success criterion.
- Do not change the user's TV state unnecessarily; prefer read-only checks.

## Agent skills

### Issue tracker

Issues live in GitHub Issues via the `gh` CLI. See `docs/agents/issue-tracker.md`.

### Triage labels

Default triage labels: `needs-triage`, `needs-info`, `ready-for-agent`, `ready-for-human`, `wontfix`. See `docs/agents/triage-labels.md`.

### Domain docs

Single-context layout: `GLOSSARY.md` and `docs/adr/` at the repo root. See `docs/agents/domain.md`.
