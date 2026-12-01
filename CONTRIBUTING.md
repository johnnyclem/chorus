# Contributing to CHORUS

High-value contributions include hardware characterization, protocol research, MIDI correctness, OMR evaluation, documentation, and test fixtures.

## Reports
Include expected/actual behavior, reproduction steps, host model and OS, CH-8 hardware revision and firmware if known, ensemble size, app commit, logs, and a minimal MIDI/score fixture. Do not attach proprietary firmware, copyrighted scores you cannot share, personal information, or secrets.

## Engineering principles
- Keep domain and playback logic independent of SwiftUI.
- Keep transport APIs behind testable protocols.
- Prefer deterministic tests with a virtual clock and virtual choir.
- Never claim hardware support based solely on mocked behavior or UI state.
- Preserve stock firmware and document recovery before firmware experiments.
- Use capability negotiation; unsupported features must not be simulated.
- Keep core workflows local-first.
- Document material architecture choices as ADRs.

## Pull requests
Explain the problem, link relevant PRD requirements, include tests and hardware evidence, call out assumptions/platform differences, and update docs when behavior or recovery changes. Small, reviewable PRs are preferred.

Original contributions are submitted under the repository MIT License unless another written agreement is made. Third-party material requires compatible licensing and attribution.
