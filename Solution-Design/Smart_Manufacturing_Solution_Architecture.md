# Smart Manufacturing Analytics — Solution Architecture

**Project Elevate | Microsoft Fabric Project 02**  
**Version:** 1.0 | **Acceptance date:** 15 December 2026

## 1. Purpose and scope

The solution supports descriptive equipment reliability and maintenance analytics using the synthetic AI4I 2020 Predictive Maintenance dataset. It identifies observed failure patterns and conditions warranting further maintenance investigation. It does not implement machine learning, predict future failures or establish causal relationships.

## 2. Architecture overview

![Smart Manufacturing Solution Architecture](Smart_Manufacturing_Solution_Architecture.png)

The solution uses a single Microsoft Fabric Lakehouse with Bronze, Silver and Gold Delta tables. A parameterized pipeline orchestrates notebook execution. The SQL analytics endpoint supports validation and is the upstream dependency of the Power BI semantic model in the native Fabric lineage view.

```mermaid
flowchart LR
    A[AI4I CSV batches] --> B[Bronze]
    B --> C[Silver]
    C --> D[Gold]
    D --> E[SQL analytics endpoint]
    E --> F[Semantic model]
    F --> G[Power BI report]
    G --> H[Maintenance investigation priorities]
    P[Orchestration pipeline] -.-> B
    P -.-> C
    P -.-> D
    E -.-> V[SQL validation and reconciliation]
```

Solid arrows represent logical data and analytical flow; dashed arrows represent orchestration or validation. This is a logical architecture, not a reproduction of the native lineage graph.

## 3. Implemented components

| Component | Fabric item | Responsibility |
|---|---|---|
| Workspace | `PE_Fabric02_SmartManufacturing` | Solution organization |
| Lakehouse | `LH_Manufacturing` | Bronze, Silver and Gold storage |
| Bronze notebook | `NB_01_Bronze_Ingestion_Parameterized` | Parameterized incremental ingestion |
| Silver notebook | `NB_02_Silver_Transformation` | Transformation and quality checks |
| Gold notebook | `NB_03_Gold_Transformation` | Analytical facts and dimensions |
| Pipeline | `PL_01_Manufacturing_Orchestration` | Sequential notebook execution |
| SQL analytics endpoint | `LH_Manufacturing` | SQL access and reconciliation |
| Semantic model | `SM_01_Manufacturing_Analytics` | Relationships and reusable DAX measures |
| Report | `RPT_01_Manufacturing_Analytics` | Four interactive analytical pages |

The original Bronze notebook, incremental ingestion test notebook and earlier orchestration pipeline are retained as development and testing artifacts. See the [workspace inventory](../Evidence/Workspace/WS_02_Fabric_Workspace_Item_Inventory.md) and [native lineage evidence](../Evidence/Workspace/WS_03_Fabric_Lineage_View.png).

## 4. Medallion architecture

### Bronze

`bronze_manufacturing_raw` preserves the 10,000 source observations. CSV batches simulate incremental ingestion using UDI; they do not represent actual time-based arrivals.

### Silver

`silver_manufacturing_validated` contains transformed observations and data quality classifications. Eight rules cover required columns, UDI integrity, required values, duplicate rows, product type, binary flags, physical sanity checks and failure flag consistency. The final distribution is 9,973 passed and 27 warning records. Warnings are retained for analytical transparency.

### Gold

| Table | Grain or purpose |
|---|---|
| `gold_fact_observations` | One row per observation (UDI) |
| `gold_fact_failure_types` | One row per recorded positive failure-type occurrence |
| `gold_dim_product_type` | Product type classification |
| `gold_dim_data_quality` | Data quality status classification |
| `gold_dim_failure_type` | Failure type classification |

The Gold model preserves 10,000 observations and 373 failure-type occurrences. Failure-type occurrences are not equivalent to machine failures.

## 5. Orchestration and monitoring

The final pipeline executes Bronze, Silver and Gold notebook activities sequentially using success dependencies. The batch filename is parameterized. Native lineage confirms the notebook associations; the pipeline configuration and run history are separate evidence of execution order and results. A successful end-to-end run was recorded on 4 December 2026. Pipeline monitoring is used to review execution outcomes.

## 6. Validation and analytical consumption

Spark SQL and T-SQL checks support data integrity, cross-layer reconciliation, dimension integrity and reporting validation. Seven dedicated SQL-to-Power BI reconciliation queries (VAL_14 through VAL_20) were accepted with no identified numerical discrepancies within their tested scope.

The native lineage confirms Lakehouse → SQL analytics endpoint → semantic model → report. It does not by itself establish the semantic model storage mode or all internal table-level transformations.

## 7. Reporting and business decision support

The accepted report contains Executive Overview, Failure Type Analysis, Operating Conditions Analysis and Data Quality Overview. Baseline results include 10,000 observations, 339 machine failures, a 3.39% machine failure rate and a 99.73% data quality pass rate. The report supports investigation of tool wear, thermal conditions, mechanical load, failure types and data quality inconsistencies.

## 8. Limitations

The source is synthetic and lacks actual timestamps and asset identifiers. Associations are descriptive, not causal. Scatter visualization may display a subset of observations. The solution does not quantify actual downtime, availability, maintenance savings or production impact. Maintenance priorities require operational context before implementation.

## 9. Evidence and release status

Report v1.0 was accepted on 15 December 2026. Workspace inventory and lineage screenshots support this logical architecture. Exact pipeline activity settings and exportable artifacts are preserved separately during evidence collection. The architecture diagram focuses on the final solution rather than all experimental items.
