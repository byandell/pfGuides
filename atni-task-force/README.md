---
title: ATNI Task Force
parent: Tool Guides
nav_order: 6
has_children: true
---

# ATNI Task Force

Guides for the **ATNI Task Force** (`atni-task-force`) static site—a gated isolated-root (`site/`) GitHub Pages deployment that separates local Python data harvesting from static web delivery.

- Website: <https://atniclimate.github.io/atni-task-force/>
- Repository: <https://github.com/atniclimate/atni-task-force>

## Guides

- [Deploy](deploy.md) — Gated `site/` GitHub Actions workflow and local Python build pipeline.
- [Data Access](access.md) — Build-time data pulls vs. static, same-origin runtime delivery.
- [Data Sovereignty](sovereign.md) — Tiered Sovereign Data Framework enforcement and T0/T1 release boundary gates.
- [Repository Design](design.md) — Hybrid Python/Node gated layout, `DATA-TIERS.md`, `CLAUDE.md`, and T1 `.gitignore` exclusions.
- [AI & Execution Harness](harness.md) — `CLAUDE.md` tier/AI-screening rules, `AI-PROCESSING-LOG.md`, and `rebuild_all.py --check` staleness harness.

## Embedded Website

<iframe src="https://atniclimate.github.io/atni-task-force/"
 title="ATNI Task Force"
 width="100%" height="600px"></iframe>

**Note:** This embedded website displays properly in
<https://byandell.github.io/pfGuides>
but will only show `<iframe>` text in the GitHub repo.
See
[Document Tools: Embed Objects in GitHub Pages](https://byandell.github.io/DocumentTools/github/pages/embed/) for more information.

---

[Back to pfGuides](../README.md)
