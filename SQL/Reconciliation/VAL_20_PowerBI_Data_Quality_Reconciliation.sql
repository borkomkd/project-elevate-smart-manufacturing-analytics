/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.5
Validation: VAL_20
Purpose: Power BI Data Quality Overview Reconciliation
Source: Gold Layer
============================================================
*/

WITH DataQualityDistribution AS (

    SELECT
        d.DataQualityStatus,

        COUNT(*) AS TotalObservations,

        SUM(
            CASE WHEN f.MachineFailure = 1
                 THEN 1 ELSE 0 END
        ) AS MachineFailures,

        SUM(
            CASE WHEN f.MachineFailure = 0
                 THEN 1 ELSE 0 END
        ) AS NonFailureObservations

    FROM dbo.gold_fact_observations AS f

    INNER JOIN dbo.gold_dim_data_quality AS d
        ON f.DataQualityKey = d.DataQualityKey

    GROUP BY
        d.DataQualityStatus

),

ObservationSummary AS (

    SELECT
        COUNT(*) AS TotalDatasetObservations

    FROM dbo.gold_fact_observations

)

SELECT
    d.DataQualityStatus,
    d.TotalObservations,
    d.MachineFailures,
    d.NonFailureObservations,

    CAST(
        100.0 * d.TotalObservations
        / NULLIF(s.TotalDatasetObservations, 0)
        AS DECIMAL(10,2)
    ) AS DataQualityStatusRate_Pct,

    s.TotalDatasetObservations

FROM DataQualityDistribution AS d

CROSS JOIN ObservationSummary AS s

ORDER BY
    d.DataQualityStatus;