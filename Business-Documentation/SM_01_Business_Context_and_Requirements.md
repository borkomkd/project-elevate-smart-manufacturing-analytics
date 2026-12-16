# Project Elevate — Smart Manufacturing Analytics

## Business Context and Requirements

| Document property | Value |
|---|---|
| Project | Equipment Reliability & Maintenance Analytics |
| Author | Borko Premetarov |
| Version | 1.0 |
| Date | 17 December 2026 |
| Classification | Public portfolio documentation |
| Engagement type | Simulated manufacturing analytics case study |

## 1. Business Context

Manufacturing organizations need reliable equipment and clear visibility into operating conditions to support maintenance planning. Fragmented operational observations and inconsistent failure classifications can make it difficult to identify patterns, compare operating conditions and prioritize further investigation.

This portfolio project demonstrates how Microsoft Fabric and Power BI can transform equipment observations into a validated analytical foundation for maintenance decision support. The scenario uses the synthetic AI4I 2020 Predictive Maintenance dataset rather than records from an actual customer.

## 2. Business Problem

The simulated business requires a consistent view of machine failure observations, failure types, operating conditions and data quality. Raw records alone do not provide an accessible, reconciled view of these indicators. The proposed solution addresses this analytical visibility gap; it does not establish that a real organization has experienced these problems.

## 3. Business Objectives

- Establish a reliable and traceable analytical dataset.
- Quantify machine failure observations and compare failure rates across relevant segments.
- Identify frequently recorded failure types and operating conditions associated with elevated observed failure rates.
- Make data quality inconsistencies visible without silently removing valid observations.
- Support evidence-based maintenance investigation priorities through accessible reporting.

## 4. Target Stakeholders

The following are intended stakeholder personas, not actual project participants.

| Stakeholder | Information need |
|---|---|
| Manufacturing management | Overall failure indicators and segment comparisons |
| Maintenance managers and engineers | Failure mechanisms and operating conditions requiring investigation |
| Operations teams | Equipment observation patterns and operating condition comparisons |
| Data and BI teams | Data integrity, reproducibility and metric definitions |

## 5. Business Questions

| ID | Business question | Primary report coverage |
|---|---|---|
| BQ-01 | Which observations and operating conditions are associated with machine failures? | Executive Overview; Operating Conditions Analysis |
| BQ-02 | Under which operating conditions are higher machine failure rates observed? | Operating Conditions Analysis |
| BQ-03 | How are temperature, rotational speed, torque and tool wear related to machine failure observations? | Operating Conditions Analysis |
| BQ-04 | Which failure types occur most frequently? | Failure Type Analysis |
| BQ-05 | Which areas should be prioritized for further maintenance investigation? | All four report pages and analytical interpretation |

BQ-01 is addressed through aggregate and segment-level analysis and sampled scatter-plot exploration, not a dedicated observation register. BQ-05 supports investigation recommendations rather than automated maintenance decisions.

## 6. Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | Ingest the source dataset through five simulated incremental batches into the Bronze layer. |
| FR-02 | Preserve source observations and prevent duplicate UDI records during incremental ingestion. |
| FR-03 | Apply data quality rules and derive analytical attributes in the Silver layer. |
| FR-04 | Retain and classify failure flag inconsistencies as warnings. |
| FR-05 | Build Gold fact and dimension tables for observation and failure-type analysis. |
| FR-06 | Orchestrate Bronze, Silver and Gold transformations through a Fabric pipeline with execution monitoring. |
| FR-07 | Expose analytical data through the SQL analytics endpoint and a Power BI semantic model with defined DAX measures. |
| FR-08 | Deliver four report pages: Executive Overview, Failure Type Analysis, Operating Conditions Analysis and Data Quality Overview. |
| FR-09 | Support filtering by product type and data quality status. |
| FR-10 | Reconcile report metrics against independently calculated SQL results within the defined validation scope. |

## 7. Non-Functional Requirements

