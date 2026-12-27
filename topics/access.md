---
title: Data Access
parent: Topics
nav_order: 3
---

# Data Access Roadmap

Portfolio-wide map of how all nine ATNI Climate repositories acquire, verify, and serve data without traditional 24/7 backend servers, synthesized from `<tool>/access.md`. For the generalized five-pattern framework and data-science takeaways, see [Access Data](https://byandell.github.io/DocumentTools/datasci/access/).

- [Data Access Matrix Across All 9 Tools](#data-access-matrix-across-all-9-tools)
- [Cross-Tool Data & Integration Flows](#cross-tool-data--integration-flows)
- [Integrity & Freshness Mechanisms](#integrity--freshness-mechanisms)
- [Roadmap & Integration Notes](#roadmap--integration-notes)

---

## Data Access Matrix Across All 9 Tools

| Pattern | Tool | Authoring / Build-Time Fetch | Runtime Browser Access | External Keys / Relays | Guide |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **1. Local Only** | **OCR Engine Next** *(private)* | Dev setup only (`fetch_pdfium.ps1`, `crates.io`) | None (local filesystem only; network crates banned) | None | [access](../ocr-engine-next/access.md) |
| **2. Bundled Static** | **Tiered Sovereign Data Framework** | Manual authoring in `docs/app.js` | Embedded JS objects only (plus Google Fonts) | None | [access](../TieredSovereignDataFramework/access.md) |
| **2. Bundled Static** | **Climate Curriculum** | `source/build.py` inlines Columbia Basin SVG | 100% offline; student notes in `localStorage` | None | [access](../climate-curriculum/access.md) |
| **2. Bundled Static** | **TERRA** | Pre-baked `#deck-data` JSON & GeoBase 3D tiles | Same-origin HTTPS + client `DecompressionStream("gzip")`; opt-in iframe | None on load | [access](../TERRA/access.md) |
| **2. Bundled Static (+ Opt-In)** | **ResIST** | Offline (`netguard`) build of `resolutions.db` | Same-origin SQLite-WASM (FTS5, `db_sha256` verified); opt-in lookup | Opt-in Policy Sentinel CF Worker | [access](../ResIST/access.md) |
| **3. Build-Time Pull** | **ATNI Task Force** | Local Python pulls Grants.gov, Fed. Register, EIA, SEC | Inlined JSON + 2 same-origin fetches (`library.json`, `whats-new.json`) | `EIA_API_KEY` local only | [access](../atni-task-force/access.md) |
| **3. Build-Time Pull** | **Climate Action Taskforce** | Local Python pulls GovInfo, NASA GISTEMP, IPCC w/ SHA-256 receipts | Lazy-loaded same-origin JSON shards w/ SHA-256 check | None | [access](../climate-action-taskforce/access.md) |
| **4. Live Public Feeds** | **Dynamic Drought Module** | Weekly CI snapshots (NOAA ENSO) + static PMTiles | Direct browser APIs (USGS, NOAA, NIFC, BCWS, Census/BIA) + HTTP `Range` PMTiles/COGs | 2 optional CF Workers (CORS shim, R2 terrain) | [access](../dynamic-drought-module/access.md) |
| **5. Protected Relay** | **Policy Sentinel** | Offline build of CFR/USC/vocab static shards | Same-origin SHA-256 shards + `POST /api/search` via CF Worker | `DATA_GOV_API_KEY` in CF Worker secret | [access](../policy-sentinel/access.md) |

---

## Cross-Tool Data & Integration Flows

Although the nine TERRA applications currently maintain **zero automated production data pipelines between them**, two deliberate, user-initiated cross-tool touchpoints already exist alongside shared public-agency feeds:

```mermaid
flowchart LR
  GOV["Public Federal &amp; State APIs<br/>(USGS, NOAA, GovInfo, Congress.gov,<br/>Federal Register, Grants.gov, Census/BIA)"]
  PSW["Policy Sentinel CF Worker<br/>(POST /api/search, GET /api/policy)"]
  PS["Policy Sentinel SPA<br/>(static shards + live search)"]
  RES["ResIST<br/>(in-browser SQLite-WASM)"]
  TERRA["TERRA Command Deck<br/>(static JSON + offline 3D tiles)"]
  DDM["Dynamic Drought Module<br/>(MapLibre + PMTiles + live feeds)"]

  GOV -->|"keyed &amp; allowlisted HTTPS"| PSW
  GOV -->|"direct CORS / HTTP Range"| DDM
  PSW <-->|"live policy search"| PS
  RES -.->|"opt-in click: citation terms only"| PSW
  TERRA -.->|"opt-in click: lazy iframe (?embed=1)"| PS
```

---

## Integrity & Freshness Mechanisms

Three concrete data-access patterns recur across multiple ATNI repos and form a reusable toolkit:

- **Client-side SHA-256 verification**: `ResIST` (`db.js` verifying `resolutions.db`), `climate-action-taskforce` (`catalog.js` verifying lazy-loaded JSON shards), and `policy-sentinel` (`index-loader.ts` verifying `./demo-data/` shards) all verify downloaded static data in browser memory via Web Crypto before trusting it.
- **Lazy & viewport-bounded loading**: `dynamic-drought-module` streams byte slices via HTTP `Range` (PMTiles & remote COGs); `TERRA` lazy-loads GeoBase 3D via `IntersectionObserver` and gunzips `.terrain` tiles in-browser; `climate-action-taskforce` lazy-loads explorer shards on viewport entry.
- **Strict key & egress hygiene**: Keyed APIs stay either on maintainer workstations (`atni-task-force`) or inside a read-only Cloudflare Worker (`policy-sentinel`), while offline repos enforce zero-egress in code (`netguard` in `ResIST`, `tools/check.py` in `climate-curriculum`, `deny.toml` + `no_egress.rs` in `ocr-engine-next`).

---

## Roadmap & Integration Notes

- **Shared schemas & contracts**: `TERRA` projects cross-portfolio **Schemas and Contracts** alongside the `0.9.x` release candidates — standardizing how future apps exchange T0 metadata without breaking offline or sovereignty boundaries.
- **Expand legislative coverage in Policy Sentinel**: Oregon and Idaho legislative APIs are currently `not_available` in the live demo (`policy-sentinel/access.md`); adding them behind the existing Worker allowlist would extend Pacific Northwest coverage for both `policy-sentinel` and `ResIST`.
- **Minimize external font fetches where offline matters**: `climate-curriculum`, `atni-task-force`, `TERRA`, and `ResIST` self-host all fonts, whereas `TieredSovereignDataFramework` and `climate-action-taskforce` still reference Google Fonts (with local `.ttf` fallback in `climate-action-taskforce`).

---

[Topics](README.md) | [Deploy Roadmap](deploy.md) | [Data Sovereignty](sovereign.md) | [Back to pfGuides](../README.md)
