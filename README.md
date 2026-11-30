<p align="center">
  <img src="docs/assets/hero-banner.svg" alt="Knowledge Hub — Obsidian study and life hub" width="100%"/>
</p>

<p align="center">
  <a href="https://github.com/MaximSyomushkin/knowledge-hub/actions/workflows/ci.yml"><img src="https://github.com/MaximSyomushkin/knowledge-hub/actions/workflows/ci.yml/badge.svg" alt="CI"/></a>
  <img src="https://img.shields.io/badge/python-3.12%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.12+"/>
  <img src="https://img.shields.io/badge/obsidian-markdown-7C3AED?style=flat-square&logo=obsidian&logoColor=white" alt="Obsidian Markdown"/>
  <img src="https://img.shields.io/badge/discord%20%7C%20telegram-hermes%20plugin-5865F2?style=flat-square&logo=discord&logoColor=white" alt="Discord &amp; Telegram"/>
  <img src="https://img.shields.io/badge/license-MIT-22C55E?style=flat-square" alt="MIT License"/>
</p>

<p align="center">
  <a href="#demo">Demo</a> ·
  <a href="#what-it-does">What It Does</a> ·
  <a href="#study-notes">Study Notes</a> ·
  <a href="#widgets">Widgets</a> ·
  <a href="#how-it-works">How It Works</a> ·
  <a href="#get-started">Get Started</a>
</p>

---

**Knowledge Hub** turns an **Obsidian** vault into a personal study and life assistant. Drop lecture PDFs into folders and every course, lecture, and tutorial stays linked together automatically. Text or send a voice note in Discord or Telegram to save tasks and ideas — then see what's due in a morning summary or right on your Windows desktop and Android home screen.

> [!NOTE]
> **Your notes stay yours.** Everything is stored as plain Markdown files in your Obsidian vault — no proprietary database, no lock-in, and your personal notes (`*_mynotes.md` and anything under `## My Notes`) are never overwritten.

---

## Demo

<p align="center">
  <a href="docs/assets/demo.mp4">
    <img src="docs/assets/demo-preview.webp" alt="Knowledge Hub 41-second product demo preview" width="88%"/>
  </a>
  <br/>
  <sub>▶ <a href="docs/assets/demo.mp4"><strong>Watch the full 720p demo with sound (41s MP4)</strong></a></sub>
</p>

---

## What It Does

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <strong>Auto-Linked Courses &amp; Tutorials</strong><br/><br/>
      Drop slides or problem sheets into course folders. Every lecture links to the previous and next class, and every course hub stays up to date with its lectures and tutorials.
    </td>
    <td width="50%" valign="top">
      <strong>Visual Study &amp; Tutorial Pages</strong><br/><br/>
      Drop a lecture or tutorial PDF in Discord to generate step-card notes with custom diagrams and highlighted slide crops — or spoiler-free tutorial walkthroughs with folded hints.
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <strong>Effortless Chat &amp; Voice Capture</strong><br/><br/>
      Message <em>"lab report due Friday at 5"</em> or record a voice note about a project idea. Deadlines land on your task list and ideas get their own summarized notes, with one-click undo.
    </td>
    <td width="50%" valign="top">
      <strong>Morning Digests &amp; Live Widgets</strong><br/><br/>
      Wake up to a clean daily rundown, get gentle 1-hour alerts before timed deadlines, and keep open tasks visible on Windows (Rainmeter) and Android without opening Obsidian.
    </td>
  </tr>
</table>

---

## Study Notes

<p align="center">
  <img src="docs/assets/study-experience.svg" alt="Auto-linked Obsidian course graph alongside a step-card lecture page and zero-spoiler tutorial mode" width="100%"/>
</p>

- **Automatic course &amp; lecture graph** — scans your module folders every 60 seconds so `Lecture N.md` links to its neighbours, study pages, and PDF, and `<Course>.md` keeps every lecture and a `## Tutorials` section organized without collisions between courses.
- **Step-card lectures &amp; zero-spoiler tutorials** — lecture pages (`lecture-cards`) pair clean diagrams with highlighted crops straight from the slides, while tutorial sheets (`tutorial-cards`) hide hints behind progressive folds (*Concept → Method → First line → Check answer*) so you can try problems cold first.
- **One-drop PDF workflow in Discord** — pick a module with `/browse` and drop a bare lecture or tutorial PDF; the bundled [`lecture-notes` skill](hermes_plugin/skills/lecture-notes/SKILL.md) files it into the right folder and builds the page automatically.

