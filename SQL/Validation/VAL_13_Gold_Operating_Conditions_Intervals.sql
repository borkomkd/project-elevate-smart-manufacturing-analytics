-- ============================================================
-- Project: Smart Manufacturing Analytics
-- Step: 8.5.3.2 - Gold Table Verification
-- Purpose: Verify operating condition intervals
-- Source: Gold Fact Observations
-- ============================================================

SELECT
    P.ParameterName,
    P.IntervalSort,
    P.IntervalLabel,

    COUNT(*) AS TotalObservations,

    COUNT(DISTINCT F.UDI) AS UniqueObservations,

    SUM(F.MachineFailure) AS MachineFailures,

    CAST(
        100.0 * SUM(F.MachineFailure)
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS MachineFailureRatePct,

    MIN(P.ParameterValue) AS MinimumValue,
    MAX(P.ParameterValue) AS MaximumValue

FROM dbo.gold_fact_observations AS F

CROSS APPLY (
    VALUES
        (
            'Tool Wear',
            F.ToolWearIntervalSort,
            F.ToolWearInterval,
            CAST(F.ToolWear_Min AS FLOAT)
        ),
        (
            'Temperature Difference',
            F.TemperatureDifferenceIntervalSort,
            F.TemperatureDifferenceInterval,
            ROUND(F.TemperatureDifference_K, 2)
        )
) AS P (
    ParameterName,
    IntervalSort,
    IntervalLabel,
    ParameterValue
)

GROUP BY
    P.ParameterName,
    P.IntervalSort,
    P.IntervalLabel

ORDER BY
    P.ParameterName,
    P.IntervalSort;