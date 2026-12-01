# PRD 09 — Privacy, Licensing, and Release

## Privacy
- Local-first; no account required for core features.
- No score, MIDI, or audio upload by default.
- Explicit consent before future remote processing.
- Diagnostics opt-in and previewable before export.
- Avoid serials/persistent identifiers unless needed and disclosed.
- Provide deletion/export for user-created library data.
- Document data locations and backup behavior.

## Intellectual property
CHORUS is independent and must not imply Teenage Engineering endorsement. Use product names only to identify compatible hardware. Do not redistribute proprietary firmware, factory sounds, copyrighted scores, or undocumented assets without permission.

Original code/docs use MIT by default. Third-party dependencies require license audit and attribution. OMR engines and native libraries must be reviewed for commercial and redistribution compatibility before release.

## Release channels
- **Lab:** developer-oriented diagnostics; no firmware writes until gates met.
- **Alpha:** connection and MIDI playback; limited hardware matrix documented.
- **Beta:** mixer, library, playlists, score import, recovery/platform validation.
- **1.0:** P0 acceptance complete, limitations published, support matrix defined.

## Versioning
Semantic versioning for app and protocol independently. Firmware compatibility declared by hardware revision and protocol version. Build artifacts reproducible and checksummed.

## Release checklist
PRDs/docs current; license and third-party notices included; privacy manifest/permissions reviewed; hardware matrix published; unsupported firmware features disabled; backup/recovery guide validated; MIDI and OMR fixtures passing; diagnostics privacy reviewed; release notes include limitations and migration notes.
