/*
============================================================
Project: Smart Manufacturing Analytics
Step: 8.7.3.3
Validation: VAL_16
Purpose: Power BI Operating Conditions KPI Reconciliation
Source: Gold Layer
============================================================
*/

SELECT
    COUNT(*) AS TotalObservations,

    CAST(
        AVG(AirTemperature_K)
        AS DECIMAL(10,2)
    ) AS AverageAirTemperature_K,

    CAST(
        AVG(ProcessTemperature_K)
        AS DECIMAL(10,2)
    ) AS AverageProcessTemperature_K,

    CAST(
        AVG(TemperatureDifference_K)
        AS DECIMAL(10,2)
    ) AS AverageTemperatureDifference_K,

    CAST(
        AVG(CAST(RotationalSpeed_RPM AS DECIMAL(18,4)))
        AS DECIMAL(10,2)
    ) AS AverageRotationalSpeed_RPM,

    CAST(
        AVG(Torque_Nm)
        AS DECIMAL(10,2)
    ) AS AverageTorque_Nm,

    CAST(
        AVG(CAST(ToolWear_Min AS DECIMAL(18,4)))
        AS DECIMAL(10,2)
    ) AS AverageToolWear_Min

FROM dbo.gold_fact_observations;