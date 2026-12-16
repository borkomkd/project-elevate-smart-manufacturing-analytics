/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.1
Validation: VAL_14
Purpose: Power BI Executive KPI Reconciliation
Source: Gold Layer
============================================================
*/

SELECT
    COUNT(*) AS TotalObservations,

    SUM(
        CASE WHEN MachineFailure = 1
             THEN 1 ELSE 0 END
    ) AS MachineFailures,

    SUM(
        CASE WHEN MachineFailure = 0
             THEN 1 ELSE 0 END
    ) AS NonFailureObservations,

    CAST(
        100.0 * SUM(
            CASE WHEN MachineFailure = 1
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MachineFailureRate_Pct,

    CAST(
        100.0 * SUM(
            CASE WHEN MachineFailure = 0
                 THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS NonFailureRate_Pct

FROM dbo.gold_fact_observations;