| ID | Requirement |
|---|---|
| NFR-01 | Integrity: preserve unique observation identifiers and valid model relationships. |
| NFR-02 | Traceability: document source data, transformations, validation and execution evidence. |
| NFR-03 | Maintainability: separate ingestion, validation, analytical modeling and reporting responsibilities. |
| NFR-04 | Transparency: distinguish machine failure flags, individual failure-type occurrences and data quality warnings. |
| NFR-05 | Usability: provide consistent report layouts, readable indicators and meaningful filters. |
| NFR-06 | Publication privacy: exclude private connection artifacts and use placeholders for environment-specific connection values in the public model script. |

These are qualitative design requirements; no production SLA, throughput benchmark or formal security certification is claimed.

## 8. Data Quality Requirements

| Rule | Requirement |
|---|---|
| DQ-01 | Required source columns are present. |
| DQ-02 | UDI is unique and non-null. |
| DQ-03 | Required fields contain no null values. |
| DQ-04 | No full duplicate records exist. |
| DQ-05 | Product type belongs to L, M or H. |
| DQ-06 | Failure flags contain binary values. |
| DQ-07 | Operating values satisfy basic physical sanity checks. |
| DQ-08 | Failure flag inconsistencies are classified as warnings and retained for transparency. |

## 9. Project Scope

### In scope

- AI4I synthetic source data and simulated batch ingestion.
- Microsoft Fabric Lakehouse and Bronze, Silver and Gold architecture.
- Spark SQL transformations, pipeline orchestration and SQL validation.
- Power BI semantic modeling, DAX and four-page analytical reporting.
- Descriptive findings and proposed maintenance investigation priorities.

### Out of scope

- Machine learning prediction, remaining useful life estimation and real-time alerts.
- Actual asset-level maintenance scheduling or automated operational decisions.
- Time-series analysis, actual downtime, availability, maintenance costs and realized savings.
- Production deployment, integration with live industrial systems and production service guarantees.

## 10. Assumptions and Constraints

- The dataset contains 10,000 synthetic observations and 14 original fields. UDI identifies an observation, not a persistent physical asset.
- No actual observation timestamps are available. The five ingestion batches simulate incremental delivery using UDI, not chronological events.
- Machine failure rate is the proportion of observations flagged as machine failures; it is not a time-based equipment reliability measure.
- Multiple individual failure-type flags may occur in one observation. Their total is not equivalent to the number of machine failures.
- Observed associations do not establish causality or validate operational thresholds for real equipment.
- The scatter visual may display a sampled subset of observations.
- Public TMDL connection placeholders require environment-specific configuration; the private live-connected PBIX is not distributed in the public repository.

Dataset attribution and licensing are documented in [Dataset Attribution and License](../Data/Source/DATA_03_Dataset_Attribution_and_License.md).

## 11. Success Criteria and Acceptance Baseline

| ID | Acceptance criterion | Recorded result |
|---|---|---|
| SC-01 | Account for all source observations across the observation layers. | 10,000 observations reconciled |
| SC-02 | Preserve unique, non-null UDI values. | 10,000 unique UDI values; zero duplicate or null UDI values |
| SC-03 | Implement all eight data quality rules. | Eight rules implemented; 9,973 passed records and 27 retained warnings |
| SC-04 | Demonstrate incremental ingestion without duplicate observations. | Accepted during implementation validation |
| SC-05 | Demonstrate successful end-to-end pipeline execution and preserve evidence. | Successful execution recorded on 4 December 2026 |
| SC-06 | Reconcile Power BI metrics against SQL within the planned scope. | Seven reconciliation queries completed; no identified discrepancies within scope |
| SC-07 | Address all five business questions through reporting and interpretation. | Five questions accepted; four report pages completed |

The report was accepted on 15 December 2026. These results describe the portfolio implementation, not independently audited production performance.

## 12. Related Project Artifacts

- [Solution Architecture](../Solution-Design/Smart_Manufacturing_Solution_Architecture.md)
- [SQL Validation](../SQL/Validation/)
- [Power BI Reconciliation](../SQL/Reconciliation/)
- [Report Implementation Inventory](../PowerBI/Report/RPT_05_Report_Implementation_Inventory.md)
- [Power BI Report PDF](../PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf)

---

*Project Elevate — Connecting business requirements, data engineering, business intelligence and actionable analytical insight.*
