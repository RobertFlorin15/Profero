<p align="center">
  <img src="assets/svg/profero_mark.svg" alt="Profero logo" width="96" />
</p>

<h1 align="center">Profero</h1>

**Profero** (*Latin: to bring forth, to bring to light, to utter*) is a personal, local-first Android language-learning hub written in **Flutter** with **Drift (SQLite)**, **Riverpod**, and pure-Dart **FSRS** (`2.0.1`), built around a **`$0 API` hybrid LLM architecture** for **English (`B2 → C1`)** and **Italian (`Childhood Reactivation` + `RO → IT` interference tracking)**.

![Flutter](https://img.shields.io/badge/Flutter-3.44%2B-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart)
![SQLite](https://img.shields.io/badge/Storage-Drift%20(SQLite)-003B57?logo=sqlite)
![FSRS](https://img.shields.io/badge/SRS-FSRS%20v2%20(Pure%20Dart)-8FB59B)
![Platform](https://img.shields.io/badge/Platform-Android%20(API%2026%2B)-3DDC84?logo=android)
![Architecture](https://img.shields.io/badge/Cost-%240%20API%20%C2%B7%20Local--First-121214)

## Screenshots

| Today — English (`B2 → C1`) | Today — Italian (`RO → IT`) | Readest Inbox |
| :---: | :---: | :---: |
| <img src="mockups/png/01-today-en.png" alt="Today EN" width="240" /> | <img src="mockups/png/02-today-it.png" alt="Today IT" width="240" /> | <img src="mockups/png/04-inbox-en.png" alt="Readest Inbox" width="240" /> |

| `B2 → C1` Register Diffs | `RO → IT` Interference Radar | FSRS Cloze Review |
| :---: | :---: | :---: |
| <img src="mockups/png/08-lexicon-en-diffs.png" alt="C1 Diffs" width="240" /> | <img src="mockups/png/09-lexicon-it-radar.png" alt="RO to IT Radar" width="240" /> | <img src="mockups/png/13-fsrs-en-revealed.png" alt="FSRS Review" width="240" /> |

| Session Brief (`App → LLM`) | JSON Delta Import (`Step 2 / 2`) | Settings & Local Backup |
| :---: | :---: | :---: |
| <img src="mockups/png/15-handshake-session-brief.png" alt="Session Brief" width="240" /> | <img src="mockups/png/17-handshake-json-import-step2.png" alt="JSON Delta Confirm" width="240" /> | <img src="mockups/png/18-settings-backup-prompts.png" alt="Settings" width="240" /> |

> Full 19-screen design specification and interactive self-contained gallery: [`mockups/index.html`](mockups/index.html).

## Core Philosophy: `$0 API` Hybrid Split

Instead of embedding recurring LLM API costs or custom STT/TTS pipelines, Profero splits the system into two clean layers:

| Layer | Role | Cost |
| :--- | :--- | :--- |
| **External Flagship LLM** *(e.g. Gemini app / Gems + native voice mode)* | Ephemeral tutor & processor: free-form conversation, voice retelling, register diffs, `RO → IT` interference detection, and cloze card generation via two pre-configured system prompts (`EN` & `IT`). | Existing chat / `$0` API |
| **Profero Mobile App** *(local-first Android)* | Persistent memory & frictionless bridge: SQLite storage, lexical state graph (`unknown → passive_recognized → active_used`), FSRS scheduling, Readest capture, telemetry, and 2-tap handshake. | `$0` recurring |

To eliminate copy-paste fatigue, the **2-tap handshake** keeps context moving cleanly both ways:
1. **`App → LLM` (Session Brief):** One tap builds and copies a compact JSON brief containing stuck `passive_recognized` targets, selected Readest Inbox highlights (with IDs), and recent `RO → IT` interferences (for Italian sessions).
2. **`LLM → App` (JSON Delta Import):** Sending `export` at the end of a session returns one structured JSON delta (no chat logs). Returning to Profero triggers Smart Session clipboard detection (or Android Share routing) straight into a review/edit confirmation bottom sheet before committing atomically to SQLite.

## Features

- **Dual-Mode Engine, Unified Core (`EN | IT`):** Instant switching over a single SQLite/FSRS backbone:
  - **English (`B2 → C1`):** Fights fossilization with multi-word collocations, register tags (`neutral`, `formal`, `academic`, `colloquial`, `concise`, `literary`), and contrastive `B2 → C1` diffs.
  - **Italian (`Childhood Reactivation`):** Targets active retrieval speed, adult vocabulary, *congiuntivo*, pronominal verbs, and a dedicated **`RO → IT` Interference Radar** tracking *falsi amici*, calques, preposition transfers, syntax drift, and auxiliary mismatches.
- **Strict Production-Driven State Graph:** Tracks every entry across `unknown` → `passive_recognized` → `active_used`. Promotion to `active_used` occurs **only** via LLM `promotions` (actual active output) or explicit manual override—FSRS reviews never auto-promote. Duplicate `new_items` never downgrade `active_used`, while recurring `RO → IT` interferences log an `interference_relapse` and immediately reactivate the card in FSRS.
- **Chunk-Based FSRS (`fsrs ^2.0.1`, Pure Dart):** Schedules exclusively contextual cloze cards (`prompt` with `_____`, `answer`, `hint`) for multi-word chunks—never isolated words. Separate daily queues per language (`EN` / `IT`), configurable target retention (`0.85` / `0.90` / `0.93`), daily new-card cap (default `10`), intraday re-queue inside the active session on `Again`, and full `fsrs_review_logs` history.
- **Readest Dual Auto-Detect Ingestion:** Imports highlights from **Readest** via File Picker or Android Share without requiring a custom reader fork in v1:
  - **Readest JSON** (lossless: exact highlight color, chapter, book, author, note, `cfi`).
  - **Markdown / Plain Text** fallback (`# Book`, `## Chapter`, multi-line `>` blockquotes, optional color tags).
  - Automatic deduplication across repeated re-exports (`cfi` and SHA-256 normalized hashes against both active and processed items) and configurable monochrome `Color → Intent` mappings.
- **2-Tap LLM Handshake & Smart Clipboard:**
  - Compact JSON Session Brief optimized for Gemini Gems + optional **`Include System Prompt`** toggle for standalone chats + native **`Open Gemini`** launcher (`com.google.android.apps.bard` → web fallback).
  - **Smart Session auto-detect:** Checks clipboard on `onResume` only during a 90-minute window after tapping `Copy Session Brief` (configurable `Smart` / `Always` / `Off` in Settings, hash-deduplicated, with a native MIME pre-check to avoid Android 12+ paste toast spam).
  - Tolerant parser extracting JSON between the first `{` and last `}` (ignoring surrounding chatter/markdown fences), inline row editing in Step 2, deduplication/relapse tags, and automatic archiving of `processed_inbox_ids`.
- **Native Android Integration (`MainActivity.kt`):**
  - `launchMode="singleTask"` **3-way `ACTION_SEND` Share Target**: LLM JSON delta → Step 2 Confirm; Readest `.json`/`.md`/`.txt` → Readest Import Sheet; plain quote → Quick Capture Sheet.
  - Adaptive launcher icon (`#000000`, ~55% safe zone, `+1.25dp` optical X shift), Android 13+ monochrome themed/notification icon, and zero-flash `#000000` AMOLED splash.
- **Local Backup & Zero Telemetry:** Versioned JSON full snapshot (`Export` + atomic transactional `Restore`), plus WAL-safe raw SQLite `.db` export via `VACUUM INTO`. Clean first launch with empty states and an optional `Load / Clear Demo Data` utility in Settings.
- **Offline Fonts & Zero External Requests:** `InterVariable.ttf` and `JetBrainsMono` (`Regular` / `Medium`) are bundled directly inside `assets/fonts/`.

## Anti-Slop OLED Visual Contract

Zero gradients, zero drop shadows, zero neon glows, zero gamification bloat (no XP, streak flames, or emojis), and a floating text-only 3-tab bottom navigation pill (`Today`, `Inbox`, `Lexicon`).

| Token | Hex | Role |
| :--- | :--- | :--- |
| AMOLED | `#000000` | Pure black primary background & splash |
| Surface | `#121214` | Cards, floating bottom nav pill, bottom sheets |
| Hairline | `#242426` | `1px` structural borders & dividers |
| Prose | `#E4E4E7` | Off-white multi-line reading text (`line-height: 1.55`) |
| Sage *(surgical)* | `#8FB59B` | EN `B2 → C1` upgrades & `Passive → Active` promotions only |
| Terracotta *(surgical)* | `#C98A7A` | `RO → IT` interferences only |

## Unified Data Contract (`LLM → App JSON Schema v1.0`)

Both `EN` and `IT` sessions emit the exact same schema so the app runs one parser and one ingestion pipeline (for `EN`, `interferences` is `[]`; for `IT`, `b2_original` is `null`):

```json
{
  "schema_version": "1.0",
  "language": "en | it",
  "session_summary": "One concise sentence describing what was practiced.",
  "processed_inbox_ids": ["id_1", "id_2"],
  "promotions": [
    {
      "canonical": "lowercase base form matching an existing passive target",
      "user_example": "Sentence where I produced it actively"
    }
  ],
  "new_items": [
    {
      "canonical": "lowercase base form with [sth]/[sb] or [qlcs]/[qlcn]",
      "display_chunk": "Natural surface form of the expression",
      "category": "collocation | register_upgrade | idiom | discourse_marker | syntax | vocab_adult | grammar_structure | pronoun_particle",
      "register": "neutral | formal | academic | colloquial | concise | literary",
      "initial_state": "passive_recognized | unknown",
      "b2_original": "Original safe B2 phrasing (or null)",
      "context_sentence": "Full natural sentence anchoring the chunk",
      "note": "Concise nuance, register, or grammar note",
      "cloze_card": {
        "prompt": "Full context sentence with _____ replacing the target chunk.",
        "answer": "exact chunk that fits the blank",
        "hint": "short meaning/register or anti-RO trap cue"
      }
    }
  ],
  "interferences": [
    {
      "canonical": "lowercase deduplication key",
      "type": "falso_amico | calque | preposition | syntax | auxiliary",
      "ro_source": "Romanian word, preposition, or pattern causing transfer",
      "user_said": "What I actually said/wrote in Italian",
      "natural_it": "Natural native Italian equivalent",
      "note": "Sharp contrastive RO vs IT explanation",
      "cloze_card": {
        "prompt": "Full Italian sentence with _____ testing the correct form.",
        "answer": "correct Italian chunk",
        "hint": "anti-RO trap cue"
      }
    }
  ]
}
```

## Architecture

```text
lib/features/ (Today · Inbox · Lexicon · FSRS · Handshake · Settings)
       │
       ▼
lib/providers/ (Riverpod v3 NotifierProvider / StreamProvider)
       │
       ├──▶ lib/domain/services/ (DeltaParser · ReadestParser · BriefBuilder · FsrsService · BackupService)
       ├──▶ lib/core/platform/   (AndroidBridge ── MethodChannel ── MainActivity.kt)
       └──▶ lib/data/db/         (Drift SQLite · 4 DAOs · 8 Normalized Tables)
```

**SQLite Schema (`Drift`, `WAL` + `PRAGMA foreign_keys = ON`):**

| Table | Purpose |
| :--- | :--- |
| `lexical_entries` | Unified EN/IT entries (`UNIQUE(language, canonical)`), nullable `b2_original` & `RO → IT` fields |
| `entry_examples` | Context, reading quotes, and user-produced sentences (`UNIQUE(entry_id, normalized_hash)`) |
| `state_transitions` | Full audit log (`import`, `llm_promotion`, `manual`, `interference_relapse`) |
| `fsrs_cards` | Active cloze cards per entry with FSRS `state`, `step`, `stability`, `difficulty`, `due_at` |
| `fsrs_review_logs` | Every rating (`1–4`) driving the 14-day dot-matrix chart & 12-week heatmap |
| `inbox_items` | Readest highlights and shared captures with `cfi`, color, intent, and archive status |
| `sessions` | Imported LLM session summaries & counts |
| `app_settings` | Active language, retention, daily cap, clipboard mode, system prompts, color mappings |

## Building & Running

```bash
# Install dependencies & regenerate Drift code
flutter pub get
dart run build_runner build --delete-conflicting-outputs

# Run on connected Android device / emulator
flutter run

# Build Android debug or release APK
flutter build apk --debug
flutter build apk --release

# Install debug APK directly via adb
adb install build/app/outputs/flutter-apk/app-debug.apk
```

## Testing

```bash
flutter analyze --no-pub
flutter test
```

| Suite | Coverage |
| :--- | :--- |
| `test/domain/delta_parser_test.dart` | Prose/markdown fence stripping, partial payloads, state alias normalization, IT `b2_original` suppression, invalid JSON errors |
| `test/domain/readest_parser_test.dart` | Readest JSON (colors, `cfi`, dedup), Markdown multi-line blockquotes, plain text fallback |
| `test/domain/fsrs_service_test.dart` | 4-button live interval previews, `desiredRetention` effect, intraday `Again` re-queue, `fsrs_review_logs` persistence |
| `test/data/database_workflow_test.dart` | Canonical dedup, non-downgrade of `active_used`, `RO → IT` relapse reactivation, inbox archiving, `BriefBuilder`, JSON backup round-trip + `VACUUM INTO` `.db` export |
| `test/widget/profero_ui_test.dart` | Full navigation (`Today → Inbox → Lexicon`), `EN | IT` switching, `C1 Diffs` & `RO → IT` radar, FSRS cloze review flow, 2-step JSON delta import |

## Roadmap

- **v1 — MVP (Current):** Local-first Drift SQLite backbone, Readest JSON/Markdown ingestion, 3-way Android Share Target, Smart Session clipboard detection, 2-tap LLM handshake, chunk-based FSRS review, Searchable Lexicon, `RO → IT` Interference Radar, and JSON/SQLite local backup.
- **v2 — Post-Validation:** Direct Readest integration via deep link (`profero://capture?text=...&sentence=...&book=...&lang=...`), lightweight on-device TTS shadowing hooks, longitudinal fossilization & interference trend charts, and optional cross-device sync.

## Disclaimer

Profero is a personal, independent local-first project built with **Flutter**, **Drift**, **Riverpod**, and **FSRS**. It is not affiliated with, sponsored by, or endorsed by **Google**, **Gemini**, or **Readest**.
