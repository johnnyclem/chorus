# PRD 11 — 1.0 Definition of Done and Acceptance Matrix

1.0 is complete only when P0 requirements are implemented, tested, and supported by evidence. Mocked behavior never satisfies hardware acceptance.

| Area | Acceptance criterion | Evidence |
|---|---|---|
| Connection | Prior-paired ensemble reaches READY in supported foreground scenarios | Hardware report |
| Reconnection | Recover transient interruption without manual re-pairing where supported | Lifecycle test |
| Ensemble | All four dolls participate in known performance | Video/log + fixture |
| MIDI | Imported MIDI plays with tempo changes and correct note lifecycle | Automated + hardware |
| Stop/seek | No stuck notes after stop, seek, disconnect, end | Note lifecycle tests |
| Master gain | Audible ensemble level changes | Acoustic measurement |
| Individual gain | Each member changes independently | Per-member measurement |
| Persistence | Mix/config survives specified restarts | Persistence test |
| Library | Songs searchable/editable | UI + persistence |
| Playlists | Saved order and independent queue work | Automated/UI |
| Sheet import | PDF/image can be recognized and corrected | Score fixture |
| Arrangement | Corrected score previews and saves playable arrangement | End-to-end |
| Firmware safety | Backup/recovery tested before update enabled | Recovery drill |
| Privacy | Local-first and diagnostic redaction verified | Privacy review |
| Platforms | Supported iPhone/iPad/Mac configurations tested | Platform matrix |

## Release blockers
- Individual gain UI without independently verified effect.
- MIDI path that can leave stuck notes.
- Firmware update without verified recovery.
- Misleading identity/capability reporting.
- Loss of committed library/arrangement data.
- Unclear legal status of bundled dependencies/firmware.
- OMR presented as authoritative without confidence/correction.

## Known limitations
Unverified features must be marked experimental, unavailable, or deferred. Do not silently downgrade a P0 requirement and call release complete. If hardware reality makes a requirement impossible, record a decision, update PRD, explain user impact, and obtain explicit product approval.
