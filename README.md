# CHORUS

**Four choir dolls. One instrument. Your music. Your rules.**

CHORUS is an open, local-first music platform for Teenage Engineering CH-8 Choir Dolls. It brings the dolls together as a programmable ensemble with a native Apple application for MIDI performance, mixing, playlists, sheet-music conversion, diagnostics, and—where the hardware permits—open firmware.

The ambition is simple: make a choir of dolls feel like a real instrument. Turn them on, connect once, choose music, and play. No seasonal setup ritual. No fragile collection of manual pairing steps. No opaque performance workflow.

> **Project status:** Product definition and engineering planning. Hardware protocol, individual module addressing, independent gain control, firmware recovery, and some BLE behaviors remain validation work. CHORUS will distinguish measured capabilities from proposed ones; this repository does not claim that unverified features already work.

## The vision

CHORUS treats a collection of CH-8 dolls as a musical instrument rather than a set of novelty Bluetooth devices.

- **Connect the choir:** discover, connect, validate, and recover the ensemble with as little intervention as possible.
- **Play MIDI:** load arrangements and play them with reliable timing, transport controls, and predictable note cleanup.
- **Mix the voices:** provide master choir level and independent per-doll gain where hardware control can be established.
- **Organize music:** build a searchable library, playlists, queues, and reusable mix presets.
- **Bring in sheet music:** import PDF or images, recognize notation locally, correct the result, and turn it into a playable arrangement.
- **Understand the hardware:** inspect capabilities, collect diagnostics, preserve stock firmware, and develop a safe path toward open firmware.
- **Work across Apple devices:** iPhone for quick performance, iPad for arranging and performance control, and Mac for deep editing and diagnostics.

## What CHORUS is intended to deliver

| Area | Target experience |
|---|---|
| Connection | Reliable ensemble connection, clear status, and recoverable interruptions |
| MIDI | Standard MIDI file import, tempo maps, Note On/Off scheduling, pause, seek, and stop |
| Mixer | Master gain plus independent doll gain, with verified hardware behavior |
| Library | Songs, arrangements, favorites, search, playlists, queue, and mix profiles |
| Sheet music | PDF/image import, optical music recognition, human correction, and MIDI preview |
| Firmware | Stock compatibility first; carefully versioned CHORUS firmware only after hardware validation |
| Diagnostics | Exportable logs, capability reporting, and reproducible hardware tests |
| Platforms | Native iOS, iPadOS, and macOS experiences |

## Design principles

1. **The choir is the product.** The normal workflow operates on the ensemble, not four disconnected devices.
2. **Local-first by default.** Music, arrangements, mixes, and device configuration stay on the user's devices. No account or cloud service is required for core operation.
3. **Be honest about hardware.** Do not expose a control as working until its effect has been verified on real hardware.
4. **Stock compatibility is valuable.** Preserve the original firmware and existing behavior wherever possible.
5. **Recovery is a feature.** Pairing, firmware updates, and playback must have observable state and a documented recovery path.
6. **Musical timing matters.** Scheduling belongs in a dedicated engine, not in UI timers.
7. **Human correction is part of notation import.** OMR results must be inspectable and editable; uncertain recognition is never silently treated as truth.
8. **Open by design.** Document protocols, test fixtures, and firmware build/recovery processes where legally and technically possible.

## Architecture at a glance

The planned application is native Swift/SwiftUI with a shared domain and playback core, plus platform-specific transport and user-interface adapters.

- **ChoirDomain:** device identity, choir membership, capabilities, mixes, songs, arrangements, and sessions.
- **ChoirTransport:** Bluetooth discovery, connection lifecycle, reconnection, and transport diagnostics.
- **ChoirMIDI:** MIDI parsing, tempo maps, event normalization, scheduling, and note lifecycle.
- **ChoirSequencer:** playback state, queue, transport controls, and arrangement execution.
- **ChoirMixer:** master and per-member gain abstractions, persistence, mute/solo, and presets.
- **ChoirLibrary:** metadata, playlists, imported sources, and local asset management.
- **ChoirArranger:** score import, OMR integration, editable notation, range checking, and arrangement export.
- **ChoirFirmware:** image metadata, backups, checksums, compatibility checks, update, and recovery workflows.
- **ChoirDiagnostics:** structured events, test harnesses, and exportable diagnostic bundles.

