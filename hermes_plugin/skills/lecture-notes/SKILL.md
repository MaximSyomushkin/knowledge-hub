---
name: lecture-notes
description: Write Obsidian lecture pages (LectureN_notes.md) and tutorial pages (TutorialN_explained.md) in the user's vault following the step-card layout, with cropped PDF excerpts and SVG figures.
---

# Lecture Notes Skill

Always read the live style guide first before writing or editing any lecture or tutorial page:
- Style guide: `/vault/readwrite/Obsidian/Lecture Notes Style Guide.md` (if present)
- When an existing step-card lecture or tutorial page exists in the vault, follow its conventions as reference.

## Discord PDF Uploads
When the user drops a bare lecture or tutorial PDF (after `/browse` or directly in chat with no extra instructions), file it into `<Course>/Lecture N/` or `<Course>/Tutorials/Tutorial N/` and write `LectureN_notes.md` or `TutorialN_explained.md` directly following this skill. Never write or edit the auto-generated `Lecture N.md` or `<Course>.md` hub files yourself.

## Lecture Pages (`lecture-cards`)
1. **Front matter:** `cssclasses: [lecture, lecture-cards]`. Match `topic:` word-for-word to `Lecture N.md` (or the lecture PDF title).
2. **No deprecated sections:** Never write legacy `_study`/`_visual`/`_practical` sheets, and never include practice questions, mixed practice, worked-example boxes, fill-in-the-gaps, "Your turn", trap/warning callouts, "How to read this page" keys, `## Full slides`, or `## My Notes`.
3. **Top-to-bottom structure:**
   - Title (`# Lecture N: <short topic>`) + navigation breadcrumb (`↑ [[course]] · ← [[prev]] · [[next]] → · [[this folder/LectureN_mynotes|My notes]]`, omitting `←` on Lecture 1 and `→` on the last lecture).
   - `> [!abstract]` (2–3 plain sentences) + `**How it fits:**` + Mermaid `flowchart LR` topic map (no `%%{init}%%` line) using muted section tones (`s1`–`s6`) + italic caption *Each section keeps its colour all the way down the page.*
   - `## Before you start`: `> [!definition]` recap cards.
   - `## 1. …` to `## K. …`: each section starts with `[!definition|sK]` or `[!theorem|sK]` (slide wording word-for-word), then `[!section|sK]` > `[!notes]` containing:
     - `[!terms|sK]` Terms strip (`**term** → symbol → meaning`), plus `<div class="legend">…</div>` in Section 1 only. Concrete examples must name the mathematical/technical terms first, before describing the situation.
     - `[!card|sK]` numbered `K.1`, `K.2`, …: SVG figure, **bold amber key line**, 2–5 sentences of plain explanation, `> [!panel] On the slide` with cropped PNG excerpt, and folded `> [!deeper]- Go deeper`.
     - Proof steps use `[!card|sK step]` with folded `> [!question]- Why does this follow?`. Place one tagged figure for the whole proof on the card before the steps; a step only gets its own picture if it shows something new.
     - Anything not on the slides is marked `(mine)` in the card title and has no `[!panel]`.
   - `## Cheat sheet`: a single SVG (`<Course>/_figures/LectureN/cheatsheet.svg`) with one row per section and section-tone markers.

## Tutorial Sheets (`tutorial-cards`)
Tutorials live in `<Course>/Tutorials/Tutorial N/`: `TutorialN.pdf` (questions), `TutorialN_solutions.pdf` (official solutions), and `TutorialN_explained.md`, with assets in `<Course>/_slides/TutorialN/*.png` and `<Course>/_figures/TutorialN/*.svg`.

**Zero spoilers on load:** Never reveal the method or theorem names before the student attempts the question, and fold every worked step (`-`).

1. **Front matter:** `course`, `tutorial: N`, `topic`, `type: tutorial`, `lectures: [..]`, `cssclasses: [lecture, lecture-cards, tutorial-cards]`, `source:` linking `TutorialN_solutions.pdf`, and `tags`.
2. **Header:** `# Tutorial N: <Topic>`, one breadcrumb line (`↑ Course · ← Tutorial N-1 · Tutorial N+1 → · Uses L… · TutorialN.pdf` — link lecture numbers only, do not name the theorems), and a short `> [!abstract]` telling the student to try cold first. No Toolkit table.
3. **One `## K. <Short title>` per question** (no `Q` prefix or HTML tags in the heading; put exam year/marks in the panel title), using section tone `sK`:
   - **Problem card (`> [!card|sK problem]`):** clean typed statement + side panel `> > [!panel] On TutorialN.pdf` (prompt crop PNG) + nested footer `> > [!plan] Try first · sub-goals` holding a plain bullet list of spoiler-free sub-goals.
   - **Help & Check dock (`> [!dock|sK]`):** three folded `> > [!hint]-` callouts (leave a blank `>` line between nested callouts) progressing strictly from *Concept check* (with lecture link) → *Method* → *First line*, followed by `> > [!check]- Check your answer` (verdict/final answer only).
   - **Worked steps (`> [!card|sK step]- **K.1** …`, all folded by default):** one card per sub-goal on the step rail, with SVG figure where helpful, bold amber key line, concise explanation, optional `> > [!marks] Full marks` bar, and folded `> > [!question]- Why?` self-explanation prompts.
   - **Official solution (`> [!official]- Official solution (TutorialN_solutions.pdf)`):** cropped official solution PNG, with a `> > [!erratum]` callout directly above it whenever the official PDF has typos or gaps (flag the typo count in the fold title).
