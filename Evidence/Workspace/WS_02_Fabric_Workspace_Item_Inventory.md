# Fabric Workspace Item Inventory

**Project:** Project Elevate — Smart Manufacturing: Equipment Reliability & Maintenance Analytics  
**Workspace:** `PE_Fabric02_SmartManufacturing`  
**Inventory date:** December 15, 2026  
**Evidence ID:** WS-02  
**Report release:** v1.0

## Purpose

Record the visible Microsoft Fabric workspace components for technical documentation, artifact preservation and portfolio publication.

## Workspace evidence

![Fabric workspace overview](WS_01_Fabric_Workspace_Overview.png)

The supplied workspace screenshot shows 11 items, including the SQL analytics endpoint nested under the Lakehouse.

## Item inventory

| ID | Exact item name | Item type | Proposed responsibility / classification |
|---|---|---|---|
| WS-I01 | `LH_Manufacturing` | Lakehouse | Bronze, Silver and Gold data storage |
| WS-I02 | `LH_Manufacturing` | SQL analytics endpoint | SQL validation and reconciliation |
| WS-I03 | `NB_01_Bronze_Ingestion` | Notebook | Original ingestion development artifact |
| WS-I04 | `NB_01_Bronze_Ingestion_Parameterized` | Notebook | Parameterized incremental ingestion |
| WS-I05 | `NB_02_Silver_Transformation` | Notebook | Transformation and data quality validation |
| WS-I06 | `NB_03_Gold_Transformation` | Notebook | Analytical fact and dimension tables |
| WS-I07 | `NB_Test_Bronze_Incremental_Ingestion` | Notebook | Incremental ingestion testing |
| WS-I08 | `PL_01_Manufacturing_Orchestration` | Pipeline | Final orchestration pipeline |
| WS-I09 | `PL_Manufacturing_Orchestration` | Pipeline | Earlier orchestration artifact |
| WS-I10 | `RPT_01_Manufacturing_Analytics` | Report | Accepted four-page Power BI report |
| WS-I11 | `SM_01_Manufacturing_Analytics` | Semantic model | Analytical relationships and DAX measures |

## Inventory summary

| Item type | Count |
|---|---:|
| Lakehouse | 1 |
| SQL analytics endpoint | 1 |
| Notebook | 5 |
| Pipeline | 2 |
| Report | 1 |
| Semantic model | 1 |
| **Total** | **11** |

## Evidence and limitations

- Item names, types and counts are verified against the supplied workspace screenshot.
- Responsibilities and development-versus-final classifications are based on implementation history and item naming; pipeline notebook bindings must be confirmed from the actual configuration.
- The screenshot does not establish the complete dependency graph, exportability or production readiness of the items.
- Preserve all five notebooks and both pipelines before trial expiration. Review exported artifacts and screenshots for sensitive information before public publication.
- Inventory acceptance and artifact export verification are separate activities.

## Status

Workspace inventory prepared; awaiting local saving and acceptance.
