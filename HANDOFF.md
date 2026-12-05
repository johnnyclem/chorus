# CHORUS — UI/UX Designer Handoff (iOS)

**Audience:** the designer taking CHORUS from spec to screens.
**Source of truth:** `PRDs/01-APP-UX.md` (UX), plus PRDs 02–06 for behavior. This document consolidates them and adds design guidance.
**Last updated:** 2026-12-05

---

## 0. Read this first

### What exists today vs. what you're designing

| | Status |
|---|---|
| **CHORUS Lab** (`Apps/CHORUS-Lab/`) | **Built.** One SwiftUI screen, iOS 17+/macOS 14+. A hardware diagnostic tool, not the product. Section 3 documents it exactly. |
| **CHORUS app** (Choir, Mixer, Library, Playlists, Performance, Arranger, Settings) | **Specified only.** No code yet. Everything in Section 4 is a requirement to design against, not a description of a shipped UI. |

You are designing the second one. The first is useful as a reference for the data the app can already surface (BLE state, MIDI endpoints, logs).

### The product in one line
> *Four choir dolls. One instrument.* CHORUS turns four Teenage Engineering CH-8 Choir Dolls into one programmable ensemble: connect, pick music, play, mix.

Platform scope: **iPhone** (quick performance), **iPad** (performance console and arranging), **Mac** (deep editing and diagnostics). This doc focuses on iOS/iPadOS and notes where Mac diverges.

### The single most important design constraint: honesty about hardware

Several headline features **are not yet proven on real hardware**. The hardware is unusual: stock CH-8 dolls may present as *one* Bluetooth endpoint, not four. That means:

- **Per-doll volume, mute/solo, and track-to-doll routing may not be possible on stock firmware.** Per-doll volume is a 1.0 release requirement, but it may depend on custom firmware that doesn't exist yet.
- **The UI must never imply a capability that isn't verified.** No fake sliders. No decorative per-doll controls that do nothing.
- Every screen therefore needs a **capability-aware variant**. Design each mixer/routing/member surface in at least three states: *supported*, *unsupported (with explanation)*, and *unknown (not yet detected)*.

Treat this as a design opportunity, not a limitation. The brand promise is "no false claims," and a UI that clearly says "this doll's volume can't be controlled with the current firmware" is on-brand.

---

## 1. Users and core journey

**Users:** CH-8 owners who want dependable playback; musicians using the choir as an ensemble voice; arrangers preparing multi-part music; hardware tinkerers.

**Core journey (design the happy path to be this short):**
1. Turn on the dolls.
2. Open CHORUS, connect to the ensemble.
3. See readiness and any missing capabilities.
4. Choose a song or playlist.
5. Play; control transport.
6. Adjust master and (where supported) per-doll level.
7. Save the mix and return later **without repeating setup**.

**Target:** from a returning user opening the app to music playing in **3 deliberate actions or fewer**.

---

## 2. Design principles (from the PRDs)

1. **The choir is the product.** Operate on the ensemble; individual dolls are secondary.
2. **Be honest about hardware.** Unverified = visibly unverified.
3. **"Connected" ≠ "ready."** Bluetooth being linked does not mean MIDI works. Never use a single green "connected" badge for both.
4. **Recovery is a feature.** Every failure state names the next useful action.
5. **Human correction over silent magic.** Sheet-music recognition is never presented as truth when uncertain.
6. **Local-first.** No accounts, no cloud, no sign-in. Don't design login, sync, or sharing-to-cloud flows.
7. **Musical timing matters.** Playback UI is a display of the engine, not the driver. Avoid animations that imply sample-accurate sync.
8. **Never silently change the user's music.** No silent transposition, no silent quantizing.

---

## 3. CHORUS Lab (built) — screen-by-screen

**File:** `Apps/CHORUS-Lab/Sources/ContentView.swift`. A single `NavigationStack` containing one grouped `List` titled **"CHORUS Lab"**, with a **Refresh** button in the top-right toolbar. It is functional and deliberately unstyled. It will live on in the final app as the developer-only section of **Settings / Lab**.

