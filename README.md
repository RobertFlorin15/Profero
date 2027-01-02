<p align="center">
  <img src="assets/svg/profero_mark.svg" alt="Profero logo" width="96" />
</p>

<h1 align="center">Profero</h1>

**Profero** (*Latin: to bring forth, to bring to light, to utter*) is a local-first Android language-learning hub written in **Flutter** with **Drift (SQLite v3)**, **Riverpod**, and pure-Dart **FSRS** (`2.0.1`), built around a **`$0 API` hybrid LLM architecture** for **any language** across **three learning scenarios**: **Beginner (`A0 → A2`)**, **Level Up (`A2 → C2`)**, and **Reactivation (`Rusty → Fluent` + configurable `L1 → L2` interference radar)** — with an **integrated Grammar Learning System** (roadmaps, 1-on-1 LLM study guides, contrast cheat-sheets, and multi-exercise FSRS drills).

![Flutter](https://img.shields.io/badge/Flutter-3.44%2B-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.12-0175C2?logo=dart)
![SQLite](https://img.shields.io/badge/Storage-Drift%20(SQLite%20v3)-003B57?logo=sqlite)
![FSRS](https://img.shields.io/badge/SRS-FSRS%20v2%20(Pure%20Dart)-8FB59B)
![Platform](https://img.shields.io/badge/Platform-Android%20(API%2026%2B)-3DDC84?logo=android)
![Architecture](https://img.shields.io/badge/Cost-%240%20API%20%C2%B7%20Local--First-121214)

## Core Philosophy: `$0 API` Hybrid Split

Instead of embedding recurring LLM API costs or custom STT/TTS pipelines, Profero splits the system into two clean layers:

| Layer | Role | Cost |
| :--- | :--- | :--- |
| **External Flagship LLM** *(Gemini, ChatGPT, or Claude)* | Ephemeral tutor & processor: natural conversation, roleplay, voice retelling, register upgrades, `L1 → L2` interference detection, grammar roadmaps & 1-on-1 rule lessons, and FSRS card generation using prompts dynamically generated per `LanguageTrack`. | Existing chat / `$0` API |
| **Profero Mobile App** *(local-first Android)* | Persistent memory & frictionless bridge: multi-track SQLite storage, lexical state graph (`unknown → passive_recognized → active_used`), grammar progression (`queued → studying → applied`), unified FSRS scheduling, capture inbox, telemetry, and 2-tap handshake. | `$0` recurring |

To eliminate copy-paste fatigue, the **2-tap handshake** keeps context moving cleanly both ways:
1. **`App → LLM` (Session Brief v2.1):** One tap builds and copies a compact JSON brief containing `focus_topics`, stuck `passive_targets` (or beginner `learning_targets`), `active_grammar_targets` (rules currently in `studying`), selected `inbox_captures`, and recent `known_interferences` (when enabled on the track).
2. **`LLM → App` (JSON Delta Import):** Sending `export` at the end of a session (or a grammar roadmap / study lesson) returns one structured JSON delta. Returning to Profero triggers Smart Session clipboard detection (or Android Share routing) straight into a review/edit confirmation sheet with target-track selection before committing atomically to SQLite.

## Features

- **Universal Language Tracks & 3 Adaptive Scenarios:** Configure unlimited tracks from 26 built-in languages (plus **Custom Language** name/ISO code) and switch instantly via the header pill:
  - **Beginner (`A0 → A2`):** High-frequency survival phrases and patterns, `New` tab in Lexicon, concise native `translation`, optional romanization/`pronunciation` for non-Latin scripts (`Show reading` toggle before Reveal in FSRS), and **`Focus Topics`** so sessions work cleanly even with 0 saved captures.
  - **Level Up (`A2 → B1`, `B1 → B2`, `B2 → C1`, `C1 → C2`):** Anti-fossilization coaching, multi-word collocations, register precision (`neutral`, `casual`, `polite`, `formal`, `academic`, `colloquial`, `concise`, `literary`), and contrastive `base_phrasing → display_chunk` **`Upgrades`**.
  - **Reactivate (`Rusty → Fluent`, `Passive → Active`):** Targets adult vocabulary and active retrieval speed, with an optional **configurable `L1 → L2` Interference Radar** (e.g., `RO → IT`, `EN → ES`) tracking `false_friend`, `preposition`, `calque`, `syntax`, `auxiliary`, `gender_case`, and `word_order`.
- **Dynamic Prompt Engine (`PromptTemplateEngine`):** Automatically generates a tailored system prompt per track (target language, native language, scenario, level goal, non-Latin reading rules, interference rules, and personal context). Every prompt can be customized or reset to default in Settings.
- **Production-Driven Lexical State Graph:** Tracks every entry across `unknown` (`New`) → `passive_recognized` → `active_used`. FSRS graduation moves `unknown → passive_recognized` automatically, while promotion to `active_used` occurs **only** via LLM `promotions` (actual active output) or explicit manual override. Duplicate `new_items` never downgrade `active_used`, and recurring interferences log an `interference_relapse` and reactivate the FSRS card immediately.
- **Integrated Grammar Learning System (`Grammar` Tab):**
  - **Progression graph:** `queued → studying → applied` per track. The first FSRS drill review moves `queued → studying`; only explicit active production (`grammar_promotions`) or manual toggle promotes a rule to `applied`. Duplicate imports never downgrade `applied`.
  - **1-tap LLM Roadmap & Study Guides:** `Generate Roadmap` builds a track-aware Schema `2.1` prompt (excluding existing rule canonicals) for 8–12 ordered rules; `Study with LLM` copies a focused 1-on-1 lesson with 4 progressive interactive drills ending in `export`. Both arm the 90-minute Smart Clipboard window.
  - **Structured Cheat-Sheets & Manual Editor:** Formula block, usage summary, terracotta `WATCH OUT` contrast note (L1→L2 traps), `contrast` wrong→right examples, `user_produced` sage examples, plus full manual rule and drill card creation/editing.
  - **Multi-Exercise FSRS Drills:** 4 exercise types (`cloze`, `conjugate`, `transform`, `error_fix`) with `Show reading` toggle for non-Latin scripts and an in-place `View Rule ›` shortcut inside `FsrsReviewScreen`. Drill standalone from `Grammar` or mixed directly into `Today`'s `DUE FSRS` queue.
- **Chunk-Based FSRS (`fsrs ^2.0.1`, Pure Dart):** Unified queue (`UnifiedReviewSessionQueue`) scheduling both lexical cloze cards and grammar drill cards per `track_id`, with configurable target retention (`0.85` / `0.90` / `0.93`), daily new-card cap (`5` / `10` / `20`), intraday re-queue on `Again`, `Show reading` toggle for non-Latin scripts, and full review logs merged into the 14-day dot-matrix chart and 12-week heatmap.
- **Flexible Capture Inbox:** Accepts quick manual phrases, Android Share text/files, and **Readest / Markdown / Plain Text** exports with automatic deduplication (`cfi` and SHA-256 hashes) and configurable per-track `Color → Intent` mappings.
- **Agnostic Multi-LLM Launcher (`MainActivity.kt`):** Choose your preferred tutor (**Gemini**, **ChatGPT**, or **Claude**) in Settings; Session Brief and Grammar Prompt sheets open the installed native app (`com.google.android.apps.bard`, `com.openai.chatgpt`, `com.anthropic.claude`) with web fallback.
- **2-Tap Handshake & Self-Healing Parser:** Smart Session clipboard detection (90-minute window, native MIME pre-check), tolerant Schema `2.1` parser (supporting grammar-only payloads, JSON auto-repair, and defensive aliases for v1 fields), `track_id` / language auto-routing, manual target-track override in Step 2, and persisted `Include System Prompt` toggle.
- **Local Backup & Zero Telemetry:** Versioned JSON full snapshot (`backup_version: 3`, including `language_tracks` and all 4 grammar tables; restores both v2 and v3 backups atomically), plus WAL-safe raw SQLite `.db` export via `VACUUM INTO`. Clean Onboarding on first launch with an optional `Load Demo Data (3 Languages)` (`English B2→C1`, `Italian RO→IT`, `Japanese A0→A2`) loader.
- **Offline Fonts & Zero External Requests:** `InterVariable.ttf` and `JetBrainsMono` (`Regular` / `Medium`) are bundled directly inside `assets/fonts/`.

## Anti-Slop OLED Visual Contract

Zero gradients, zero drop shadows, zero neon glows, zero gamification bloat, and a floating text-only 4-tab bottom navigation pill (`Today`, `Inbox`, `Grammar`, `Lexicon`).

| Token | Hex | Role |
| :--- | :--- | :--- |
| AMOLED | `#000000` | Pure black primary background & splash |
| Surface | `#121214` | Cards, floating bottom nav pill, bottom sheets |
| Hairline | `#242426` | `1px` structural borders & dividers |
| Prose | `#E4E4E7` | Off-white multi-line reading text |
| Sage *(surgical)* | `#8FB59B` | Phrasing upgrades, `applied` rules, `transform` drills & `Passive → Active` promotions |
| Terracotta *(surgical)* | `#C98A7A` | `L1 → L2` interferences, contrast notes & `error_fix` drills |

## Unified Data Contract (`LLM → App JSON Schema v2.1`)

Every language track and scenario shares one JSON schema (`DeltaParser` also accepts legacy v1 aliases such as `b2_original`, `ro_source`, `natural_it`, and `falso_amico`, and accepts grammar-only payloads):

```json
{
  "schema_version": "2.1",
  "track_id": "ja-beginner",
  "language": "ja",
  "session_summary": "One concise sentence describing what was practiced.",
  "processed_inbox_ids": ["id_1"],
  "promotions": [
    {
      "canonical": "lowercase base form matching an existing passive target",
      "user_example": "Exact sentence where the learner produced it actively"
    }
  ],
  "grammar_promotions": [
    {
      "canonical": "te_mo_ii_desu_ka",
      "user_example": "ここで写真を撮ってもいいですか？"
    }
  ],
  "new_items": [
    {
      "canonical": "lowercase base form with [sth]/[sb]",
      "display_chunk": "Natural surface form in target language",
      "translation": "Concise meaning in native language (or null)",
      "pronunciation": "Romanization / reading for non-Latin scripts (or null)",
      "category": "survival_phrase | core_vocab | grammar_pattern | collocation | register_upgrade | idiom | discourse_marker | pronoun_particle | syntax",
      "register": "neutral | casual | polite | formal | academic | colloquial | concise | literary",
      "initial_state": "passive_recognized | unknown",
      "base_phrasing": "Simpler phrasing being upgraded (or null)",
      "context_sentence": "Full natural sentence anchoring the chunk",
      "note": "Concise nuance, usage, or grammar note",
      "cloze_card": {
        "prompt": "Full sentence with _____ replacing the target chunk.",
        "answer": "exact chunk that fits the blank",
        "hint": "short meaning, register, or grammar cue"
      }
    }
  ],
  "interferences": [
    {
      "canonical": "lowercase deduplication key",
      "type": "false_friend | preposition | calque | syntax | auxiliary | gender_case | word_order",
      "source_transfer": "SRC: word, preposition, or pattern causing transfer",
      "user_said": "What the learner actually produced",
      "natural_target": "Natural native target-language equivalent",
      "translation": "Short native-language gloss (or null)",
      "pronunciation": null,
      "note": "Sharp contrastive L1 vs L2 explanation",
      "cloze_card": {
        "prompt": "Full sentence with _____ testing the correct chunk.",
        "answer": "correct target chunk",
        "hint": "anti-transfer cue"
      }
    }
  ],
  "grammar_updates": [
    {
      "canonical": "lowercase_snake_case_rule_key",
      "title": "Human-readable rule title",
      "cefr_level": "A1 | A2 | B1 | B2 | C1 | C2",
      "category": "tense_aspect | mood_voice | particles_cases | word_order | clause_linking | pronouns | politeness | structure",
      "state": "queued | studying",
      "formula": "Compact structural pattern",
      "summary": "Crisp usage explanation",
      "contrast_note": "L1->L2 trap or common mistake",
      "examples": [
        {
          "kind": "correct | contrast",
          "sentence": "Natural target sentence",
          "wrong_sentence": "Optional mistaken sentence",
          "translation": "Optional native gloss",
          "pronunciation": "Optional reading",
          "note": "Short explanation"
        }
      ],
      "drill_cards": [
        {
          "exercise_type": "cloze | conjugate | transform | error_fix",
          "prompt": "Sentence with _____ or source sentence to rewrite/fix",
          "cue": "Short cue",
          "answer": "Exact expected form",
          "pronunciation": "Optional reading",
          "translation": "Optional native gloss",
          "explanation": "1-sentence explanation"
        }
      ]
    }
  ]
}
```

## Architecture

```text
lib/features/ (Tracks · Today · Inbox · Grammar · Lexicon · FSRS · Handshake · Settings)
       │
       ▼
lib/providers/ (Riverpod v3 NotifierProvider / StreamProvider)
       │
       ├──▶ lib/core/constants/ (LanguageCatalog · PromptTemplateEngine)
       ├──▶ lib/domain/services/ (DeltaParser · ReadestParser · BriefBuilder · FsrsService · BackupService)
       ├──▶ lib/core/platform/   (AndroidBridge ── MethodChannel ── MainActivity.kt)
       └──▶ lib/data/db/         (Drift SQLite v3 · 6 DAOs · 13 Normalized Tables)
```

**SQLite Schema v3 (`Drift`, `WAL` + `PRAGMA foreign_keys = ON`):**

> Upgrading from **v2 → v3** is **non-destructive and additive**: `onUpgrade` only creates the 4 grammar tables and their indexes, keeping all existing tracks, chunks, FSRS state, inbox items, and settings untouched.

| Table | Purpose |
| :--- | :--- |
| `language_tracks` | Configured target/native languages, scenario, level goal, interference config, non-Latin flag, `focus_topics`, custom prompt & color map |
| `lexical_entries` | Track-scoped entries (`UNIQUE(track_id, canonical)`), nullable `translation`, `pronunciation`, `base_phrasing`, and `L1 → L2` transfer fields |
| `entry_examples` | Context, reading quotes, and user-produced sentences (`UNIQUE(entry_id, normalized_hash)`) |
| `state_transitions` | Full audit log (`import`, `fsrs_graduated`, `llm_promotion`, `manual`, `interference_relapse`) |
| `fsrs_cards` | Active cloze cards per entry with FSRS state, stability, difficulty, and due date |
| `fsrs_review_logs` | Every lexical rating (`1–4`) driving the 14-day dot-matrix chart & 12-week heatmap |
| `grammar_topics` | Track-scoped grammar rules (`UNIQUE(track_id, canonical)`), CEFR level, category, `queued/studying/applied`, formula, summary & contrast note |
| `grammar_examples` | `correct`, `contrast` (with `wrong_sentence`), and `user_produced` examples (`UNIQUE(topic_id, normalized_hash)`) |
| `grammar_cards` | Multi-exercise FSRS drill cards (`cloze`, `conjugate`, `transform`, `error_fix`) with cue, answer, optional reading/translation & explanation |
| `grammar_review_logs` | Every grammar drill rating (`1–4`), merged into `Today` dot-matrix & heatmap telemetry |
| `inbox_items` | Captures and Readest highlights scoped to `track_id` with `source_title`, `section`, `cfi`, color, intent, and archive status |
| `sessions` | Imported LLM session summaries & counts per track |
| `app_settings` | Global preferences (`active_track_id`, `preferred_llm`, retention, daily cap, clipboard mode, `include_prompt_in_brief`) |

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
| `test/domain/prompt_template_engine_test.dart` | Dynamic Schema `2.1` prompts for `beginner` (non-Latin), `level_up`, `reactivation`, Grammar Roadmap (with exclusions), and Grammar Study |
| `test/domain/delta_parser_test.dart` | Schema `2.0` / `2.1` parsing (including grammar-only payloads & 4 drill types), multi-track routing, auto-repair, and defensive v1 aliases |
| `test/domain/readest_parser_test.dart` | Readest JSON, Markdown blockquotes, plain text fallback using dynamic `colorMap` & `defaultIntent` |
| `test/domain/fsrs_service_test.dart` | Track-scoped & unified lexical+grammar queues, 4-button previews, `desiredRetention`, `unknown → passive_recognized`, and `queued → studying` |
| `test/data/database_workflow_test.dart` | `TracksDao` CRUD, canonical dedup, `EN → ES` relapse, `active_grammar_targets` brief, grammar commit/dedup, non-destructive **v2 → v3 SQLite migration**, backup v3 round-trip + `VACUUM INTO` |
| `test/widget/profero_ui_test.dart` | Onboarding, 3-track switching, 4-tab bar + `GrammarScreen` + `GrammarDetailSheet` + multi-exercise drill (`View Rule ›`), FSRS `Show reading`, and 2-step Schema `2.0` / `2.1` import |

## Disclaimer

Profero is a personal, independent local-first project built with **Flutter**, **Drift**, **Riverpod**, and **FSRS**. It is not affiliated with, sponsored by, or endorsed by **Google**, **Gemini**, **OpenAI**, **ChatGPT**, **Anthropic**, **Claude**, or **Readest**.
