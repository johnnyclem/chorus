# PRD 03 — MIDI Engine and Sequencer

## Goal
Play imported MIDI arrangements accurately with correct tempo handling, note lifecycle, transport controls, and queue integration.

## Functional requirements
- Import Standard MIDI Files, formats 0 and 1.
- Parse tracks, channels, notes, tempo changes, time signatures, program/control events, metadata.
- Preserve source file and original event data.
- Normalize events into deterministic internal timeline.
- Support Play, Pause, Resume, Stop, Seek, Next, Previous, Repeat, Shuffle.
- Support multiple tracks and explicit track-to-member assignment when available.
- Handle simultaneous notes, repeated same-pitch notes, overlaps, and channel semantics.
- Send Note Off for every active note on stop, seek, pause policy, disconnect, and end.
- Provide emergency all-notes-off/panic.
- Never schedule from SwiftUI timers.

## Timing model
Use monotonic host clock and dedicated scheduler. For PPQ MIDI, convert ticks using active tempo map; tempo changes apply at exact tick positions. SMPTE division requires its own correct conversion.

Distinguish host scheduling jitter, Bluetooth delivery latency, device response latency, and acoustic onset latency. Host metrics are not end-to-end audible accuracy.

## Playback behavior
- Pause: clean active notes and reconstruct state on resume unless hardware supports safe sustained pause.
- Seek: stop current notes, reposition, reconstruct only notes active at new position.
- Stop: cancel future events and send cleanup.
- End: all-notes-off, close session, then advance queue after configurable release interval.
- Transport loss: cancel/suspend schedule, clean up where possible, resume only under explicit recovery policy.

## Initial targets
Host scheduler jitter p95 <5 ms under supported load; host scheduling error p95 <5 ms in virtual-clock tests; 100k events/arrangement; 60-minute hardware soak without app-induced interruption; zero stuck notes in controlled suite.

## Architecture
Separate parser, tempo map, scheduler, note tracker, output sink, playback state machine, diagnostics. Inject clock/output for tests. Specify deterministic ordering for same-timestamp events and Note Off cleanup.

## Acceptance
Fixtures cover tempo maps, multiple tracks, malformed input, overlapping notes, pause/resume, seek, stop, disconnect, panic. Hardware tests demonstrate repeatable audible playback without stuck notes.
