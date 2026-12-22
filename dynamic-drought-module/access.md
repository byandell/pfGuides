---
title: Data Access
parent: Dynamic Drought Module
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

The [DocumentTools serverless guide](https://byandell.github.io/DocumentTools/github/pages/serverless/) uses **this repository (`dynamic-drought-module`) as its baseline architecture**: there is no 24/7 application backend. GitHub Actions compiles the TypeScript/Vite app into static files (`dist/`) served from GitHub Pages, and the visitor’s browser runs MapLibre GL JS directly on their GPU.

Within that serverless model, the app accesses web data through **four distinct pathways**:

### 1. Direct Browser-to-Agency Live APIs (Primary Path)

Most live hazard, telemetry, and boundary layers are fetched straight from public federal, state, provincial, and research endpoints (REST, GeoJSON, ArcGIS MapServer/FeatureServer/ImageServer, OGC WMS/WMTS, and remote Cloud Optimized GeoTIFFs) that support CORS and require no API keys—such as USGS Water Data, NOAA CPC outlooks & GOES GeoColor imagery, NIFC and BC Wildfire Service fire perimeters, NDMC USDM, NASA GIBS, EOSIAL live fuel moisture COGs, and live US Census AIANNH / BIA AIAN-LAR Tribal boundaries.

- All endpoints and their verified CORS postures are cataloged in `src/config/urls.ts` (with live fuel moisture endpoints in `src/config/live-fuel-moisture.ts`).
- All client requests—including HTTP `Range` reads of remote COGs via `src/util/cog.ts`—pass through cancellable, timeout- and byte-bounded fetch helpers in `src/util/fetch.ts` so slow or superseded requests never stall the UI.
- Reading Tribal boundaries live at view time also enforces data stewardship: the publishing agency remains the authority and no sovereign polygons are copied into the repo (`DEVELOPER.md`).

### 2. Same-Origin Static Files & Range-Streamed PMTiles (GitHub Pages CDN)

Base maps, hydrography, roads, forests, ecoregions, and state boundaries are pre-baked into `.pmtiles` and `.geojson`/`.json` files in `public/data/` (inventoried in `public/data/README.md`) and shipped inside the static site.

- As highlighted in the serverless guide, GitHub Pages supports **HTTP `Range` requests**. `src/map/tile-protocol.ts` streams only the small byte slices needed for the current viewport from multi-megabyte PMTiles archives—avoiding both full-file downloads and proprietary tile servers.
- Post-deploy automation (`.github/workflows/verify-live.yml`) verifies that the live site’s PMTiles continue to answer HTTP Range requests.

### 3. Narrow Cloudflare Edge Workers (Where Static Hosting Hits Limits)

Matching the *"Hybrid Edge Proxy"* pattern discussed in `serverless.html`, this repo supplements the static frontend with two minimal, zero-logging Cloudflare Workers for cases that static GitHub Pages + direct browser `fetch()` cannot handle alone:

- **CORS Shim (`workers/proxy/src/index.ts`)**: An optional, strict allow-listed relay (`/proxy?url=...`) for specific public agency endpoints that lack reliable CORS headers (e.g., USBR AgriMet/Hydromet, NWRFC, USDM state & Tribal statistics, USFS WHP `exportImage`, and fallback for NRCS AWDB / `api.weather.gov`). It passes upstream bytes through unchanged with CORS headers, stores no secrets, and if omitted, the app still runs and marks those layers `unavailable` (`DEVELOPER.md`).
- **Large-Archive Range Server (`workers/terrain/src/index.ts`)**: Serves the ~415 MB zoom-10 PNW 3D terrain PMTiles archive from Cloudflare R2 with HTTP `Range` and CORS headers—working around GitHub Pages’ 100 MiB per-file / 1 GB site cap—while falling back to the bundled zoom-8 terrain archive if unreachable.

### 4. Build-Time & Scheduled Snapshots (GitHub Actions / Builders)

For datasets that update slowly or come from formats unsuitable for direct browser fetching, pre-built snapshots are committed to `public/data/`—for example, a weekly GitHub Actions job (`.github/workflows/refresh-snapshots.yml`) fetches, validates, and commits NOAA CPC ENSO index tables and triggers a fresh Pages deploy, while other snapshots (such as NOAA RTOFS ocean surface current frames) are refreshed via local builders.

---

**In short:** GitHub Pages delivers the app and range-streamable static tiles; the visitor’s browser fetches most live agency feeds directly; two tiny, optional edge Workers bridge CORS gaps and oversized R2 terrain tiles; and GitHub Actions periodically refreshes static snapshots—all without running a traditional backend server.
