-- Step 6.4.6.4.6.6.4
-- Post-execution Silver-to-Gold data consistency
-- Reconstruct Gold observations using dimension tables
-- Validate preservation of comparable column values

WITH SilverObservations AS (

    SELECT
        UDI,
        ProductID,
        ProductType,
        ProductTypeDescription,
        AirTemperature_K,
        ProcessTemperature_K,
        TemperatureDifference_K,
        RotationalSpeed_RPM,
        Torque_Nm,
        ToolWear_Min,
        MachineFailure,
        FailureTypeCount,
        FailureStatus,
        DQ_FailureFlagMismatch,
        DataQualityStatus

    FROM dbo.silver_manufacturing_validated

),

GoldObservations AS (

    SELECT
        F.UDI,
        F.ProductID,
        P.ProductType,
        P.ProductTypeDescription,
        F.AirTemperature_K,
        F.ProcessTemperature_K,
        F.TemperatureDifference_K,
        F.RotationalSpeed_RPM,
        F.Torque_Nm,
        F.ToolWear_Min,
        F.MachineFailure,
        F.FailureTypeCount,
        F.FailureStatus,
        F.DQ_FailureFlagMismatch,
        D.DataQualityStatus

    FROM dbo.gold_fact_observations AS F

    LEFT JOIN dbo.gold_dim_product_type AS P
        ON F.ProductTypeKey = P.ProductTypeKey

    LEFT JOIN dbo.gold_dim_data_quality AS D
        ON F.DataQualityKey = D.DataQualityKey

),

SilverDifferences AS (

    SELECT *
    FROM SilverObservations

    EXCEPT

    SELECT *
    FROM GoldObservations

),

GoldDifferences AS (

    SELECT *
    FROM GoldObservations

    EXCEPT

    SELECT *
    FROM SilverObservations

)

SELECT
    'Silver Differences' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM SilverDifferences

UNION ALL

SELECT
    'Gold Differences' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM GoldDifferences;