### 3.1 Section: Bluetooth
| Element | Behavior |
|---|---|
| **Adapter state** row | Shows one of: Not started, Powered on, Powered off, Unauthorized, Unsupported, Resetting, Unknown. |
| **Start scan / Stop scan** buttons | Scan is blocked unless Bluetooth is powered on (logs a message; no on-screen alert today, a gap you can fix). |
| Empty state | "No peripherals observed yet. Start a scan." |
| **Observation rows** | Per peripheral: name (headline), UUID + RSSI in dBm (caption), advertised services (caption). Sorted strongest signal first. Updates in place as ads arrive; the list is not cleared during a scan. |

**Design notes:** RSSI could become a signal-strength glyph. Unnamed peripherals show "Unnamed peripheral." Expect long, noisy lists in public places; this needs filtering/search in a designed version.

### 3.2 Section: CoreMIDI
| Element | Behavior |
|---|---|
| Counts | "Sources: N" / "Destinations: N". |
| **Refresh MIDI endpoints** | Re-enumerates endpoints. |
| Source rows | Icon + endpoint name. Empty: "No MIDI sources visible to this app." |
| **MIDI destination** picker | Choose where test notes go. Hidden when none exist (empty message shown instead). |
| **Note** stepper | 36–84 (default 60). |
| **Velocity** stepper | 1–96 (default 48, capped low on purpose). |
| **Send test note (500 ms)** | Sends Note On, then Note Off after 0.5 s. Disabled with no destination. |
| Footnote | "Low-velocity test only. Confirm which physical dolls sound; endpoint selection does not imply per-doll routing." |

**Design notes:** Test notes are quiet by design (low velocity cap) so a tester doesn't blast a room. Keep that safety intent in any redesign.

### 3.3 Section: Session log
| Element | Behavior |
|---|---|
| Event count | "N events". |
| **Prepare report** | Writes a Markdown report to a temp file. |
| **Share report** | Appears only after a report is prepared; opens the system share sheet. |
| Log lines | Newest first, monospaced, text-selectable, **capped at 80 lines on screen** (full log is in the exported report). |

### 3.4 Section: Not yet verified
Four rows with a `questionmark.circle` icon, each a *known unknown*:
- Four independent MIDI endpoints
- Deterministic note-to-doll routing
- Independent per-doll gain
- Firmware backup and recovery

**This section is the seed of the capability system** in Section 5. When a capability is verified, it graduates from a question mark to a real control.

---

## 4. The CHORUS app — screens and interactions (specified)

### 4.0 Navigation structure

Seven areas. Suggested mapping:

| Area | iPhone | iPad | Mac |
|---|---|---|---|
| Choir | Tab | Sidebar | Sidebar |
| Mixer | Tab (or sheet from Performance) | Side-by-side with Performance | Sidebar / panel |
| Library | Tab | Multi-column | Full window, drag and drop |
| Playlists | Tab (nested under Library is acceptable) | Multi-column | Sidebar |
| Performance | Persistent mini-player → full-screen | Primary console | Window |
| Arranger | Limited (review/camera capture) | Full editor | Full editor |
| Settings / Lab | Tab or gear | Sidebar | Settings window |

**Open question for you:** a 5-tab bar can't hold seven areas. Recommendation: **Choir · Library · Playlists · Mixer · More**, with Performance as a persistent mini-player (Apple Music pattern) that expands full-screen, and Arranger and Settings/Lab under More. Push back if prototyping suggests otherwise.

**Persistent element across all screens:** a compact **connection status chip** (see 4.1) so a performer always knows the choir's state. Tapping it goes to Choir.

---

### 4.1 Choir (default landing screen)

**Purpose:** answer "Is my choir ready, and what do I play?"

**Content:**
- **Ensemble status**: one headline state, plain-language, with the next useful action.
- **Members**: four dolls, **only where observable**. See "Member display" below.
- **Selected mix** (name of current mix preset).
- **Primary action: Play.** The biggest control on the screen when state is READY.

**Connection states (all must be designed):**