---

## Chat Capture &amp; Morning Digests

<p align="center">
  <img src="docs/assets/showcase-workflow.svg" alt="Capture tasks or voice notes in chat, save plain Markdown to Obsidian, and receive a morning digest and 1-hour alerts" width="100%"/>
</p>

Send plain English or a voice note in Discord `#memory` or Telegram DM. Tasks, events, and follow-up ideas land straight in `memory.md` or `Ideas/`, and scheduled digests summarize what matters each morning without spending any LLM tokens.

<details>
<summary><strong>Task, date &amp; recurrence format</strong></summary>

```markdown
- [ ] Finish lab report ⏰ 17:00 📅 2026-10-09 ➕ 2026-10-04 ^m3
- [ ] Weekly problem sheet 🔁 every week on Tuesday 📅 2026-10-13 ➕ 2026-10-04 ^m4
- Physics exam ⏰ 09:30 📅 2026-10-20 ➕ 2026-10-04 ^m2
```

- **Day-first input &amp; display:** Numeric dates like `05/10` parse as 5 October and display as `Fri 09/10/2026`, while `memory.md` stores ISO `📅 YYYY-MM-DD` for [Obsidian Tasks](https://publish.obsidian.md/tasks/).
- **Times &amp; repeats:** Times are placed before `📅` (`⏰ HH:MM`). Ticking a repeating task spawns its next copy; repeating events stay a single line while digests compute upcoming dates.
- **Expiry:** Past-due tasks are cleaned up after their due date passes (repeating tasks roll forward to the next occurrence). Tasks and events without a date default to today.

</details>

<details>
<summary><strong>Idea note format &amp; one-click undo buttons</strong></summary>

Each idea lives in `ReadWrite/Ideas/<Idea Title>.md` with:

- YAML front matter (`type: idea`, `id`, `created`, `status`, `remind`)
- `## Summary` — updated from your messages (and refreshed by `khub watch` after 10 min idle when you edit the note)
- `## What I said` — verbatim dated messages or voice transcripts
- `## My Notes` — read-only to the bot; never overwritten
- **Inline undo:** Replies include a button (*"It's a task instead"* / *"It's a new idea"*) to reclassify a message in one click.

</details>

---

## Widgets

Because everything lives in plain Obsidian Tasks Markdown, [`widgets/`](widgets/README.md) ships two lightweight read-only viewers so your tasks stay one glance away without opening Obsidian.

<p align="center">
  <img src="docs/assets/tasks-widget.svg" alt="Windows Desktop Rainmeter widget and Android Kotlin home-screen widget" width="100%"/>
</p>

- **Windows Desktop ([`widgets/rainmeter/`](widgets/rainmeter/))** — sits cleanly on your desktop (`Win+D`), displays open tasks and upcoming events from `memory.md` (refreshed every 5s), and opens Obsidian when clicked.
- **Android Home Screen ([`widgets/android/`](widgets/android/))** — zero-dependency Kotlin widget that reads open tasks directly from your synced vault via Android's Storage Access Framework (no broad storage permission needed).

---

## How It Works

<p align="center">
  <img src="docs/assets/how-it-works.svg" alt="Simple 4-step Knowledge Hub flow: Capture, Organize, Vault, Digests and Widgets" width="100%"/>
</p>

- **Private &amp; local-first** — everything runs on your machine against plain Markdown files; voice transcription (e.g. Parakeet via `sherpa-onnx`) and small chat parsing (e.g. Qwen on `llama-server`) can stay 100% local.
- **Zero-cost background schedules** — course hub linking, task expiry, morning/weekly digests, and 1-hour deadline alerts are pure deterministic Python with zero LLM calls.
- **Use only what you want** — start in 2 minutes with just Obsidian course linking, then layer on Discord, Telegram, study-note generation, or widgets whenever you want them.

<details>
<summary><strong>Full architecture diagram &amp; local vs. cloud breakdown</strong></summary>

<p align="center">
  <img src="docs/assets/architecture.svg" alt="Knowledge Hub detailed architecture diagram" width="100%"/>
</p>

| Component | Where it runs | Notes |
| --- | --- | --- |
| **Vault sync &amp; hub links** (`khub watch`, `khub lecture-notes`) | Local (no LLM) | Deterministic Python — builds `Lecture N.md` / `<Course>.md` (with `## Tutorials`), qualifies bare wikilinks, expires past-due tasks. |
| **Digests &amp; timed alerts** (`khub digest`, `khub remind`) | Local (no LLM) | Pure Python reading `memory.md` and `Ideas/` via Hermes cron. |
| **Voice transcription (STT)** | Local (CPU) | Handled on-device by Hermes (e.g., Parakeet via `sherpa-onnx`) before text reaches `khub`. |
| **Task, event &amp; idea parsing** (`khub memory-add`, summaries) | Local LLM *or* Cloud | Defaults to a small local OpenAI-compatible server (`llama-server`, e.g. Qwen 4B); works with any OpenAI-compatible endpoint. Weekdays (*"by Friday"*) are computed in Python either way. |
| **Study pages &amp; general chat** (Hermes `#chat`) | Any LLM | Uses whichever local or cloud model Hermes is configured with, calling `khub_memory`, `pick_folder`, and the `lecture-notes` skill. |
| **Chat transport &amp; notifications** | Cloud | Messages, slash commands, folder-picker buttons, and digest posts go through Discord and Telegram APIs. |

</details>

---

## Get Started

Start with just **Obsidian course &amp; lecture syncing** in 2 minutes (requires **Python 3.12+**; runtime dependencies are only `httpx`, `pydantic`, `pyyaml`, and `typer`):

### 1. Install

```bash
git clone https://github.com/MaximSyomushkin/knowledge-hub.git
cd knowledge-hub
python -m venv .venv
```

```powershell
# Windows (PowerShell)
.venv\Scripts\python -m pip install -e .
copy khub.toml.example khub.toml
```

```bash
# macOS / Linux
.venv/bin/python -m pip install -e .
cp khub.toml.example khub.toml
```

### 2. Point `khub.toml` at your vault

```toml
vault = '/path/to/your/vault'
school_dirs = ["ReadWrite/Year-1", "ReadWrite/Year-2"]
memory_dir = "ReadWrite/Memory"
ideas_dir = "ReadWrite/Ideas"

[llm]
url = "http://127.0.0.1:8080"   # optional: needed only for natural-language parsing
model = "Qwen3.5-4B-Q8_0"

[digest]
mention = ""                    # optional Discord user ID to ping on digests
```

### 3. Keep your vault in sync

```bash
khub watch
```

Run `khub watch` in the background (or as a scheduled task) to keep course/lecture/tutorial links fresh, clean up past-due tasks, and update idle idea summaries every minute.

---

### Optional Add-Ons &amp; Reference

<details>
<summary><strong>Connect Discord &amp; Telegram (Hermes Agent plugin + Study Notes skill)</strong></summary>

Install the bundled [Hermes Agent](https://github.com/NousResearch/hermes-agent) plugin and `lecture-notes` skill with:

```powershell
.\scripts\install_hermes_plugin.ps1
```

Set these variables in Hermes' `.env` and restart the gateway:

| Variable | Description |
| --- | --- |
| `KHUB_BIN` | Path to the `khub` executable (`.venv/Scripts/khub.exe`) |
| `KHUB_CONFIG` | Path to `khub.toml` *(optional if kept in the repo root)* |
| `KHUB_VAULT` | Vault root path used by the `/browse` folder picker |
| `KHUB_DISCORD_MEMORY` | Discord `#memory` channel ID *(also add to Hermes' free-response channels)* |
| `KHUB_TELEGRAM_MEMORY` | Comma-separated Telegram chat IDs for quick capture |

- **Bot slash commands:** `/remember` · `/todo` · `/done` · `/forget` · `/idea` · `/ideas` · `/browse` (Discord button folder picker)
- **Agent tools exposed to Hermes:** `khub_memory` and `pick_folder`

</details>

<details>
<summary><strong>Turn on morning digests &amp; 1-hour deadline alerts (zero LLM cost)</strong></summary>

Install the scheduled Hermes cron jobs with [`scripts/install_hermes_cron.ps1`](scripts/install_hermes_cron.ps1):

```powershell
.\scripts\install_hermes_cron.ps1 -Deliver "discord:<daily-id>" -WeeklyDeliver "discord:<weekly-id>"
```

All four jobs run deterministic Python with no LLM calls and stay silent when empty:

| Job | Schedule | Content |
| --- | --- | --- |
| `daily` | `08:00` | Overdue items, Today, Tomorrow, events within 3 days, Idea of the Day, health alerts |
| `weekend` | `Fri 18:00`, `Sat 10:00` | Open tasks due through the following Sunday, day by day |
| `weekly` | `Sun 18:00` | Everything captured this week + next week day by day |
| `remind` | Every `15 min` | `⏰ 14:00, in 45 min: …` for timed items starting within the hour (no ping) |

</details>

<details>
<summary><strong>CLI command reference</strong></summary>

Every command except `watch` supports `--json`. Exit codes: `1` invalid input, `2` model server unreachable.

| Command | Action |
| --- | --- |
| `khub memory-add "lab report due friday at 5"` | Parse text into `memory.md` tasks/events or an `Ideas/` note |
| `khub memory-list [--all] [--kind task\|event]` | List open tasks and upcoming events |
| `khub memory-done REF` / `khub memory-forget REF` | Complete or delete an item by ID (`m3`) or keywords |
| `khub ideas [on\|off]` | Toggle *Idea of the Day* in the daily digest |
| `khub digest [--weekly \| --weekend]` | Print a digest (empty when nothing is due) |
| `khub remind` | Emit one-shot alerts for timed items starting within the hour |
| `khub lecture-notes` | Regenerate lecture and course hub notes immediately |
| `khub watch` | Run the 60-second background sync loop |

</details>

<details>
<summary><strong>Project &amp; expected Obsidian vault layout</strong></summary>

```text
knowledge-hub/
├── src/knowledgehub/      # Core CLI, vault sync, memory/ideas parsers, digests & watcher
├── hermes_plugin/
│   ├── knowledge_hub/     # Hermes Agent plugin (Discord/Telegram handlers, folder picker)
│   ├── skills/            # Bundled lecture-notes skill (lecture-cards & tutorial-cards)
│   └── cron/              # No-LLM digest and reminder wrappers
├── widgets/
│   ├── rainmeter/         # Windows desktop Lua skin + UTF-16 build script
│   └── android/           # Zero-dependency Kotlin Android home-screen widget
├── scripts/               # PowerShell installers for Hermes plugin, skill & cron jobs
├── tests/                 # Offline pytest suite (fake LLM client)
└── docs/assets/           # Demo video, WebP preview & SVG diagrams
```

Expected Obsidian vault structure:

```text
<vault>/
└── ReadWrite/
    ├── <year>/<Course>/
    │   ├── <Course>.md                  # generated course hub (lectures + ## Tutorials)
    │   ├── Lecture N/
    │   │   ├── Lecture N.md             # generated lecture hub (## My Notes preserved)
    │   │   ├── LectureN.pdf             # your slides (untouched)
    │   │   ├── LectureN_notes.md        # step-card lecture notes (links qualified)
    │   │   └── LectureN_mynotes.md      # your personal notes (untouched)
    │   └── Tutorials/
    │       └── Tutorial N/
    │           ├── TutorialN.pdf        # problem sheet (untouched)
    │           ├── TutorialN_solutions.pdf
    │           └── TutorialN_explained.md  # zero-spoiler walkthrough (links qualified)
    ├── Memory/
    │   ├── memory.md                    # Obsidian Tasks & events
    │   └── .state/                      # watcher heartbeat & reminder log
    └── Ideas/
        └── <Idea Title>.md              # one note per captured idea
```

</details>

<details>
<summary><strong>Running tests (248 offline unit tests)</strong></summary>

Install dev dependencies and run the suite:

```powershell
.venv\Scripts\python -m pip install -e ".[dev]"
pytest              # 248 offline unit tests (fake LLM)
pytest -m server    # live OpenAI-compatible server smoke test
```

</details>

---

## License

[MIT](LICENSE)
