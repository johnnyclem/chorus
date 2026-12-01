# PRD 05 — Music Library, Arrangements, and Playlists

## Goal
Make songs and performances reusable, searchable, and easy to organize.

## Domain model
A **Song** is a musical work/library item. An **Arrangement** is a playable realization with tempo, tracks, note events, routing intent, and optional source score. A song may have multiple arrangements. A **Playlist** is an ordered collection. A **Queue** is current performance order and independent of saved playlist order.

## Requirements
- Import MIDI and preserve original source.
- Create, rename, edit metadata, favorite, search, and delete items.
- Organize by composer/artist, title, tags, key, tempo, duration, source where known.
- Multiple arrangements per song.
- Create, rename, reorder, duplicate, delete playlists.
- Add/remove/reorder without mutating underlying source playlist.
- Queue: play now, play next, append, reorder, remove, clear.
- Repeat one/all, shuffle, automatic next.
- Save mix preset per arrangement or playlist.
- Recently played and favorites.
- Handle missing source assets and relink.
- Import/export complete local library archive.

## Storage
Metadata in SwiftData or equivalent local database; large MIDI/source score/image files stored separately with stable IDs, checksums, and atomic writes. Avoid opaque database blobs without a concrete need.

## Performance behavior
At track end: send note cleanup, allow configurable release interval, then advance. Crossfade is not a 1.0 default because overlapping voices may behave unpredictably.

## Scale targets
500+ library items; 100+ playlists; 100k events per arrangement; fast search/queue operations without blocking playback.

## Acceptance
Playlist order remains stable; queue edits do not mutate saved playlists; restart restores committed library and defined session state; imported source is preserved.
