# pfGuides

Guides associated with
[Patrick Freeland](https://www.linkedin.com/in/patrickfreeland/)
projects with <https://github.com/atniclimate/>.
This is a collaboration between Patrick and
[Brian Yandell](https://byandell.github.io/).

## DocumentTools Pages

The following pages were developed by Brian in
[DocumentTools](https://github.com/byandell/DocumentTools)
based on discussion with and repos of Patrick.

- [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
  - [Severless Slide Deck](https://byandell.github.io/DocumentTools/quarto/serverless.html)
- [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/harness.html#harness-for-document-content-analysis)
- [Access Data](https://byandell.github.io/DocumentTools/datasci/access.html)
- [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign.html)

## Deploy Tools, Access Data and use Sovereign Frameworks

This repo includes guides to how some of Patrick's
repos deploy tools to, and access data from, the web,
while using a data sovereignty framework.
The following prompts to Gemini 3.8 Flash and 4 Neon in Antigravity
were used to develop these guides:

- *Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
as a guide, explain concisely how this repo gets deployed.
`https://atniclimate.github.io/[repo-name]/`. Avoid duplication of content. Use mermaid for any flowchart.*
- How does this repo access data on the web? Refer to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html) to provide a concise story.
- Check if `../pfGuides/[repo-name]/deploy.md` needs updates based on recent changes to this repo.

Websites are `https://atniclimate.github.io/[repo-name]/`;
repositories are `https://github.com/atniclimate/[repo-name]/`;
documentation lives in `[repo-name]/README.md`, `[repo-name]/deploy.md`, `[repo-name]/access.md`, and `[repo-name]/sovereign.md`.
One repo, [ocr-engine-next](ocr-engine-next/README.md) ([deploy](ocr-engine-next/deploy.md), [access](ocr-engine-next/access.md), [sovereign](ocr-engine-next/sovereign.md)), is not included in this table
as it is a private repo. However, it is useful to examine
how it keeps material private for sovereignty reasons.

| Website | Guide | Deploy | Access | Sovereign |
| --- | --- | --- | --- | --- |
| [atni-task-force](https://atniclimate.github.io/atni-task-force/) | [README](atni-task-force/README.md) | [deploy](atni-task-force/deploy.md) | [access](atni-task-force/access.md) | [sovereign](atni-task-force/sovereign.md) |
| [climate-curriculum](https://atniclimate.github.io/climate-curriculum/) | [README](climate-curriculum/README.md) | [deploy](climate-curriculum/deploy.md) | [access](climate-curriculum/access.md) | |
| [dynamic-drought-module](https://atniclimate.github.io/dynamic-drought-module/) | [README](dynamic-drought-module/README.md) | [deploy](dynamic-drought-module/deploy.md) | [access](dynamic-drought-module/access.md) | [sovereign](dynamic-drought-module/sovereign.md) |
| [policy-sentinel](https://atniclimate.github.io/policy-sentinel/) | [README](policy-sentinel/README.md) | [deploy](policy-sentinel/deploy.md) | [access](policy-sentinel/access.md) | [sovereign](policy-sentinel/sovereign.md) |
| [TERRA](https://atniclimate.github.io/TERRA/) | [README](TERRA/README.md) | [deploy](TERRA/deploy.md) | [access](TERRA/access.md) | [sovereign](TERRA/sovereign.md) |
| [TieredSovereignDataFramework](https://atniclimate.github.io/TieredSovereignDataFramework/) | [README](TieredSovereignDataFramework/README.md) | [deploy](TieredSovereignDataFramework/deploy.md) | [access](TieredSovereignDataFramework/access.md) | |

## Tribal Environmental Resilience and Resource Analytics (TERRA) Components

[TERRA](https://atniclimate.github.io/TERRA/)
is an umbrella summarizing status of (9) projects.
There is a package that will run on a laptop to visualize
progress across projects.

The Dynamic Drought Module and the Policy Sentinel are publicly available today. The nine applications are not yet connected to each other.
The [Tiered Sovereign Data Framework](https://atniclimate.github.io/TieredSovereignDataFramework/) is incorporated into all projects.

- [Dynamic Drought Module (DDM)](https://atniclimate.github.io/dynamic-drought-module/) ([source](https://github.com/atniclimate/dynamic-drought-module))
- [CAST and SHIELD](https://atniclimate.github.io/TERRA/#/apps/cast) ([source](https://github.com/atniclimate/CAST))
- [ATNI GeoBase](https://atniclimate.github.io/TERRA/#/apps/geobase/): will run on laptop
- [Land Use Analyzer](https://atniclimate.github.io/TERRA/#/apps/lua)
- [Policy Sentinel](https://atniclimate.github.io/policy-sentinel/) ([source](https://github.com/atniclimate/policy-sentinel))
- [TCR Policy Scanner](https://atniclimate.github.io/TERRA/#/apps/tcr)
- [Plan Assessor](https://atniclimate.github.io/TERRA/#/apps/plan)
- [ATNI ResIST](https://atniclimate.github.io/TERRA/#/apps/resist)
- [Community Navigator](https://atniclimate.github.io/TERRA/#/apps/navigator) ([source](https://github.com/atniclimate/community-connector))
