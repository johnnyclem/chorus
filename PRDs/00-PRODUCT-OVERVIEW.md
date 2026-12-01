# PRD 00 — Product Overview

**Status:** Baseline requirements | **Platforms:** iPhone, iPad, Mac | **Hardware:** Teenage Engineering CH-8 Choir Dolls

## Vision
CHORUS turns a collection of CH-8 dolls into one dependable, programmable musical instrument. Power on the choir, open CHORUS, connect, select a playlist, and perform without repeating a fragile seasonal setup process.

**Promise:** Four dolls should behave like one instrument.

## Problem
The stock experience is charming but constrained by setup friction, limited performance organization, and limited control over arrangements and mixing. Owners need repeatable connection, MIDI playback, mix control, music organization, and a path from sheet music to performance.

## Users
- CH-8 owners seeking dependable playback.
- Musicians using the choir as an ensemble voice in performances/installations.
- Arrangers preparing multi-part music.
- Developers/hardware tinkerers interested in open tooling.

## Core journey
1. Turn on dolls.
2. Open CHORUS and connect to ensemble.
3. See readiness and missing capabilities.
4. Choose song or playlist.
5. Play and control transport.
6. Adjust master and individual gain where supported.
7. Save mix/arrangement and return later without repeating setup.

## Release priorities

### P0 — 1.0 critical
- MIDI playback.
- Master choir volume.
- Independent per-doll volume (release-blocking; requires verified hardware implementation).
- Playlist management and queue.
- Reliable reconnection and understandable connection state.
- Sheet music import/conversion with human correction.
- Local persistence and export/backup.
- Diagnostics and safe stock-firmware preservation/recovery story.

### P1 — post-1.0
Advanced engraving/editor, richer MusicXML support, live conducting gestures, mix automation, additional transports.

### Non-goals for 1.0
Streaming/extracting from Spotify, Apple Music, YouTube; cloud account/sync; remote performance; AI-generated arrangements as a dependency; camera/gyro conducting; score marketplace; unverified telemetry.

## Principles
Local-first/offline; native Apple UX; stock compatibility first; no false capability claims; musical timing over animation; human-reviewable OMR; safe firmware; explicit user control.

## Success metrics
- Previously paired ensemble reaches READY without manual re-pairing in 95% of tested foreground reconnects.
- Start saved playlist in three deliberate actions or fewer after connection.
- Zero stuck notes in defined soak tests.
- Master and individual gain independently measured.
- Representative score imported, corrected, and converted to playable arrangement.
- No loss of committed library/configuration data.
- Diagnostics make failures reproducible.

## Assumptions to validate
Stock choir may expose one ensemble endpoint, not four independently addressable peripherals. Stock note distribution and per-member gain are unknown. Individual gain may require custom firmware. MCU, bootloader, and recovery are unknown. These are Sprint 0 questions, not implementation assumptions.

## Dependencies
Four physical dolls, iOS/iPadOS/macOS test hosts, MIDI fixtures, acoustic measurement setup, OMR engine and license review, firmware backup/recovery feasibility.
