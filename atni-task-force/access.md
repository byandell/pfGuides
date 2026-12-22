---
title: Data Access
parent: ATNI Task Force
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

In the [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) guide, this repository exemplifies **Pattern C: Gated Isolated Root**. Its core design separates **web data harvesting** (done locally in Python) from **web delivery** (static files served from GitHub Pages with **zero external runtime API calls**).

```mermaid
flowchart LR
    Web["External Public Web & APIs<br/>(Grants.gov, EIA, SEC, Fed. Register, etc.)"]
    Local["Maintainer Workstation<br/>• Python scripts (urllib.request)<br/>• Local env keys (never committed)<br/>• rebuild_all.py -> site/"]
    CI["GitHub Actions (pages.yml)<br/>• validate_public.py (T0/T1 gate)<br/>• Uploads only site/ (.nojekyll)"]
    Browser["Visitor Browser<br/>• Reads inlined JSON & static HTML<br/>• Same-origin fetch() only for<br/>  library.json & whats-new.json<br/>• Zero external runtime calls"]

    Web -->|build-time pull| Local
    Local -->|commit site/| CI
    CI -->|GitHub Pages CDN| Browser
```

### 1. Build-Time Web Access (Maintainer Workstation)

All external web requests happen **offline/locally** via Python standard-library (`urllib.request`) scripts before anything reaches GitHub Pages:

* **Keyless public APIs & URL checks**: `grants_gov_live.py` (Grants.gov), `policy_watch.py` (Federal Register, Grants.gov, WA Legislature, reginfo.gov), `sec_financials.py` (`data.sec.gov`), and `merge_library.py` / `intake_pull.py` (verifying public source URLs).
* **API-keyed sources stay local**: `eia_outlook.py` (`EIA_API_KEY`) and optional screening scripts (`energy_potential.py`, `jev_release_screen.py`) read keys from local environment variables and write raw/working outputs to gitignored `work/` or `planning-T1/`. As noted in `serverless.html`, this avoids exposing secrets in client JavaScript (and avoids needing a Cloudflare Worker edge proxy as in Pattern D, `policy-sentinel`).
* **Pouring into `site/`**: `rebuild_all.py` compiles verified **T0 (Open/Public)** figures, tables, inline JSON, and static datasets into `site/` and `site/data/`.

### 2. CI Boundary Gate & Isolated Deployment

On push to `main`, `pages.yml` runs `scripts/validate_public.py` to enforce the `DATA-TIERS.md` boundary—blocking any T1 leaks, credentials, external scripts/fonts, or broken schemas—then deploys **only `site/`** (with `include-hidden-files: true` to preserve `site/.nojekyll`) to GitHub Pages.

### 3. Visitor Browser (Static & Same-Origin Only)

Unlike the `serverless.html` baseline (`dynamic-drought-module`), where the browser streams vector tiles and queries live USGS/NIFC endpoints directly, this site makes **no external network requests at runtime**:

* **Inlined data (no `fetch`)**: Most interactive pages—`energy-potential.js`, `energy-funding.js`, `policy-watch.js`, `resource-model.js`, and the workbench plates—read static HTML and embedded `<script type="application/json">` blocks already baked into each page.
* **Only two runtime `fetch()` calls**: `library.js` (lines 115 and 418) fetches same-origin static files (`data/library.json` and `data/whats-new.json`) directly from the GitHub Pages CDN.
* **Self-contained & privacy-preserving**: Fonts, CSS, and JS are all self-hosted in `site/assets/`; external `https://` URLs exist solely as reader-clickable citations validated by `util.js` and `validate_public.py`.