4. **End of page — `## Pattern map`:** a single plain Markdown table `| # | Cue | First move | Lecture |`. No separate Toolkit, Formulas Used, or Cheat Sheet sections.

## Three Colour Layers
- **Section tones (`s1`–`s6`):** muted backgrounds/rules only. Topic-map Mermaid light fills/strokes:
  - `s1`: `fill:#e9dcb4,stroke:#b8a265,color:#12171a` (marker `#a89c78`)
  - `s2`: `fill:#dde0c2,stroke:#8d9468,color:#12171a` (marker `#959b78`)
  - `s3`: `fill:#ebcfc4,stroke:#b57e6a,color:#12171a` (marker `#ad8873`)
  - `s4`: `fill:#d3dae6,stroke:#7f8ba3,color:#12171a` (marker `#8693ab`)
  - `s5`: `fill:#e6d4da,stroke:#a98f98,color:#12171a` (marker `#a98f98`)
  - `s6`: `fill:#dedad0,stroke:#a39e92,color:#12171a` (marker `#a39e92`)
- **Concept colours (`c1`–`c6`):** pick up to 6 key terms per page (`<span class="c1">…</span>` .. `c6`). Matching SVG strokes/fills:
  - `c1` blue `#1a5fc8`, `c2` purple `#8a35c0`, `c3` indigo `#4a44c8`, `c4` teal `#0a7587`, `c5` pink `#be2d7a`, `c6` brown `#7a4e2d`.
- **Status colours:** green ✓ `#17702f`, red ✗ `#c0281f`, amber `#b47a00`. Neutral grey `#6b7b82`, ink `#12171a`. Never use red, green, or amber for a concept or a section.

## Sandbox PDF Tool Check & Cropping (`pymupdf` + `PIL`)
The sandbox ships with `PIL` and `uv`/`pip`, but `pymupdf` may not be preinstalled. Check and install it in the sandbox before extracting or cropping — do not fall back to text-only extraction or skip PDF crops:

```bash
python3 -c "import pymupdf" 2>/dev/null || uv pip install --system -q pymupdf || pip install -q pymupdf
```

Save crops to `/vault/readwrite/<year>/<Course>/_slides/LectureN/<name>.png` (or `TutorialN/<name>.png`) and embed with full vault paths `![[ReadWrite/<year>/<Course>/_slides/LectureN/<name>.png]]`.

```python
import pymupdf
from PIL import Image, ImageDraw

doc = pymupdf.open("/vault/readwrite/.../LectureN.pdf")
page = doc[page_idx]
clip = pymupdf.Rect(x0, y0, x1, y1)  # PDF points
dpi = 220
pix = page.get_pixmap(clip=clip, dpi=dpi)
img = Image.frombytes("RGB", [pix.width, pix.height], pix.samples).convert("RGBA")
overlay = Image.new("RGBA", img.size, (0, 0, 0, 0))
draw = ImageDraw.Draw(overlay)
scale = dpi / 72.0

# Highlight key line in translucent amber: (242, 184, 75, 75)
# Box key term in its concept colour (e.g. c1 blue (26, 95, 200, 220), width=3)
# Convert PDF rect r to crop pixels: ((r.x0 - clip.x0)*scale, (r.y0 - clip.y0)*scale, ...)
out = Image.alpha_composite(img, overlay).convert("RGB")
out.save("/vault/readwrite/.../_slides/LectureN/e1_def.png")
```

## SVG Figures
Save figures to `/vault/readwrite/<year>/<Course>/_figures/LectureN/*.svg` (or `TutorialN/*.svg`).
- `viewBox` 560–700 wide, transparent background, text >= 15px, no overlapping labels.
- Draw the lecture's own examples as figures (and pair tables with pictures).
- Check every claim and symbol against the PDF before finishing.
