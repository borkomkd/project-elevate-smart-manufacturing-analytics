# Project Elevate — Smart Manufacturing Analytics
## Validation and Acceptance Summary

**Author:** Borko Premetarov  
**Version:** 1.0  
**Report acceptance:** 15 December 2026  
**Scope:** Portfolio demonstration using synthetic manufacturing observations

## 1. Validation scope

Validation covered incremental ingestion, Bronze–Silver–Gold transformations, data quality, orchestration, semantic modeling, report reconciliation and business requirements. This summary consolidates previously recorded results; it does not represent a new test execution or production certification.

## 2. Data integrity

| Check | Recorded result |
|---|---|
| Bronze observations | 10,000 |
| Silver observations | 10,000 |
| Gold fact observations | 10,000 |
| Unique UDI in each observation layer | 10,000 |
| Duplicate or null UDI | 0 |
| Bronze–Silver UDI and original-data differences | 0 in both directions |
| Silver–Gold UDI and reconstructed-data differences | 0 in both directions |
| Silver derived-column validation errors | 0 across six tested derivations |

## 3. Data quality

| Rule | Scope |
|---|---|
| DQ-01 | Required columns |
| DQ-02 | Unique, non-null UDI |
| DQ-03 | Required fields non-null |
| DQ-04 | Full-record duplicates |
| DQ-05 | Valid product types L, M and H |
| DQ-06 | Binary failure flags |
| DQ-07 | Basic physical sanity ranges |
| DQ-08 | Machine failure and individual failure flag consistency |

The final Silver classification contains 9,973 PASSED records (99.73%) and 27 WARNING records (0.27%). Warnings comprise 18 observations with individual failure flags but no machine failure flag and nine machine failure observations without an individual failure flag. All were retained for analytical transparency. A pass classification indicates compliance with the implemented rules, not independently verified real-world accuracy.

## 4. Incremental ingestion

Five simulated ingestion batches were processed using a parameterized Bronze notebook. Incremental ingestion testing and final record integrity checks support duplicate prevention within the tested scenarios. UDI-based batches simulate incremental arrival; they do not establish chronological order or real-time ingestion.

## 5. Pipeline validation

The final pipeline, `PL_01_Manufacturing_Orchestration`, executes parameterized Bronze ingestion, Silver transformation and Gold transformation sequentially. The recorded final full run on 4 December 2026 succeeded. Earlier failed runs were retained in monitoring history; a documented Spark SQL configuration issue was corrected before successful execution. This demonstrates tested orchestration, not a guarantee of future operational reliability.

## 6. Gold layer validation

| Table or check | Recorded result |
|---|---:|
| Observation fact | 10,000 rows |
| Failure-type fact | 373 rows |
| Product type dimension | 3 rows |
| Data quality dimension | 2 rows |
| Failure type dimension | 5 rows |
| Orphan records across four tested relationships | 0 |
| Silver–Gold failure occurrence differences | 0 in both directions |
| Duplicate or null dimension primary and business keys | 0 |

## 7. Semantic model validation

The semantic model supports observation-level and failure-type analysis through the Gold facts and dimensions. Relationship integrity was checked through SQL; report slicers and measures were tested across selected product-type and data-quality contexts. Failure occurrences are distinct from machine failures: 373 individual flags occur across 348 observations, while 339 observations have a machine failure flag.

## 8. SQL validation and Power BI reconciliation

The repository preserves 13 layer-validation queries (VAL_01–VAL_13) and seven report-reconciliation queries (VAL_14–VAL_20).

| Query | Reconciliation scope | Recorded outcome |
|---|---|---|
| VAL_14 | Executive KPIs | Matched |
| VAL_15 | Failure-type counts, shares and ranks | Matched |
| VAL_16 | Operating condition averages | Matched |
| VAL_17 | Tool wear interval failure rates | Matched |
| VAL_18 | Temperature difference interval failure rates | Matched |
| VAL_19 | Failure versus non-failure operating conditions | Matched |
| VAL_20 | Data quality distribution and failure status | Matched |

No numerical discrepancies were identified within the seven reconciliation queries and their tested report scope. This does not imply exhaustive validation of every possible filter combination or scatter-plot point.

### Accepted baseline

| Metric | Value |
|---|---:|
| Total observations | 10,000 |
| Machine failures | 339 |
| Non-failure observations | 9,661 |
| Machine failure rate | 3.39% |
| Non-failure rate | 96.61% |
| Failure-type occurrences | 373 |
| Observations with failure types | 348 |
| Most frequent failure type | HDF (115; 30.83%) |
| Tool wear 200+ minutes failure rate | 15.36% |
| Temperature difference below 9 K failure rate | 10.24% |
| Data quality pass rate | 99.73% |

## 9. Business acceptance

| Business question | Accepted analytical coverage |
|---|---|
| Which observations are associated with failures? | Aggregate and segment analysis; sampled observation-level scatter exploration |
| Which operating conditions have higher failure rates? | Tool wear and temperature difference intervals |
| How do temperature, speed, torque and wear relate to failure status? | Group averages and speed–torque scatter analysis |
| Which failure types occur most frequently? | Counts, shares and ranking |
| Where should maintenance investigations focus? | Evidence-informed investigation priorities for wear, thermal conditions, mechanical load, failure mechanisms and data quality |

All five business questions were accepted within the descriptive scope. Investigation priorities are recommendations, not validated maintenance interventions.

## 10. Known limitations

- Synthetic AI4I 2020 dataset; no production performance claims.
- No actual timestamps or persistent equipment identifiers for longitudinal asset analysis.
- Descriptive associations do not establish causality or predictive model performance.
- Scatter visualization may display a subset of significant points.
- No dedicated observation register, measured downtime, availability, cost savings or maintenance ROI.
- The public semantic model uses sanitized connection placeholders; deployment requires an authorized Fabric environment and configuration.
- The live-connected PBIX is retained privately; public report evidence consists of static exports and screenshots.

## 11. Final acceptance

The four report pages — Executive Overview, Failure Type Analysis, Operating Conditions Analysis and Data Quality Overview — were accepted on 15 December 2026. The recorded final report state used unfiltered baseline slicers, with Executive Overview as the opening page. All five business questions and seven report reconciliation queries were accepted, with no outstanding report acceptance blockers identified.

**Status:** Accepted for portfolio demonstration within the documented scope. This is author acceptance, not external customer sign-off or production readiness approval.

## Supporting repository evidence

- [SQL validation scripts](../../SQL/Validation/)
- [SQL reconciliation scripts](../../SQL/Reconciliation/)
- [Pipeline evidence](../../Evidence/Pipeline/)
- [Semantic model evidence](../../Evidence/Semantic-Model/)
- [Power BI screenshots](../../Evidence/PowerBI/)
- [Power BI report PDF](../../PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf)
- [Technical implementation summary](../../Solution-Design/SM_02_Technical_Implementation_Summary.md)
