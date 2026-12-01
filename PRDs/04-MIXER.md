# PRD 04 — Choir Mixer and Gain Control

## Goal
Give performers useful, repeatable control over overall choir level and each doll's individual level.

## Release requirement
Both master choir gain and individual doll gain are required product outcomes. Individual gain is not delivered merely by four UI sliders or MIDI velocity differences. It must produce independently measurable audible changes on the intended doll.

## Requirements
- Master gain.
- Per-member gain where supported by active firmware/transport.
- Mute/solo where individual addressing permits.
- Save/load mix presets.
- Associate mixes with song, arrangement, playlist, or session.
- Smooth gain transitions where hardware allows.
- Store normalized values; display calibrated dB only after measurement.
- Persist desired app state and distinguish it from acknowledged device state.
- Explain unsupported capabilities.
- Reset to known baseline.

## Gain model
`G_output_i = G_master × G_member_i`

Actual acoustic response may be nonlinear and limited by amplifier, speaker, firmware, or internal DSP. Calibration is required before calibrated dB display.

## Hardware investigation
Determine whether gain is exposed by stock MIDI, vendor protocol, local controls only, custom firmware access to amplifier/DAC/codec, or another verified mechanism. Do not infer commands or send undocumented writes blindly. Record command, acknowledgement, measured effect, and persistence.

## Acoustic validation
Fix room, microphone, distance, note, and velocity. Measure baseline and multiple values for each member, repeat trials, and test after power cycle. Verify changing one member does not alter others.

## Acceptance
Master gain audibly affects ensemble output. Each individual gain independently affects only intended member and persists as specified. If stock cannot satisfy this, feature remains blocked pending safe CHORUS firmware; UI must not misrepresent it.
