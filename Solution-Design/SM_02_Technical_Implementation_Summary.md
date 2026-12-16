# Project Elevate — Smart Manufacturing Analytics
## Technical Implementation Summary

**Author:** Borko Premetarov  
**Version:** 1.0  
**Date:** 17 December 2026  
**Project type:** Portfolio simulation — Equipment Reliability & Maintenance Analytics

## 1. Solution overview

The solution transforms the synthetic AI4I 2020 Predictive Maintenance dataset into a validated analytical model and four-page Power BI report. It demonstrates an end-to-end Microsoft Fabric workflow, from simulated incremental ingestion to business decision support. It is descriptive analytics, not a trained predictive maintenance model or a production deployment.

## 2. Technology stack

| Technology | Purpose |
|---|---|
| Microsoft Fabric | Integrated analytics workspace |
| OneLake and Lakehouse | Storage of source files and Delta tables |
| Fabric notebooks and Spark SQL | Ingestion, transformation and data quality |
| Fabric Data Factory pipeline | Sequential orchestration and execution monitoring |
| SQL analytics endpoint and T-SQL | Analytical access and independent reconciliation |
| Power BI and Direct Lake | Semantic modeling and interactive reporting |
| DAX and TMDL | Measures and semantic model documentation |
| Git and GitHub | Version control and public portfolio evidence |

## 3. Solution architecture

Workspace: `PE_Fabric02_SmartManufacturing`. Lakehouse: `LH_Manufacturing`.

```mermaid
flowchart TD
    A[AI4I source CSV] --> B[Five simulated batch files]
    B --> C[Bronze raw table]
    C --> D[Silver validated table]
    D --> E[Gold analytical tables]
    E --> F[SQL analytics endpoint]
    F --> G[Power BI semantic model]
    G --> H[Four-page Power BI report]
    P[Fabric orchestration pipeline] -.-> C
    P -.-> D
    P -.-> E
    F --> V[SQL validation and reconciliation]
```

The diagram describes logical data flow, not the physical query execution path of Direct Lake. See [solution architecture](../Solution-Design/Smart_Manufacturing_Solution_Architecture.md) and [native Fabric lineage](../Evidence/Workspace/WS_03_Fabric_Lineage_View.png).

## 4. Data ingestion

The original CSV contains 10,000 observations. Five batch files simulate incremental delivery using UDI, not timestamps. The parameterized Bronze notebook accepts a batch filename from the orchestration pipeline. Incremental ingestion testing addressed duplicate prevention; the final validated dataset contains 10,000 unique UDIs.

- [Source data and attribution](../Data/Source/)
- [Simulated batches](../Data/Batches/)
- [Parameterized Bronze notebook](../Notebooks/Bronze/NB_01_Bronze_Ingestion_Parameterized.ipynb)
- [Incremental ingestion test](../Notebooks/Bronze/NB_Test_Bronze_Incremental_Ingestion.ipynb)

## 5. Bronze layer

`bronze_manufacturing_raw` preserves the source observations for downstream processing and reconciliation. The original development notebook and incremental testing notebook are retained separately from the final orchestration path. The test table is not part of the final analytical model.

## 6. Silver layer

`silver_manufacturing_validated` applies eight data quality rules: required columns, unique and non-null UDI, required field completeness, full-row duplicate detection, valid product types, binary flags, basic physical sanity ranges, and failure flag consistency.

Derived fields support analysis of temperature difference, failure status, failure type count and data quality status. All 10,000 observations are retained: 9,973 passed and 27 have failure flag consistency warnings. The warnings are retained for transparency rather than silently corrected or discarded.

Implementation: [Silver transformation notebook](../Notebooks/Silver/NB_02_Silver_Transformation.ipynb).

## 7. Gold layer

| Table | Grain or purpose | Validated rows |
|---|---|---:|
| `gold_fact_observations` | One row per UDI | 10,000 |
| `gold_fact_failure_types` | One row per recorded positive failure type flag | 373 |
| `gold_dim_product_type` | Product type | 3 |
| `gold_dim_failure_type` | Failure type | 5 |
| `gold_dim_data_quality` | Data quality status | 2 |

