---
title: AI & Execution Harness
parent: Climate Curriculum
grand_parent: Tool Guides
nav_order: 5
---

# Climate Curriculum: Agent Skills & Build Harness

`climate-curriculum` combines a structured **Claude Code agent harness** (`CLAUDE.md` + project skills in `.claude/`) with a deterministic **offline build and layout harness** (`source/build.py`, `tools/check.py`, `tools/probe.js`) tailored for school Chromebooks.

---

## 1. Agent Harness (`CLAUDE.md` & `.claude/`)

- **Session handshake & precedence**: Every session reads `CLAUDE.md`, `planning/HANDOFF.md`, and `planning/PLAN.md`, and resolves conflicts in strict precedence order: (1) Patrick's live session instructions, (2) `LOCKED` text, (3) `planning/DECISIONS.md`, (4) `DRAFT` revision notes.
- **Project skills (`.claude/`)**: Encodes repeatable multi-step workflows — `cc-release-check` (build, static gate, layout probe, offline check, route, run sheet, voice diff) and `cc-slide-change` — while keeping `.claude/settings.local.json` gitignored.
- **Voice, consent & attribution guardrails**:
  - Prohibits filling bracketed placeholders or inventing Tribal/cultural content without Nation confirmation.
  - Enforces ATNI house style (no em dashes, capitalization rules, never calling Tribal Nations "stakeholders", plain words first).
  - Prohibits AI co-author lines, "Generated with" trailers, or AI attribution in commits; requires feature branches so Patrick reviews and pushes.

---

## 2. Deterministic Build & Layout Harness

| Component | Command / Script | Purpose |
| :--- | :--- | :--- |
| **Single-source build & check** | `python source/build.py [--check]` | Compiles `source/template.html` + `source/columbia_svg.json` into self-contained `docs/index.html` (never hand-edited); `--check` proves build parity. |
| **Print & handout builders** | `tools/print_pdf.py`, `tools/handout.py` | Generates printable PDFs and HTML handouts into `docs/downloads/` via headless Chrome and PyMuPDF. |
| **Static offline & style gate** | `tools/check.py` | Fails the build on any runtime network call (`fetch`, `XHR`, `WebSocket`, etc.), external CDN asset, missing local media, or house-style violation. |
| **Responsive & a11y probe** | `tools/probe.js` + `probe-summary.py` | Playwright layout probe verifying WCAG 2.2 AA, ≥44px tap targets, and responsive fit at `1920×1080`, `1366×768`, and `390px` (targeting 4× CPU-throttled Chromebooks). |

---

[AI & Execution Harnesses Roadmap](../topics/harness.md) | [Climate Curriculum](README.md) | [Back to pfGuides](../README.md)
