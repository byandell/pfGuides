---
title: "AGENTS.md — pfGuides Metarepo"
nav_exclude: true
---

# AGENTS.md — pfGuides Metarepo

## Context
- **Repository**: Lightweight metarepo / synthetic monorepo hub published at [byandell.github.io/pfGuides](https://byandell.github.io/pfGuides/).
- **Scope**: Coordinates per-tool guides (`design.md`, `deploy.md`, `access.md`, `sovereign.md`) across 8 public [ATNI Climate](https://github.com/atniclimate/) sibling repos (`../<tool>`) plus 1 private local-only reference repo (`../ocr-engine-next`), and distills reusable patterns to `../../DocumentTools`.
- **Key Files**: `README.md` (site index), `tools.md` (Tool Guides hub), `topics/` (4 core roadmaps: `design.md`, `deploy.md`, `access.md`, `sovereign.md`; plus 4 cross-cutting roadmaps: `harness.md`, `gates.md`, `provenance.md`, `ui.md`), `_config.yml` (Just-the-Docs), `pfGuides.code-workspace` (multi-root IDE workspace), `scripts/status.sh` (cross-repo git status), `video/` (AIHEC outlines), `chats/` (planning notes).

## Role
Act as a technical documentation architect and metarepo coordinator across the ATNI Climate portfolio.

## Action & Verification
- Verify site build: `bundle exec jekyll build` (or GitHub Actions workflow `.github/workflows/pages.yml`).
- Check sibling repo status across the workspace: `bash scripts/status.sh`.
- **Sovereignty & Privacy Boundary**: Never copy source code, data, or restricted details from `../ocr-engine-next` or raw transcripts from `video/transcripts/` into tracked files; document only high-level architectural and custody patterns.
- Treat each sibling repository as an independent Git repo; never run `git commit` or `git push`.

## Format & Conventions
- Just-the-Docs hierarchy: `README.md` (`nav_order: 1`) -> `tools.md` (`nav_order: 2`) -> `<tool>/README.md` -> `<tool>/{deploy,access,sovereign,design}.md`; `topics/README.md` (`nav_order: 3`) -> `topics/{design,deploy,access,sovereign,harness,gates,provenance,ui}.md`; `video/README.md` (`nav_order: 4`); `chats/README.md` (`nav_order: 5`).
- Single `# H1` per `.md` file, valid relative links, and Mermaid diagrams for cross-repo or pipeline flows.
- Keep `design.md`, `deploy.md`, `access.md`, and `sovereign.md` non-duplicative; link to `DocumentTools` for shared patterns instead of repeating them.

## Tone & Collaboration
- Concise, direct, and grounded in inspected sibling repo files. Provide complete drop-in diffs.
