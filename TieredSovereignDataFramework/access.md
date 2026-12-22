---
title: Data Access
parent: Tiered Sovereign Data Framework
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

### The Short Story

**This repository does not fetch external data at runtime.** Instead, it follows **Pattern A: Zero-Build Direct Static Authoring** from the [Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) guide—serving all interactive content as static, embedded JavaScript objects directly from GitHub Pages (`main:/docs`) with no backend, no build step, and no API calls.

---

### How Data Moves to the Browser

1. **Embedded static data, rendered client-side**
   - All structured content powering the interactive site is hardcoded directly in `docs/app.js`:
     - Four-tier definitions (`TIERS`)
     - Hover/tap glossary (`GLOSSARY`)
     - Evidence claims and Federal/Washington policy accordions (`CLAIMS_1`, `CLAIMS_2`, `POLICY_FEDERAL`, `POLICY_WA`)
     - Five-step classification decision tree (`DEC_TREE`, `DEC_VERDICTS`)
   - On `DOMContentLoaded`, `docs/app.js` renders the concentric SVG basin diagram, glossary, evidence cards, and decision tool directly into `docs/index.html` with zero `fetch()` or `XMLHttpRequest` calls.

2. **Direct static delivery via GitHub Pages (Pattern A)**
   - Per Section 7 of [serverless.html](https://byandell.github.io/DocumentTools/github/pages/serverless/#pattern-a-zero-build-direct-static-authoring-tieredsovereigndataframework), GitHub Pages serves `docs/` (`index.html`, `styles.css`, `app.js`) directly from `main` without GitHub Actions, bundlers, or edge workers.
   - Authoritative Markdown documents (`standard/TSDF-Standard-v0.9.8.md`, `standard/tier-decision-guide.md`, and `literature/*.md`) are not fetched by the web app; they are linked out to GitHub as standard hyperlinks.

3. **The only outbound web requests**
   - **Google Fonts**: `docs/index.html` loads `League Spartan`, `Lexend`, and `Spline Sans Mono` from `fonts.googleapis.com` / `fonts.gstatic.com`. (Even the favicon and decorative contour line in `docs/styles.css` are inlined `data:image/svg+xml` URIs.)
   - **User-clicked links**: External references (DOIs, IEEE 2890-2025, Washington RCWs, federal policy links, and GitHub source files) are plain `<a>` links navigated by the user, never fetched programmatically.

---

### Where It Sits in the Serverless Portfolio

In the [Comparative Architecture Matrix](https://byandell.github.io/DocumentTools/github/pages/serverless/#comparative-architecture-matrix), this repo represents the lightest end of the serverless spectrum:

| Architecture | Example Repo | Web Data Access |
| :--- | :--- | :--- |
| **Pattern A (Zero-Build)** | **`TieredSovereignDataFramework`** | **Embedded static objects in `docs/app.js` + client-side DOM rendering** |
| Pattern B (Local Python) | `climate-curriculum` | Pre-compiled inlined SVG + browser `localStorage` (100% offline) |
| Pattern C (Gated Root) | `atni-task-force` | Python-built JSON/HTML/PDFs in `site/` + CI leak gate (`validate_public.py`) |
| Baseline (Cloud CI/CD) | `dynamic-drought-module` | Direct public API calls + HTTP `Range`-streamed PMTiles |
| Pattern D (Edge Proxy) | `policy-sentinel` | Cloudflare Worker edge proxy injecting private API keys & handling CORS |
