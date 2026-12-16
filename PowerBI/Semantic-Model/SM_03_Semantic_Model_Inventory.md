# Semantic Model Implementation Inventory

**Project:** Project Elevate — Smart Manufacturing: Equipment Reliability & Maintenance Analytics  
**Version:** 1.0 | **Date:** 16 December 2026

## Model overview

- Workspace: `PE_Fabric02_SmartManufacturing`
- Lakehouse: `LH_Manufacturing`
- Semantic model: `SM_01_Manufacturing_Analytics`
- Report: `RPT_01_Manufacturing_Analytics`
- Model structure: six tables, four relationships and 21 explicit DAX measures.
- Direct Lake storage is evidenced by the exported Dim Failure Type partition.

## Tables

| Model table | Gold source | Purpose |
|---|---|---|
| Fact Observations | gold_fact_observations | Observation-level analytics; 10,000 records |
| Fact Failure Types | gold_fact_failure_types | Individual failure flag occurrences; 373 records |
| Dim Product Type | gold_dim_product_type | Product type classification |
| Dim Data Quality | gold_dim_data_quality | Validation status classification |
| Dim Failure Type | gold_dim_failure_type | Failure mechanism classification |
| MeasuresBI | Dedicated measures table | Centralized DAX calculations |

## Relationships

The model diagram shows four one-to-many relationships with single-direction filtering from the one side to the many side.

| One side | Many side | Logical key |
|---|---|---|
| Dim Product Type | Fact Observations | ProductTypeKey |
| Dim Data Quality | Fact Observations | DataQualityKey |
| Fact Observations | Fact Failure Types | UDI |
| Dim Failure Type | Fact Failure Types | FailureTypeKey |

MeasuresBI is disconnected by design. Fact Failure Types and technical fields are hidden where appropriate for report authoring.

## DAX measure inventory

| Analytical area | Measures |
|---|---|
| Executive KPIs (5) | Total Observations; Machine Failures; Machine Failure Rate; Non-Failure Observations; Non-Failure Rate |
| Failure analysis (6) | Total Failure Type Occurrences; Observations with Failure Types; Failure Type Rank; Failure Type Share; Most Frequent Failure Type; Leading Failure Type Share |
| Operating conditions (6) | Average Air Temperature; Average Process Temperature; Average Temperature Difference; Average Rotational Speed; Average Torque; Average Tool Wear |
| Data quality (4) | Data Quality Passed Records; Data Quality Pass Rate; Data Quality Warning Records; Data Quality Warning Rate |

The hidden Placeholder column is not a measure. Exact expressions and formatting are preserved in the exported TMDL rather than reconstructed here.

## Previously accepted analytical results

| Metric | Baseline |
|---|---:|
| Total observations | 10,000 |
| Machine failures | 339 |
| Machine failure rate | 3.39% |
| Non-failure observations | 9,661 |
| Failure type occurrences | 373 |
| Observations with failure types | 348 |
| Passed records | 9,973 |
| Warning records | 27 |

Seven previously accepted SQL reconciliation queries (VAL_14–VAL_20) support the report baseline across its four pages. Failure flag occurrences are not equivalent to machine failures. The dataset is synthetic and supports descriptive analysis, not causal or predictive conclusions.

## Preserved artifacts

| Artifact | Purpose |
|---|---|
| [Semantic model overview](../../Evidence/Semantic-Model/SM_01_Semantic_Model_Overview.png) | Model structure and relationships |
| [DAX measures overview](../../Evidence/Semantic-Model/SM_02_DAX_Measures_Overview.png) | Measure list |
| [MeasuresBI.tmdl](../DAX/MeasuresBI.tmdl) | Native measure definitions and metadata |
| [SM_01_Manufacturing_Analytics.tmdl](SM_01_Manufacturing_Analytics.tmdl) | Model-level TMDL script generated from the semantic model root |
| [SQL reconciliation scripts](../../SQL/Reconciliation/) | Independent reconciliation queries |

## Export and publication notes

The TMDL scripts were generated in Fabric TMDL View and saved locally by the project author. No Apply operation is required for evidence collection. The screenshots and author confirmation support the export process; the complete local TMDL file contents have not been independently inspected. These scripts document model definitions, not a standalone deployable backup with data. Review source expressions, connection information and environment identifiers before public publication. Deployment in another environment may require rebinding data sources. Screenshot links assume the agreed PNG filenames.
