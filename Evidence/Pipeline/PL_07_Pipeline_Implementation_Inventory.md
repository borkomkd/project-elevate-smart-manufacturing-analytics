# Pipeline Implementation Inventory

**Project:** Project Elevate — Smart Manufacturing: Equipment Reliability & Maintenance Analytics  
**Version:** 1.0  
**Evidence review:** 16 December 2026

## 1. Scope

This document records the final Microsoft Fabric orchestration pipeline using six reviewed configuration and monitoring screenshots. It is a descriptive configuration inventory, not a native deployable pipeline definition.

## 2. Pipeline inventory

| Item | Role |
|---|---|
| `PL_01_Manufacturing_Orchestration` | Final core orchestration pipeline |
| `PL_Manufacturing_Orchestration` | Earlier development pipeline, recorded in the workspace inventory |

Workspace: `PE_Fabric02_SmartManufacturing`. The final pipeline orchestrates the Bronze, Silver and Gold notebooks associated with `LH_Manufacturing`.

## 3. Execution architecture

```mermaid
flowchart LR
    B[NB_Bronze_Ingestion] -->|On success| S[NB_Silver_Transformation]
    S -->|On success| G[NB_Gold_Transformation]
```

| Activity | Notebook | Dependency |
|---|---|---|
| `NB_Bronze_Ingestion` | `NB_01_Bronze_Ingestion_Parameterized` | First activity |
| `NB_Silver_Transformation` | `NB_02_Silver_Transformation` | Bronze succeeds |
| `NB_Gold_Transformation` | `NB_03_Gold_Transformation` | Silver succeeds |

The Bronze notebook name is truncated in the activity screenshot; its full name is recorded in the earlier workspace inventory. The Silver and Gold names are fully visible. Success dependencies are visible on the canvas.

## 4. Parameters and activity settings

| Setting | Value |
|---|---|
| Pipeline parameter | `BatchFileName` |
| Type | String |
| Default | `manufacturing_batch_005.csv` |
| Bronze base parameter | `BatchFileName` (String) |
| Bronze base parameter expression | `@pipeline().parameters.BatchFileName` |
| Session tag (all three activities) | `PE_Fabric02_Manufacturing` |

No base parameters are shown for Silver or Gold. All three activities show the same workspace. The Connection field displays `Select...`; no explicit connection selection is evidenced. Detailed Spark settings are not visible. A shared session tag is configured, but the screenshots do not establish actual session reuse. The default filename is a configuration value, not independent proof of the runtime parameter value for a historical run.

## 5. Historical monitoring

Seven runs are visible in the monitoring history. Times below are as displayed in Fabric; the time zone is not established by the screenshots.

| Start date | Displayed time | Status |
|---|---|---|
| 2026-12-01 | 2:35 PM | Succeeded |
| 2026-12-02 | 3:16 PM | Succeeded |
| 2026-12-02 | 4:46 PM | Failed |
| 2026-12-02 | 4:56 PM | Failed |
| 2026-12-03 | 10:42 AM | Failed |
| 2026-12-03 | 11:16 AM | Succeeded |
| 2026-12-04 | 11:07 AM | Succeeded |

Four succeeded and three failed. These are development-stage observations, not a production reliability or SLA measure. Earlier development discussions identified a Spark SQL configuration issue for the December 3 failed run; the screenshots do not independently establish the cause of any failed run.

## 6. Successful end-to-end execution

| Property | Observed result |
|---|---|
| Date | 2026-12-04 |
| Pipeline start | 11:07:37 AM |
| Pipeline end | 11:10:43 AM |
| Elapsed duration | 3 min 6 sec |
| Status | Succeeded |
| Activities succeeded | 3 of 3 |
| Parameter count displayed | 1 |

| Activity | Start | Duration | Status |
|---|---|---|---|
| Bronze | 11:07:45 AM | 57 sec | Succeeded |
| Silver | 11:08:43 AM | 51 sec | Succeeded |
| Gold | 11:09:35 AM | 66 sec | Succeeded |

Combined activity duration: 174 seconds (2 min 54 sec). The difference from elapsed pipeline duration is 12 seconds, including orchestration gaps and any displayed-duration rounding. These timings describe one historical execution, not a performance benchmark. The run ID is preserved in the private screenshot rather than repeated here.

## 7. Reproducibility and limitations

Recreating the pipeline requires a Fabric workspace with appropriate permissions and capacity, the Lakehouse and incoming batch files, the three core notebooks, compatible Spark settings, and the parameter mapping and success dependencies documented above. Workspace-specific references must be rebound in a new environment. The notebook exports are preserved separately; static code and metadata review remains pending. No new pipeline run was performed for this inventory. Record-level validation is covered by separate SQL and notebook evidence, not by the monitoring status alone.

## 8. Evidence register

| Evidence | Local filename |
|---|---|
| Canvas and parameter configuration | [PL_01_Pipeline_Canvas.png](PL_01_Pipeline_Canvas.png) |
| Bronze activity settings | [PL_02_Bronze_Activity_Configuration.png](PL_02_Bronze_Activity_Configuration.png) |
| Silver activity settings | [PL_03_Silver_Activity_Configuration.png](PL_03_Silver_Activity_Configuration.png) |
| Gold activity settings | [PL_04_Gold_Activity_Configuration.png](PL_04_Gold_Activity_Configuration.png) |
| Historical runs | [PL_05_Pipeline_Run_History.png](PL_05_Pipeline_Run_History.png) |
| Successful execution | [PL_06_Successful_Pipeline_Execution.png](PL_06_Successful_Pipeline_Execution.png) |

The canvas includes the complete parameter configuration, so no separate parameter screenshot is necessary. Sequential numbering follows the agreed revised naming convention. Uploaded review copies were WebP; links assume the agreed local PNG filenames. Verify extensions before publishing.

## 9. Export and publication status

The monitoring interface offers Export and the activity run details offer Export to CSV. A historical run CSV, if saved, belongs in `Pipeline/Run-History/`; its presence and contents have not been independently verified. No native pipeline definition export has been supplied. This inventory is the configuration documentation fallback. Before public publication, review screenshots and any CSV or native exports for personal names, run IDs and environment identifiers; redact unnecessary details in public copies while preserving originals privately.

**Evidence status:** Six screenshots reviewed; configuration and successful historical execution documented. No additional technical execution is required for this evidence collection phase.
