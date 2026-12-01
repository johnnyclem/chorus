# Hardware Research and Lab Plan

**Status:** Initial research plan. No teardown, firmware dump, electrical measurement, or protocol capture is represented as completed.

## Known product-level observations
Teenage Engineering's public Choir description presents CH-8 as an ensemble of eight dolls. Connecting one doll is described as connecting the choir, with members communicating internally. Public material describes MIDI over Bluetooth and physical tilt-based volume control.

References:
- https://teenage.engineering/products/choir
- https://github.com/jetztgradnet/Choirama

These are starting points, not substitutes for testing the actual units and revisions.

## Initial four-member reference set
| Doll | Published vocal range |
|---|---|
| Bogdan | E2–C4 |
| Carlo | G2–D#4 |
| Miki | B2–G4 |
| Leila | C#4–A5 |

Treat these as reference metadata pending validation against the actual units.

## Critical unknowns
1. Does the host connect to one ensemble endpoint, or are multiple endpoints exposed?
2. Which device initiates/advertises the BLE MIDI service?
3. How are notes distributed among dolls under stock firmware?
4. Can stock firmware address members individually?
5. Is there a MIDI/vendor command for per-module gain, or only local physical interaction?
6. Can gain be set and persisted independently?
7. What MCU, flash layout, bootloader, and update mechanism exist per revision?
8. Is safe firmware backup and recovery possible?
9. What happens when one member powers off or leaves range?
10. What differs between iPhone, iPad, and Mac?

## Lab inventory
Record hardware revision markings, private serial/identity notes, firmware version and read method, battery/charging state, baseline stock behavior, and ensemble membership. Redact unique identifiers from public reports. Use ESD precautions and never short, puncture, or inject uncontrolled power into a battery-powered device.

## Sprint 0 experiments

### Stock connection
Start with all units off. Power one unit and observe discovery from iPhone and Mac. Connect using documented stock behavior, then power remaining dolls in controlled order. Record endpoints, services, characteristics, prompts, and connection count. Repeat with all dolls on first, one member power-cycled, and on iPhone/iPad/Mac separately.

### MIDI distribution
Use sparse labeled notes across the pitch range, same-pitch repetitions, chords, simultaneous notes, out-of-range notes, explicit Note Off, and abrupt stop. Record which doll vocalizes, pitch behavior, latency, voice allocation, and determinism. Repeat for 5 and 30 minutes.

### Volume
Fix room, microphone position, distance, note, and velocity. Compare physical tilt, exposed MIDI controls, and any vendor commands only if understood. Verify changing one member does not change others. Measure acoustically and test persistence after power cycle. A slider or command acknowledgement is not proof of audible gain.

### Firmware preservation
Before writes, identify revision/boot mode, determine if non-destructive backup is possible, capture only through a verified method, hash and securely store the image outside the public repo, and test restore on a replaceable unit. Never commit stock images without explicit redistribution rights.

### Failure and recovery
Test app background/foreground, force quit/relaunch, Bluetooth toggle, host sleep/wake, doll power cycle, one member disappearing, and full ensemble restart. Separate OS lifecycle limitations from device behavior.

## Lab report template
Date/operator; hardware and firmware revisions; host/OS; setup sequence; test fixture/hash; connection topology; raw observations; reproducibility; expected vs actual; recovery steps; confidence (confirmed/likely/unknown); redacted attachments.

## Safety gate
No firmware flashing until target identification, a known-good backup or defensible recovery plan, and recovery on the exact revision are demonstrated.
