# CHORUS Lab

CHORUS Lab is the hardware-validation companion for the CHORUS project. It is intentionally a small diagnostic application, not the finished performance app.

## First prototype scope

- Scan for nearby BLE peripherals and record advertised names, identifiers, RSSI, and advertised services.
- Enumerate CoreMIDI sources and destinations visible to the host.
- Select a MIDI destination and send a short, explicit test-note sequence.
- Capture timestamped observations in a shareable Markdown report.
- Keep unverified capabilities visibly marked as unknown.

## Build

The project is generated with [XcodeGen](https://github.com/yonaskolb/XcodeGen):

```sh
brew install xcodegen
cd Apps/CHORUS-Lab
xcodegen generate
open CHORUS-Lab.xcodeproj
```

Targets: iOS 17+ and macOS 14+.

## Hardware test discipline

1. Start with one doll, then repeat with the full four-doll ensemble.
2. Record the exact host model, OS version, doll firmware version (if known), and power-up order.
3. Run the MIDI test at a low volume. Confirm that the note is audible and that the note-off is honored.
4. Repeat with each doll added/removed. Record which physical members sound; do not infer routing from endpoint names.
5. Do not treat BLE advertisements as proof of a MIDI connection or a particular BLE role.
6. Do not attempt firmware writes, resets, or undocumented commands from this prototype.

## Known limitations

- BLE scan results are observations only. The prototype does not yet connect to arbitrary peripherals or implement a proprietary CH-8 protocol.
- CoreMIDI endpoint enumeration reports what macOS/iOS exposes to the process; it does not prove independent doll endpoints.
- MIDI test output is sent to the selected CoreMIDI destination. The app cannot guarantee which doll(s) will sound.
- Independent gain, deterministic member addressing, and firmware recovery remain unverified.

## Next increments

1. Validate build and permissions on the actual iPhone/Mac hardware.
2. Add BLE MIDI transport connection once the CH-8 service/role topology is measured.
3. Add repeatable four-member routing and gain test protocols.
4. Add CSV/JSON export and hardware-session comparison.
