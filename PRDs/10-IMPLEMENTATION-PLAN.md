# PRD 10 — Engineering Implementation Plan

**Planning horizon:** optimistic 10–12 weeks for a focused team with four physical dolls and parallel work. Hardware reverse engineering or OMR may extend it. This is a plan, not a claim that unknown hardware features are feasible.

## Sequence
Do not start with polished UI. Establish topology, preserve stock firmware, and prove MIDI first. Build a virtual device in parallel.

## Sprint 0 — Hardware validation (weeks 1–2)
Inventory units/revisions; test stock BLE MIDI on iPhone/iPad/Mac; establish topology; characterize note distribution/ranges/simultaneous notes; investigate per-doll gain/persistence; identify firmware/bootloader/backup/recovery; build CHORUS Lab PoC.

**Exit:** reproducible connection/MIDI test; hardware feasibility report; preservation/recovery findings; gain/routing classified confirmed, unknown, or blocked.

## Sprint 1 — Transport foundation (weeks 2–3)
Define protocols/state machine; discovery/connect/validate/reconnect; persistent choir/member model; diagnostics; virtual transport/fault injection.

**Exit:** deterministic transition and foreground reconnect tests.

## Sprint 2 — MIDI engine (weeks 3–4)
SMF parser/tempo maps; normalized events and monotonic scheduler; note tracking and transport/panic; fixtures; host jitter measurement.

**Exit:** fixtures pass and 30-minute virtual playback soak stable.

## Sprint 3 — Mixer and firmware feasibility (weeks 4–6)
Mixer domain/UI against virtual capabilities; test stock gain; prototype CHORUS firmware only after safety gates; acoustically verify independent gain/persistence; separate master/member gain.

**Exit:** independently measured gain or explicit blocker/product decision. No false capability UI.

## Sprint 4 — Library and performance (weeks 6–7)
Local persistence; MIDI import; song/arrangement model; playlists/queue/repeat/shuffle; mix presets; performance UI.

**Exit:** import MIDI, organize playlist, perform sequence with reliable cleanup.

## Sprint 5 — Sheet music/OMR (weeks 7–9)
Evaluate Audiveris/alternatives; PDF/image preprocessing; editable score model; correction UI/range warnings; preview parts and export MIDI.

**Exit:** representative scores import, correct, and play. Narrow supported notation rather than claim universal recognition.

## Sprint 6 — Platform integration and hardening (weeks 9–12)
iPad/macOS workflows; lifecycle/reconnect; 60-minute hardware soak; firmware recovery drill; diagnostics/privacy; docs and beta.

**Exit:** 1.0 definition-of-done review.

## Critical path
BLE topology/MIDI; note distribution/routing; individual gain feasibility; firmware recovery if custom firmware required; OMR engine and correction UX. Parallelize OMR and virtual-device app work, but do not let UI progress disguise hardware blockers.

## Immediate CHORUS Lab scope
1. Start BLE MIDI discovery/advertising experiment.
2. Connect to CH-8 using verified stock flow.
3. Send known sparse MIDI sequence.
4. Inspect topology and MIDI responses.
5. Run note-distribution and gain experiments.
6. Export redacted diagnostics.

CHORUS Lab is a focused developer tool, later integrated into diagnostics, not a substitute for the app.

## Staffing assumptions
Assumes parallel Apple app/engine, hardware/protocol, and OMR research. For one developer, 10–12 weeks is an optimistic prototype-to-beta plan, not a production commitment.
