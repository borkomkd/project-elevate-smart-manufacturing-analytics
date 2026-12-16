# Project Elevate — Smart Manufacturing Analytics
## Equipment Reliability & Maintenance Insights

**Author:** Borko Premetarov  
**Version:** 1.0 | December 2026  
**Engagement type:** Independent consulting-style portfolio project

## 1. Engagement Snapshot

| Attribute | Description |
|---|---|
| Industry | Manufacturing |
| Business focus | Equipment reliability and maintenance decision support |
| Dataset | UCI AI4I 2020 Predictive Maintenance Dataset (synthetic) |
| Scope | 10,000 observations; descriptive and diagnostic exploration |
| Platform | Microsoft Fabric, Spark SQL, Delta Lake and Power BI |
| Deliverable | Validated analytical solution and four-page report |

## 2. Business Context and Challenge

Manufacturing decision-makers need reliable information about equipment failures and the operating conditions associated with them. Fragmented records and inconsistent failure classifications can make it difficult to identify where maintenance teams should focus their investigations.

This portfolio engagement models that challenge using a public synthetic dataset. It is not a commissioned customer engagement, and the current-state challenges are illustrative rather than findings from a real factory assessment.

## 3. Business Requirements

The solution addresses five questions:

1. Which observations and segments are associated with machine failures?
2. Which operating conditions exhibit higher observed failure rates?
3. How do temperature, rotational speed, torque and tool wear relate to failure status?
4. Which recorded failure types occur most frequently?
5. Which areas warrant further maintenance investigation?

The first question is addressed through aggregate and segment analysis and sampled scatter-plot exploration, not a dedicated observation-level register.

## 4. Solution and Implementation

The solution uses a Microsoft Fabric Lakehouse with Bronze, Silver and Gold layers. Five simulated ingestion batches support incremental ingestion testing; they are not chronological production events. Bronze preserves source records, Silver validates and enriches observations, and Gold provides analytical facts and dimensions. A parameterized pipeline orchestrates the transformations. The SQL analytics endpoint supports independent validation, and a Power BI semantic model delivers business measures and reporting.

![Solution architecture](../../Solution-Design/Smart_Manufacturing_Solution_Architecture.png)

[Architecture documentation](../../Solution-Design/Smart_Manufacturing_Solution_Architecture.md)

## 5. Analytical Findings

| Finding | Evidence | Business interpretation |
|---|---|---|
| Baseline failure rate | 339 / 10,000 = 3.39% | Reference point for segment comparisons |
| Product type | L: 3.92%; M: 2.77%; H: 2.09% | Investigate differences in operating profiles |
| Tool wear ≥200 min | 123 / 801 = 15.36%; 4.53× baseline | Candidate for wear-related maintenance investigation |
| Temperature difference <9 K | 147 / 1,435 = 10.24%; 3.02× baseline | Candidate for thermal-condition investigation |
| Leading failure types | HDF 115, OSF 98, PWF 95; combined 308 / 373 = 82.57% | Focus mechanism-specific investigation on frequent flags |
| Data quality | 9,973 passed; 27 warnings retained | Preserve visibility of inconsistent classifications |

Failure-type occurrences (373 across 348 observations) are not equivalent to machine failures (339). The elevated-wear and low-temperature-difference groups may overlap; their failure counts must not be added as distinct events.

### Operating conditions comparison

| Average measure | Failure | No failure |
|---|---:|---:|
| Air temperature (K) | 300.89 | 299.97 |
| Process temperature (K) | 310.29 | 310.00 |
| Temperature difference (K) | 9.40 | 10.02 |
| Rotational speed (RPM) | 1,496.49 | 1,540.26 |
| Torque (Nm) | 50.17 | 39.63 |
| Tool wear (min) | 143.78 | 106.69 |

Failure observations exhibit higher average torque and tool wear and lower average speed and temperature difference. These are descriptive associations, not evidence of causation.

## 6. Business Intelligence Deliverables

### Executive Overview
![Executive Overview](../../Evidence/PowerBI/RPT_01_Executive_Overview.png)

