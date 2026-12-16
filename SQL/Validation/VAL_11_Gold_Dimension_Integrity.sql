-- Step 6.4.6.4.6.6.7
-- Post-execution Gold dimension integrity
-- Validate dimension record counts,
-- primary keys and business keys

SELECT
    'Product Type' AS DimensionTable,
    3 AS ExpectedRecords,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT ProductTypeKey) AS UniquePrimaryKeys,
    COUNT(*) - COUNT(DISTINCT ProductTypeKey)
        AS DuplicateOrNullPrimaryKeys,
    COUNT(DISTINCT ProductType) AS UniqueBusinessKeys,
    COUNT(*) - COUNT(DISTINCT ProductType)
        AS DuplicateOrNullBusinessKeys

FROM dbo.gold_dim_product_type

UNION ALL

SELECT
    'Data Quality',
    2,
    COUNT(*),
    COUNT(DISTINCT DataQualityKey),
    COUNT(*) - COUNT(DISTINCT DataQualityKey),
    COUNT(DISTINCT DataQualityStatus),
    COUNT(*) - COUNT(DISTINCT DataQualityStatus)

FROM dbo.gold_dim_data_quality

UNION ALL

SELECT
    'Failure Type',
    5,
    COUNT(*),
    COUNT(DISTINCT FailureTypeKey),
    COUNT(*) - COUNT(DISTINCT FailureTypeKey),
    COUNT(DISTINCT FailureTypeCode),
    COUNT(*) - COUNT(DISTINCT FailureTypeCode)

FROM dbo.gold_dim_failure_type;