| State | Meaning | Primary action / message |
|---|---|---|
| Disconnected | Nothing linked | "Connect choir" |
| Discovering | Scanning for dolls | Progress; cancel |
| Connecting | Link in progress | Progress |
| Validating | Linked; checking MIDI actually works | Progress; "Checking the choir can play…" |
| **Ready** | Validated, can play | **Play** enabled |
| Degraded | Playing is possible but impaired (e.g., a member is missing) | Explain what's impaired; allow Play with warning |
| Recovering | Auto-reconnecting after a drop | Progress; queue and song are preserved |
| Unsupported | Hardware/OS can't do what's needed | Explain; link to help |
| Error | Recoverable or terminal | Specific cause + next step + diagnostics link |

Rules:
- **READY only after validation.** Do not show Ready on Bluetooth link alone.
- **Never use color alone** for state. Pair every color with an icon and a label (accessibility requirement).
- Disabled controls in non-Ready states should explain *why* ("Connect the choir to play").
- **Don't lose context:** when the connection drops mid-song, the current song and queue stay on screen; show Recovering, don't reset the UI.

**Member display (important):**
Stock hardware may not let the app see individual dolls. Design two variants:
- **Ensemble-only:** one "Choir" object. No per-doll slots, or four slots clearly labeled "not individually detectable."
- **Member-aware:** four slots (Bogdan, Carlo, Miki, Leila) each showing present/absent/unknown.
Assume ensemble-only until hardware testing says otherwise; member-aware is the stretch.

**First-run flow (guided, with help):**
1. Welcome: one-sentence value prop.
2. Permissions: Bluetooth (with the *why*; the app is local-only).
3. "Turn on your dolls": illustration of power-on, staged-vs-all-at-once guidance.
4. Discovering → Connecting → Validating, with live status.
5. Success: land on Choir, Ready, with a prompt to import or pick a song.

Include a **"Having trouble?"** path available at every step. Acceptance criterion: *a first-time user can connect with guided help.*

**Returning user:** app opens, auto-reconnects in the foreground, lands on Ready. Target: under 10 seconds for a previously paired choir. Design the 10-second wait as a calm, informative moment, not a spinner on a blank screen.

**Note on iOS limits:** reconnection is promised in the **foreground** only. Don't design UI that promises background auto-reconnect (e.g., "we'll reconnect when you walk in the room").

---

### 4.2 Mixer

**Purpose:** control how loud the choir is, and (if possible) each doll.

**Controls:**
- **Master gain** (always available when Ready).
- **Per-doll gain** ×4 (**only when supported**).
- **Mute / Solo** per doll (**only when individual addressing exists**).
- **Reset** to known baseline.
- **Presets:** save, load, rename, delete; associate a preset with a song, arrangement, playlist, or session.

**Rules:**
- **Unsupported controls are unavailable, with an explanation, never fake.** Show the control disabled or replaced with a short "why" ("Per-doll volume needs firmware that isn't installed. Learn more"). Do not render a working-looking slider that does nothing.
- **Pending vs. acknowledged:** gain changes are asynchronous. The UI must distinguish *"you set this"* from *"the dolls confirmed this."* Suggest a ring or state on the thumb/value for pending, resolved when acknowledged. Design the "never acknowledged / failed" state too.
- Values are **normalized (0–1)**. **Don't show dB** until calibration exists; if you show numbers, use percent or unitless.
- Gain model: `output = master × member`, so master scales everything. Make that relationship legible (e.g., member sliders visibly sit under master).
- Smooth transitions where hardware allows; don't implement fast zippering visual feedback that outpaces the hardware.

**Placement:** on iPhone, a **quick mixer** (master only, or compact four-fader) is reachable from Performance; the full Mixer is a tab. On iPad, show next to Performance.

---

### 4.3 Library

**Purpose:** browse and find music.

**Model (shapes the UI):** a **Song** is the work; it can have multiple **Arrangements** (playable versions). Design for "Song → pick arrangement."

**Features:**
- Search (title, composer/artist, tags, key, tempo, duration, source).
- Sort and filter; **Favorites** and **Recents**.
- Song detail: metadata, arrangements list, source info, edit metadata, favorite, delete.
- **Import MIDI** (document picker; Files, AirDrop, share sheet). Original file is always preserved.
- **Missing source asset** state: relink flow.
- Import/export the whole library as an archive.

