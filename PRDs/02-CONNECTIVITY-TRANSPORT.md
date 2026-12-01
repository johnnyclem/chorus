# PRD 02 — Connectivity and Transport

## Goal
Dependable, observable communication between Apple hosts and the CH-8 ensemble, with clear recovery and a path to future CHORUS firmware.

## Critical constraint
Do not assume four independent BLE MIDI peripherals. Public product behavior describes one doll pairing the choir and members communicating internally. Treat stock CH-8 as one ensemble transport until lab evidence proves otherwise.

## Requirements
- Discover stock MIDI endpoint using supported Apple MIDI/Bluetooth APIs.
- Model ensemble identity separately from transient BLE peripheral UUID.
- Support connect, disconnect, reconnect, validation, and error reporting.
- Detect connected transport without validated MIDI readiness.
- Preserve playback/library state during temporary loss.
- Provide explicit reconnect and automatic foreground recovery.
- Avoid duplicate connections and duplicate event delivery.
- Record structured state transitions and elapsed times.
- Provide virtual transport and fault injection.
- Permit future transport adapters without changing sequencer/domain APIs.

## State machine
```
DISCONNECTED -> DISCOVERING -> CONNECTING -> VALIDATING -> READY
READY -> DEGRADED -> RECOVERING -> VALIDATING -> READY
Any state -> ERROR (recoverable or terminal)
```
Each transition has timestamp, cause, and user-readable status. Repeated transitions are idempotent.

## Apple platform constraints
Evaluate CoreMIDI BLE MIDI on each supported OS against actual CH-8 behavior. CoreBluetooth may be needed for custom service experiments. iOS suspension/termination constrain background work. 1.0 promises foreground recovery, not continuous reconnection after force quit or arbitrary suspension.

References:
- https://developer.apple.com/documentation/coremidi/midi-bluetooth
- https://developer.apple.com/documentation/corebluetooth
- https://developer.apple.com/documentation/corebluetooth/cbperipheralmanager

## Reliability targets
- Prior-paired ensemble reconnect <10 seconds p95 in defined setup.
- Transient-loss recovery <15 seconds where hardware/OS permit.
- No duplicate MIDI playback after reconnect.
- No automatic destructive pairing reset.
- Failed recovery presents guided troubleshooting and diagnostics.
- No unverified background behavior promises.

## Test scenarios
Cold start; all dolls on before host; dolls powered after host; one doll power cycle; all dolls power cycle; Bluetooth toggle; host sleep/wake; app background/foreground; force quit/relaunch; one member absent; competing hosts; stale pairing; repeated connect/disconnect.

## Acceptance
Topology and supported OS behavior documented from tests. READY occurs only after validation. App recovers from supported interruptions without queue corruption or stuck notes.
