-- Step 6.4.6.4.6.6.5
-- Post-execution Gold failure-type reconciliation
-- Validate individual failure-type occurrences

WITH SilverFailureRecords AS (

    SELECT
        S.UDI,
        V.FailureTypeCode,
        V.FailureOccurrence

    FROM dbo.silver_manufacturing_validated AS S

    CROSS APPLY (
        VALUES
            ('TWF', S.TWF),
            ('HDF', S.HDF),
            ('PWF', S.PWF),
            ('OSF', S.OSF),
            ('RNF', S.RNF)
    ) AS V (FailureTypeCode, FailureOccurrence)

    WHERE V.FailureOccurrence = 1

),

GoldFailureRecords AS (

    SELECT
        F.UDI,
        D.FailureTypeCode,
        F.FailureOccurrence

    FROM dbo.gold_fact_failure_types AS F

    LEFT JOIN dbo.gold_dim_failure_type AS D
        ON F.FailureTypeKey = D.FailureTypeKey

),

SilverDifferences AS (

    SELECT *
    FROM SilverFailureRecords

    EXCEPT

    SELECT *
    FROM GoldFailureRecords

),

GoldDifferences AS (

    SELECT *
    FROM GoldFailureRecords

    EXCEPT

    SELECT *
    FROM SilverFailureRecords

)

SELECT
    'Silver Failure Records' AS ValidationCheck,
    COUNT(*) AS TotalRecords
FROM SilverFailureRecords

UNION ALL

SELECT
    'Gold Failure Records',
    COUNT(*)
FROM GoldFailureRecords

UNION ALL

SELECT
    'Silver Differences',
    COUNT(*)
FROM SilverDifferences

UNION ALL

SELECT
    'Gold Differences',
    COUNT(*)
FROM GoldDifferences;