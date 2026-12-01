# ResIST - Sovereign Strategy

## Prompt

Document in a concise way how this ResIST approaches data sovereignty and uses the Tiered Sovereign Data Framework.

## Response

ResIST treats **Tribal data sovereignty** as a set of fail-closed architectural invariants, operationalizing the [Tiered Sovereign Data Framework (TSDF)](https://atniclimate.github.io/TieredSovereignDataFramework/) (`T0`–`T3`) directly in policy, storage, and export code.

### 1. Sovereignty & Custody Controls

- **ATNI-controlled custody:** All source documents, extracted text, gazetteers, and reports stay in the gitignored `RESIST_DATA_DIR` (`./datapool/`, [datapool/README.md](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/datapool/README.md)); `main` holds software only, and `raw/` is append-only and content-addressed by SHA-256.
- **No generative alteration:** Data models reject AI-generated provenance (`FORBIDDEN_PROVENANCE` in [resist/models/**init**.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/models/__init__.py)). ResIST quotes ATNI's published text verbatim, preserves Tribal spellings, flags evidence gaps, and defers to the authoritative source PDF.
- **Offline & loopback containment:** Non-acquisition processes install a socket/DNS kill-switch ([netguard.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/netguard.py)), optional host firewall rules ([outbound-block-rules.ps1](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/scripts/firewall/outbound-block-rules.ps1)) block egress, and the local workspace enforces loopback-only `Host`/`Origin` headers ([guard.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/web/guard.py)) and `connect-src 'self'` CSP ([pages.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/web/pages.py)).
- **No contact or corpus leakage:** Pre-commit hooks ([pre-commit](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/scripts/hooks/pre-commit)) and export masking strip emails and phone numbers, and error paths report counts/types only—never quoting corpus text.

### 2. How ResIST Uses TSDF (`T0`–`T3`)

| TSDF Mechanism | Implementation in ResIST |
| :--- | :--- |
| **Derived, never asserted** | [policy.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/services/policy.py) ignores filenames and explicitly strips any `tsdf_tier` column from CSV manifests. Tier, rights, and quarantine status are derived solely from SHA-256 manifest membership (malformed/missing manifests fail closed). |
| **Classification rules** | 1. **`manifest-ncai.csv` member → `T1` (quarantined)** (`dg12-open`; overrides ATNI membership).<br>2. **`manifest-atni.csv` (`fetched`) resolution → `T0`** (`public-atni`), *unless* it is media-library convention material (`agenda`, `schedule`, `minutes`, `roster`, `committee report`, `slides`) → **`T3`**.<br>3. **Anything else → `T3` (`unreleased`)** by default. |
| **Monotonic propagation (`max_tier`)** | Tiers can only rise, never be downgraded ([resist/models/**init**.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/models/__init__.py), [edges.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/services/edges.py)):<br>• Document tier = `max_tier(source_policy, stored document.tier)`<br>• Work tier = max over its documents<br>• Edge tier = `max_tier(from_endpoint, to_endpoint)` (computed, never caller-supplied) |
| **Pool ceiling (`pool_max_tier`)** | `datapool/pool.yaml` sets the pool's maximum admissible tier (`T0`–`T3`; defaults to `T0` if absent, fails closed if invalid in [config.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/config.py)). Both ingestion ([ingest_atni.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/scripts/ingest_atni.py)) and queries (`readable_resolution_ids()` in [policy.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/services/policy.py)) refuse quarantined or over-ceiling records before opening them. |
| **Public release gate (`T0` only)** | [build_pages.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/scripts/build_pages.py) requires every exported resolution to be `T0` and non-quarantined, refuses pools with any edge above `T0`, excludes drafts/copies, rebuilds a fresh `ALLOW`-listed database with masked contacts, and stamps `capabilities.json` with `"tier_max": "T0"`. [export_files.py](file:///Users/brianyandell/Documents/GitHub/pf/ResIST/resist/web/export_files.py) re-validates the export against current manifests before serving it locally. |
