-- ============================================================
-- Project: Smart Manufacturing Analytics
-- Step: 8.5.2 - Operating Conditions Data Profiling
-- Purpose: Profile operating condition parameters
-- Source: Gold Fact Observations
-- ============================================================

SELECT
    P.ParameterName,
    P.Unit,
    COUNT(*) AS TotalObservations,
    COUNT(P.ParameterValue) AS NonNullObservations,

    CAST(MIN(P.ParameterValue)
        AS DECIMAL(12,2)) AS MinimumValue,

    CAST(MAX(P.ParameterValue)
        AS DECIMAL(12,2)) AS MaximumValue,

    CAST(AVG(P.ParameterValue)
        AS DECIMAL(12,2)) AS AverageValue,

    CAST(STDEV(P.ParameterValue)
        AS DECIMAL(12,2)) AS StandardDeviation,

    CAST(AVG(
        CASE WHEN F.MachineFailure = 0
             THEN P.ParameterValue
        END)
        AS DECIMAL(12,2)) AS NonFailureAverage,

    CAST(AVG(
        CASE WHEN F.MachineFailure = 1
             THEN P.ParameterValue
        END)
        AS DECIMAL(12,2)) AS FailureAverage

FROM dbo.gold_fact_observations AS F

CROSS APPLY (
    VALUES
        (1, 'Air Temperature', 'K',
            CAST(F.AirTemperature_K AS FLOAT)),

        (2, 'Process Temperature', 'K',
            CAST(F.ProcessTemperature_K AS FLOAT)),

        (3, 'Temperature Difference', 'K',
            CAST(F.TemperatureDifference_K AS FLOAT)),

        (4, 'Rotational Speed', 'RPM',
            CAST(F.RotationalSpeed_RPM AS FLOAT)),

        (5, 'Torque', 'Nm',
            CAST(F.Torque_Nm AS FLOAT)),

        (6, 'Tool Wear', 'min',
            CAST(F.ToolWear_Min AS FLOAT))

) AS P (
    SortOrder,
    ParameterName,
    Unit,
    ParameterValue
)

GROUP BY
    P.SortOrder,
    P.ParameterName,
    P.Unit

ORDER BY
    P.SortOrder;