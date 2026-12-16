-- Step 6.4.6.3.7.8.4
-- Post-execution Bronze-to-Silver data consistency
-- Validate preservation of all original column values

WITH BronzeOriginalColumns AS (

    SELECT
        UDI,
        ProductID,
        ProductType,
        AirTemperature_K,
        ProcessTemperature_K,
        RotationalSpeed_RPM,
        Torque_Nm,
        ToolWear_Min,
        MachineFailure,
        TWF,
        HDF,
        PWF,
        OSF,
        RNF
    FROM dbo.bronze_manufacturing_raw

),

SilverOriginalColumns AS (

    SELECT
        UDI,
        ProductID,
        ProductType,
        AirTemperature_K,
        ProcessTemperature_K,
        RotationalSpeed_RPM,
        Torque_Nm,
        ToolWear_Min,
        MachineFailure,
        TWF,
        HDF,
        PWF,
        OSF,
        RNF
    FROM dbo.silver_manufacturing_validated

),

BronzeDifferences AS (

    SELECT *
    FROM BronzeOriginalColumns

    EXCEPT

    SELECT *
    FROM SilverOriginalColumns

),

SilverDifferences AS (

    SELECT *
    FROM SilverOriginalColumns

    EXCEPT

    SELECT *
    FROM BronzeOriginalColumns

)

SELECT
    'Bronze Differences' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM BronzeDifferences

UNION ALL

SELECT
    'Silver Differences' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM SilverDifferences;