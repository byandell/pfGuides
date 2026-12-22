---
title: Dynamic Drought Module
parent: Tool Guides
nav_order: 2
has_children: true
---

# Dynamic Drought Module

Guides for the **Dynamic Drought Module (DDM)** (`dynamic-drought-module`)—a serverless TypeScript/Vite and MapLibre GL JS web mapping application hosted on GitHub Pages with narrow Cloudflare Workers for CORS and large terrain archives.

- Website: <https://atniclimate.github.io/dynamic-drought-module/>
- Repository: <https://github.com/atniclimate/dynamic-drought-module>

## Guides

- [Deploy](deploy.md) — GitHub Actions CI/CD pipeline (`deploy.yml`) and post-deploy verification (`verify-live.yml`).
- [Data Access](access.md) — Direct browser-to-agency APIs, HTTP `Range`-streamed PMTiles, Cloudflare Workers, and scheduled snapshots.
- [Data Sovereignty](sovereign.md) — Live authority reads and data stewardship boundaries.
- [Repository Design](design.md) — TypeScript/Vite + Cloudflare Workers app layout, `llms.txt`, and 7-workflow CI structure.

## Embedded Website

<iframe src="https://atniclimate.github.io/dynamic-drought-module/"
 title="Dynamic Drought Module"
 width="100%" height="600px"></iframe>

**Note:** This embedded website displays properly in
<https://byandell.github.io/pfGuides>
but will only show `<iframe>` text in the GitHub repo.
See
[Document Tools: Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/) for more information.

---

[Back to pfGuides](../README.md)
