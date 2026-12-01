# PRD 01 — Application UX and Platform Experience

## Goal
A cohesive native app makes ensemble setup, playback, mixing, library management, and arranging feel like one instrument workflow.

## Information architecture

### Choir
Default landing view. Ensemble connection/readiness, member participation where observable, selected mix, and primary Play action. Distinguish connected, ready, degraded, and unknown.

### Mixer
Master gain, individual member gain when supported, mute/solo, reset, saved presets. Unsupported member controls are unavailable with explanation, never fake sliders.

### Library
Searchable songs/arrangements, favorites, recents, sources, metadata. A song may have multiple arrangements.

### Playlists
Named ordered collections, queue management, play next, reorder, repeat/shuffle, and associated mix preset.

### Performance
Large Play/Pause/Stop/Next/Previous, current song, progress, queue, tempo where relevant, quick mixer. Readable at a distance; avoid accidental destructive actions.

### Arranger
Score import, recognition review, editable notes/parts, range warnings, tempo, audition, export.

### Settings / Lab
Connection troubleshooting, permissions, diagnostics, firmware status/backups, developer-only CHORUS Lab.

## Platform UX
- **iPhone:** fast connect, playback, compact mixer/queue, camera capture and document import.
- **iPad:** performance console, sheet music and mixer side-by-side, multi-column library, arrangement editor.
- **Mac:** full library/editor, shortcuts, drag/drop, diagnostics and firmware tooling.

## Connection states
Disconnected, discovering, connecting, validating, ready, degraded, recovering, unsupported, error. Each state explains the next useful action. "Connected" must not imply MIDI readiness.

## Accessibility
VoiceOver labels; Dynamic Type; sufficient contrast and non-color-only status; keyboard navigation/shortcuts; large performance targets; Reduce Motion.

## Interaction requirements
Destructive actions (forget choir, delete source, flash firmware) require confirmation. Stop sends note cleanup/panic. Gain controls distinguish pending from acknowledged state when asynchronous. UI never implies member control if transport cannot address members. Preserve song/queue through recoverable loss.

## Acceptance
A first-time user can connect with guided help; returning user recovers in supported foreground scenarios; user can play and organize MIDI arrangements; unsupported hardware capabilities are clearly explained.
