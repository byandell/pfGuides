---
title: Data Sovereignty
parent: Dynamic Drought Module
grand_parent: Tool Guides
nav_order: 3
---

# Data Sovereignty

## Prompt

Create `sovereign.md` documenting in a concise way how this repo approaches data sovereignty and uses the Tiered Data Sovereignty Framework.

## Response

The **Dynamic Drought Module (DDM)** treats data sovereignty—alongside Indigenous data, network, digital, and computational sovereignty—as an architectural requirement rather than a policy afterthought ([README.md](README.md), [DEVELOPER.md](DEVELOPER.md#data-and-stewardship)). Its approach rests on five concrete practices grounded in the [Tiered Sovereign Data Framework](https://github.com/atniclimate/TieredSovereignDataFramework):

### 1. Strict T0 Public Baseline (Tiered Sovereign Data Framework)

- Every default dataset in this repository is **T0 (public data)** under the Tiered Sovereign Data Framework.
- Default Tribal boundaries and place names come exclusively from public federal sources: U.S. Census Bureau AIANNH (`aiannh`), Bureau of Indian Affairs AIAN-LAR (`bia-reservations`), and the BIA Federal Register roster of federally recognized Tribes.
- Protected tiers (such as sacred sites, sensitive cultural knowledge, or places that could be harmed) are **never stored, sought, or committed** to this repository.

### 2. Live-Fetch Stewardship & Honest Representation

- **Read live, redistribute nothing:** The default Tribal geography layers (`aiannh`, `bia-reservations`) are fetched directly from their publishing federal services at view time with `cache: 'no-store'` and held in browser session memory only—never baked into PMTiles, cached to disk, or copied into Git. The publishing agency remains the authority and copies cannot go stale.
- **Explicit caveats, never blended:** Every popup names the issuing agency, vintage, and caveat that federal or Treaty polygons are *representations*, not definitive legal, survey, or jurisdictional truth. Where Census and BIA depict overlapping areas, both are drawn legibly as two separate labeled representations rather than merged.
- **Stewardship-ordered briefings:** Impact briefings route public resources in stewardship order—**Tribe first, then federal, then state**.

### 3. Deployer-Owned Sovereign Slots (`tribal`, `treaty`)

- Two empty GeoJSON `FeatureCollection` placeholders—[`public/data/tribal-lands.geojson`](public/data/tribal-lands.geojson) and [`public/data/treaty-areas.geojson`](public/data/treaty-areas.geojson)—ship off by default and remain hidden from the layer catalog and search unless explicitly enabled via URL (`?layers=tribal`, `?layers=treaty`) or a deployer's configuration ([public/data/README.md](public/data/README.md)).
- A Tribal Nation or authorized partner can populate these slots in its own deployment under its own governance and consent, without sovereign polygons ever entering the upstream repository.
- Deployer slots are clearly labeled as deployer-provided and never silently replace or blend with the live federal layers.

### 4. Federated Self-Hosting & Zero-Logging Infrastructure

- **No central dependency:** Because DDM compiles to a static folder (`dist/`), any Tribal Nation, agency, or community can host and control its own copy on its own infrastructure without relying on ATNI Climate, GitHub, a backend server, or a proprietary tile provider.
- **Privacy as stewardship:** The app uses no accounts, cookies, tracking, analytics, or telemetry. Both optional Cloudflare Workers ([`workers/proxy/src/index.ts`](workers/proxy/src/index.ts) and [`workers/terrain/src/index.ts`](workers/terrain/src/index.ts)) enforce strict zero-logging (`[observability] enabled = false`) and never log request queries or byte ranges, because logging where people look on the map is treated as a stewardship failure. Upstream provider logging policies are also evaluated before adding any new data source.

### 5. Licensing & Provenance Obligations

- Licensed under the **DDM Community License 1.0** ([LICENSE](LICENSE); machine-readable notes in [llms.txt](llms.txt)): noncommercial, share-alike, requiring attribution and full provenance (source, issuer, retrieval date, terms) for every dataset shown or added.
- Deployments must follow the [Tiered Sovereign Data Framework](https://github.com/atniclimate/TieredSovereignDataFramework), never redistribute sovereign boundary or place data beyond what the Nation and source permit, and never use the tool against Tribal sovereignty, Treaty rights, or Indigenous data sovereignty.

---

**In short:** DDM keeps the public repository strictly at **T0**, reads public Tribal boundaries live without copying or blending them, reserves isolated empty slots (`tribal`, `treaty`) for sovereign deployers to govern their own data, runs zero-logging static/federated infrastructure, and binds reuse to noncommercial, provenance-preserving stewardship.
