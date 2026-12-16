# Power BI Report Implementation Inventory

**Project:** Project Elevate — Smart Manufacturing: Equipment Reliability & Maintenance Analytics  
**Report:** `RPT_01_Manufacturing_Analytics`  
**Semantic model:** `SM_01_Manufacturing_Analytics`  
**Version:** 1.0  
**Report acceptance:** December 15, 2026  
**Evidence collection:** December 16, 2026

## 1. Report purpose

The report supports descriptive equipment reliability and maintenance analysis using the synthetic AI4I 2020 Predictive Maintenance dataset. It enables exploration of machine failure rates, failure types, operating conditions and data quality.

## 2. Report page inventory

| Page | Implemented visuals | Baseline results |
|---|---|---|
| Executive Overview | Four KPI cards, product-type failure-rate column chart, failure-type distribution bar chart | 10,000 observations; 339 machine failures; 3.39% failure rate; 96.61% non-failure rate |
| Failure Type Analysis | Four KPI cards, ranked bar chart, donut chart | 373 failure-type occurrences; 348 observations with failure types; HDF leads with 115 occurrences (30.83%) |
| Operating Conditions Analysis | Four KPI cards, two interval-based column charts, speed/torque scatter chart, comparison matrix | Average temperature difference 10.00 K; speed 1,539 RPM; torque 39.99 Nm; tool wear 107.95 min |
| Data Quality Overview | Four KPI cards, status bar chart, failure-status matrix, explanatory note | 9,973 passed (99.73%); 27 warnings (0.27%) |

All pages contain Product Type and Data Quality Status slicers. The captured baseline has both set to All.

## 3. Business insights

- Product type L has the highest observed failure rate (3.92%), compared with M (2.77%) and H (2.09%).
- HDF, OSF and PWF account for 308 of 373 failure-type occurrences (82.57%). Occurrences are not equivalent to distinct machine failures.
- Tool wear of 200 minutes or more is associated with a 15.36% observed failure rate; temperature difference below 9 K is associated with a 10.24% rate. These groups may overlap.
- Failure observations show higher average torque and tool wear than non-failure observations.
- All 27 failure-flag inconsistency warnings are retained for transparency.

## 4. Evidence and export register

| Artifact | Intended repository location | Status as of evidence collection |
|---|---|---|
| Executive Overview | `Evidence/PowerBI/RPT_01_Executive_Overview.png` | Screenshot reviewed |
| Failure Type Analysis | `Evidence/PowerBI/RPT_02_Failure_Type_Analysis.png` | Screenshot reviewed |
| Operating Conditions Analysis | `Evidence/PowerBI/RPT_03_Operating_Conditions_Analysis.png` | Screenshot reviewed |
| Data Quality Overview | `Evidence/PowerBI/RPT_04_Data_Quality_Overview.png` | Screenshot reviewed |
| PDF report | `PowerBI/Report/RPT_01_Manufacturing_Analytics.pdf` | Export available; local save pending confirmation |
| Live-connected PBIX | `PowerBI/Report/RPT_01_Manufacturing_Analytics.pbix` | Download available; local save pending confirmation |
| Semantic model definition | `PowerBI/Semantic-Model/SM_01_Manufacturing_Analytics.tmdl` | Saved, as confirmed by project author |
| DAX measure definitions | `PowerBI/DAX/MeasuresBI.tmdl` | Saved, as confirmed by project author |

Screenshot paths are the intended local naming convention. Uploaded review copies were WebP; the first was named RPT_01_Execute_Overview.webp. Confirm actual repository names and extensions when publishing. The first two screenshots include report navigation tabs; the remaining two show the report canvas.

## 5. Validation and acceptance

The report was accepted on December 15, 2026, following report interaction checks, business requirements review and seven SQL reconciliation queries (VAL_14–VAL_20). No numerical discrepancies were identified within the reconciliation scope. The four report pages address the five approved business questions. No additional report execution or validation was performed for this inventory.

## 6. Portability and analytical limitations

- The available PBIX download uses a live connection to the online semantic model; a report-and-data PBIX is unavailable in the displayed download dialog. Access to the online model is required for interactive use.
- PDF and screenshots provide static evidence, not interactive functionality.
- The dataset is synthetic and has no actual observation timestamps or asset identifiers. Results are descriptive associations, not causal findings or predictive model outputs.
- The scatter chart may display a subset of observations due to Power BI visual data reduction.
- No actual downtime, maintenance savings or equipment availability outcomes are established.
- Review exported files for environment-specific connection details and sensitive metadata before public publication. Preserve the original exports locally.
