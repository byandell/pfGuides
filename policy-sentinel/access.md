---
title: Data Access
parent: Policy Sentinel
grand_parent: Tool Guides
nav_order: 2
---

# Data Access

## Prompt

How does this repo access data on the web? Refer to `https://byandell.github.io/DocumentTools/github/pages/serverless/` documentation to provide a concise story.

## Response

In the [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) documentation, `policy-sentinel` is classified as the **Hybrid Edge Proxy** architecture. Because the public app is a static Preact/TypeScript site hosted on GitHub Pages (`main:/docs`, built locally via `npm run demo:build`), it cannot safely hold private API keys or bypass strict CORS restrictions in client-side JavaScript.

To solve this without running a traditional backend server, the repo accesses web data through **two complementary paths**:

```mermaid
flowchart LR
  Browser["Browser (GitHub Pages)<br/>docs/index.html + demo/api.ts"]
  Static["Same-Origin Static Shards<br/>docs/demo-data/ (CFR, USC, vocab)"]
  Worker["Cloudflare Worker Edge Proxy<br/>worker/src/index.ts"]
  Gov["Allowlisted Official Hosts<br/>Federal Register, GovInfo, Congress.gov,<br/>Regulations.gov, Grants.gov, WA Leg."]

  Browser -->|"GET ./demo-data/*.json<br/>(SHA-256 verified)"| Static
  Browser -->|"POST /api/search, GET /api/policy<br/>(Origin & CORS checked)"| Worker
  Worker -->|"HTTPS + DATA_GOV_API_KEY secret<br/>(no redirects, rate-limited)"| Gov
```

### 1. Live Government Data via a Cloudflare Worker Edge Proxy

The browser never calls external government APIs directly. Instead, `api.ts` sends all live requests to a narrow, read-only Cloudflare Worker (`https://policy-sentinel-demo.atniclimate.workers.dev`, configured in `wrangler.toml` and routed in `index.ts`):

- **API endpoints**: `GET /api/sources`, `POST /api/search` (sent as a JSON body so search terms stay out of URLs), `GET /api/policy`, and `GET /api/related`.
- **Secret injection & origin checks**: The Worker validates the browser `Origin` (restricted to `https://atniclimate.github.io` and local dev), sets CORS headers, and injects the private `DATA_GOV_API_KEY` Worker secret for keyed federal APIs (`api.govinfo.gov`, `api.congress.gov`, `api.regulations.gov`), while also proxying unkeyed official endpoints (`www.federalregister.gov`, `www.govinfo.gov`, `api.grants.gov`, `lawfilesext.leg.wa.gov`).
- **Strict fetch guardrails**: Every upstream call goes through `officialFetch` in `shared.ts`, which enforces `https:` only, checks an exact host allowlist composed from `SOURCE_REGISTRY`, refuses HTTP redirects, caps responses at 1.5 MB, and enforces a 12-second timeout.
- **Rate limiting, privacy, and caching**: Application observability is disabled (`enabled = false`). Per-IP (`RATE`: 60/min) and shared keyed-API (`KEY_RATE`: 15/min) limits protect upstream quotas. Search queries bypass caching, while policy and related-record reads are cached for 24 hours by validated public document ID and scoped to the deployed Worker version (`CF_VERSION_METADATA`) in `cache.ts`.

### 2. Pre-Built Static Lookup Shards on GitHub Pages

For slower-changing reference indexes—selected CFR titles, U.S. Code titles, and Federal Register vocabularies—the repo avoids live API calls altogether:

- Bulk government data is processed offline into static JSON shards under `docs/demo-data/` and cataloged in `manifest.json`.
- At runtime, `index-loader.ts` fetches these same-origin `./demo-data/` files directly from the GitHub Pages CDN and verifies each file's bytes against its expected SHA-256 hash in the bundled manifest.

*(Note: Oregon and Idaho legislative APIs are currently disabled in the live demo and reported as `not_available`, as documented in `sources.md`.)*
