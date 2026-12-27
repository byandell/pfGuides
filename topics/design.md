---
title: Repository Design
parent: Topics
nav_order: 1
---

# Repository Design Roadmap

Portfolio-wide summary of repository archetypes, folder boundaries, and AI metadata across all nine ATNI Climate tools, synthesized from `<tool>/design.md`. For generalized archetype definitions and metarepo mechanics, see [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design/), [Design a Metarepo](https://byandell.github.io/DocumentTools/github/design/metarepo/), and [Add Multi-Folder Workspaces](https://byandell.github.io/DocumentTools/github/design/workspace/).

- [Portfolio Archetype Matrix](#portfolio-archetype-matrix)
- [Boundary & Isolation Patterns](#boundary--isolation-patterns)
- [AI Metadata & Cross-Repo Fit](#ai-metadata--cross-repo-fit)
- [Roadmap & Convergence Notes](#roadmap--convergence-notes)

---

## Portfolio Archetype Matrix

| Tool | Archetype | Publish Root | Key Local Exclusions (`.gitignore`) | AI & Contributor Metadata | Guide |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **Tiered Sovereign Data Framework** | Documentation / Static Spec | `docs/` (`main`) | None needed (zero-build) | `CHANGELOG.md`, `CITATION.cff` | [design](../TieredSovereignDataFramework/design.md) |
| **TERRA** | Zero-Build Portfolio Hub | `site/` (Actions) | Root `/*` allowlist (keeps local notes & agent configs out) | Workspace-local only | [design](../TERRA/design.md) |
| **Climate Curriculum** | Hybrid (Python Generator + Static) | `docs/` (`main`) | `library/`, `private/`, `.claude/settings.local.json` | `CLAUDE.md`, `.claude/` | [design](../climate-curriculum/design.md) |
| **ATNI Task Force** | Hybrid (Python Harvest + Static) | `site/` (Actions) | `/planning-T1/`, `/files-unsorted/`, `/work/` | `CLAUDE.md`, `DATA-TIERS.md` | [design](../atni-task-force/design.md) |
| **Climate Action Taskforce** | Hybrid (Python Reports + Static) | `site/` (Actions) | `/work/`, `/.local/`, `/.cache/`, source `.pptx` | `AGENTS.md` | [design](../climate-action-taskforce/design.md) |
| **ResIST** | Hybrid (Python + SQLite-WASM) | `gh-pages` branch | `datapool/`, `.venv`, local raw data | `resist.toml.example`, `NOTICE` | [design](../ResIST/design.md) |
| **Dynamic Drought Module** | Serverless Web App (TS/Vite) | Ephemeral `dist/` (CI) | `.env*`, `.dev.vars`, `/secrets/`, `/private/` | `llms.txt`, `DEVELOPER.md`, `CITATION.cff` | [design](../dynamic-drought-module/design.md) |
| **Policy Sentinel** | Hybrid (Preact SPA + Worker) | `docs/` + `worker/` | `.wrangler/`, `dist/`, `.env*`, test reports | `config/`, `schemas/`, `reference/` | [design](../policy-sentinel/design.md) |
| **OCR Engine Next** *(private)* | Local-Only Native Rust Workspace | None (local CLI) | `/target/`, `/bin/`, `/parity/`, `/testdata/local/` | `DEVELOPER.md`, `SECURITY.md`, `deny.toml` | [design](../ocr-engine-next/design.md) |

---

## Boundary & Isolation Patterns

Across the portfolio, folder layout is driven primarily by **keeping build artifacts, local drafts, and sensitive inputs out of public surfaces**:

1. **Direct static `/docs` (`TieredSovereignDataFramework`, `climate-curriculum`, `policy-sentinel`)**: Keeps a tracked `docs/` directory served natively by GitHub Pages while excluding raw/private authoring directories (`library/`, `private/`, `.wrangler/`).
2. **Isolated `site/` root (`TERRA`, `atni-task-force`, `climate-action-taskforce`)**: Separates all published files into `site/` (with `site/.nojekyll`) and uses GitHub Actions (`path: site`) so root scripts, tests, and local planning folders are never served. `TERRA` goes furthest with a root `/*` `.gitignore` allowlist.
3. **Branch-separated archive (`ResIST`)**: Keeps `main` strictly for Python/UI source code and exports compiled, checksum-verified SQLite-WASM archives to `gh-pages` offline.
4. **Ephemeral CI output (`dynamic-drought-module`)**: Keeps `dist/` completely out of Git; CI builds, gates, and publishes on push to `main`.
5. **Strict local-only workspace (`ocr-engine-next`)**: Multi-crate Rust workspace (`crates/`) with synthetic-only committed fixtures (`testdata/`) and read-only CI (`permissions: contents: read`).

---

## AI Metadata & Cross-Repo Fit

The portfolio illustrates why a **lightweight synthetic monorepo** (`pfGuides` + `pfGuides.code-workspace`) fits better than a single shared monorepo:

- **Independent ownership & visibility**: Eight public repos and one private local-only repo (`ocr-engine-next`) keep separate Git histories, licenses, and release cycles, while `TERRA` provides the visual portfolio umbrella and `TieredSovereignDataFramework` provides the shared governance standard.
- **Varied agent metadata in the wild**: Repos currently mix `AGENTS.md` (`climate-action-taskforce`, `pfGuides`), `CLAUDE.md` (`atni-task-force`, `climate-curriculum`), `llms.txt` (`dynamic-drought-module`), and workspace-local configs (`TERRA`).

---

## Roadmap & Convergence Notes

- **Standardize lightweight agent entry points**: Consider adding short `AGENTS.md` (or pointer files) to repos that currently rely only on `DEVELOPER.md` or `CLAUDE.md` so any AI assistant discovers build/gate commands uniformly.
- **Track TERRA umbrella expansion**: As the remaining [TERRA](../README.md#tribal-environmental-resilience-and-resource-analytics-terra-components) apps (`CAST`/`SHIELD`, `GeoBase`, `Land Use Analyzer`, `TCR Policy Scanner`, `Plan Assessor`, `Community Navigator`) mature into public repos, apply the same `<tool>/design.md` audit template and attach them to `pfGuides.code-workspace`.
- **Keep cross-repo status automated**: Use `bash scripts/status.sh` from `pfGuides` to monitor branch drift across sibling repos before refreshing guides.

---

[Topics](README.md) | [Deploy Roadmap](deploy.md) | [Back to pfGuides](../README.md)
