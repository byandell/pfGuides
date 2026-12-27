---
title: Climate Action Taskforce
parent: Tool Guides
nav_order: 7
has_children: true
---

# Climate Action Task Force

Guides for the **Climate Action Task Force** (`climate-action-taskforce`)—a buildless static web presentation deployed from an isolated `site/` root on GitHub Pages, with offline Python data/report generation and same-origin frozen JSON datasets.

- Website: <https://atniclimate.github.io/climate-action-taskforce/>
- Repository: <https://github.com/atniclimate/climate-action-taskforce>

## Guides

- [Deploy](deploy.md) — Local Python data/report pipeline, local boundary gates (`scripts/validate_public.py`), and isolated `site/` GitHub Actions deployment.
- [Data Access](access.md) — Offline authoring-time web fetches and same-origin frozen JSON loading with runtime SHA-256 shard verification.
- [Data Sovereignty](sovereign.md) — Strict T0 public scope, zero surveillance, provenance qualification, and interactive TSDF presentation.
- [Repository Design](design.md) — Hybrid Python report pipeline + isolated `site/` root, `AGENTS.md`, and local source exclusions.
- [AI & Execution Harness](harness.md) — `AGENTS.md` multi-agent orchestration rules, SHA-256 authoring receipts, and targeted local verification harness.

## Embedded Website

<iframe src="https://atniclimate.github.io/climate-action-taskforce/"
 title="Climate Action Task Force"
 width="100%" height="600px"></iframe>

**Note:** This embedded website displays properly in
<https://byandell.github.io/pfGuides>
but will only show `<iframe>` text in the GitHub repo.
See
[Document Tools: Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/) for more information.

---

[Back to pfGuides](../README.md)
