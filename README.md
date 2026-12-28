---
title: Home
nav_order: 1
---

# pfGuides

Guides associated with
[Patrick Freeland](https://www.linkedin.com/in/patrickfreeland/)
projects with <https://github.com/atniclimate/>.
This is a collaboration between Patrick and
[Brian Yandell](https://byandell.github.io/).
See [byandell.github.io/pfGuides](https://byandell.github.io/pfGuides/).

Patrick has influenced my thinking and writing of late.
We are collaborating on the development of this set of guides that build on his work.
These contain abstractions of his methods to
[design GitHub repositories](https://byandell.github.io/DocumentTools/github/design/),
[deploy tools without servers via GitHub](https://byandell.github.io/DocumentTools/github/pages/serverless/),
[incorporate data sovereignty in a fundamental way into those tools](https://byandell.github.io/DocumentTools/datasci/sovereign/),
[access data seamlessly](https://byandell.github.io/DocumentTools/datasci/access/)
and
[harness LLMs](https://byandell.github.io/DocumentTools/AI/tools/harness/#harness-for-document-content-analysis).

- [Metarepo Architecture](#metarepo-architecture)
- [Topic Roadmaps](topics/README.md)
- [Guides to Public Tools and Frameworks](#guides-to-public-tools-and-frameworks)
- [Tribal Environmental Resilience and Resource Analytics (TERRA) Components](#tribal-environmental-resilience-and-resource-analytics-terra-components)
- [Videos](#videos)
- [Document Tools Pages](#document-tools-pages)

## Metarepo Architecture

`pfGuides` operates as a **lightweight metarepo** (*synthetic monorepo*) documentation layer (see [Design a Metarepo](https://byandell.github.io/DocumentTools/github/design/metarepo/)).
Each ATNI Climate tool has its own independent repository, Git history, and public/private sovereignty boundary
maintained by Patrick and ATNI.
`pfGuides` inspects these repos to synthesize per-tool guides and feeds reusable patterns up into
[DocumentTools](https://byandell.github.io/DocumentTools/).

- **Multi-root IDE workspace**: Open [`pfGuides.code-workspace`](pfGuides.code-workspace) in VS Code or Antigravity IDE to attach `pfGuides`, all 9 sibling ATNI Climate repos (`../<tool>`), and `../../DocumentTools` side-by-side.
- **Agent instructions**: [`AGENTS.md`](AGENTS.md) defines metarepo scope, verification commands, and sovereignty boundaries for AI coding assistants.
- **Cross-repo status check**: Run `bash scripts/status.sh` (or `bash scripts/status.sh --fetch`) to inspect branch and working-tree status across all sibling repos.

```mermaid
%%{init: {'theme': 'default'}}%%
flowchart TB
  subgraph PF["ATNI Climate Tool Repos"]
    direction LR
    PUB["8 Public Web & Framework Repos"]
    PRIV["Private Local-Only Repo (ocr-engine-next)"]
    VID["AIHEC YouTube Webinar Series (Parts I-III)"]
  end

  subgraph PFG["pfGuides Hub"]
    direction LR
    GUIDES["Per-Tool Guides: design, deploy, access, sovereign"]
    TOPICS["Topic Roadmaps: design, deploy, access, sovereign + harness, gates, provenance, ui"]
    VOUT["Video Outlines & Embedded Player"]
  end

  subgraph DT["DocumentTools"]
    direction LR
    DOCS["Reusable Guides: design, serverless, access, sovereign, video"]
    SKILLS["Shared .agents/skills: refactor-docs, check-links, agents-craft"]
  end

  PUB -->|"inspect layouts & pipelines"| GUIDES
  PRIV -->|"document offline custody"| GUIDES
  VID -->|"extract captions & timestamps"| VOUT
  GUIDES -->|"synthesize across 9 tools"| TOPICS
  TOPICS -->|"distill cross-repo patterns"| DOCS
  VOUT -->|"distill outlining workflow"| DOCS
  DOCS -.->|"prompts & conventions"| PFG
  SKILLS -.->|"reusable agent runbooks"| PFG
```

## Guides to Public Tools and Frameworks

This repo includes guides to how some of Patrick's
repos deploy tools to, and access data from, the web,
while using a data sovereignty framework.

| Website | Guides |
| --- | --- |
| [dynamic-drought-module](https://atniclimate.github.io/dynamic-drought-module/) | [guides](dynamic-drought-module/) |
| [TieredSovereignDataFramework](https://atniclimate.github.io/TieredSovereignDataFramework/) | [guides](TieredSovereignDataFramework/) |
| [climate-curriculum](https://atniclimate.github.io/climate-curriculum/) | [guides](climate-curriculum/) |
| [policy-sentinel](https://atniclimate.github.io/policy-sentinel/) | [guides](policy-sentinel/) |
| [ResIST](https://atniclimate.github.io/ResIST/) | [guides](ResIST/) |
| [atni-task-force](https://atniclimate.github.io/atni-task-force/) | [guides](atni-task-force/) |
| [climate-action-taskforce](https://atniclimate.github.io/climate-action-taskforce/) | [guides](climate-action-taskforce/) |
| [TERRA](https://atniclimate.github.io/TERRA/) | [guides](TERRA/) |

Websites are `https://atniclimate.github.io/<tool>/`;
repositories are `https://github.com/atniclimate/<tool>/`;
guides live in folders of this repo as `<tool>/README.md` and `<tool>/<topic>.md` files.
One tool,
[ocr-engine-next](ocr-engine-next/),
is not included in the above table as it is a private repo.
However, it is useful to examine
how it keeps material private for sovereignty reasons.

The following prompts to Gemini 3.8 Flash and 4 Neon in Antigravity
were used to develop these guides:

- *Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/)
as a guide, explain concisely how this repo gets deployed.
`https://atniclimate.github.io/<tool>/`. Avoid duplication of content. Use mermaid for any flowchart.*
- *How does this repo access data on the web? Refer to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/) to provide a concise story.*
- *Document in a concise way how this `<tool>` approaches data sovereignty and uses the [Tiered Sovereign Data Framework](https://atniclimate.github.io/TieredSovereignDataFramework/).*
- *Using [Document Tools: Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design/) as a guide, document the repository archetype, folder layout, boundary design, and `.agents` / cross-repo fit of `../<tool>` in `<tool>/design.md` without duplicating `deploy.md`, `access.md`, or `sovereign.md`.*
- *Check if `../pfGuides/<tool>/deploy.md` needs updates based on recent changes to this repo.*

The first prompt was actually boot-strapped from an initial prompt for the
`dynamic-drought-module`.

## Tribal Environmental Resilience and Resource Analytics (TERRA) Components

[TERRA](https://atniclimate.github.io/TERRA/)
is an umbrella summarizing status of (9) projects.
There is a package that will run on a laptop to visualize
progress across projects.

The Dynamic Drought Module and the Policy Sentinel are publicly available today. The nine applications are not yet connected to each other.
The [Tiered Sovereign Data Framework](https://atniclimate.github.io/TieredSovereignDataFramework/) is incorporated into all projects.

1. [Dynamic Drought Module (DDM)](https://atniclimate.github.io/dynamic-drought-module/) ([source](https://github.com/atniclimate/dynamic-drought-module))
2. [CAST and SHIELD](https://atniclimate.github.io/TERRA/#/apps/cast) ([source](https://github.com/atniclimate/CAST)): hazard modules  
   a. `CAST` is a [monorepo](https://pnpm.io/workspaces) or multi-project, monolithic repo  
   b. [SHIELD](https://atniclimate.github.io/atni-shield/) ([source](https://github.com/atniclimate/atni-shield))
3. [GeoBase](https://atniclimate.github.io/TERRA/#/apps/geobase/) ([source](https://github.com/atniclimate/GeoBase))
4. [Land Use Analyzer](https://atniclimate.github.io/TERRA/#/apps/lua)
5. [Policy Sentinel](https://atniclimate.github.io/policy-sentinel/) ([source](https://github.com/atniclimate/policy-sentinel))
6. [TCR Policy Scanner](https://atniclimate.github.io/TERRA/#/apps/tcr)
7. [Plan Assessor](https://atniclimate.github.io/TERRA/#/apps/plan)
8. [ResIST](https://atniclimate.github.io/ResIST/) ([source](https://github.com/atniclimate/ResIST))
9. [Community Navigator](https://atniclimate.github.io/TERRA/#/apps/navigator) ([source](https://github.com/atniclimate/community-connector))

## Videos

- [Patrick Freeland Videos](video/README.md) — Timestamped outlines and reference tables for the 3-part AIHEC *Advanced Manufacturing in Tribal Nations* webinar series.
- [Chats & Planning Notes](chats/README.md) — Recorded refactoring plans and workflow notes for `pfGuides`.

## Document Tools Pages

The following generalized pages were developed by Brian in the
[Document Tools](https://github.com/byandell/DocumentTools) resource
based on discussion with and repos of Patrick along with the guides herein.
For portfolio-specific summaries comparing all nine ATNI Climate tools across core and cross-cutting topics, see [Topic Roadmaps](topics/README.md) ([Repository Design](topics/design.md), [Deploy](topics/deploy.md), [Data Access](topics/access.md), [Data Sovereignty](topics/sovereign.md), [AI & Execution Harnesses](topics/harness.md), [Quality Gates & Verification](topics/gates.md), [Licensing & Provenance](topics/provenance.md), and [Design System & Accessibility](topics/ui.md)).

- [Design a GitHub Repository](https://byandell.github.io/DocumentTools/github/design/)
  - [Design a Metarepo](https://byandell.github.io/DocumentTools/github/design/metarepo/)
  - [Add Multi-Folder Workspaces to a Metarepo](https://byandell.github.io/DocumentTools/github/design/workspace/)
- [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/pages/serverless/)
  - [Quality Gates & Post-Deploy Verification](https://byandell.github.io/DocumentTools/github/pages/gates/)
  - [Severless Slide Deck](https://byandell.github.io/DocumentTools/quarto/serverless.html)
- [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/tools/harness/#harness-for-document-content-analysis)
- [Access Data](https://byandell.github.io/DocumentTools/datasci/access/)
- [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign/)
- [Video Outline Capture Workflow](https://byandell.github.io/DocumentTools/guides/video/)
