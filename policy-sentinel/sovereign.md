---
title: Data Sovereignty
parent: Policy Sentinel
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty & Tiered Sovereign Data Framework (TSDF)

Policy Sentinel is a sovereignty-centered policy monitoring tool developed by ATNI Climate. Tribal Nations decide what a federal rule or state bill means for their own work; Policy Sentinel locates official records, preserves provenance back to the originating agency or legislature, and enforces technical boundaries so private, personal, or sovereign data does not leak into public surfaces.

---

## Relationship to the Tiered Sovereign Data Framework (TSDF)

Policy Sentinel aligns its data boundaries with the [Tiered Sovereign Data Framework (TSDF) 0.9.8](https://atniclimate.github.io/TieredSovereignDataFramework/) (pre-release standard published by the Affiliated Tribes of Northwest Indians):

- **Public Demo — Tier 0 (`T0`) Only**: The hosted demo searches and cites formally released federal and state government records, which TSDF treats as `T0` (open public material subject to each source's terms). It contains no Tribal code or Tribal government source. Every exported briefing includes an explicit provenance and sovereignty note ([`src/demo/copy/document.ts`](src/demo/copy/document.ts)) stating that:
  - Results are keyword matches and general-jurisdiction records and establish no relationship to any Tribal Nation.
  - User-authored notes and data-actor entries are not classified or claimed by the tool.
  - The demo claims no formal TSDF certification or conformance, and cannot detect or exclude Tribal documents republished inside federal sources (such as an ordinance printed in the Federal Register).
- **Controlled Exchange Preparation (`T0` / `T1`)**: In the core authority model ([`src/core/development-authority.mjs`](src/core/development-authority.mjs)), exchange packets are restricted to `T0` or `T1`, reject any data derived from private sources (`PRIVATE_DERIVATION_NOT_EXCHANGEABLE`), block `nation:` jurisdiction filters and parcel/coordinate/address queries, and require active, unrevoked authorization evidence for `T1` or ATNI-profile exchanges.

---

## Custody & Boundary Architecture

```mermaid
flowchart LR
    subgraph Public["Public Tier 0 (T0) Surface"]
        GOV["Official Federal & State Sources<br/>(Allowlisted HTTPS hosts only)"]
        PROXY["Cloudflare Worker<br/>(No search logs; ID-only cache)"]
        SHARDS["GitHub Pages docs/demo-data/<br/>(SHA-256 verified static shards)"]
        GOV --> PROXY
    end

    subgraph Browser["Visitor Browser Custody"]
        TAB["Browser Tab & Local Storage<br/>(Notes, citations, follow list)"]
        EXPORT["User-Exported Briefings<br/>(Retained under Nation custody)"]
        TAB --> EXPORT
    end

    subgraph Private["Private Local Custody (Loopback Only)"]
        LOCAL["Reviewed Local Collection<br/>(127.0.0.1 study workspace)"]
        ADAPTER["AuthorizedPrivateContextAdapter<br/>(Written Nation + owner auth required)"]
        LOCAL --- ADAPTER
    end

    PROXY <-->|"POST /api/search & GET /api/policy"| TAB
    SHARDS -->|"Same-origin fetch"| TAB
```

---

## Technical Sovereignty Guardrails

| Safeguard | How This Repo Enforces It | Key Files |
| :--- | :--- | :--- |
| **No embedded Nation list or relationship claims** | Ships no full BIA recognition list in the public repo or demo. Structural masking strips Nation names, treaty titles, and case captions before jurisdiction matching; build gates probe `docs/demo-data/` shards against hashed Nation-name probes. | [`src/demo/nation-mask.ts`](src/demo/nation-mask.ts), [`scripts/finish-demo-build.mjs`](scripts/finish-demo-build.mjs), [`config/nation-name-probes.sha256.v1.json`](config/nation-name-probes.sha256.v1.json) |
| **Zero tracking & browser-local custody** | No analytics, cookies, or Worker observability/search logs. Search terms travel in `POST /api/search` JSON bodies (never URLs). Edge caching keys strictly on validated public document IDs. Notes, citations, and follow lists stay in the browser unless exported. | [`worker/src/index.ts`](worker/src/index.ts), [`worker/src/cache.ts`](worker/src/cache.ts), [`src/demo/copy/frame.ts`](src/demo/copy/frame.ts) |
| **Personal-data & sensitive-field guards** | Flags personal contact patterns (emails, phone numbers, titled names, postal blocks) and prohibits personal, land-parcel, and coordinate keys (`contact`, `email`, `coordinates`, `geometry`, `feeland`, etc.) in collection records. | [`src/demo/personal-guard.ts`](src/demo/personal-guard.ts), [`src/pipeline/nation-collection-policy.mjs`](src/pipeline/nation-collection-policy.mjs) |
| **Private local & Nation-authorized boundary** | Reviewed local collections serve on loopback (`127.0.0.1`) only, keeping saved study JSON and notes under local custody. Future Nation-held boundary/parcel integration is isolated behind a frozen interface requiring `deploymentProfile: "private"`, `loopbackOnly: true`, written owner-and-Nation authorization, and SHA-256 input digests. | [`reference/local-use.md`](reference/local-use.md), [`src/engine/authorized-private-context-adapter.ts`](src/engine/authorized-private-context-adapter.ts) |
| **Repository & Pages publication gates** | Source-boundary scanning blocks tracking of private, raw, or secret paths (`private/`, `raw-data/`, `secrets/`, `.env*`) and credentials. Pages verification enforces an exact file allowlist under `docs/`, and the client verifies SHA-256 hashes on all `./demo-data/` shards. | [`scripts/scan-source-boundary.mjs`](scripts/scan-source-boundary.mjs), [`scripts/check-pages-files.mjs`](scripts/check-pages-files.mjs), [`src/demo/index-loader.ts`](src/demo/index-loader.ts) |
