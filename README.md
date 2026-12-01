# pfGuides

Guides associated with
[Patrick Freeland](https://www.linkedin.com/in/patrickfreeland/)
projects with <https://github.com/atniclimate/>.
This is a collaboration between Patrick and
[Brian Yandell](https://byandell.github.io/).

- [Guides to Public Tools and Frameworks](#guides-to-public-tools-and-frameworks)
- [Tribal Environmental Resilience and Resource Analytics (TERRA) Components](#tribal-environmental-resilience-and-resource-analytics-terra-components)
- [Document Tools Pages](#document-tools-pages)

## Guides to Public Tools and Frameworks

This repo includes guides to how some of Patrick's
repos deploy tools to, and access data from, the web,
while using a data sovereignty framework.

| Website | Guides |
| --- | --- |
| [atni-task-force](https://atniclimate.github.io/atni-task-force/) | [guides](atni-task-force) |
| [climate-curriculum](https://atniclimate.github.io/climate-curriculum/) | [guides](climate-curriculum) |
| [dynamic-drought-module](https://atniclimate.github.io/dynamic-drought-module/) | [guides](dynamic-drought-module) |
| [policy-sentinel](https://atniclimate.github.io/policy-sentinel/) | [guides](policy-sentinel) |
| [TERRA](https://atniclimate.github.io/TERRA/) | [guides](TERRA) |
| [TieredSovereignDataFramework](https://atniclimate.github.io/TieredSovereignDataFramework/) | [guides](TieredSovereignDataFramework) |

Websites are `https://atniclimate.github.io/[tool]/`;
repositories are `https://github.com/atniclimate/[tool]/`;
guides live in folders of this repo as `[tool]/README.md` and `[tool]/[topic].md` files.
One tool,
[ocr-engine-next](ocr-engine-next),
is not included in the above table as it is a private repo.
However, it is useful to examine
how it keeps material private for sovereignty reasons.

The following prompts to Gemini 3.8 Flash and 4 Neon in Antigravity
were used to develop these guides:

- *Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
as a guide, explain concisely how this repo gets deployed.
`https://atniclimate.github.io/[tool]/`. Avoid duplication of content. Use mermaid for any flowchart.*
- *How does this repo access data on the web? Refer to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html) to provide a concise story.*
- *Document in a concise way how this `[tool]` approaches data sovereignty and uses the Tiered Data Sovereignty Framework.*
- *Check if `../pfGuides/[tool]/deploy.md` needs updates based on recent changes to this repo.*

The first prompt was actually boot-strapped from an initial prompt for the
`dynamic-drought-module`.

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

## Document Tools Pages

The following pages were developed by Brian in the
[Document Tools](https://github.com/byandell/DocumentTools) resource
based on discussion with and repos of Patrick along with the guides herein.

- [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
  - [Severless Slide Deck](https://byandell.github.io/DocumentTools/quarto/serverless.html)
- [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/harness.html#harness-for-document-content-analysis)
- [Access Data](https://byandell.github.io/DocumentTools/datasci/access.html)
- [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign.html)
