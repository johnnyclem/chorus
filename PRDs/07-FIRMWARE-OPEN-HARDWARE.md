# PRD 07 — Firmware, Open Hardware, and Recovery

## Goal
Enable deeper control and documented hardware behavior without sacrificing ability to restore a device.

## Philosophy
CHORUS may replace/modify firmware if required for core requirements, particularly individual gain and deterministic member routing. This is permission to investigate, not to flash blindly. Stock compatibility remains first-class.

## Requirements
- Identify hardware revision and firmware before any write.
- Back up stock firmware through verified non-destructive method where possible.
- Store backup metadata, checksum, provenance, and target separately from distributable source.
- Never include proprietary stock images in public repo absent redistribution rights.
- Validate image target, size, hash, version, integrity.
- Require explicit confirmation and risk disclosure.
- Maintain tested recovery path for exact hardware revision.
- Detect interrupted update and document recovery.
- Declare app/firmware/protocol compatibility.
- Support stock and CHORUS firmware modes where possible.
- Expose only implemented capabilities.

## Firmware development gates
**A — Identification:** MCU, memory map, bootloader, board revision, update method documented.  
**B — Backup:** verified image backup or alternative recovery plan documented.  
**C — Recovery:** procedure tested on replaceable unit of same revision.  
**D — Minimal firmware:** boot, audio path, MIDI reception, safe shutdown verified.  
**E — Feature increments:** identity, member routing, gain, persistence, diagnostics added separately with regression tests.

No feature work proceeds past a gate without evidence.

## Safety
No unattended updates; no flashing on low battery/unstable power; no downgrade without compatibility/recovery; no unknown-provenance images; no automatic erase/write retry loops; no "restore stock" action unless required image and rights are available.

## Licensing
MIT for original app/protocol tooling is preferred. Firmware may use MIT if all code is original; consider Apache-2.0 for patent grant language. Hardware design files may use CERN-OHL-S-2.0. These licenses do not grant rights to third-party firmware, bootloaders, libraries, or marks. Audit dependencies.

## Acceptance
Firmware manager identifies supported targets, validates images, records backup hashes, requires confirmation, and executes tested recovery. Until then, update controls remain disabled/developer-only.
