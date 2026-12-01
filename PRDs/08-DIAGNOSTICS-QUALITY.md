# PRD 08 — Diagnostics, Testing, and Quality

## Goal
Make the product observable and testable so connection, MIDI, firmware, and OMR failures are reproducible.

## Diagnostics
Capture structured events for app/platform/OS; device/firmware/protocol versions when known; connection transitions and elapsed time; MIDI counts and scheduler metrics; playback state and panic operations; capability negotiation; firmware stages/integrity; OMR outcomes/confidence. Do not log user music, score images, serials, or sensitive identifiers by default. Provide explicit export with preview/redaction.

## Virtual choir
Build a virtual device early. Simulate connect/disconnect, MIDI, capabilities, gain acknowledgements, firmware version, partial member failure, latency, and dropouts. This enables deterministic app work without hardware.

## Test layers
- Unit: parser, tempo map, scheduler, note lifecycle, queue, persistence, state machine, capability logic, firmware checksums.
- Integration: CoreMIDI/transport, import/export, migrations, file access, OMR conversion.
- Hardware: topology, note distribution, gain, power cycle, recovery, soak.
- UI: accessibility, transport states, import correction, destructive confirmations.

## Hardware matrix
Test supported iPhone/iPad/Mac OS; one and four dolls; all-on-before-host and staged power-on; repeated connect/disconnect and power cycles; partial failure; MIDI tempo changes/chords/repeated notes/long playback; master and individual gain measurements; firmware backup/restore drills.

## Initial quality targets
| Metric | Target |
|---|---|
| Foreground reconnect after prior pairing | <10 s p95 in defined lab |
| Recovery after transient loss | <15 s where hardware/OS permit |
| App cold start | <2 s on reference devices |
| Host scheduler jitter | <5 ms p95 in controlled tests |
| Arrangement size | 100k events |
| Library scale | 500+ items |
| Playback soak | 60 min without app-induced interruption |
| Stuck notes | 0 in controlled acceptance suite |
| Committed data loss | 0 |

Targets are not measured results. End-to-end timing includes scheduler, Bluetooth, device processing, and acoustic response.

## Release gates
No P0 bug in connection/MIDI/gain/data integrity/firmware safety; hardware report for supported configurations; known limitations documented; diagnostic privacy reviewed; recovery instructions independently tested.
