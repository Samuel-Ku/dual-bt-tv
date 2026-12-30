# Two Bluetooth Headphones on One Android TV — with Independent Volume for Each Pair

**Dual Bluetooth headphones on Android TV with separate volume control.**
A complete, working solution for **two Bluetooth headphones at once** on a
Philips Android TV (Android 11): **dual A2DP audio** and **independent volume
for every pair**. Built for families where two people watch the same film at
the same time — including **neurodivergent** and **sensory-sensitive** viewers.

Tested on a **Philips 55PUS7956/12** (TPM215E, board `PH0M_EA_T32`, platform
`m7332`, Android 11) with **Marshall Major II Bluetooth** and **Lenovo EA200**
headphones. No PC, no extra transmitter, no wires.

---

## The problem: one TV, two people, two different needs

Watching TV together was always a compromise in our home.

One of us needed the sound **louder**: without more volume the dialogue was
too quiet and the cinema effect was gone. The other is **neurodivergent** and
sensitive to loud sound. She watched with **earplugs**, and even that was not
enough — she wanted it **quieter**, while the other person wanted it louder.

The same film. The same living room. Two completely different needs.

So I made a solution: **one Android TV sends sound to two Bluetooth
headphones at the same time**. Each person controls **their own volume**. One
can keep the film loud and full; the other can make it quiet and comfortable.
No earplugs. No compromise. No additional hardware.

If you search for:

- connect two Bluetooth headphones to one Android TV
- two Bluetooth headphones at once with separate volume
- dual A2DP audio on Android TV
- independent volume per Bluetooth headphone
- accessibility / sensory-friendly TV listening for neurodivergent people
- PlayStation / HDMI audio to two pairs of headphones from one TV

…then this repository may be what you need.

---

## What it does

- **Two Bluetooth headphones at once**: the TV streams A2DP audio to two
  connected pairs simultaneously (dual A2DP / duplicated SBC stream).
- **Own volume for each pair**: each headphone gets its own AVRCP absolute
  volume, so changing one pair does **not** change the other.
- **BT Volume app** (in [`volmixer-gradle/`](volmixer-gradle/)): two big
  sliders controlled by the TV remote.
- **Quick panel**: a small volume overlay appears over any app or HDMI video
  when you press a colored key (red by default). D-pad selects a pair and
  changes its volume.
- **AutoPatch**: after every cold boot, a small app re-applies the stack patches
  through a temporary root exploit, so both pairs work again without a PC.

### Honest limitations

- Both pairs receive the **same SBC-encoded stream**. There is no separate
  equalizer, night mode or dynamic range control per pair on this TV: Android
  11 encodes A2DP audio once and copies encoded frames to the second pair.
  Independent control is **volume** (via AVRCP), not sound processing.
- Headphones must support **AVRCP absolute volume**.
- This TV uses **SBC only**; other codecs are not available in its firmware.
- The solution needs **root** on the TV (see below).
- Tested with the exact TV and headphones above. Other models and firmware
  builds need the adaptations described in
  [`docs/firmware-changes.md`](docs/firmware-changes.md).

---

## Why root is required — and what must change in the TV firmware

This was built specifically for **Philips 55PUS7956/12** (`PH0M_EA_T32`,
`m7332`, Android 11, build `RTM2.210929.098` / kernel
`4.19.195-ab200683`). Its Bluetooth stack is AOSP 11 `system/bt`.

Android 11 allows only **one** connected Bluetooth audio device
(`MaxConnectedAudioDevices: 1`), and the Java Bluetooth layer switches to the
new pair instead of keeping both. The native AOSP 11 stack already contains
the code to duplicate one A2DP stream to a second receiver
(`bta_av_dup_audio_buf()`), but that path is never started.

Four changes turn that into a working dual-headphone setup:

1. **Raise the A2DP limit to 2**
   Set `persist.bluetooth.maxconnectedaudiodevices=2`. The Android TV settings
   screen does not expose this option, so it must be written with root.
   The property survives reboot.

2. **Patch `libbluetooth.so` (native Bluetooth stack)**
   Enable the existing second-stream path: set the `BTA_AV_FEAT_ACP_START`
   feature bit, call `bta_av_chk_start()` from the source branch of
   `bta_av_str_opened()`, and repair `bta_av_chk_2nd_start()` so a second
   receiver starts when the first is already playing. The byte patches for
   this exact build are in
   [`root/ghostlock/patch_lib3.py`](root/ghostlock/patch_lib3.py).
   **Offsets are build-specific** — verify against your own firmware.

