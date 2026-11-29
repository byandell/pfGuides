# pfGuides

Guides associated with
[Patrick Freeland](https://www.linkedin.com/in/patrickfreeland/)
projects with <https://github.com/atniclimate/>.
This is a collaboration between Patrick and [Brian](https://byandell.github.io/).

## DocumentTools Pages

The following pages were developed in
[DocumentTools](https://github.com/byandell/DocumentTools)
based on discussion with and repos of Patrick Freeland.

- [Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
- [Harness for Document Content Analysis](https://byandell.github.io/DocumentTools/AI/harness.html#harness-for-document-content-analysis)
- [Access Data](https://byandell.github.io/DocumentTools/datasci/access.html)
- [Data Sovereignty in Practice](https://byandell.github.io/DocumentTools/datasci/sovereign.html)

## Deploy, Access Data and use Sovereign Frameworks

This repo includes guides to how some of Patrick's
repos deploy to and access data from the web,
and use a data sovereignty framework.
The following prompts to Gemini 3.8 Flash and 4 Neon in Antigravity
were used:

- *Using [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html)
as a guide, explain concisely how this repo gets deployed.
`https://atniclimate.github.io/[repo-name]/`. Avoid duplication of content. Use mermaid for any flowchart.*
- How does this repo access data on the web? Refer to [Document Tools: Deploy a Serverless Interactive Website](https://byandell.github.io/DocumentTools/github/serverless.html) to provide a concise story.
- Check if `../pfGuides/deploy/[repo-name].md` needs updates based on recent changes to this repo.

Websites are `https://atniclimate.github.io/[repo-name]/`;
repositories are `https://github.com/atniclimate/[repo-name]/`;
documentation lives in `deploy/[repo-name].md`, `access/[repo-name].md` and `sovereign/[repo-name].md`.
One repo, `ocr-engine-next`, is not included in this table
as it is a private repo. However, it is useful to examine
how it keeps material private for sovereignty reasons.

| Website | Deploy | Access | Sovereign |
| --- | --- | --- | --- |
| [atni-task-force](https://atniclimate.github.io/atni-task-force/) | [deploy](deploy/atni-task-force.md) | [access](access/atni-task-force.md) | [sovereign](sovereign/atni-task-force.md) |
| [climate-curriculum](https://atniclimate.github.io/climate-curriculum/) | [deploy](deploy/climate-curriculum.md) | [access](access/climate-curriculum.md) | |
| [dynamic-drought-module](https://atniclimate.github.io/dynamic-drought-module/) | [deploy](deploy/dynamic-drought-module.md) | [access](access/dynamic-drought-module.md) | [sovereign](sovereign/dynamic-drought-module.md) |
| [policy-sentinel](https://atniclimate.github.io/policy-sentinel/) | [deploy](deploy/policy-sentinel.md) | [access](access/policy-sentinel.md) | [sovereign](sovereign/policy-sentinel.md) |
| [TERRA](https://atniclimate.github.io/TERRA/) | [deploy](deploy/TERRA.md) | [access](access/TERRA.md) | [sovereign](sovereign/TERRA.md) |
| [TieredSovereignDataFramework](https://atniclimate.github.io/TieredSovereignDataFramework/) | [deploy](deploy/TieredSovereignDataFramework.md) | [access](access/TieredSovereignDataFramework.md) | |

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
