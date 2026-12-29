[简体中文](README.zh-CN.md) | **English (Current)**

# EyeCare Markdown Previewer

An **eye-care desktop reading app** built for **reading long AI-generated Markdown documents comfortably**. Single HTML file + local `vendor/` dependencies — **100% offline, zero build step, zero network requests**. Just double-click to open it in any modern browser.

![HTML5](https://img.shields.io/badge/HTML5-Single%20File-e34f26?logo=html5&logoColor=white)
![Offline](https://img.shields.io/badge/Offline-100%25%20Local-2ea043)
![Build](https://img.shields.io/badge/Build-Not%20Required-blue)
![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20macOS%20%7C%20Linux-5b5b5b)

---

## Table of Contents

- [Why This Project](#why-this-project)
- [Features](#features)
- [Quick Start](#quick-start)
- [Shortcuts and Mouse Gestures](#shortcuts-and-mouse-gestures)
- [Project Structure](#project-structure)
- [Customization and Development](#customization-and-development)
- [Usage Notes and FAQ](#usage-notes-and-faq)
- [Third-Party Dependencies](#third-party-dependencies)

---

## Why This Project

Reading long AI-generated Markdown (technical proposals, paper summaries, code walkthroughs, huge tables) directly in a browser or a plain editor often leads to:

- Harsh white backgrounds, overly wide lines, and cramped letter spacing that tire your eyes within half an hour;
- Wide tables that are painful to scroll horizontally — and after scrolling down a few screens you forget what each column means;
- Constant context-switching when you just want to focus, with no scientific hydration or 20-20-20 eye-rest reminders;
- Online tools requiring you to upload private documents to the cloud, or failing completely without internet.

**EyeCare Markdown Previewer** packs **eye-care lighting + ergonomic typography + smart hydration/eye-rest reminders + long-table reading aids + AI reading tools** into a single offline HTML file. All your data stays on your own machine.

---

## Features

### 1. Eye-Care Lighting and 5 Themes

- **5 eye-care color themes**: `Warm Sepia` (default warm paper brown), `Solarized Cream`, `Sage Green`, `Soft Dark`, and `Midnight Blue` (Mermaid diagrams automatically switch to a dark theme on dark backgrounds).
- **Blue-light warmth filter**: a header slider adjusts an amber warm-light overlay in real time.
- **Backlight — Complex Lighting Stabilizer**:
  - 4 one-click environment presets: `Indoor Balanced`, `Window Glare`, `Office Light`, and `Dark Room Bias`;
  - Independent controls for perceived brightness (35%–100%) and contrast softening (75%–115%);
  - `Ambient Bias Halo` screen halo cushion and `Matte Paper Diffuser` anti-glare paper-grain toggle.

### 2. Ergonomic Typography and Focus Aids (Reading Setup)

- **4 reading fonts**: Inter (clean sans-serif), Lora (book serif), Atkinson Hyperlegible (low-vision / legibility optimized), and JetBrains Mono (monospace) — all loaded from local font files.
- **Fine-grained typography**: font size (13–24px), line height (1.35–2.3), column-width slider + one-click `65ch` optimal line length (with estimated characters-per-line readout), and `Anti-Crowding` letter spacing.
- **Eye-tracking aids**:
  - `Reading Focus Ruler` (follows cursor height; adjustable height and opacity);
  - `Paragraph Spotlight` (highlights the paragraph at the cursor's vertical position, working even in side margins and between paragraphs);
  - `Bionic Reading Pace` (bolds initial letters to guide reading flow);
  - `Virtual Page Landmarks` (adds spatial page dividers at `#` / `##` / `###` headings to help your brain map where topics sit).
- **Smooth zoom**: `Ctrl + Scroll` zooms centered on the mouse position (60%–220%), or use the header `+` / `-` / `Reset` buttons.

### 3. Hydration & Eye Rest: Pending Reminders, Daily Stats and Lifetime Totals

Keeps the original clock-based reminder backlog intact while adding daily and all-time water-intake and eye-rest statistics — the tracks never interfere with each other:

- **Science-based reminder schedule** (local clock, deduplicated per time slot):
  - Water (small frequent sips): every day at `10:00`, `11:00`, `14:00`, `15:00`, `16:00`, `17:00` (within 9–18 work hours, skipping the 12–13 lunch break and 18:00 end-of-day), 150–200 ml per serving;
  - Eye rest (20-20-20 rule): every 20 minutes during `09:20–11:40` and `13:20–17:40` (skipping the exact 09:00 and 13:00 boundaries), reminding you to look ~6 m (20 ft) away and blink fully for 20 seconds.
- **Draggable reminder cards that never block your Notes**:
  - Uncompleted reminders stack and accumulate during the day with a badge showing the pending count; **they survive same-day page reloads and app restarts**;
  - **Click the card**: completes the 1 oldest pending reminder and logs one default serving into today's stats;
  - **Click `×` on the card**: clears all pending reminders of that type at once **without adding extra entries to your stats**;
  - **Auto-dodge around Notes**: when the `Notes` panel opens on the right, the entire floating stack (water card, eye card, and `0ml · 0s` wellness pill) automatically moves to sit just left of the panel — never covering the note textareas or the preview scrollbar; the wellness stats popup also opens left of Notes. When Notes is closed and no custom position is saved, cards dock flush against the right screen edge;
  - **Press-hold left button to drag**: drag the reminder cards or the `0ml · 0s` wellness pill anywhere you prefer (a 6 px movement threshold means slight hand jitter on a normal click still counts as a click, and never triggers a drag check-in). Detached cards get full rounded borders and subtle grip dots;
  - **Bounded and persistent**: custom positions are saved in `localStorage` and restored after reload; while Notes is open, positions are clamped so the stack cannot be dropped over the Notes panel; dragging back to the right screen edge re-docks flush, and the `重置卡片位置` button in the wellness panel restores the default position.
- **Wellness stats panel** (open via the `0ml · 0s` header button or the right-side wellness pill):
  - **Today progress**: bars for today's water intake / goal and eye-rest seconds / goal, with hints like how many ml (and roughly how many cups) remain;
  - **Manual check-ins**: `+ 喝一杯` (default 200 ml) and `+ 护眼打卡` (default 20s) only log to stats and **never reduce pending reminders**; `-1 杯` / `-1 次` undo the latest entry;
  - **All-time totals & scientific evaluation (`累计总量与科学评判`)**:
    - Lifetime accumulated water volume (compact `L` readout, exact `ml` on hover, total servings and daily average) and lifetime eye-rest duration (total sessions and daily average);
    - **Drift-free lifetime accumulation**: at midnight each finished day is archived once into long-term totals (`wellness.archived`), so pruning the 30-day detail history never reduces your lifetime totals; today's live check-ins are summed on top, which means **deleting or undoing today's entries immediately lowers your lifetime totals**. Pre-existing daily history is automatically migrated into lifetime totals on first run;
    - **Daily average is per active check-in day** (days with 0 records are excluded from the divisor);
    - Verdicts follow recognized health standards, with color-coded badges and tailored advice:

      | Item | Standard basis | Verdict tiers (based on average per active day) |
      | --- | --- | --- |
      | Water intake | *Dietary Guidelines for Chinese Residents (2022)*: 1500–1700 ml/day baseline + your daily goal `G` | `充足 · 已达标` avg ≥ max(1500, G) · `达标 · 基础合格` 1500 ml ≤ avg < G · `偏少 · 饮水不足` 1000–1499 ml · `不足 · 明显偏少` avg < 1000 ml |
      | Eye rest | **20-20-20 rule** (every 20 min screen time, look ~6 m away for 20 s) + your daily goal `G` (default 300 s) | `达标 · 护眼充分` avg ≥ G · `中等 · 基本合格` ≥ 50% G · `偏少 · 休息不足` ≥ 20% G · `不足 · 用眼过载` avg < 20% G |

      When no records exist yet, badges show `暂无数据` (no data).
  - **Today's log**: every check-in has a timestamp and can be deleted individually (without affecting pending reminders);
  - **History reference**: last 7 days' water vs. eye-rest table with daily averages; detailed daily history is kept for the last **30 days** (lifetime totals are kept forever);
  - **Configurable defaults & goals**: ml per cup (default 200, range 50–1000), daily water goal (default 2000 ml), seconds per eye break (default 20s), daily eye-rest goal (default 300s);
  - **Automatic daily rollover**: at midnight local time, today's stats reset to zero and roll into lifetime totals, and **leftover pending reminders from yesterday or earlier are cleared automatically** (for both water and eye rest) so each new day starts fresh with its own schedule. This happens immediately on opening the app and within 1 second after midnight even if the app stays open overnight (or on returning to the tab). Clearing stale pending items only removes reminder cards — it **never logs fake water/eye stats** or reduces lifetime totals.

### 4. Eye Spa Sanctuary

Full-screen immersive forest-and-lake parallax scenery with nature sounds and chimes, featuring 5 guided eye-care modes:

1. `3D Depth-Focus` — watch an emerald orb shrink and expand in a depth tunnel, alternating near/far focus to relax the ciliary muscle (done seated, no window needed);
2. `Close-Eyes Chime Spa` — close your eyes and follow soft chimes for inhale/exhale relaxation, with a double-chime cue after 20 seconds (zero visual strain);
3. `Squeeze-Blink & Roll` — gentle eyelid squeezing to stimulate meibomian oil flow plus slow eye rolls (relieves dry-eye stinging);
4. `Figure-8 Stretch` — smooth-pursuit figure-8 tracking with head still to stretch extraocular muscles;
5. `Desk Palming` — rub palms warm and cup them over closed eyes for darkness rest.

If you stay in Eye Spa for **at least 5 seconds**, your **actual elapsed rest time is automatically added to today's eye-rest stats** when you close it.

### 5. Right-Click Radial Quick-Tools Wheel

Right-click anywhere in the preview pane — including inside Immersion mode — to summon a circular sector wheel with 8 built-in high-frequency tools:

`Top` (scroll to top) · `Water` (log water, with pending badge) · `Mark` (set reading anchor) · `Index` (toggle/pin TOC) · `Bottom` (scroll to bottom) · `Find` (find in document) · `Back` (jump to anchor, dimmed when none) · `Eye Spa`

Two natural ways to use it:

- **Quick right-click**: the wheel stays open under your cursor; left-click the sector you want;
- **Press-hold right-click and drag**: move the mouse to highlight sectors live and release the right button to execute immediately (release inside the center hub or outside the wheel to cancel).

To close: click the center `×`, click outside the wheel, scroll the page, or press `Esc`.

### 6. Index Sidebar (Hover to Expand, Leave to Collapse)

- Hovering over the top-left `Index` button (or collapsed side strip) **expands the TOC flyout automatically**, and moving the mouse away **collapses it automatically** without shrinking your reading width;
- Clicking `Index` **pins/unpins** the TOC sidebar; while pinned, the divider lets you resize the editor pane;
- Built-in TOC search (`Jump to section...`) for instant keyword section jumps;
- Scroll Spy highlights the active heading as you scroll, a badge shows the heading count, and CJK heading anchors are supported.

### 7. Long-Table Reading (Sticky Header + Column Management)

- **Sticky table header**: when scrolling down a long table, its header floats pinned at the top of the preview pane; scrolling the table horizontally translates the header in sync; near the bottom of the table the header smoothly pushes up out of the way; column widths, wrapping, and zoom stay synchronized in real time. The floating header lives outside the article DOM, so exports and printing stay clean.
- **Column visibility**: click a header `×` to hide a column quickly, or use `Columns (n)` chips to toggle columns back on at any time (at least one column always stays visible).
- **Drag to resize**: drag vertical cell borders directly to resize column widths.
- **`Wrap: On/Off`**: switch between wrapped cell text and single-line horizontal scrolling for wide data sheets.
- **`Copy Table`**: copies the currently **visible columns** as tab-separated values (TSV), ready to paste straight into Excel, Google Sheets, Feishu/Lark, etc.
- **`Reset`**: restores all hidden columns and resets manual column widths.

### 8. Selection Toolbar, Highlights, and AI-Ready Notes

Selecting any text in the preview pops up a floating toolbar:

- **Speak**: reads the selected words aloud;
- **Focus**: spotlights the selected paragraph and dims everything else (`Esc` to clear);
- **Highlight**: adds a persistent colored highlight (kept after reload; click the highlight to remove it);
- **Copy**: copies the selected text;
- **Note**: captures the quote into the `Notes` panel where you can write your own comment.

The `Notes` panel collects all your quotes and thoughts. Click `Export Notes` to export them as a **Markdown file formatted for AI agents** (`eyecare-reading-notes.md`), making it easy to hand your questions back to an AI for follow-up answers. Replacing the whole document automatically clears old notes with a toast notification to prevent cross-document mix-ups. While Notes is open, the right-side reminder cards and wellness pill automatically yield to its left side so note input is never obstructed (you can also drag them elsewhere).

### 9. AI Reading Workflow and Rich Rendering

- **`Paste & Immerse`**: reads Markdown from your clipboard → replaces the current document → enters full-screen Immersion mode automatically (if the browser blocks background clipboard access, a fallback modal prompts you to press `Ctrl + V`).
- **Flexible import**: click `Open` to pick a local `.md` / `.markdown` / `.txt` file, or simply **drag and drop** a file into the window.
- **Split-pane editor**: live Markdown source editor on the left, instant preview on the right, with a draggable divider; click `Editor` to hide the source pane for pure reading.
- **Immersion mode**: `Ctrl + Right-Click` or the `Immersion` button hides the header and distractions. The slim floating bottom bar keeps only what the radial wheel does **not** have — `Listen` (TTS), `Notes`, zoom (`- % +`), and `Exit`. Tools already on the wheel (`Top`, `Mark`, `Back`, `Index`, `Eye Spa`) are intentionally not duplicated on the bar: just right-click in the preview to open the 8-tool wheel (or use `Alt + M` / `Alt + B` and the left TOC hover tab).
- **Temporary reading anchor (Mark / Back)**: `Alt + M` drops a marker at your current spot so you can jump away and return anytime with `Alt + B` (a floating pill also offers quick return).
- **In-document find (`Ctrl + F`)**: previous/next match navigation, match highlighting, and match counts — works inside Immersion mode where native browser find may not.
- **Clean-Speech text-to-speech (Listen)**: powered by the browser's built-in `speechSynthesis` engine, stripping Markdown syntax for clean narration; voice selection, rate (0.7–2x), pitch, skip-code-blocks (with optional spoken skip announcement), and auto-scroll to the spoken block. The floating player bar offers previous paragraph / play-pause / next paragraph / stop-reset, current-sentence preview, block counter, one-click Driving HUD switch, and **click-any-paragraph to jump narration there**.
- **Hands-Free Driving HUD**: oversized typography and large touch targets for eyes-free listening (e.g., while walking or driving).
- **Rich content rendering**:
  - **Mermaid diagrams**: flowcharts, sequence diagrams, Gantt charts, etc. rendered offline, with one-click fullscreen view and light/dark theme awareness;
  - **Code blocks**: Highlight.js syntax highlighting, line numbers, one-click copy, and **interactive variable trace** (hover a variable to highlight all its occurrences; click to pin the trace with a header badge showing `Pinned: name ×count`);
  - **KaTeX math**: inline `$...$` and block `$$...$$` LaTeX formulas (with CJK mixed-text compatibility), plus one-click copy of LaTeX source on block formulas.

### 10. Export and Local Persistence

- **Export formats**:
  - `Download .md`: exports current Markdown source;
  - `Export HTML`: exports a standalone HTML document with inline typography styles;
  - `Print / Save PDF`: uses browser print to save as PDF (`@media print` rules hide toolbars, floating buttons, sticky header overlays, and the radial menu);
  - `Export Notes`: exports captured quotes and comments as Markdown.
- **Automatic local save**: document content, theme and typography settings, wellness stats and pending reminders, notes, highlights, and reading preferences are saved in the browser's `localStorage` (key `eyecare_md_state_v2`) and restored on reload or restart. Nothing is ever sent to any server.

---

## Quick Start

### Requirements

- A desktop computer with a modern browser (latest **Microsoft Edge** or **Google Chrome** recommended; specifically tuned for Windows Chromium right-click event timing).
- **No** Node.js, npm, Python, or local web server required.

### Option 1: Download ZIP (Easiest)

1. Open the repository page on GitHub and click the green **`Code`** button → **`Download ZIP`**.
2. Extract the archive anywhere, **keeping `app.html` and the `vendor/` folder in the same directory**.
3. Double-click `app.html` to open it in Edge or Chrome and read offline immediately.

### Option 2: Git Clone

```bash
git clone https://github.com/Dengjun21/LocalEyeCareMarkdownPreviewer.git
cd LocalEyeCareMarkdownPreviewer
```

Then open `app.html` directly in your browser (on Windows you can run `start app.html`):

```bash
# Windows (Git Bash / CMD / PowerShell)
start app.html

# macOS
open app.html

# Linux
xdg-open app.html
```

> **Important**: the `vendor/` directory holds all local JS, CSS, and font assets and is required for offline use. Copying `app.html` alone into a folder without `vendor/` will break styling and rendering libraries. Always copy them together or use the full ZIP archive.

---

## Shortcuts and Mouse Gestures

| Action | Effect |
| --- | --- |
| **Right-click** in preview | Open the radial quick-tools wheel (then left-click a sector) |
| **Press-hold right-click, drag, release** in preview | Aim at a sector and execute on release; release on center hub or outside to cancel |
| **`Ctrl + Right-Click`** (`Cmd + Right-Click`) | Enter / exit Immersion mode |
| **`Shift + Right-Click`** | Keep the browser's native context menu (right-click inside text inputs also keeps the native menu) |
| **`Ctrl + Scroll`** (`Cmd + Scroll`) | Zoom preview centered on mouse position (60%–220%) |
| **`Alt + M`** | Mark: set temporary reading anchor at current position |
| **`Alt + B`** | Back: jump back to the Mark anchor |
| **`Ctrl + F`** (`Cmd + F`) | Open in-document find bar (when cursor is in the source editor, default editor behavior is kept) |
| **`Enter` / `Space`** (when a reminder card is focused) | Complete 1 pending reminder and log it to stats |
| **Hold left button & drag** on reminder cards / `ml · s` pill | Reposition the reminder stack (6 px threshold: normal clicks still check in, never covers Notes) |
| **`Esc`** | Close radial wheel / wellness panel → close find bar, notes panel, focus mode, and overlays → exit Immersion mode (handled step by step, never exits the wrong thing) |

---

## Project Structure

```text
LocalEyeCareMarkdownPreviewer/
├── app.html                          # Main app: single HTML file containing all HTML / CSS / JS logic and inline styles
├── localize-vendor.ps1               # Optional tool: rewrites known CDN URLs in HTML back to local vendor/ paths
├── vendor/                           # Offline dependency folder (required, do not delete)
│   ├── tailwind.min.js               # Tailwind CSS runtime
│   ├── lucide.min.js                 # Lucide SVG icon library
│   ├── marked.min.js                 # Markdown parser
│   ├── mermaid.min.js                # Mermaid diagram rendering engine
│   ├── highlight.min.js              # Highlight.js syntax highlighting core
│   ├── highlight-github.min.css      # Light code highlight theme
│   ├── highlight-github-dark.min.css # Dark code highlight theme
│   ├── katex.min.js                  # KaTeX math rendering core
│   ├── katex.min.css                 # KaTeX formula styles
│   ├── google-fonts.css              # Localized Google Fonts CSS declarations
│   └── fonts/                        # Local font files (woff2 / woff / ttf)
├── .gitignore                        # Ignores *.bak backups and OS junk files
├── README.md                         # English README (this file; default on repo home)
└── README.zh-CN.md                   # Simplified Chinese README (switch via the top link)
```

---

## Customization and Development

### Adding New Tools to the Radial Menu

The radial wheel is driven by a single **`RADIAL_MENU_ITEMS`** array in `app.html`. Just append one config object — sector count and angles are **automatically evenly distributed** with no manual SVG math needed:

```js
{
    id: 'my-tool',                    // Unique ID
    label: 'MyTool',                  // Sector label (string or () => string for dynamic text)
    icon: 'sparkles',                 // Local Lucide icon name
    hint: 'Click to run my custom tool', // Bottom tip-bar text (string or function)
    // badge: () => 3,                // Optional: top-right badge content (empty/0 hides it)
    // dimmed: () => false,           // Optional: dimmed/disabled appearance (e.g. Back when no anchor is set)
    run: () => {
        // Code to run when the item is chosen
        previewScrollContainer.scrollTo({ top: 0, behavior: 'smooth' });
    }
}
```

You can also extend it dynamically from the browser console (handy for testing or temporary tools):

```js
EyeCareRadialMenu.items.push({
    id: 'hello',
    label: 'Hello',
    icon: 'star',
    hint: 'Custom test tool',
    run: () => alert('Hello from radial menu!')
});
EyeCareRadialMenu.rebuild();
```

`window.EyeCareRadialMenu` exposes four members: `items`, `open(x, y)`, `close()`, and `rebuild()`.

### Re-localizing CDN Links with `localize-vendor.ps1`

If you add new CDN links while editing the HTML (the script currently covers Tailwind, Lucide, marked, Mermaid, Highlight.js, KaTeX, and Google Fonts), the bundled PowerShell script rewrites them back to local `vendor/` relative paths. It is **idempotent**, so running it repeatedly causes no extra changes:

```powershell
# 1. Dry run: print what would be replaced without writing any file
.\localize-vendor.ps1 -DryRun

# 2. Rewrite all HTML files in the current folder (excluding vendor/), creating a .bak backup first
.\localize-vendor.ps1

# 3. Process a specific file (or another folder; add -Recurse for subfolders)
.\localize-vendor.ps1 -Path ".\app.html"
```

To support a new dependency: place its file into `vendor/` (fonts go into `vendor/fonts/`) and add an entry to the `$Mappings` table at the top of the script following the existing `Pattern` (regex) and `Replacement` (`{{VENDOR}}` placeholder) format. The script checks for leftover known CDN URLs at the end and exits with a non-zero code if any remain.

### Built-in Diagnostic Report `__ecDebug()`

If you run into display or interaction issues, press `F12` to open browser DevTools Console and run:

```js
__ecDebug()
```

It prints a JSON diagnostic report to the console covering the reading ruler, note and highlight counts, selection toolbar, Immersion floating bar, DOM node presence, and recent uncaught script errors (`window.__ecErrors`) — convenient for troubleshooting or pasting into a GitHub Issue.

---

## Usage Notes and FAQ

1. **Stylesheet paths in exported HTML**
   Files produced by `Export HTML` reference KaTeX and highlight.js styles via relative paths `vendor/katex.min.css` and `vendor/highlight-github.min.css`. If you move an exported HTML file elsewhere, place it in a folder that sits next to `vendor/`; for a completely self-contained document you can share anywhere, use `Print / Save PDF`.

2. **Where is my data stored? Does it sync across browsers?**
   All state lives in the current browser's `localStorage`, isolated by origin: opening via `file://` and serving via `http://localhost` do **not** share storage, nor do different browsers. **Clearing browser site data wipes saved state**, so export important documents and notes regularly.

3. **No sound from `Listen`, or only English voices available?**
   `Listen` uses the operating system's built-in speech synthesis voices through the Web Speech API and works fully offline. Available voices depend on the TTS language packs installed on your OS (e.g., Microsoft voices on Windows). Open the gear menu next to `Listen` and pick a voice matching your document's language in `Voice`.

4. **Will reminders spam me after my computer wakes from sleep?**
   No. Reminders are deduplicated by fixed time-slot keys (`slotKey`), so each scheduled slot produces at most 1 pending card and missed slots never pile up into dozens of duplicates. You can also uncheck `Water Break` or `Eye Rest` in Reading Setup anytime to turn a reminder off.

5. **Why is the entry file named `app.html` instead of `index.html`?**
   The main entry is named `app.html` for clarity and works by double-clicking after cloning or extracting. If you enable GitHub Pages, you can use it online right away at `https://<username>.github.io/LocalEyeCareMarkdownPreviewer/app.html` (all dependencies are served from the same repo's `vendor/` folder). If you want `/` itself to open the app, simply copy `app.html` to `index.html`.

---

## Third-Party Dependencies

All third-party libraries are bundled locally in `vendor/` solely for offline local use, and remain copyrighted by their respective authors under their respective open-source licenses:

- [Tailwind CSS](https://tailwindcss.com/) — Utility-first CSS framework
- [Lucide](https://lucide.dev/) — Open-source icon library
- [marked](https://marked.js.org/) — Markdown parser and compiler
- [Mermaid](https://mermaid.js.org/) — Diagramming and charting tool
- [Highlight.js](https://highlightjs.org/) — Syntax highlighting
- [KaTeX](https://katex.org/) — Fast LaTeX math rendering
- Fonts: Inter, Lora, Atkinson Hyperlegible, JetBrains Mono (Google Fonts, SIL Open Font License) and KaTeX Fonts
