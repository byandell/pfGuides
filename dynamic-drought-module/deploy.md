---
title: Deploy
parent: Dynamic Drought Module
grand_parent: Tool Guides
nav_order: 1
---

# Dynamic Drought Module

## Prompt

Using `https://byandell.github.io/DocumentTools/github/pages/serverless/`, explain concisely how this repo gets deployed to produce `https://atniclimate.github.io/dynamic-drought-module/`. Avoid duplication of content. Use mermaid for any flowchart.

## Response

Based on the architecture detailed in [serverless.html](https://byandell.github.io/DocumentTools/github/pages/serverless/), the **Dynamic Drought Module (DDM)** runs with **zero application backend server** (unlike traditional R Shiny or Python Streamlit apps). Instead, GitHub Pages functions purely as a high-speed static CDN, while client browsers execute the mapping engine, stream vector tiles, and fetch public environmental data directly.

---

### Deployment Flowchart

```mermaid
flowchart TD
    subgraph Trigger["1. Commit Trigger"]
        Push["Push to main branch\n(ignores doc-only changes)"]
        Concurrency["Concurrency Gate\ngroup: pages, cancel-in-progress: true"]
        Push --> Concurrency
    end

    subgraph CI["2. CI Build & Gate (deploy.yml: build)"]
        direction TB
        NodeSetup["Node 24 (.nvmrc) & npm ci"]
        Gate["npm run gate\n- Typecheck: tsc\n- Bundle: vite build into dist/\n- Size budgets & contract tests"]
        Stamp["Inject Build Identity\nDDM_BUILD_SHA & DDM_BUILD_NONCE"]
        Strip["npm run strip:sourcemaps"]
        Upload["actions/upload-pages-artifact\n(packages dist/)"]
        NodeSetup --> Stamp --> Gate --> Strip --> Upload
    end

    subgraph CD["3. Publication (deploy.yml: deploy)"]
        direction TB
        HeadCheck["Verify commit is still HEAD of main"]
        Publish["actions/deploy-pages\n(Publishes dist/ via OIDC with retry)"]
        HeadCheck --> Publish
    end

    subgraph Host["4. GitHub Pages CDN"]
        CDN["Static CDN Hosting\nhttps://atniclimate.github.io/dynamic-drought-module/\n(HTTP Range-request enabled)"]
    end

    subgraph LiveProof["5. Post-Deploy Verification (verify-live.yml)"]
        direction TB
        Probe["Probe live site for matching SHA & nonce"]
        RangeTest["Verify PMTiles HTTP Range queries"]
        Smoke["Run smoke tests; file issue if diverged"]
        Probe --> RangeTest --> Smoke
    end

    subgraph Client["6. Client Browser Execution"]
        Browser["User Browser Execution\n- MapLibre GL JS (WebGL / GPU rendering)\n- Streams .pmtiles & remote COGs via HTTP Range\n- Direct queries to public APIs (USGS, NOAA, NIFC, BCWS)"]
    end

    Concurrency --> CI
    CI --> CD
    CD --> Host
    CD -->|workflow_run on success| LiveProof
    Host --> Client
```

---

### Key Deployment Stages

1. **Trigger & Concurrency Management** (`deploy.yml`):
   - A push to `main` triggers deployment, ignoring markdown and documentation files outside the build tree.
   - The `concurrency: group: pages, cancel-in-progress: true` configuration cancels obsolete in-progress runs when commits land in rapid succession, avoiding race conditions and transient CDN deployment collisions.

2. **Deterministic Build & Quality Gate** (`deploy.yml`):
   - **Environment**: Pinned to Node `24.20.0` via `.nvmrc` with dependencies strictly locked by `npm ci` via `package-lock.json`.
   - **Provenance Stamping**: Injects `DDM_BUILD_SHA` and `DDM_BUILD_NONCE` into the HTML root so browser instances can be tied directly to their CI run.
   - **Gate**: `npm run gate` enforces static typechecking (`tsc`), asset bundling (`vite build`), bundle-size limits, and contract tests before any artifact is created.
   - **Packaging**: Debug source maps are stripped (`npm run strip:sourcemaps`), and the resulting static files in `dist/` are archived via `actions/upload-pages-artifact`.

3. **Secure Pages Publication** (`deploy.yml`):
   - **Least Privilege**: The deploy job alone holds `pages: write` and `id-token: write` OIDC permissions.
   - **Freshness Check**: Verifies the commit is still `HEAD` of `main` to prevent re-runs from deploying superseded builds.
   - **Deployment**: `actions/deploy-pages` deploys the bundle directly to the Pages environment, including an automated 30-second backoff retry for transient backend delays.

4. **Independent Post-Deploy Verification** (`verify-live.yml`):
   - Triggered automatically via `workflow_run` after publication succeeds.
   - Queries the live site at `https://atniclimate.github.io/dynamic-drought-module/` to ensure the published DOM matches the repository commit SHA.
   - Verifies that GitHub Pages correctly serves partial HTTP `Range` requests for `.pmtiles` vector archives and automatically opens an issue if divergence or regression is detected.
