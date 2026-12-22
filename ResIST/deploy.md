---
title: Deploy
parent: ResIST
grand_parent: Tool Guides
nav_order: 1
---

# Deploy ResIST

## Prompt

Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) as a guide, explain concisely how this repo gets deployed. <https://atniclimate.github.io/ResIST/>. Avoid duplication of content. Use mermaid for any flowchart.

## Response

Relative to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), **ResIST** (`https://atniclimate.github.io/ResIST/`) is a **Local Python Export → `gh-pages` Branch + In-Browser SQLite-WASM** variation: it combines Pattern B's local Python build and Pattern C's TSDF T0 boundary enforcement with an opt-in Pattern D external Worker lookup, while using **no GitHub Actions** and keeping **all corpus bytes off `main`**.

### Deployment Flow

```mermaid
flowchart TD
  subgraph Local["1. Local Workstation (main + gitignored datapool/)"]
    UI["Static UI source (pages/)\nVanilla ES modules, CSS, fonts,\nvendored SQLite-WASM, issues.json"]
    Pool["Local Data Pool (RESIST_DATA_DIR)\ndb/resolutions.db + docs/resolutions/ manifests"]
    Build["scripts/build_pages.py (offline via netguard)\n• Verifies T0-only, non-quarantined, ATNI manifest\n• Rebuilds fresh ALLOW-listed DB + FTS5 + cite spans\n• Masks contact details & checks for leaks\n• Writes build.json (db_sha256), capabilities.json, .nojekyll"]
    Stage["RESIST_DATA_DIR/exchange/pages/\n(locked, journaled promotion)"]
    Preview["Local Preview\n• scripts/serve_pages.py (static face)\n• uvicorn src.main:app /app/ (local face)"]

    UI --> Build
    Pool --> Build
    Build --> Stage
    Stage --> Preview
  end

  subgraph Publish["2. Manual Publish to GitHub Pages"]
    GHPages["origin/gh-pages branch\nDeliberate operator push of exchange/pages/\n(no .github/workflows/)"]
    CDN["GitHub Pages CDN\nhttps://atniclimate.github.io/ResIST/"]
    GHPages --> CDN
  end

  subgraph Client["3. Visitor Browser (Serverless Runtime)"]
    Browser["pages/db.js + SQLite-WASM (FTS5)\n• Fetches resolutions.db & verifies db_sha256\n• Deserializes read-only DB in memory\n• Search, research, drafting & DOCX export stay local"]
    Worker["Policy Sentinel Cloudflare Worker\n(opt-in click only; citation terms only,\ndraft never sent)"]
    Browser -.->|explicit user click| Worker
  end

  Stage -->|deliberate operator publish| GHPages
  CDN --> Browser
```

### How ResIST Differs from the Guide's Existing Patterns

1. **Strict Separation of Code (`main`) and Published Corpus (`gh-pages`)**
   - `main` tracks only Python code and the zero-build frontend in [pages/](https://github.com/atniclimate/ResIST/blob/main/pages/index.html). Corpus data stays in the gitignored `datapool/` ([datapool/README.md](https://github.com/atniclimate/ResIST/blob/main/datapool/README.md), [.gitignore](https://github.com/atniclimate/ResIST/blob/main/.gitignore)), enforced by [scripts/hooks/pre-commit](https://github.com/atniclimate/ResIST/blob/main/scripts/hooks/pre-commit) (which blocks `.db`/`.sqlite*` files and contact details).
   - Because there are no `.github/workflows/` runners, GitHub never sees the raw pool. Publishing `RESIST_DATA_DIR/exchange/pages/` to the `gh-pages` branch is a deliberate, manual operator step.

2. **Offline Allow-List Database Export & Governance Gate**
   - [scripts/build_pages.py](https://github.com/atniclimate/ResIST/blob/main/scripts/build_pages.py) runs offline (`netguard.install()`) against a consistent SQLite snapshot and refuses to build if any record is non-T0, quarantined, unlisted in the ATNI manifest, orphaned, or linked to edges above T0.
   - Instead of filtering a copy of the pool database, it constructs a fresh `resolutions.db` from an explicit `ALLOW` schema (`resolution`, `statement`, `citation`, `sponsor`), excludes copies/drafts (finals only), masks emails/phone numbers, rebuilds `resolution_fts` (FTS5) and anchored `cite` spans, and writes `build.json` (with `db_sha256`), `capabilities.json` (`face: "static"`), and `.nojekyll`.

3. **Dual-Face Local Verification Before Publishing**
   - The same [pages/](https://github.com/atniclimate/ResIST/blob/main/pages/index.html) UI runs locally in two modes, both validating `exchange/pages/` against current pool policy via [export_files.py](https://github.com/atniclimate/ResIST/blob/main/resist/web/export_files.py):
     - [scripts/serve_pages.py](https://github.com/atniclimate/ResIST/blob/main/scripts/serve_pages.py) (`127.0.0.1:8765`) previews the static site.
     - [resist/web/pages.py](https://github.com/atniclimate/ResIST/blob/main/resist/web/pages.py) (`127.0.0.1:8000/app/`) mounts it inside FastAPI with `face: "local"` (enabling local reports and strict `connect-src 'self'` CSP).

4. **Zero-Egress Page Load + Opt-In Edge Lookup**
   - `@sqlite.org/sqlite-wasm` is vendored under `pages/vendor/sqlite-wasm/`. On load, [pages/db.js](https://github.com/atniclimate/ResIST/blob/main/pages/db.js) verifies `resolutions.db` against `build.json`'s `db_sha256` with Web Crypto and runs all FTS5 queries, drafting, and `.docx` generation in memory.
   - Only when a user explicitly clicks a lookup in the static face does [pages/sentinel.js](https://github.com/atniclimate/ResIST/blob/main/pages/sentinel.js) query ATNI Climate's public Policy Sentinel Cloudflare Worker (`https://policy-sentinel-demo.atniclimate.workers.dev`) with normalized citation terms.

### Matrix Entry (for `DocumentTools/github/serverless.md`)

| Dimension | ResIST (Local Python + `gh-pages` + SQLite-WASM) |
| :--- | :--- |
| **Primary Purpose** | Public ATNI resolution archive with in-browser FTS5 search, research collection, and DOCX drafting |
| **Source Directory** | `pages/` (vanilla ES modules + vendored SQLite-WASM) + local gitignored `datapool/` |
| **Build Toolchain** | Python 3.11 (`scripts/build_pages.py`) |
| **Build Environment** | Local workstation (offline via `netguard`) |
| **Publishing Target** | `RESIST_DATA_DIR/exchange/pages/` → `gh-pages` branch |
| **Deployment Method** | Native GitHub Pages (`gh-pages` branch, manual push; no GitHub Actions) |
| **Jekyll Bypass** | Generated `.nojekyll` at `gh-pages` root |
| **Quality & Security Gates** | `build_pages.py` T0/manifest/allow-list/contact-mask gates + `pre-commit` hook + runtime `db_sha256` verification |
| **Data & API Architecture** | In-browser SQLite-WASM (`resolutions.db` + FTS5) + opt-in Policy Sentinel Cloudflare Worker lookup |
| **Post-Deploy Audit** | Local preview (`serve_pages.py`) + client-side SHA-256 check (`pages/db.js`) |
