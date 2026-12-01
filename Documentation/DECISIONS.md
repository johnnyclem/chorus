# Architecture Decision Records

Add one dated ADR per material decision in `Documentation/adr/`.

## Accepted decisions

### ADR-0001: Native Apple application
Use Swift/SwiftUI with shared Swift packages for domain and engine logic. CoreMIDI, CoreBluetooth, file import, platform lifecycle, and performance UX benefit from native integration.

### ADR-0002: Local-first product
Core playback, library, arrangements, mixes, and configuration work without cloud account/service. The instrument must remain usable offline.

### ADR-0003: Ensemble-first stock compatibility
Model stock choir as one ensemble connection unless hardware testing proves independent endpoints/addressing. Do not build on unsupported four-peripheral assumptions.

### ADR-0004: Independent volume is a release requirement, not an assumed stock feature
Per-doll gain must be demonstrated independently and audibly. Custom firmware is an allowed path subject to recovery and legal constraints. MIDI velocity is not a substitute for persistent gain.

### ADR-0005: CHORUS Lab before polished UI
Start with a hardware validation tool and virtual-device harness. BLE topology, routing, gain, and firmware recovery are critical unknowns.

### ADR-0006: MIT for original project material
Use MIT for original app code and documentation by default. Third-party dependencies retain their own licenses; proprietary stock firmware is excluded.