The failure-type fact supports multiple failure types per observation. Its 373 occurrences are not equivalent to the 339 machine failure observations. Operating condition intervals support grouped reporting and meaningful sort order.

Implementation: [Gold transformation notebook](../Notebooks/Gold/NB_03_Gold_Transformation.ipynb).

## 8. Pipeline orchestration and monitoring

Final pipeline: `PL_01_Manufacturing_Orchestration`.

The three core notebooks run sequentially with success dependencies: parameterized Bronze ingestion, Silver transformation and Gold transformation. The `BatchFileName` parameter supplies the incoming file name. Fabric monitoring records execution outcomes and activity durations. A successful full run was recorded on 4 December 2026 following development and troubleshooting. This demonstrates orchestration, not an operational SLA or a production schedule.

See [pipeline evidence](../Evidence/Pipeline/) and [pipeline artifacts](../Pipeline/).

## 9. SQL analytics endpoint and validation

Twenty saved SQL queries cover layer integrity, data quality, source-to-target consistency, derived values, Gold referential integrity, operating condition profiling and report reconciliation. Queries VAL_01–VAL_13 address data and model validation; VAL_14–VAL_20 address report reconciliation.

The accepted results account for all 10,000 observations, with no duplicate or null UDIs in the validated layers and no identified discrepancies in the seven report reconciliation queries. This is scoped validation, not proof of correctness under every possible filter combination.

See [validation scripts](../SQL/Validation/) and [reconciliation scripts](../SQL/Reconciliation/).

## 10. Semantic model

`SM_01_Manufacturing_Analytics` contains six tables (five analytical tables and the dedicated `MeasuresBI` table), four relationships and 21 DAX measures. The analytical tables use Direct Lake; the calculated measures table uses Import mode.

Relationships connect Fact Observations to product type and data quality dimensions, Fact Failure Types to the failure type dimension, and Fact Failure Types to Fact Observations by UDI. Measures cover observation counts, failure rates, failure type ranking and share, operating condition averages and data quality metrics.

- [Semantic model TMDL](../PowerBI/Semantic-Model/SM_01_Manufacturing_Analytics.tmdl)
- [Measures TMDL](../PowerBI/DAX/MeasuresBI.tmdl)

The public model script uses placeholders for environment-specific connection details. It is documentation and a reconstruction aid, not a standalone deployable model without configuration.

## 11. Power BI reporting

Report: `RPT_01_Manufacturing_Analytics`.

| Page | Analytical purpose |
|---|---|
| Executive Overview | Overall failure rate, product segmentation and failure type distribution |
| Failure Type Analysis | Failure type occurrences, shares and leading categories |
| Operating Conditions Analysis | Wear and temperature intervals, speed/torque scatter and failure-group comparisons |
| Data Quality Overview | Passed and warning records, failure status reconciliation and warning explanation |

All four pages provide product type and data quality status slicers. The baseline report shows 10,000 observations, 339 machine failures, 3.39% failure rate and 27 data quality warnings. The report was accepted after business requirements validation and SQL reconciliation.

See [report PDF](../PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf) and [report screenshots](../Evidence/PowerBI/). The live-connected PBIX is retained privately and is not distributed in this repository.

## 12. Technical limitations and reproducibility

- The source is synthetic and lacks actual event timestamps and unique equipment asset identifiers. UDI identifies observations, not physical machines.
- Simulated batches do not represent a real chronological event stream.
- Descriptive associations do not establish causality or predict future failures. Actual downtime, cost savings and equipment availability cannot be measured from this dataset.
- The scatter visual may display a representative subset of points due to Power BI visual sampling.
- Reproduction requires a configured Fabric environment, appropriate access, source files, Lakehouse bindings, notebook and pipeline configuration, and replacement of connection placeholders.
- Public screenshots and PDF are static evidence; they do not provide live report interaction. The original connected PBIX and Git backup remain private.

## 13. Implementation status

The technical implementation and report acceptance are complete within the defined portfolio scope. The public repository preserves code, documentation and evidence for review. Further work on production security, scheduling, capacity sizing, deployment automation and real equipment data would require a separate engagement.

Related document: [Business Context and Requirements](../Business-Documentation/SM_01_Business_Context_and_Requirements.md).