**Interactions:**
- Tap song → detail. Quick actions (swipe, context menu): Play now, Play next, Add to queue, Add to playlist, Favorite.
- Delete requires confirmation.

**Scale to design for:** 500+ items. Needs fast search, section index, and good empty states. Also the **empty library** first-run state: this is the very first thing a new user sees after connecting, so it must be inviting (import MIDI, scan sheet music, or load a sample).

---

### 4.4 Playlists and Queue

**Purpose:** order music for a performance.

**Two distinct concepts. Don't blur them in the UI:**
- **Playlist:** saved, named, ordered. Create, rename, duplicate, delete, reorder.
- **Queue:** *what's playing now / next*; independent of any saved playlist. Editing the queue **must not** change the saved playlist.

**Queue actions:** Play now, Play next, Append, Reorder (drag), Remove, Clear.
**Playback modes:** Repeat (off / one / all), Shuffle, auto-advance.
**Association:** a playlist can carry a mix preset.

**Design needs:**
- A clear visual difference between "playlist you're viewing" and "queue that's playing" (e.g., "Up Next" panel). Starting a playlist *copies* it into the queue.
- Reorder affordances that survive iPhone one-handed use.
- A "gap between songs" setting (the engine sends note cleanup then waits a release interval before advancing). There's no crossfade in 1.0; don't design one.

---

### 4.5 Performance

**Purpose:** the screen you use *while the choir is singing*, possibly across a room.

**Contents:**
- Large **Play / Pause / Stop / Next / Previous**.
- Current song + arrangement.
- **Progress** (scrub = seek).
- Tempo, where relevant.
- Queue / up next.
- **Quick mixer** (at minimum master).
- Connection chip (must still be visible).

**Rules:**
- **Readable at a distance;** large type, high contrast, large targets. Think stage lighting; offer a dark, high-contrast presentation.
- **Avoid accidental destructive actions.** Stop and Next/Previous are easy to hit by mistake mid-performance. Consider hold-to-confirm or spacing for Stop, and undo-ish behavior for skip. Note the engine behavior:
  - **Stop** sends note cleanup ("panic") and cancels future events.
  - **Pause** cleanly ends active notes and reconstructs on resume.
  - **Seek** stops current notes, repositions, and restarts correctly.
- **Transport loss mid-song:** don't blank the screen. Show Recovering, keep position and queue. Offer "Resume" under an explicit recovery choice.
- **Panic / all-notes-off** needs an obvious, always-reachable emergency control, distinct from Stop. (Spec requires it exists; placement is your call.)
- Progress UI is a *display*; don't build visuals that imply sample-accurate sync with the audio.

**iPad:** this is the flagship console layout: transport + queue + mixer + (optionally) the score, simultaneously.

---

### 4.6 Arranger (sheet music → playable arrangement)

**Purpose:** import a score, review the recognized notation, correct it, and produce a playable four-part arrangement. This is the most complex area. It's a **P0** feature but also the highest schedule risk; **design for partial recognition**.

**Flow:**
1. **Import:** PDF, PNG/JPEG, or **camera capture** (iPhone). Original source is preserved and linked forever.
2. **Preprocess:** crop, deskew, contrast. (Design a crop/adjust step for camera captures.)
3. **Recognize:** local processing; may take a while. Needs a progress state that is honest about duration, plus cancel.
4. **Review/correct** (the core screen; see below).
5. **Assign parts** to dolls / MIDI tracks.
6. **Validate range** against each doll's vocal range.
7. **Audition:** play an individual part or the full arrangement.
8. **Save** as an arrangement linked to its source; optionally export.

**Review/correct screen requirements:**
- **Original score and editable interpretation side by side** (iPad/Mac). On iPhone, a toggle or split sheet.
- **Navigation** by page and system.
- Edit pitch, duration; edit clef, key, time signature, tempo; part assignment and transposition.
- **Confidence indicators** where the engine provides them: uncertain notation must be visibly flagged and **never silently treated as true**. Design a "needs review" queue ("12 uncertain notes → next").
- Mark errors, add notes, delete, insert.
- Undo/redo throughout.

**Range validation (design this carefully):**
Reference doll ranges (provisional, pending validation):