### Failure Type Analysis
![Failure Type Analysis](../../Evidence/PowerBI/RPT_02_Failure_Type_Analysis.png)

### Operating Conditions Analysis
![Operating Conditions Analysis](../../Evidence/PowerBI/RPT_03_Operating_Conditions_Analysis.png)

### Data Quality Overview
![Data Quality Overview](../../Evidence/PowerBI/RPT_04_Data_Quality_Overview.png)

[Full report PDF](../../PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf)

## 7. Recommended Maintenance Investigation Priorities

| Proposed priority | Recommended action | Evidence required before operational adoption |
|---|---|---|
| 1. Tool wear | Review inspection and replacement practices for high-wear conditions | Actual tool history, manufacturer guidance, inspection outcomes |
| 2. Thermal conditions | Investigate low temperature differences and cooling performance | Sensor calibration, environmental and cooling-system records |
| 3. Mechanical load | Examine torque and rotational speed jointly | Equipment specifications, load profiles, maintenance history |
| 4. Failure mechanisms | Review heat dissipation, overstrain and power failure classifications | Confirmed root-cause investigations and maintenance work orders |
| 5. Data quality | Investigate mismatched failure flags and improve classification controls | Source-system ownership, agreed definitions and correction procedures |

This is a proposed analytical investigation sequence, not a safety-critical maintenance schedule. Actual priorities require equipment criticality, safety, cost and downtime information. The observed intervals are not validated operational alarm thresholds.

## 8. Validation and Acceptance

The solution accounted for all 10,000 source observations, with unique UDI values and no identified record losses in the validated layer comparisons. Eight data quality rules were implemented; 27 flag inconsistencies were retained as warnings. The final pipeline executed successfully. Twenty SQL validation and reconciliation queries were collected, including seven report reconciliation queries. No numerical discrepancies were identified within the final reconciliation scope. All four report pages and five business questions were accepted within the portfolio project scope.

[Validation and acceptance summary](../Acceptance/SM_03_Validation_and_Acceptance_Summary.md)

## 9. Business Value and Impact

The demonstrated value is a consistent analytical foundation, transparent data quality reporting, reproducible validation and evidence-based prioritization of further investigation. The solution illustrates how decision-makers could compare operating conditions and focus maintenance discussions using shared metrics.

Potential benefits in a real deployment include better investigation prioritization and more informed maintenance planning. No actual reduction in downtime, maintenance costs or failure rates has been measured. Quantifying those benefits would require operational baselines, asset identifiers, timestamps, work orders, cost records and subsequent outcome measurement.

## 10. Limitations and Next Steps

The dataset is synthetic and lacks actual asset identifiers and timestamps. The solution does not predict future failures, establish causation, calculate equipment availability or demonstrate production readiness. Power BI scatter visualization may display a subset of observations. Public semantic-model documentation uses connection placeholders; the live-connected PBIX is retained privately and is not required to view the PDF or screenshots.

A real implementation should validate data with domain specialists, incorporate asset and maintenance histories, establish operational KPIs and evaluate interventions before introducing predictive models or automated maintenance alerts.

## 11. Consultant's Reflection

The project demonstrates the importance of connecting business questions to data architecture, quality controls, analytical measures and clear reporting. A technically successful pipeline alone does not establish business value. The analytical results must be interpretable, independently validated and communicated with their limitations.

## 12. Key Takeaway

Reliable maintenance decision support starts with trustworthy data and well-defined business questions. Microsoft Fabric and Power BI provide the technical foundation; disciplined validation and business interpretation turn that foundation into useful decision support.

## 13. Supporting Resources

- [Project repository](https://github.com/borkomkd/project-elevate-smart-manufacturing-analytics)
- [Dataset attribution and license](../../Data/Source/DATA_03_Dataset_Attribution_and_License.md)
- [SQL validation](../../SQL/Validation/)
- [SQL reconciliation](../../SQL/Reconciliation/)
- [Notebook implementation](../../Notebooks/)
- [Professional portfolio](https://borkomkd.github.io/)