A proposed repository layout is documented in [Architecture](Documentation/ARCHITECTURE.md). The initial hardware investigation is intentionally a separate milestone from the polished app: CHORUS Lab will establish what the stock CH-8 actually exposes before the product depends on assumptions.

## Hardware reality and validation

The stock CH-8 is described by Teenage Engineering as an ensemble: connecting one doll can pair the choir, and the members communicate with one another. That means CHORUS must not assume that each doll appears as an independent BLE MIDI endpoint or that stock firmware supports deterministic track-to-doll routing.

Likewise, independent gain is a product requirement, not a proven stock MIDI feature. The project will investigate whether gain can be controlled per module, whether custom firmware is required, and what recovery options exist before attempting any modification.

The first engineering milestone is a hardware validation report covering:

- BLE MIDI discovery and connection behavior on iPhone, iPad, and Mac.
- Stock MIDI note distribution across the four-member ensemble.
- Whether member identity and deterministic routing are available.
- Whether individual module gain can be controlled and persisted.
- Firmware identification, backup, bootloader behavior, and recovery.
- Reconnection behavior after app suspension, device power cycles, and partial ensemble failure.

See [Hardware Research](Documentation/HARDWARE.md) and [Protocol Status](Documentation/PROTOCOL.md).

## Roadmap

The roadmap is deliberately optimistic about product scope and conservative about unknown hardware.

1. **CHORUS Lab and hardware discovery:** map the stock protocol, preserve firmware, characterize routing and gain.
2. **Reliable connection foundation:** device state machine, ensemble discovery, diagnostics, reconnection, and virtual devices.
3. **MIDI engine:** robust file parsing, tempo maps, scheduling, transport controls, and note cleanup.
4. **Mixer and firmware feasibility:** verify master and individual gain, prototype safe custom firmware if necessary.
5. **Music library and performance UI:** songs, playlists, queue, saved mixes, and playback experience.
6. **Sheet music pipeline:** PDF/image import, OMR evaluation, editable four-part arrangements, range validation, and preview.
7. **Platform completion and release hardening:** iPhone, iPad, and Mac integration, hardware soak tests, recovery drills, and documentation.

An initial 10–12 week engineering program is proposed in [Implementation Plan](PRDs/10-IMPLEMENTATION-PLAN.md). That estimate assumes parallel work and successful early hardware validation; OMR and firmware research can extend the schedule.

## CHORUS Lab

The first hardware-validation prototype lives in [`Apps/CHORUS-Lab/`](Apps/CHORUS-Lab/). It scans BLE advertisements, enumerates CoreMIDI endpoints, sends a low-velocity test note to a selected MIDI destination, and exports a session log. It is a diagnostic scaffold: it does not yet connect to an undocumented CH-8 protocol or prove independent routing/gain. See the [hardware validation plan](Documentation/CHORUS-LAB-TEST-PLAN.md) before testing.

## Repository map

- [PRDs/](PRDs/) — complete product and engineering requirements suite.
- [Apps/CHORUS-Lab/](Apps/CHORUS-Lab/) — native Apple-platform hardware diagnostic prototype.
- [Documentation/](Documentation/) — architecture, hardware research, protocol status, decisions, and development guidance.
- [LICENSE](LICENSE) — MIT License for original project materials.
- [CONTRIBUTING.md](CONTRIBUTING.md) — contribution and engineering expectations.
- [SECURITY.md](SECURITY.md) — responsible disclosure guidance.
- [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) — community expectations.

## Getting involved

At this stage, the most valuable contributions are reproducible hardware observations, protocol research, MIDI test fixtures, OMR evaluation, and review of the architecture and requirements.

Please include the exact hardware revision, host device and OS version, firmware version if known, connection sequence, and reproduction steps with hardware reports. Do not publish proprietary firmware images, personal data, or captures containing credentials.

See [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request.

## Legal and naming

CHORUS is an independent community project and is not affiliated with, endorsed by, or sponsored by Teenage Engineering. Teenage Engineering, CH-8, and related product names and marks belong to their respective owners. This repository does not include or authorize redistribution of proprietary Teenage Engineering firmware, software, sounds, or other protected materials.

The MIT License applies only to original material in this repository that the project has the right to license. Third-party dependencies and assets remain under their own licenses. Firmware experiments must remain cleanly separated from proprietary stock firmware, and any redistribution must be reviewed for legal and license compatibility.

## License

Original CHORUS source and documentation are offered under the [MIT License](LICENSE), unless a file or subdirectory explicitly states otherwise.
