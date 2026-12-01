# CHORUS Protocol and Capability Status

**Status:** Proposal and research ledger. This is not a claim that stock CH-8 implements the proposed protocol.

## Compatibility modes

### Stock compatibility
Use observed stock MIDI behavior. Treat the choir as a potentially single ensemble endpoint. Do not assume independent member endpoints, individual routing, per-doll gain commands, battery telemetry, or stable hardware identity unless verified.

### CHORUS firmware
A future firmware may expose deterministic member addressing, independent gain, persistent configuration, stable identity, diagnostics, and capability negotiation. This depends on hardware feasibility, legal review, and tested recovery.

## Proposed capability manifest
```json
{
  "protocolVersion": 1,
  "firmwareVersion": "0.1.0",
  "hardwareRevision": "identified-revision",
  "deviceId": "stable-device-uuid",
  "capabilities": {
    "midiPlayback": true,
    "individualGain": true,
    "persistentGain": true,
    "memberAddressing": true,
    "batteryTelemetry": false,
    "diagnostics": true
  }
}
```
Illustrative proposal only. A real implementation must define transport, encoding, version negotiation, error responses, and compatibility.

## Capability semantics
- True only when implemented and verified for that firmware/hardware combination.
- Unknown is omitted or reported unknown, never optimistically enabled.
- Capability state is tied to hardware identity and firmware version.
- App falls back safely when a capability is absent.
- UI distinguishes desired, acknowledged, and measured state.

## Proposed operations
| Operation | Purpose | Status |
|---|---|---|
| HELLO / CAPABILITIES | Identify protocol and features | Proposed |
| GET_STATUS | Read identity, firmware, state | Proposed |
| MIDI_EVENT | Deliver MIDI | Stock MIDI exists at product level; exact behavior to validate |
| SET_MEMBER_GAIN | Set one member's gain | Proposed; feasibility unknown |
| SET_MASTER_GAIN | Set ensemble gain | Proposed; feasibility unknown |
| SAVE_CONFIG | Persist configuration | Proposed |
| DIAGNOSTIC_EVENT | Report status/fault | Proposed |
| ENTER_BOOTLOADER | Enter update mode | Proposed; requires verified recovery |
| FIRMWARE_INFO | Read image/version metadata | Proposed |

## Error model
Stable errors: unsupported_operation, unsupported_capability, invalid_argument, identity_mismatch, firmware_mismatch, busy, timeout, transport_lost, persistence_failed, integrity_check_failed. Commands should be idempotent where practical. A timeout is never success.

## MIDI routing
Do not promise deterministic per-doll routing in stock mode. Characterize note distribution, vocal ranges, allocation, and simultaneous-note behavior first. CHORUS firmware may introduce explicit member IDs and track assignment if hardware permits.

## Versioning
Protocol major/minor compatibility; reject unknown major versions safely; negotiate optional capabilities; update packages declare target hardware, version, size, hash, and authenticated provenance where feasible. Never offer update without recovery plan.

## References
- https://teenage.engineering/products/choir
- https://github.com/jetztgradnet/Choirama
- https://developer.apple.com/documentation/coremidi/midi-bluetooth
- https://developer.apple.com/documentation/corebluetooth
