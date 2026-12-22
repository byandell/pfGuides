---
title: Deploy
parent: Climate Action Taskforce
grand_parent: Tool Guides
nav_order: 1
---

# Deploy the MVP of the Climate Action Taskforce Website

## Prompt

Using Document Tools: Deploy a Serverless Interactive Website as a guide, explain concisely how this repo gets deployed. <https://atniclimate.github.io/[tool]/>. Avoid duplication of content. Use mermaid for any flowchart.

## Response

This repository deploys **Climate Action Task Force** to `https://atniclimate.github.io/climate-action-taskforce/` as a buildless static web presentation using an **isolated `site/` root + local Python generation + GitHub Actions Pages deployment** (combining **Pattern A+**, **Pattern B**, and **Pattern C** from [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), with validation gates run locally rather than in CI).

## Deployment Flow

```mermaid
flowchart LR
    subgraph Local["1. Local Authoring & Verification"]
        Scripts["Python data/report scripts\n(scripts/prepare_*.py, build_reports.py)"]
        Site["Buildless site/ artifact\n(index.html, ES modules, CSS,\nfrozen JSON, PDFs/CSVs, .nojekyll)"]
        Gates["Local quality & boundary gates\n(scripts/validate_public.py,\ntests/*.py, tests/*.test.js, *.mjs)"]
        Scripts --> Site
        Site --> Gates
    end

    subgraph GitHub["2. GitHub Actions (.github/workflows/pages.yml)"]
        Trigger["Push to main touching\nsite/** or pages.yml\n(or workflow_dispatch)"]
        Deploy["checkout -> configure-pages\n-> upload-pages-artifact (path: site)\n-> deploy-pages (OIDC)"]
        Trigger --> Deploy
    end

    subgraph Browser["3. Visitor Browser"]
        Pages["GitHub Pages CDN\nhttps://atniclimate.github.io/climate-action-taskforce/\n(participant & ?mode=presenter views)"]
    end

    Gates -->|"git push main"| Trigger
    Deploy --> Pages
```

## Repo-Specific Details

- **No Cloud Build Step (Buildless `site/`):** All runtime code in [site/index.html](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/index.html) is vanilla HTML, CSS, and ES modules (`app.js`, `chapters/`, `components/`) using relative paths for the `/climate-action-taskforce/` subpath, Google Fonts with self-hosted fallbacks (`site/assets/fonts/`), and [site/.nojekyll](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/.nojekyll). No Node bundler or backend API runs in CI or the browser; all datasets in `site/data/` and reports in `site/literature/` are pre-generated and frozen.
- **Offline Data & Report Pipeline:** Maintainers regenerate public JSON and PDF/HTML/CSV deliverables locally via `scripts/` (e.g., [prepare_risk_data.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/prepare_risk_data.py), [merge_plan_discovery.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/merge_plan_discovery.py), [build_reports.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/build_reports.py)), as documented in [README.md](https://github.com/atniclimate/climate-action-taskforce/blob/main/README.md#L53-L71).
- **Local Boundary & Quality Gates:**
  - [.gitignore](https://github.com/atniclimate/climate-action-taskforce/blob/main/.gitignore) keeps private working files (`work/`, `docs/discovery/`, original PowerPoint/PDF/DOCX sources, and local handoffs) out of Git.
  - [scripts/validate_public.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/validate_public.py) checks `site/` locally for allowed extensions, leaked local paths or credentials, broken/escaping relative links, PDF integrity, and 575-Nation data completeness.
  - `tests/` provides local Python, Node, and headless-browser layout checks (e.g., [presenter-fit.mjs](https://github.com/atniclimate/climate-action-taskforce/blob/main/tests/presenter-fit.mjs)).
  - Local preview requires a static HTTP server (`python -m http.server 8765 --bind 127.0.0.1 --directory site`) because ES modules and JSON fetches do not load reliably over `file://`.
- **Isolated Pages Publisher:** [.github/workflows/pages.yml](https://github.com/atniclimate/climate-action-taskforce/blob/main/.github/workflows/pages.yml) runs only on `main` pushes touching `site/**` or `pages.yml` (plus `workflow_dispatch`), uploading **only `path: site`** via `actions/upload-pages-artifact@v3` and `actions/deploy-pages@v4`. Root workspace files (`AGENTS.md`, `docs/`, `data/`, `scripts/`, `.github/`) are never published and return `404` on the live site (per [docs/STATUS.md](https://github.com/atniclimate/climate-action-taskforce/blob/main/docs/STATUS.md#L3-L16)).

## Fit in the Document Tools Matrix

| Dimension | `climate-action-taskforce` |
| :--- | :--- |
| **Closest Pattern** | Pattern A+ (`site/` direct Actions deploy) + Pattern B/C (local Python generators & `validate_public.py` boundary gate) |
| **Build Toolchain / Env** | Python 3 scripts (data, ReportLab PDFs, QR assets) run locally; zero frontend bundler |
| **Publishing Target** | Tracked `site/` with `site/.nojekyll` |
| **Deployment Method** | GitHub Actions ([pages.yml](https://github.com/atniclimate/climate-action-taskforce/blob/main/.github/workflows/pages.yml), `path: site`, OIDC) |
| **Quality & Security Gates** | Local only: [.gitignore](https://github.com/atniclimate/climate-action-taskforce/blob/main/.gitignore), [validate_public.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/validate_public.py), `tests/` (not wired into CI) |
| **Data & Client State** | Frozen static JSON + PDF/HTML/CSV reports; participant notes stored locally in browser only |
