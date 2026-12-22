---
title: Policy Sentinel
parent: Tool Guides
nav_order: 3
has_children: true
---

# Policy Sentinel

Guides for **Policy Sentinel** (`policy-sentinel`)—a Preact/TypeScript static site hosted on GitHub Pages paired with a read-only Cloudflare Worker edge proxy for keyed government APIs.

- Website: <https://atniclimate.github.io/policy-sentinel/>
- Repository: <https://github.com/atniclimate/policy-sentinel>

## Guides

- [Deploy](deploy.md) — Local build to `main:/docs` and Cloudflare Worker edge proxy deployment.
- [Data Access](access.md) — Cloudflare Worker edge proxy for live government APIs and SHA-256-verified static lookup shards.
- [Data Sovereignty](sovereign.md) — Privacy guardrails, strict host allowlists, and local/Nation-authorized boundaries.
- [Repository Design](design.md) — Hybrid Preact/Vite SPA (`docs/`) + Cloudflare Worker (`worker/`) layout and schema boundaries.

## Embedded Website

<iframe src="https://atniclimate.github.io/policy-sentinel/"
 title="Policy Sentinel"
 width="100%" height="600px"></iframe>

**Note:** This embedded website displays properly in
<https://byandell.github.io/pfGuides>
but will only show `<iframe>` text in the GitHub repo.
See
[Document Tools: Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/) for more information.

---

[Back to pfGuides](../README.md)
