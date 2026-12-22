---
title: Data Access
parent: Climate Curriculum
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

**Short answer: it intentionally does not fetch live data over the web at runtime.**

In the taxonomy from [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), `climate-curriculum` implements **Pattern B: Local Python Generation with Deterministic Quality Gates**. Whereas the baseline `dynamic-drought-module` streams `.pmtiles` and queries live public REST APIs (USGS, NIFC, NOAA) from the browser—and `policy-sentinel` uses a Cloudflare Worker edge proxy for gated APIs—this repository embeds all required data at build time so the workshop runs 100% offline.

### How Data Reaches the Browser

1. **Build-Time Inlining (Python Generator)**
   Running `python source/build.py` reads `source/template.html` and inlines the Natural Earth 1:10m Columbia Basin map geometry from `source/columbia_svg.json` into the `__MAP__` placeholder (`source/template.html`), outputting a single self-contained `docs/index.html`. Teaching models (cloud/orographic physics, CMIP6 SSP2-4.5 / SSP3-7.0 river futures, and species profiles) are stored directly as inline JavaScript data structures.
2. **Static Hosting with Local-Only Assets**
   GitHub Pages serves the tracked `docs/` directory directly (`main:/docs`) with `docs/.nojekyll` bypassing Jekyll processing. All photos (`docs/img/`), subset web fonts (`docs/fonts/`), and downloads (`docs/downloads/`) are vendored into the repo and loaded via relative paths—no external CDNs.
3. **Browser-Only State (Zero Outbound Data)**
   Student notes and inputs stay strictly in the visitor's browser via `localStorage` wrapped in `try/catch` (`source/template.html`). There is no backend, no analytics, and no network transmission of student data.
4. **Live Web Data via Optional Outbound Links Only**
   When an internet connection is available, specific slides offer plain `<a href="..." target="_blank">` links out to live tools—such as `earth.nullschool.net`, the ATNI Dynamic Drought Module, the Tribal Climate Change Guide, and CRITFC (`source/template.html`)—rather than fetching their data into the page.
5. **Enforced by a Local Static Gate**
   `tools/check.py` programmatically enforces this boundary before commit: it fails (exit code 1) if `docs/index.html` contains any runtime network call (`fetch()`, `XMLHttpRequest`, `sendBeacon`, `WebSocket`, `EventSource`) or any external `http(s)://` `src`, `<link>`, `url()`, or `@import`, while allowing standard `<a href="...">` links.

### Why This Architecture

As highlighted in [serverless.html](https://byandell.github.io/DocumentTools/github/pages/serverless/), pairing a local Python build with native `main:/docs` hosting delivers zero-maintenance web publishing while guaranteeing offline resilience for school Chromebooks in low-connectivity classrooms and preserving Tribal data sovereignty (local `library/` and `private/` folders remain git-ignored, and classroom input never leaves the browser).
