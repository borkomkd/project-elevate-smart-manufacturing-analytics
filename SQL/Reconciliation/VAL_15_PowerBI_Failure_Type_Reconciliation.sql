/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.2
Validation: VAL_15
Purpose: Power BI Failure Type Analysis Reconciliation
Source: Gold Layer
============================================================
*/

WITH FailureTypeDistribution AS (

    SELECT
        d.FailureTypeCode,
        SUM(f.FailureOccurrence) AS FailureTypeOccurrences

    FROM dbo.gold_fact_failure_types AS f

    INNER JOIN dbo.gold_dim_failure_type AS d
        ON f.FailureTypeKey = d.FailureTypeKey

    WHERE f.FailureOccurrence = 1

    GROUP BY d.FailureTypeCode

),

FailureTypeSummary AS (

    SELECT
        SUM(FailureOccurrence) AS TotalFailureTypeOccurrences,
        COUNT(DISTINCT UDI) AS ObservationsWithFailureTypes

    FROM dbo.gold_fact_failure_types

    WHERE FailureOccurrence = 1

)

SELECT
    d.FailureTypeCode,
    d.FailureTypeOccurrences,

    CAST(
        100.0 * d.FailureTypeOccurrences
        / NULLIF(s.TotalFailureTypeOccurrences, 0)
        AS DECIMAL(10,2)
    ) AS FailureTypeShare_Pct,

    DENSE_RANK() OVER (
        ORDER BY d.FailureTypeOccurrences DESC
    ) AS FailureTypeRank,

    s.TotalFailureTypeOccurrences,
    s.ObservationsWithFailureTypes

FROM FailureTypeDistribution AS d

CROSS JOIN FailureTypeSummary AS s

ORDER BY
    FailureTypeRank,
    d.FailureTypeCode;