| Doll | Range |
|---|---|
| Bogdan | E2 – C4 |
| Carlo | G2 – D#4 |
| Miki | B2 – G4 |
| Leila | C#4 – A5 |

- **Highlight out-of-range notes.**
- **Never silently transpose.** Present explicit choices: *octave shift, transpose, reassign to another doll, or keep as-is.*
- Range is metadata, not gospel; allow the user to proceed.

**Platform:** full editing on iPad and Mac. iPhone gets capture, import, light review, and playback; don't force full notation editing onto a phone.

**Expectation setting:** recognition quality varies with scan quality, handwriting, and polyphony. Early-supported input is clean, printed, staff-separated music. Messaging should set expectations ("Works best with clean printed scores") rather than promise universal recognition.

---

### 4.7 Settings / Lab

**Contents:**
- **Connection troubleshooting:** guided steps for stale pairing, one doll missing, competing hosts, etc. Never an automatic destructive pairing reset.
- **Permissions:** Bluetooth status and a path to iOS Settings if denied.
- **Diagnostics:** event log, capability report, **export with preview/redaction** before sharing. By default the app does *not* log the user's music, score images, serial numbers, or sensitive identifiers; make that visible.
- **Capability report:** what's confirmed / unknown / blocked on this hardware (the evolution of "Not yet verified" in the Lab).
- **Firmware:** status, backups, version. **Updating is disabled/developer-only until recovery is proven.** Design it so it can exist behind a developer toggle, with heavy confirmation: explicit risk disclosure, power warning, no unattended updates, no "restore stock" unless the image and rights are available.
- **CHORUS Lab** (developer): the screens in Section 3.
- **Forget choir:** destructive; confirm.
- **Library backup/export.**
- About, licenses, and the legal disclaimer (CHORUS is independent and not affiliated with Teenage Engineering; don't use their logo or branding).

---

## 5. Cross-cutting patterns

### 5.1 Capability states (use everywhere)
Every capability-dependent control has three visual states. Design a reusable component.

| State | Treatment |
|---|---|
| **Verified/supported** | Normal, interactive |
| **Unsupported** | Disabled or replaced; short reason; "Learn more" |
| **Unknown / not yet detected** | Neutral, with a "?" treatment (the Lab already uses `questionmark.circle`) |

### 5.2 Destructive actions need confirmation
Forget choir, delete song/source/playlist, delete preset, clear queue, flash firmware. Use action sheets/alerts with specific verb labels ("Delete 'Silent Night'"), not "OK."

### 5.3 Async feedback
Gain changes, connection steps, recognition jobs, and imports are all asynchronous. Define a consistent vocabulary for *pending → confirmed → failed*.

### 5.4 Error messages
Every error: what happened, in plain language, plus the next useful action. Never a bare error code. Technical details live behind a "Details" disclosure that feeds diagnostics.

### 5.5 Empty states
Needed for: no choir connected, empty library, empty playlist, empty queue, no search results, no MIDI endpoints visible, Bluetooth off/denied.

---

## 6. Accessibility (requirements, not extras)

- **VoiceOver:** labels for every control, including icon-only transport buttons. Connection state changes should be announced.
- **Dynamic Type:** support through the accessibility sizes. Performance screen especially; test layouts at the largest sizes.
- **Contrast** meets WCAG AA at minimum; performance mode should exceed it.
- **Never color-only status.** Icon + label + color.
- **Reduce Motion:** provide non-animated alternatives.
- **Large touch targets** on Performance (well above the 44 pt minimum).
- **Keyboard navigation and shortcuts** (iPad with keyboard, Mac): Space = play/pause is the obvious one.

---

## 7. Platform notes

**iPhone (primary designer focus):** fast connect, playback, compact mixer and queue, camera capture and document import. One-handed use during performance matters. Dynamic Island / Lock Screen controls for playback are a reasonable enhancement; confirm with engineering since background behavior is limited.

**iPad:** performance console (transport, queue, mixer side by side), multi-column library, and the full arrangement editor. Support landscape and split-view/Stage Manager sizes. Pointer and keyboard support.

**Mac:** full library and editor, drag and drop, shortcuts, diagnostics and firmware tooling. Out of scope for this iOS pass beyond keeping components portable.

**Technology (so your designs are buildable):** native SwiftUI, iOS 17+. Prefer system components (NavigationStack, List, Form, sheets, `ShareLink`, document picker, SF Symbols) over custom ones where possible. It keeps cost down and gives accessibility and Dynamic Type nearly for free. Custom components should be limited to the places where they earn it: the Performance console, mixer faders, and the score editor.

---

## 8. Scope reality check (what to design now vs. later)

The PRDs mark these as **P0 (1.0)**: MIDI playback, master volume, per-doll volume (hardware-dependent), playlists/queue, reliable reconnect, sheet-music import with correction, local persistence/export, diagnostics, firmware safety.

**Explicitly out of scope for 1.0. Don't design these:**
- Streaming/importing from Spotify, Apple Music, YouTube
- Accounts, cloud sync, or any sign-in
- Remote performance
- AI-generated arrangements
- Camera/gyro conducting gestures
- Score marketplace
- Telemetry/analytics UI
- Crossfade between songs

**Suggested design priority order** (follows the engineering plan, which deliberately delays polished UI until hardware is proven):
1. Choir + connection states + first-run (highest value, least hardware-dependent)
2. Performance + transport
3. Library + Playlists + queue
4. Mixer (master first; per-doll as a capability-gated variant)
5. Settings / diagnostics
6. Arranger (largest, riskiest; start with a flow and low-fi, expect it to change as OMR accuracy is evaluated)

Engineering will build a **virtual choir** (simulated device with controllable connect/disconnect, latency, member failure, and gain acks), so your state designs can be exercised in the app before real hardware behavior is known. Expect to be asked to design for states we can't yet reproduce.

---

## 9. Open questions for design and product

1. **Navigation:** Is the Choir / Library / Playlists / Mixer / More tab plan with a mini-player right? What happens to Performance on iPhone?
2. **Member-aware vs. ensemble-only Choir screen:** what's the single best layout that degrades gracefully between them?
3. **Per-doll UI if it turns out to be impossible on stock firmware:** do we show a locked mixer as a teaser (honest, but potentially frustrating), or hide it? PRD guidance: show unavailable with explanation, but this is your call to refine.
4. **Doll identity:** do we want visual character for the four dolls (names, colors)? Colors must never be the only differentiator.
5. **Brand and visual language:** nothing is defined yet. Name, logo, palette, and typography are open. Constraint: don't imitate Teenage Engineering's branding.
6. **Performance mode:** a distinct "stage" theme (dark, huge), or just a layout?
7. **Sheet music on iPhone:** capture-and-review only, or any editing at all?

---

## 10. Reference

| Topic | File |
|---|---|
| UX requirements (primary) | `PRDs/01-APP-UX.md` |
| Product overview, priorities, non-goals | `PRDs/00-PRODUCT-OVERVIEW.md` |
| Connection state machine | `PRDs/02-CONNECTIVITY-TRANSPORT.md` |
| Playback/transport behavior | `PRDs/03-MIDI-ENGINE.md` |
| Mixer and gain model | `PRDs/04-MIXER.md` |
| Library, playlists, queue | `PRDs/05-LIBRARY-PLAYLISTS.md` |
| Sheet music / OMR / ranges | `PRDs/06-SHEET-MUSIC-OMR.md` |
| Firmware and recovery | `PRDs/07-FIRMWARE-OPEN-HARDWARE.md` |
| Diagnostics | `PRDs/08-DIAGNOSTICS-QUALITY.md` |
| Roadmap | `PRDs/10-IMPLEMENTATION-PLAN.md` |
| Only built UI | `Apps/CHORUS-Lab/Sources/ContentView.swift` |
| Hardware unknowns | `Documentation/HARDWARE.md`, `Documentation/PROTOCOL.md` |

**To run Lab on a device or simulator:** `brew install xcodegen && cd Apps/CHORUS-Lab && xcodegen generate && open CHORUS-Lab.xcodeproj` (the simulator won't show real Bluetooth/MIDI hardware; a physical device is needed for meaningful data).
