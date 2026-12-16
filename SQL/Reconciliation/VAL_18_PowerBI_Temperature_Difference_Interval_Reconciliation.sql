/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.4.2
Validation: VAL_18
Purpose: Power BI Temperature Difference Interval Reconciliation
Source: Gold Layer
============================================================
*/

WITH TemperatureDifferenceClassification AS (

    SELECT
        UDI,
        MachineFailure,

        CASE
            WHEN TemperatureDifference_K < 9  THEN 'Below 9 K'
            WHEN TemperatureDifference_K < 10 THEN '9 to <10 K'
            WHEN TemperatureDifference_K < 11 THEN '10 to <11 K'
            WHEN TemperatureDifference_K < 12 THEN '11 to <12 K'
            ELSE '12+ K'
        END AS TemperatureDifferenceInterval,

        CASE
            WHEN TemperatureDifference_K < 9  THEN 1
            WHEN TemperatureDifference_K < 10 THEN 2
            WHEN TemperatureDifference_K < 11 THEN 3
            WHEN TemperatureDifference_K < 12 THEN 4
            ELSE 5
        END AS IntervalSortOrder

    FROM dbo.gold_fact_observations

)

SELECT
    TemperatureDifferenceInterval,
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

FROM TemperatureDifferenceClassification

GROUP BY
    TemperatureDifferenceInterval,
    IntervalSortOrder

ORDER BY
    IntervalSortOrder;