/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.4.1
Validation: VAL_17
Purpose: Power BI Tool Wear Interval Reconciliation
Source: Gold Layer
============================================================
*/

WITH ToolWearClassification AS (

    SELECT
        UDI,
        MachineFailure,

        CASE
            WHEN ToolWear_Min < 50  THEN '0-49 min'
            WHEN ToolWear_Min < 100 THEN '50-99 min'
            WHEN ToolWear_Min < 150 THEN '100-149 min'
            WHEN ToolWear_Min < 200 THEN '150-199 min'
            ELSE '200+ min'
        END AS ToolWearInterval,

        CASE
            WHEN ToolWear_Min < 50  THEN 1
            WHEN ToolWear_Min < 100 THEN 2
            WHEN ToolWear_Min < 150 THEN 3
            WHEN ToolWear_Min < 200 THEN 4
            ELSE 5
        END AS IntervalSortOrder

    FROM dbo.gold_fact_observations

)

SELECT
    ToolWearInterval,
    IntervalSortOrder,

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
    ) AS MachineFailureRate_Pct

FROM ToolWearClassification

GROUP BY
    ToolWearInterval,
    IntervalSortOrder

ORDER BY
    IntervalSortOrder;