---
title: Data Access
parent: TERRA
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

In terms of the patterns in [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), **TERRA** combines the **Zero-Build** and **Isolated Root (`site/`)** serverless architectures: it runs entirely in the visitor's browser from static files on GitHub Pages, with **zero backend servers and zero external API calls on initial load**.

### 1. Serverless Hosting & Isolation

- **Isolated static root via GitHub Actions:** `.github/workflows/pages.yml` deploys only the `site/` folder to the GitHub Pages CDN via `actions/upload-pages-artifact` and `actions/deploy-pages` (with no Node/Vite build step, per `README.md`).
- **Jekyll bypass:** `site/.nojekyll` disables Jekyll so underscore-prefixed folders like `site/iter/_kernel/` are served intact.

### 2. How Data Is Accessed at Runtime

Rather than querying live web APIs directly, TERRA keeps almost all data local to the GitHub Pages origin and loads heavier or external views lazily:

1. **Embedded static JSON & `localStorage` (Core deck):**
   - All application records, status dates, and copy are embedded inline in `#deck-data` inside `site/index.html` and parsed client-side by `site/assets/deck/deck.js`.
   - Interactive features like "Ask the record" search this in-page JSON locally (`deck.js`), and UI view/shortcut preferences are persisted in browser `localStorage` (`deck.js`).
2. **Pre-baked static geospatial tiles over HTTPS (GeoBase 3D):**
   - Instead of calling live USGS, USDA, or NREL services, `site/assets/geobase3d/index.html` loads a locally bundled CesiumJS library (`cesium/`) and fetches pre-generated tile pyramids from the same GitHub Pages origin:
     - `terrain/` (USGS 3DEP quantized-mesh `.terrain` tiles + `layer.json`)
     - `imagery/{z}/{x}/{y}.jpg` (USDA NAIP) and `wind/{z}/{x}/{y}.png` (NREL WIND Toolkit / ESA WorldCover)
   - Because static GitHub Pages hosting cannot send `Content-Encoding: gzip` headers for `.terrain` files, the client intercepts `fetchArrayBuffer` and gunzips tiles in the browser using `DecompressionStream("gzip")` (`geobase3d/index.html`).
   - The `<iframe>` (`data-src="assets/geobase3d/index.html"`) is lazy-loaded via `IntersectionObserver` only when scrolled near the viewport (`deck.js`).
3. **Opt-in external `<iframe>` (Policy Sentinel) & outbound links:**
   - The **only** external web service embedded in the site is the Policy Sentinel demo (`https://atniclimate.github.io/policy-sentinel/?embed=1`), which stays unloaded (`data-load`) until the visitor explicitly clicks to load it (`deck.js`). As documented in `serverless.html`, Policy Sentinel handles its own live external API access via its **Hybrid Edge Proxy** (Cloudflare Worker) so no API keys live in static frontend code.
   - Other live apps (such as the Dynamic Drought Module, which streams public APIs and PMTiles directly) and source repos are referenced via standard outbound links.
