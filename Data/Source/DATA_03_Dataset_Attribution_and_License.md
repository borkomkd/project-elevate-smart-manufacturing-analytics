# Dataset Attribution and Licensing

**Project:** Project Elevate — Smart Manufacturing: Equipment Reliability & Maintenance Analytics  
**Version:** 1.0  
**Date:** December 15, 2026

## 1. Original dataset

- **Title:** AI4I 2020 Predictive Maintenance Dataset
- **Publisher:** UCI Machine Learning Repository
- **Year:** 2020
- **DOI:** https://doi.org/10.24432/C5HS5C
- **Source:** https://archive.ics.uci.edu/dataset/601/ai4i+2020+predictive+maintenance+dataset
- **Original file:** `ai4i2020.csv`
- **Dataset:** 10,000 synthetic manufacturing observations, 14 original columns.

## 2. Citation

AI4I 2020 Predictive Maintenance Dataset [Dataset]. (2020). UCI Machine Learning Repository. https://doi.org/10.24432/C5HS5C.

The repository also identifies S. Matzka (2020), *Explainable Artificial Intelligence for Predictive Maintenance Applications*, as the introductory paper.

## 3. License

The official UCI dataset page identifies the dataset license as **Creative Commons Attribution 4.0 International (CC BY 4.0)**.

- License summary: https://creativecommons.org/licenses/by/4.0/
- Legal code: https://creativecommons.org/licenses/by/4.0/legalcode

The license permits sharing and adaptation, including commercial use, subject to its terms. Retain appropriate attribution, supplied copyright and license notices, a link to the license, and an indication of modifications. Do not imply endorsement by the original creators or impose additional restrictions on the licensed data.

## 4. Project use and modifications

| Artifact | Treatment |
|---|---|
| Original source CSV | Preserved unchanged according to project acceptance |
| `../Batches/manufacturing_batch_001.csv` through `manufacturing_batch_005.csv` | Derived CSV partitions for simulated incremental ingestion based on UDI |
| Bronze, Silver and Gold tables | Ingestion, validation, derived attributes and analytical restructuring |
| Power BI report | Descriptive aggregation and visualization |

The batches simulate ingestion and do not represent actual event timestamps. The project retains 27 failure-flag inconsistencies as data quality warnings. The dataset is synthetic; the analysis does not establish actual equipment downtime, maintenance savings or causal effects.

## 5. Attribution for repository reuse

This project uses the AI4I 2020 Predictive Maintenance Dataset (2020), published by the UCI Machine Learning Repository, https://doi.org/10.24432/C5HS5C, licensed under CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/). The original dataset is preserved separately; derived batches, validated tables and analytical outputs were prepared for Project Elevate by Borko Premetarov. Changes include simulated batch partitioning, data quality classification, derived attributes and analytical modeling. No endorsement by the dataset creators or UCI is implied.

## 6. Publication scope

The dataset and derived data retain their applicable CC BY 4.0 attribution obligations. Any separate license chosen for original project code or documentation must not override the dataset license. Include a link to this document in the repository README and retain attribution when distributing data separately. Preserve any notices supplied with the original dataset.

License verified against the official UCI dataset page on December 15, 2026. Local file identity and preservation are based on project acceptance confirmations, not a new checksum comparison.
