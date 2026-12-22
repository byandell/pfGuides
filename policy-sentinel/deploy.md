---
title: Deploy
parent: Policy Sentinel
grand_parent: Tool Guides
nav_order: 1
---

# Policy Sentinel

## Prompt

Using <https://byandell.github.io/DocumentTools/github/pages/serverless/>, explain concisely how this repo gets deployed to produce
<https://atniclimate.github.io/policy-sentinel/>. Avoid duplication of content. Use mermaid for any flowchart.

## Response

Following the serverless deployment pattern documented in [DocumentTools: Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/), this repository deploys without a dedicated 24/7 web application server (such as Shiny, Flask, or Django).

Instead, it couples a **static client-side Single-Page Application (SPA) on GitHub Pages** with a **serverless edge proxy (Cloudflare Worker)** to handle external API communication securely.

---

### Deployment Pipeline

```mermaid
flowchart TD
    subgraph Build["1. Build & Quality Gate (Local / Pre-commit)"]
        DEMO["demo/ (Preact + TypeScript)"]
        VITE["Vite Bundler (vite.demo.config.ts)"]
        SCAN["Integrity & Pages Gates (finish-demo-build.mjs & check-pages-files.mjs)"]
        DOCS["Static Output (docs/index.html, demo-assets/ & demo-data/)"]
        DEMO --> VITE --> DOCS
        DOCS --> SCAN
    end

    subgraph Host["2. GitHub Pages Deployment"]
        GIT["Commit / PR to main (Owner Authorized)"]
        GHP["GitHub Pages CDN (Serves /docs directly)"]
        DOCS --> GIT --> GHP
    end

    subgraph Edge["3. Serverless Edge Proxy (Cloudflare Worker)"]
        WSRC["worker/ (TypeScript)"]
        WRANGLER["Wrangler Deploy (wrangler.toml)"]
        CF["Cloudflare Worker (policy-sentinel-demo.atniclimate.workers.dev)"]
        WSRC --> WRANGLER --> CF
    end

    subgraph Client["4. Client Execution & Verification"]
        BROWSER["Visitor Browser (https://atniclimate.github.io/policy-sentinel/)"]
        VERIFY["Post-Deploy Verifier (verify-demo-browser.mjs)"]
        GHP -->|"App + SHA-256 static shards"| BROWSER
        BROWSER <-->|"CORS-restricted API calls"| CF
        VERIFY -.->|"Audit live URL"| BROWSER
    end
```

---

### Key Stages in the Deployment Lifecycle

#### 1. Static Bundling & Local Quality Gate

- **Compiling the Frontend**: Running `npm run demo:build` executes `node scripts/finish-demo-build.mjs --build && node scripts/check-pages-files.mjs`. Vite (`vite.demo.config.ts`) compiles with `base: './'` and `emptyOutDir: false`, writing relative-URL assets into `docs/index.html` and `docs/demo-assets/` while preserving pre-built static lookup shards in `docs/demo-data/` (`cfr/`, `usc/`, `vocab/`, `manifest.json`) and `docs/source-reviews/`.
- **Integrity & Safeguard Gates**:
  - `scripts/finish-demo-build.mjs` packages licenses into `docs/THIRD-PARTY-NOTICES.txt`, validates `docs/demo-data/` (manifest, hashes, and Nation-name probes), verifies binary asset signatures, scans generated text for prohibited content, ensures `docs/.nojekyll` is present, and prunes stale hashed files in `docs/demo-assets/`.
  - `scripts/check-pages-files.mjs` enforces an exact file allowlist across `docs/` so no stray or unlinked files are published to GitHub Pages.

#### 2. Publishing to GitHub Pages

- Unlike workflows that compile on a GitHub Actions runner, reviewed `docs/` artifacts in this repository are committed directly to `main` via authorized Pull Requests.
- GitHub Pages serves the `/docs` directory directly as a high-speed static CDN at **<https://atniclimate.github.io/policy-sentinel/>**, delivering both the SPA and the same-origin static lookup shards (`./demo-data/`, SHA-256-verified at runtime by `src/demo/index-loader.ts`).

#### 3. Edge Serverless Proxy (Cloudflare Worker)

- While pure client-side apps query public endpoints directly, keyed federal APIs (GovInfo, GovInfo court opinions, Congress.gov, Regulations.gov) require `DATA_GOV_API_KEY` and enforce strict rate limits, and all upstream sources need tight origin and redirect controls.
- The read-only proxy in `worker/wrangler.toml` is deployed to Cloudflare Workers (`npm run demo:worker:deploy`) at `policy-sentinel-demo.atniclimate.workers.dev`. It proxies allowlisted official hosts—both keyed `api.data.gov` services and unkeyed endpoints (Federal Register, Grants.gov, Washington State Legislature)—accepts `POST /api/search` JSON so search terms stay out of URLs, enforces origin/CORS checks and dual rate limits (`RATE` per-IP and `KEY_RATE` shared), refuses HTTP redirects, and uses version-scoped caching (`CF_VERSION_METADATA`) for policy and related-record reads.

#### 4. Live Release Verification

- Mirroring the `verify-live.yml` concept in `serverless.html`, post-deployment verification is executed via:

  ```bash
  node scripts/verify-demo-browser.mjs --url https://atniclimate.github.io/policy-sentinel/ --out <folder>
  ```

- `scripts/verify-demo-browser.mjs` audits the live URL in a real browser (`playwright-core` + `pdftotext`): it enforces an API/static request budget (including `POST /api/search` and `./demo-data/` shard fetches), runs an axe WCAG accessibility check, validates network boundaries, verifies PDF briefing export, and confirms deployed runtime behavior matches the committed build.