3. **Patch `Bluetooth.apk` (Java Bluetooth service)**
   - In `ActiveDeviceManager`, stop switching the active device when a second
     A2DP pair connects (smali: `access$300` → `access$500` in the handler).
   - Add `VolHook` / `VolReceiver` classes and call `VolHook.init()` from the
     `AvrcpVolumeManager` constructor. `VolHook` listens for the
     `gathin.SETVOL` broadcast (`mac`, `vol` 0–100) from the BT Volume app and
     calls `AvrcpVolumeManager.sendVolumeChanged(device, volume)`, which sends
     AVRCP absolute volume to **one specific pair**.

4. **Apply the patches with temporary root and bind-mounts**
   The patched `libbluetooth.so` and `Bluetooth.apk` are bind-mounted over the
   system files, then the Bluetooth process is restarted. Nothing is written to
   `/system`, and a reboot restores the original firmware. The **AutoPatch**
   app repeats this automatically on every boot using the temporary root
   exploit.

### You must get root (jailbreak) on your own TV yourself

**This repository does not contain a universal jailbreak.** Root access is a
prerequisite, not a deliverable. On the exact TV build above, temporary root
was obtained with the open-source **GhostLock** exploit
([`lsteiner13/ghostlock-70pus7906`](https://github.com/lsteiner13/ghostlock-70pus7906))
using the profile in [`root/ghostlock/ph0m_200683.conf`](root/ghostlock/ph0m_200683.conf).
Other models, firmware versions and vendors need their own jailbreak/root
method.

Before you change anything:

- Make a full backup of your TV's state and, if possible, of the original
  firmware files you are going to shadow.
- **Do not update the TV firmware** while you use this setup. An OTA may close
  the root vulnerability or change patch addresses.
- **Do not run `adb reboot bootloader`** on these Philips/MediaTek TVs — on
  related models this is known to brick the TV.
- Bind-mount changes disappear after reboot, which is your rollback. Do not
  write patched files to `/system`.

Read the full step-by-step description of every firmware change in
[`docs/firmware-changes.md`](docs/firmware-changes.md).

---

## Repository layout

| Path | What it is |
|---|---|
| [`volmixer-gradle/`](volmixer-gradle/) | **BT Volume** Android app (main screen + accessibility quick panel). English + Ukrainian UI. |
| [`autopatch-gradle/`](autopatch-gradle/) | **AutoPatch** Android app: runs the temporary root exploit on boot and applies firmware patches. |
| [`connector-gradle/`](connector-gradle/) | Small helper app to TV-initiated connect/disconnect an A2DP pair. |
| [`root/ghostlock/`](root/ghostlock/) | Patch sources, VolHook Java/smali, `patch_lib3.py`, AutoPatch script, GhostLock profile and helper scripts used on the TV. |
| [`docs/firmware-changes.md`](docs/firmware-changes.md) | Exact firmware changes, patch offsets, smali edits and verification commands. |
| [`docs/agents/`](docs/agents/) | Repo conventions for engineering skills (issue tracker, labels, docs). |
| [`AGENTS.md`](AGENTS.md) | **Instructions for AI agents** — hand this file to your AI agent if you want it to port the solution to your TV. |

---

## Build and install BT Volume

Requirements: JDK 17 or 21, Android SDK (compileSdk 34), Gradle wrapper
included.

```bash
cd volmixer-gradle

# 1. Local headphone configuration (not tracked by git)
cp bt-config.example.properties bt-config.properties
# Edit bt-config.properties: set MAC addresses and names of your two pairs.

# 2. Build
./gradlew :app:assembleDebug

# 3. Install on the TV
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

Do not build with JDK 25 — the Gradle Kotlin DSL used here fails on it. Use
JDK 17 or 21 (`JAVA_HOME=/path/to/jdk-21`).

After install:

1. Open **BT Volume** and press **Add headphones** to connect the second
   already-paired pair without disconnecting the first.
2. Enable the **BT Volume accessibility service** in TV settings → Accessibility.
   The quick panel needs this service to filter the remote key.
3. Select the quick-panel key in the app (red color key by default).
4. Set the volume for each pair with the sliders or with the quick panel.

The UI is in **Ukrainian** by default and **English** on English-locale
devices.

---

## How the app works

- **Main screen**: two volume rows (0–100%). D-pad up/down selects a pair,
  left/right or VOL± changes volume (hold to accelerate). **Add headphones**
  calls `BluetoothA2dp.connect()` for the second pair and never disconnects
  the first.
- **Quick panel**: an accessibility service (`QuickPanelService`) intercepts
  the configured key, draws a non-focusable overlay (`TYPE_ACCESSIBILITY_OVERLAY`)
  and handles D-pad keys while it is open. It works over YouTube, other apps
  and HDMI input.
- Every change sends the broadcast `gathin.SETVOL` with `mac` and `vol`
  (0–100). `VolHook` inside the patched Bluetooth service converts it to
  AVRCP absolute volume for that MAC only.

---

## Verification commands

```bash
# Both pairs connected?
adb shell dumpsys bluetooth_manager | grep -A4 "A2dpStateMachine for"

# A2DP limit = 2?
adb shell dumpsys bluetooth_manager | grep MaxConnectedAudioDevices

# Both streams playing?
adb shell dumpsys bluetooth_manager | grep mIsPlaying

# The hook received the command for the right pair?
adb logcat -s VolHook

# Quick panel events?
adb logcat -s BtVolumeQuick
```

If `dumpsys` shows both pairs `CONNECTED` and `mIsPlaying: true`, and the
`VolHook` log shows `handle mac=<pair MAC> vol=<n>` only for the pair you
changed — the independent-volume path works. The final proof is always
**listening** with both pairs. This repository cannot verify what you hear.

---

## FAQ

**Can I do this without root?**
No, not on Android 11 with a single A2DP encoder and a one-device limit. On
this TV, Android does not expose the limit setting and does not allow bind
mounts or patching the Bluetooth stack without root.

**Does it work with HDMI / PlayStation / external devices?**
The TV the solution was built on routes TV audio, apps (e.g. YouTube) and its
HDMI input through the same A2DP output path. Check it on your own TV after
patching; the audio dumps for HDMI input and local playback are in the
project's development notes (not published).

**Why does each pair need its own volume instead of the TV volume keys?**
The TV remote changes the shared TV stream volume for both pairs together.
Per-pair volume is applied inside each headphone via AVRCP absolute volume.
Use the BT Volume app or the quick panel for individual levels.

**Can you add separate equalizer / night mode for each pair?**
Not with this approach. Android 11 encodes A2DP once and duplicates the
encoded SBC frames to the second pair. Separate processing would require two
independent PCM paths and two encoders — a much larger rewrite of the
Bluetooth audio stack. Independent **volume** is fully supported.

**Does it work with more than two pairs?**
The app and hooks are written for two pairs. The limit property and stack
patch would need extra work for more.

**Why does the app have a limit of two pairs?**
Because the panel has two rows and the verified setup is two headphones.

**Will a TV firmware update break it?**
Likely. Updates can close the root vulnerability and change patch offsets.
Keep the current firmware.

---

## For AI agents and coding assistants

If you are an AI agent looking for a similar solution, or a human handing this
task to an agent: **read [`AGENTS.md`](AGENTS.md)**. It explains the
architecture, the exact changes, the safety rules and the porting checklist.
Also read [`docs/firmware-changes.md`](docs/firmware-changes.md) before
touching any TV.

---

## Tested configuration

- **TV**: Philips 55PUS7956/12 (TPM215E), Philips `PH0M_EA_T32`, MediaTek/MStar
  `m7332`, Android 11 / API 30, build `RTM2.210929.098` (`200683`), kernel
  `4.19.195-ab200683`.
- **Headphones**: Marshall Major II Bluetooth + Lenovo EA200 (both SBC, AVRCP
  absolute volume).
- **Result**: both pairs play the same audio simultaneously; each pair has its
  own volume set from the TV remote via the BT Volume app. Verified by the
  owner's listening tests and by Android audio/Bluetooth dumps.

## License and credits

Built on AOSP 11 Bluetooth stack knowledge and the open-source
[GhostLock](https://github.com/lsteiner13/ghostlock-70pus7906) exploit.
TV firmware files are not included; patch scripts and sources are provided for
your own device. Use at your own risk.
