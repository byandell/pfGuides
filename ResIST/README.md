---
title: ResIST
parent: Tool Guides
nav_order: 4
has_children: true
---

# ResIST

Guides for **ResIST** (`ResIST`)—a public ATNI resolution archive with in-browser SQLite-WASM (FTS5) search, research collection, and DOCX drafting, built offline via local Python export to a `gh-pages` branch with an opt-in Policy Sentinel Cloudflare Worker citation lookup.

- Website: <https://atniclimate.github.io/ResIST/>
- Repository: <https://github.com/atniclimate/ResIST>

## Guides

- [Deploy](deploy.md) — Offline local Python export (`scripts/build_pages.py`) to `gh-pages` and in-browser SQLite-WASM delivery.
- [Data Access](access.md) — Zero-egress page load from same-origin static files, opt-in Policy Sentinel Worker lookups, and outbound PDF links.
- [Data Sovereignty](sovereign.md) — Fail-closed TSDF (`T0`–`T3`) manifest derivation, monotonic tier propagation, and T0-only release gates.
- [Repository Design](design.md) — Hybrid Python package + SQLite-WASM frontend layout and `main` vs. `gh-pages` branch separation.

## Embedded Website

<iframe src="https://atniclimate.github.io/ResIST/"
 title="ResIST"
 width="100%" height="600px"></iframe>

**Note:** This embedded website displays properly in
<https://byandell.github.io/pfGuides>
but will only show `<iframe>` text in the GitHub repo.
See
[Document Tools: Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/) for more information.

---

[Back to pfGuides](../README.md)
