# Project Elevate — Smart Manufacturing Analytics

**Equipment Reliability & Maintenance Insights | Microsoft Fabric | Power BI**

An end-to-end portfolio case study demonstrating how manufacturing observations can be transformed into validated analytical insights to support maintenance investigation and business decision-making.

**Release:** v1.0.0 | Independent portfolio simulation

## Start here

| Document | Purpose |
|---|---|
| [Consulting-style business case study](Documentation/Case-Study/SM_04_Consulting_Style_Business_Case_Study.md) | Findings, recommendations and potential business value |
| [Business context and requirements](Business-Documentation/SM_01_Business_Context_and_Requirements.md) | Business questions, scope and success criteria |
| [Technical implementation summary](Solution-Design/SM_02_Technical_Implementation_Summary.md) | End-to-end Fabric implementation |
| [Validation and acceptance summary](Documentation/Acceptance/SM_03_Validation_and_Acceptance_Summary.md) | Data integrity, reconciliation and acceptance evidence |
| [Power BI report (PDF)](PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf) | Static report accessible without Fabric access |

## Business challenge

Maintenance teams need to understand which operating conditions are associated with equipment failures, which failure types occur most frequently, and where further investigation should be prioritized.

## Project results

| Metric | Validated baseline |
|---|---:|
| Total observations | 10,000 |
| Machine failures | 339 |
| Machine failure rate | 3.39% |
| Failure type occurrences | 373 |
| Observations with failure types | 348 |
| Data quality passed records | 9,973 (99.73%) |
| Data quality warnings | 27 (0.27%) |

## Solution architecture

![Solution architecture](Solution-Design/Smart_Manufacturing_Solution_Architecture.png)

Source CSV → simulated incremental batches → Fabric Lakehouse (Bronze → Silver → Gold) → SQL analytics endpoint / Direct Lake semantic model → Power BI report.

- Bronze: parameterized ingestion and incremental loading.
- Silver: validation, derived attributes and transparent warning classification.
- Gold: two analytical fact tables and three dimensions.
- Orchestration: sequential Fabric notebook activities in a data pipeline.
- Semantic model: six tables, including a dedicated measures table, four relationships and 21 DAX measures.
- Validation: 20 SQL scripts, including seven report reconciliation queries.

See [solution architecture documentation](Solution-Design/Smart_Manufacturing_Solution_Architecture.md).

## Business insights

- Observations with tool wear of 200 minutes or more had a 15.36% machine failure rate, compared with 3.39% overall.
- Observations with a temperature difference below 9 K had a 10.24% failure rate.
- Heat dissipation, overstrain and power failure flags accounted for 82.57% of all failure type occurrences.
- Failure observations had higher average torque and tool wear than non-failure observations.
- All 27 failure-flag inconsistencies were retained and explicitly classified as warnings.

These findings suggest investigation priorities, not proven causes or validated maintenance thresholds. Prioritize further assessment of tool wear, thermal conditions, mechanical load, common failure mechanisms and data quality, subject to real equipment criticality and operational evidence.

## Power BI report

| Page | Analytical purpose |
|---|---|
| Executive Overview | Failure KPIs and product-type comparison |
| Failure Type Analysis | Failure-type frequency and share |
| Operating Conditions Analysis | Wear, temperature difference, speed and torque relationships |
| Data Quality Overview | Validation outcomes and warning transparency |

[View the static report (PDF)](PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf)

![Executive Overview](Evidence/PowerBI/RPT_01_Executive_Overview.png)

Additional report pages: [Failure Type Analysis](Evidence/PowerBI/RPT_02_Failure_Type_Analysis.png) · [Operating Conditions Analysis](Evidence/PowerBI/RPT_03_Operating_Conditions_Analysis.png) · [Data Quality Overview](Evidence/PowerBI/RPT_04_Data_Quality_Overview.png).

## Repository structure

| Directory | Contents |
|---|---|
| `Business-Documentation/` | Business requirements and context |
| `Solution-Design/` | Architecture and design documentation |
| `Data/` | Source dataset, attribution and simulated batches |
| `Notebooks/` | Bronze, Silver, Gold and ingestion testing notebooks |
| `Pipeline/` | Orchestration configuration and run history |
| `SQL/` | Data validation and report reconciliation scripts |
| `PowerBI/` | Semantic model, DAX definitions and report artifacts |
| `Evidence/` | Implementation and validation screenshots |
| `Documentation/` | Validation, acceptance and case study documentation |

## Technologies

Microsoft Fabric, OneLake, Lakehouse, Spark SQL, Delta tables, Data Factory pipelines, T-SQL, Direct Lake, Power BI, DAX and TMDL.

## Validation and reproducibility

The accepted report covers four pages and five business questions. Seven SQL reconciliation queries found no numerical discrepancies within the tested scope. All 10,000 source observations were accounted for.

The notebooks and model definitions are Fabric-specific and may require environment configuration. The live-connected PBIX is retained privately and is not included in this repository. The PDF and screenshots provide accessible static alternatives. The public semantic model TMDL uses placeholders for the Fabric SQL endpoint and database identifier; valid environment-specific values and permissions are required before deployment. TMDL scripts are implementation evidence, not a tested standalone deployment package.

## Dataset and limitations

The project uses the synthetic [AI4I 2020 Predictive Maintenance Dataset](https://archive.ics.uci.edu/dataset/601/ai4i+2020+predictive+maintenance+dataset), distributed under CC BY 4.0. See [dataset attribution and license](Data/Source/DATA_03_Dataset_Attribution_and_License.md).

The analysis is descriptive, not a predictive maintenance model. Incremental batches simulate ingestion rather than chronological events. The dataset does not provide actual downtime, maintenance costs or asset-level time histories. The scatter chart may display a subset of observations. Findings do not establish causality or realized business savings.

## Author

**Borko Premetarov** — Data Analyst | Business Intelligence | Digital Transformation

[Professional portfolio](https://borkomkd.github.io/)

Part of Project Elevate, a professional portfolio initiative focused on translating data into business value.
