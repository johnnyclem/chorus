# CHORUS Lab — Hardware Validation Plan

**Status:** Initial executable-prototype plan. Results must be entered from physical tests; no outcomes are presumed.

## Test environment record

For every session record:

- Host model, host OS/build, app build/commit.
- Number of dolls, per-doll model/label, firmware version if visible.
- Battery/USB power state and approximate distance.
- Power-up order and elapsed time.
- Whether another phone/tablet is paired or connected.
- Exact test performed and observed result.

## Test 1 — BLE discovery

1. Power off all dolls and begin a fresh scan.
2. Power on one doll; wait 30 seconds and record advertisements.
3. Repeat for each doll individually, noting whether identifiers/services change.
4. Power on all four and scan again.
5. Repeat after Bluetooth off/on and host restart.

**Record:** advertisements, names, service UUIDs, RSSI, duplicates, timing, and whether the result is stable across runs.

**Do not conclude:** an advertisement is not proof of a connectable GATT service, BLE MIDI service, or individual member identity.

## Test 2 — CoreMIDI topology

1. Pair using the normal documented Teenage Engineering workflow.
2. Refresh CoreMIDI endpoints in CHORUS Lab.
3. Record source/destination names and counts.
4. Repeat with one doll, then all four.
5. Repeat after host sleep/wake and app relaunch.

**Record:** endpoint names, count, appearance/disappearance timing, and whether endpoints represent the ensemble or individual devices. Use host MIDI utility tools as an independent cross-check.

## Test 3 — Note distribution

1. Begin at low speaker volume.
2. Select the discovered ensemble destination.
3. Send a single low-velocity note, then a short scale.
4. Repeat with each physical doll powered individually, then in combinations.
5. Record which physical members sound for each note.

**Record:** MIDI destination, note/velocity, audible members, missed notes, stuck notes, latency impression, and repeatability.

**Pass criteria:** note-on and note-off behavior is repeatable, with no stuck notes during the test matrix. This test alone does not establish deterministic member routing.

## Test 4 — Independent gain feasibility

This is initially a research/test protocol, not an implemented control.

1. Establish a repeatable baseline recording at fixed physical positions and host/device volume.
2. Change only one candidate gain control using a documented, reversible mechanism.
3. Record each doll's output independently using fixed microphone placement or a calibrated measurement setup.
4. Restore baseline and repeat at least three times.
5. Determine whether the change affects one member, the ensemble, or no audible output.

**Pass criteria:** repeatable, measurable level change isolated to the intended doll, without altering other members beyond measurement tolerance. Do not claim independent gain based only on a UI value or command acknowledgement.

## Test 5 — Recovery

Exercise: one doll power cycle, all dolls power cycle, host Bluetooth toggle, host sleep/wake, app background/foreground, app force quit/relaunch, and one member absent.

Record time to usable MIDI output and whether note state is cleaned up after interruptions.

## Evidence and reporting

Use the Lab's Markdown report as a starting point. Attach host logs or audio measurements only after reviewing them for personal data. Each conclusion should be tagged:

- **Observed:** directly measured in a reproducible test.
- **Inferred:** plausible interpretation requiring confirmation.
- **Unknown:** not yet tested or evidence is insufficient.

Never flash custom firmware until a stock image backup, checksum, bootloader entry procedure, and tested recovery path are documented.
