# CHORUS Architecture

**Status:** Proposed architecture; validate against hardware findings before implementation.

## Goals
- Native Apple experience with shared, testable domain and engine code.
- Strict separation between user intent, musical scheduling, transport, and hardware capabilities.
- Local-first persistence and import/export.
- Stock CH-8 compatibility without assuming undocumented controls.
- Safe boundary around firmware operations.

## Proposed structure
```
Apps/CHORUS-iOS/
Apps/CHORUS-macOS/
Apps/CHORUS-Lab/
Packages/ChoirDomain/
Packages/ChoirTransport/
Packages/ChoirMIDI/
Packages/ChoirSequencer/
Packages/ChoirMixer/
Packages/ChoirLibrary/
Packages/ChoirArranger/
Packages/ChoirFirmware/
Packages/ChoirDiagnostics/
Firmware/chorus/
Firmware/protocol/
Documentation/adr/
PRDs/
Tests/Unit/
Tests/Integration/
Tests/MIDI/
Tests/Hardware/
Tests/Fixtures/
```

## Layering
1. Presentation: SwiftUI views render state and issue intents; they do not schedule MIDI or own Bluetooth lifecycle.
2. Application services: connect choir, import score, start session, save mix, manage playlist, firmware workflow.
3. Domain: stable identities, choir membership, capabilities, arrangements, playlists, mixes, sessions.
4. Engines: MIDI parser/scheduler, queue, mixer policy, score conversion, firmware validation.
5. Adapters: CoreMIDI, CoreBluetooth, SwiftData/files, Vision/CoreImage, platform APIs.
6. Hardware: stock ensemble or future CHORUS firmware.

## Core abstractions
- ChoirTransport: discover, connect, disconnect, observe state, send MIDI, expose transport capabilities.
- ChoirDevice: persistent app identity, observed transport identity, firmware metadata when known, capability manifest.
- ChoirMixer: set master/member gain only when supported; return acknowledged/observed state.
- FirmwareProvider: inspect, back up, validate, update, recover.
- Clock: monotonic time source injectable in tests.
- MIDIOutput: scheduled MIDI sink with cancellation and panic/all-notes-off.

Do not use transient CoreBluetooth peripheral UUIDs as the sole persistent identity. Map user-managed choir member, transport identity, and verified hardware identity when available.

## Persistence
SwiftData is a candidate for metadata; large source assets and MIDI payloads live as files with stable IDs and checksums. Use atomic writes and migrations. Keep core playback offline. Preserve original score alongside derived recognition. Export archives include manifest, metadata, source assets, arrangements, mixes, and optional diagnostics. Firmware backups are opt-in and separate from distributable source.

## Transport
Use CoreMIDI BLE MIDI where compatible with actual CH-8 behavior. CoreBluetooth may be needed for discovery, peripheral-mode experiments, or future custom protocol. Do not assume the phone must or can act as a particular BLE role until tested. iOS lifecycle limits apply: 1.0 promises robust foreground recovery, not continuous operation after force quit or arbitrary suspension.

## MIDI engine
Own parsing, tempo maps, event ordering, note state, seek reconstruction, pause/resume, panic. Use monotonic clock and scheduler independent of SwiftUI. Measure host scheduling accuracy separately from audible end-to-end latency.

## Capability negotiation
Unknown is not supported. A control is enabled only when active hardware reports capability and a real implementation exists. Distinguish desired, acknowledged, and measured state.

## Platform strategy
- iPhone: connect, playback, mixer, queue, quick import, camera.
- iPad: performance console, sheet music editor, multi-column library, arranging.
- Mac: full editor, keyboard shortcuts, diagnostics, firmware tools.
