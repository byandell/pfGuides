---
title: Data Access
parent: ResIST
grand_parent: Tool Guides
nav_order: 2
---

# Access

## Prompt

How does this repo access data on the web? Refer to Document Tools: Deploy a Serverless Interactive Website to provide a concise story.

## Response

In the taxonomy of [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), ResIST sits at the opposite end from the **Baseline** (`dynamic-drought-module`), which streams live public APIs and remote tiles on load. Instead, ResIST is **zero-egress by default** (like Pattern B and the Local-Only Contrast), with **only two user-initiated web touchpoints**—one of which borrows **Pattern D's Cloudflare Worker proxy** (`policy-sentinel`).

### 1. Zero-Egress Core (Workstation & Page Load)

- **Workstation (offline by enforcement):** Both ingestion ([ingest_atni.py](https://github.com/atniclimate/ResIST/blob/main/scripts/ingest_atni.py)) and site export ([build_pages.py](https://github.com/atniclimate/ResIST/blob/main/scripts/build_pages.py)) call `netguard.install()` ([netguard.py](https://github.com/atniclimate/ResIST/blob/main/resist/netguard.py)), which patches Python's sockets and DNS resolvers to fail closed (`NetworkRefused`). Source PDFs are acquired separately into the local pool, and Policy Sentinel's issue names are pinned offline from a local sibling checkout into [issues.json](https://github.com/atniclimate/ResIST/blob/main/pages/issues.json) via [pin_issue_names.py](https://github.com/atniclimate/ResIST/blob/main/scripts/pin_issue_names.py).
- **Browser (same-origin static bundle only):** Because fonts and `@sqlite.org/sqlite-wasm` are vendored inside `pages/`, opening `https://atniclimate.github.io/ResIST/` makes **zero outbound third-party requests**. [db.js](https://github.com/atniclimate/ResIST/blob/main/pages/db.js) fetches only same-origin files from GitHub Pages (`resolutions.db`, `build.json`, `capabilities.json`, `issues.json`), verifies `resolutions.db` against `db_sha256`, and runs all FTS5 searches and drafting in memory. No search query ever leaves the device.

### 2. User-Initiated External Web Access (Public Static Face Only)

1. **Opt-in Policy Sentinel Edge Proxy (Pattern D):** Only on the public site (`"sentinel": true` in `capabilities.json`) and only when a user explicitly clicks **Look up** on a citation, [sentinel.js](https://github.com/atniclimate/ResIST/blob/main/pages/sentinel.js) calls ATNI Climate's public Cloudflare Worker (`https://policy-sentinel-demo.atniclimate.workers.dev` — `/api/search` and `/api/policy`) with `referrerPolicy: "no-referrer"`.
   - Just as described in Pattern D of the guide, the Worker shields federal API keys, CORS, and rate limits for Federal Register, GovInfo, Regulations.gov, and Congress.gov.
   - Only normalized citation search words are sent (never the user's draft), and returned JSON and URLs are strictly schema- and host-validated client-side.
   - On the local FastAPI workspace ([pages.py](https://github.com/atniclimate/ResIST/blob/main/resist/web/pages.py)), this lookup is disabled (`"sentinel": false`) and blocked by CSP (`connect-src 'self'`).
2. **Outbound Links to Authoritative PDFs:** ResIST does not fetch or mirror PDFs at runtime. `build_pages.py` exports a `source` table of manifest-verified `https://atnitribes.org/...` URLs (enforced by `SOURCE_URL` in [reports.py](https://github.com/atniclimate/ResIST/blob/main/resist/services/reports.py)) so users can click out directly to the authoritative ATNI record.

### At a Glance

| Stage / Action | Web Access | Target & Guard |
| :--- | :--- | :--- |
| Local ingest & `build_pages.py` | **None** | Blocked by `netguard.install()` |
| Public site load & FTS5 search | **Same-origin CDN only** | GitHub Pages static files; `db_sha256` verified in [db.js](https://github.com/atniclimate/ResIST/blob/main/pages/db.js) |
| Local workspace (`/app/`) | **Loopback only** | `127.0.0.1` with CSP `connect-src 'self'` |
| Citation **Look up** (static face) | **Opt-in HTTPS JSON** | Policy Sentinel Cloudflare Worker ([sentinel.js](https://github.com/atniclimate/ResIST/blob/main/pages/sentinel.js)); citation terms only |
| Open source PDF | **User click-out link** | Manifest-verified `atnitribes.org` URLs in `source` table |
