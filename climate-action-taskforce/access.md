---
title: Data Access
parent: Climate Action Taskforce
grand_parent: Tool Guides
nav_order: 2
---

# Access

## Prompt

How does this repo access data on the web? Refer to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) to provide a concise story.

## Response

Compared with the data-access patterns in [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), `climate-action-taskforce` makes **zero live external data API calls from the browser**. Instead, it uses **offline web harvesting** during local preparation and **same-origin static JSON loading (with SHA-256 shard verification)** at runtime — avoiding both live public-API coupling (Baseline `dynamic-drought-module`) and serverless edge proxies (Pattern D `policy-sentinel`).

```mermaid
flowchart LR
    subgraph Offline["Authoring Time (Local Workstation Only)"]
        Web["Public Web Sources\n(GovInfo, NASA GISTEMP, IPCC,\npublic plan discovery, cached scanner inputs)"]
        Prep["Local Python Scripts\n(fetch_context.py, prepare_*.py,\nmerge_plan_discovery.py)"]
        Work["git-ignored work/\n(raw downloads & SHA-256 receipts)"]
        Web -->|"offline fetch\n(recorded receipts)"| Prep
        Prep --> Work
    end

    subgraph Pages["GitHub Pages CDN (site/)"]
        JSON["Frozen JSON Datasets\n(site/data/*.json &\nsite/data/explorer/ shards)"]
        Reports["Static Downloads\n(site/literature/*.pdf, .html, .csv)"]
    end

    subgraph Client["Runtime (Visitor Browser)"]
        App["ES Modules (shared.js, catalog.js)\n• Same-origin relative fetch()\n• Byte-length + SHA-256 check\n• Lazy-loaded on viewport visibility"]
        Links["Outbound Links & QR Codes\n(user-clicked only: NOAA, FEMA,\nDDM, Policy Sentinel, TSDF)"]
    end

    Prep -->|"sanitized public projection"| JSON
    Prep --> Reports
    JSON -->|"same-origin HTTPS"| App
    Reports -->|"user download"| App
    App -.->|"optional Google Fonts\n(local .ttf fallback)"| Links
```

## The Concise Story

1. **Runtime: Same-Origin Frozen JSON Only (No External Data APIs)**
   - Every `fetch()` in `site/` targets relative URLs inside `site/data/` on GitHub Pages:
     - [site/chapters/shared.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/chapters/shared.js#L7) loads and caches core datasets (`risk.json`, `funding.json`, `plans.json`, `context.json`, `sources.json`, `opportunities.json`, `plan-update.json`, `qr-targets.json`).
     - [site/data/catalog.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/data/catalog.js) and [site/explorer.js](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/explorer.js) lazy-load `data/explorer/catalog.json` and individual data shards only when an explorer panel enters the viewport (`IntersectionObserver`), enforcing a strict path allowlist, a 15-second timeout, exact byte length, and **runtime `crypto.subtle.digest('SHA-256')` verification** (the same integrity pattern used by `policy-sentinel`'s static shards in the guide).
   - **No API keys or edge proxy needed:** Because no authenticated or CORS-restricted external APIs are queried at runtime, no Cloudflare Worker or backend is required.
   - **Minimal external runtime requests:** Only Google Fonts stylesheets in [site/index.html](https://github.com/atniclimate/climate-action-taskforce/blob/main/site/index.html#L9-L11) hit external hosts automatically (with self-hosted `.ttf` fallbacks in `site/assets/fonts/`). All citations, tool URLs (`policy-sentinel`, `dynamic-drought-module`, `TieredSovereignDataFramework`), and QR codes are strictly user-initiated outbound links.

2. **Authoring Time: Bounded Offline Web Access**
   - External web sources are fetched **once locally**, never by visitors or GitHub Actions:
     - [scripts/fetch_context.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/fetch_context.py) pulls three explicit public sources (`govinfo.gov` 2026 Federal Register Tribal roster, `data.giss.nasa.gov` GISTEMP CSV, `ipcc.ch` AR6 SPM PDF) into git-ignored `work/context/` with SHA-256 receipts.
     - Risk, cost, and funding datasets are extracted from pinned local scanner caches (`scripts/prepare_risk_data.py`), and public Tribal plan links come from a completed offline metadata sweep merged into `site/data/plans.json` by [scripts/merge_plan_discovery.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/merge_plan_discovery.py).
   - [scripts/validate_public.py](https://github.com/atniclimate/climate-action-taskforce/blob/main/scripts/validate_public.py) then verifies that only sanitized public JSON and reports enter `site/` before pushing.
