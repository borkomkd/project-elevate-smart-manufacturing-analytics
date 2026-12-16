-- Step 6.4.6.3.7.8.5.2
-- Post-execution Silver derived columns validation
-- Independently validate all six derived columns

WITH ExpectedValues AS (

    SELECT
        *,

        CASE ProductType
            WHEN 'H' THEN 'High'
            WHEN 'L' THEN 'Low'
            WHEN 'M' THEN 'Medium'
        END AS ExpectedProductTypeDescription,

        ProcessTemperature_K - AirTemperature_K
            AS ExpectedTemperatureDifference,

        TWF + HDF + PWF + OSF + RNF
            AS ExpectedFailureTypeCount,

        CASE MachineFailure
            WHEN 0 THEN 'No Failure'
            WHEN 1 THEN 'Failure'
        END AS ExpectedFailureStatus,

        CASE
            WHEN MachineFailure = 0
                AND (TWF + HDF + PWF + OSF + RNF) > 0
                THEN 1
            WHEN MachineFailure = 1
                AND (TWF + HDF + PWF + OSF + RNF) = 0
                THEN 1
            ELSE 0
        END AS ExpectedFailureFlagMismatch

    FROM dbo.silver_manufacturing_validated

),

ExpectedDataQuality AS (

    SELECT
        *,
        CASE
            WHEN ExpectedFailureFlagMismatch = 1
                THEN 'WARNING'
            ELSE 'PASSED'
        END AS ExpectedDataQualityStatus

    FROM ExpectedValues

)

SELECT
    COUNT(*) AS TotalRecords,

    SUM(CASE
        WHEN ProductTypeDescription IS NULL
            OR ExpectedProductTypeDescription IS NULL
            OR ProductTypeDescription <> ExpectedProductTypeDescription
        THEN 1 ELSE 0
    END) AS ProductTypeDescriptionErrors,

    SUM(CASE
        WHEN TemperatureDifference_K IS NULL
            OR ExpectedTemperatureDifference IS NULL
            OR ABS(TemperatureDifference_K -
                   ExpectedTemperatureDifference) > 0.0001
        THEN 1 ELSE 0
    END) AS TemperatureDifferenceErrors,

    SUM(CASE
        WHEN FailureTypeCount IS NULL
            OR ExpectedFailureTypeCount IS NULL
            OR FailureTypeCount <> ExpectedFailureTypeCount
        THEN 1 ELSE 0
    END) AS FailureTypeCountErrors,

    SUM(CASE
        WHEN FailureStatus IS NULL
            OR ExpectedFailureStatus IS NULL
            OR FailureStatus <> ExpectedFailureStatus
        THEN 1 ELSE 0
    END) AS FailureStatusErrors,

    SUM(CASE
        WHEN DQ_FailureFlagMismatch IS NULL
            OR DQ_FailureFlagMismatch <> ExpectedFailureFlagMismatch
        THEN 1 ELSE 0
    END) AS FailureFlagMismatchErrors,

    SUM(CASE
        WHEN DataQualityStatus IS NULL
            OR DataQualityStatus <> ExpectedDataQualityStatus
        THEN 1 ELSE 0
    END) AS DataQualityStatusErrors

FROM ExpectedDataQuality;