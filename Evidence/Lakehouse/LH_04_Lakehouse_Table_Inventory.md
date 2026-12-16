# Project Elevate — Smart Manufacturing Analytics
## Lakehouse Table Inventory

**Evidence ID:** LH-04  
**Version:** 1.0  
**Date:** 2026-12-15  
**Workspace:** `PE_Fabric02_SmartManufacturing`  
**Lakehouse:** `LH_Manufacturing`

## 1. Purpose and scope

This inventory documents the implemented Microsoft Fabric Lakehouse supporting Equipment Reliability & Maintenance Analytics. The physical inventory is based on the three Lakehouse screenshots reviewed on December 15, 2026. Core table counts and integrity results are drawn from previously completed project validation, not a new execution.

## 2. Physical organization

```text
LH_Manufacturing/
├── Tables/
│   └── dbo/
│       ├── bronze_manufacturing_raw
│       ├── bronze_manufacturing_raw_test
│       ├── gold_dim_data_quality
│       ├── gold_dim_failure_type
│       ├── gold_dim_product_type
│       ├── gold_fact_failure_types
│       ├── gold_fact_observations
│       └── silver_manufacturing_validated
└── Files/
    ├── incoming/
    │   ├── manufacturing_batch_001.csv
    │   ├── manufacturing_batch_002.csv
    │   ├── manufacturing_batch_003.csv
    │   ├── manufacturing_batch_004.csv
    │   └── manufacturing_batch_005.csv
    └── source/
```

Context and SystemContext are also visible in Explorer; their contents are outside this inventory. The contents of `Files/source/` are not displayed in the evidence. The original source dataset and batch files have been preserved locally in `Data/Source/` and `Data/Batches/`, respectively, as confirmed by the project owner.

| Incoming file | Displayed size | Displayed modification date |
|---|---:|---|
| manufacturing_batch_001.csv | 155 KB | 2026-11-23 |
| manufacturing_batch_002.csv | 157 KB | 2026-11-23 |
| manufacturing_batch_003.csv | 156 KB | 2026-11-23 |
| manufacturing_batch_004.csv | 157 KB | 2026-11-24 |
| manufacturing_batch_005.csv | 156 KB | 2026-11-24 |

The batches simulate incremental ingestion using UDI; modification dates are not manufacturing event timestamps.

## 3. Table inventory

Eight physical tables are visible under `dbo`: seven core tables and one testing table. Bronze, Silver and Gold are logical layer classifications rather than separate physical schemas.

| Layer | Table | Role and grain | Previously validated rows |
|---|---|---|---:|
| Bronze | `bronze_manufacturing_raw` | Raw ingestion; one row per UDI | 10,000 |
| Bronze — testing | `bronze_manufacturing_raw_test` | Development/testing artifact; excluded from core inventory | Not verified |
| Silver | `silver_manufacturing_validated` | Validated and enriched observation; one row per UDI | 10,000 |
| Gold | `gold_dim_data_quality` | One row per data quality status | 2 |
| Gold | `gold_dim_failure_type` | One row per failure type | 5 |
| Gold | `gold_dim_product_type` | One row per product type | 3 |
| Gold | `gold_fact_failure_types` | One row per UDI and positive failure type flag | 373 |
| Gold | `gold_fact_observations` | One row per manufacturing observation (UDI) | 10,000 |

The testing classification is based on the table name and prior incremental ingestion testing context. Its contents, count and current dependencies were not independently inspected in this evidence collection step. Retain it separately from the accepted core analytical inventory.

## 4. Medallion responsibilities

- **Bronze:** preserve ingested source observations and support parameterized incremental loading.
- **Silver:** validate data integrity, enrich operating-condition attributes and classify failure flag inconsistencies without discarding warning records.
- **Gold:** provide observation and failure-type facts with descriptive dimensions for SQL analytics and Power BI reporting.

## 5. Gold logical relationships

```mermaid
erDiagram
    gold_dim_product_type ||--o{ gold_fact_observations : ProductTypeKey
    gold_dim_data_quality ||--o{ gold_fact_observations : DataQualityKey
    gold_fact_observations ||--o{ gold_fact_failure_types : UDI
    gold_dim_failure_type ||--o{ gold_fact_failure_types : FailureTypeKey
```

These are logical key relationships previously checked for referential integrity; this diagram does not assert physically enforced database constraints or semantic-model filter directions.

## 6. Previously validated integrity summary

| Check | Result |
|---|---|
| Bronze, Silver and Gold observation counts | 10,000 each |
| Unique UDI in each observation table | 10,000 each |
| Duplicate or null UDI | 0 |
| Silver data quality PASSED | 9,973 (99.73%) |
| Silver data quality WARNING | 27 (0.27%) |
| Machine failure observations | 339 |
| Positive failure type occurrences | 373 across 348 observations |
| Bronze–Silver and Silver–Gold reconciliation | Zero identified differences within validated scope |
| Gold logical relationship orphan checks | Zero identified orphans across four relationships |

Warning records are retained for analytical transparency. The 373 failure type occurrences are not equivalent to 373 machine failures. Counts are historical validation results, not inferred from the Explorer screenshots.

## 7. Evidence references

- [LH-01 — Lakehouse overview](LH_01_Lakehouse_Overview.png)
- [LH-02 — Lakehouse Files structure](LH_02_Lakehouse_Files_Structure.png)
- [LH-03 — Lakehouse Tables structure](LH_03_Lakehouse_Tables_Structure.png)
- [Workspace inventory](../Workspace/WS_02_Fabric_Workspace_Item_Inventory.md)
- [Solution architecture](../../Solution-Design/Smart_Manufacturing_Solution_Architecture.md)

Screenshot links follow the agreed local PNG filenames. Uploaded review copies were WebP; if the local originals use WebP, adjust the extensions in the links accordingly.

## 8. Limitations and acceptance

The AI4I 2020 dataset is synthetic and supports descriptive analysis, not validated predictive maintenance or causal claims. It lacks actual event timestamps and equipment identifiers suitable for longitudinal asset analysis. Dataset redistribution permissions are addressed separately in Step 9.3.5. No new queries or modifications were required for this inventory. The document is prepared for project-owner review and acceptance.
