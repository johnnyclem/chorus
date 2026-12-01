# PRD 06 — Sheet Music Import and Optical Music Recognition

## Goal
Import a printed/digital score, recognize notation, correct interpretation, and produce a playable CHORUS arrangement.

## 1.0 inputs
PDF, PNG/JPEG, camera capture. MusicXML import/export is a 1.0 target if implementation and dependency evaluation permit; otherwise deliver in 1.1 with a documented fallback.

## Pipeline
1. Import and preserve original source.
2. Render PDF pages/decode images.
3. Crop, deskew, normalize contrast, segment pages/systems.
4. Detect staves, clefs, key/time signatures, barlines, notes, rests, accidentals, ties, dots, beams, tuplets, dynamics, tempo markings as supported.
5. Convert notation into editable score model.
6. Map parts into MIDI tracks.
7. Validate pitches against selected doll ranges.
8. Preview individual parts and full arrangement.
9. Correct errors and save arrangement linked to source.

## OMR strategy
Evaluate mature engines such as Audiveris and alternatives, output formats, licenses, runtime, and accuracy on representative scores. Apple Vision text recognition alone is not complete music OMR. A hybrid native preprocessing + local OMR + Swift editor is viable. Processing is local by default; future cloud recognition requires explicit opt-in.

## Human correction
Never silently treat uncertain notation as truth. Provide score/system navigation; pitch/duration correction; clef/key/time/tempo editing; part assignment/transposition; individual/full preview; confidence indicators where available; original score alongside editable interpretation.

## Vocal range validation
Reference ranges: Bogdan E2–C4; Carlo G2–D#4; Miki B2–G4; Leila C#4–A5. Treat as metadata pending validation. Highlight out-of-range notes. Never silently transpose. Offer explicit octave shift, transpose, reassign, or preserve choices.

## Risks
OMR is a major schedule risk. Accuracy depends on engraving, scan quality, handwriting, polyphony, and notation complexity. Evaluate real-world scores early. Start with clean printed/staff-separated examples and expand based on evidence.

## Acceptance
User imports a representative score, inspects recognized parts, corrects notes/rhythm, previews, and saves playable arrangement. Original source remains intact and linked. Errors are visible and correctable.
