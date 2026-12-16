-- Step 6.4.6.4.6.6.6
-- Post-execution Gold referential integrity
-- Validate foreign key relationships

SELECT
    'Observations - Product Type' AS ValidationCheck,
    COUNT(*) AS OrphanRecords
FROM dbo.gold_fact_observations AS F
LEFT JOIN dbo.gold_dim_product_type AS D
    ON F.ProductTypeKey = D.ProductTypeKey
WHERE D.ProductTypeKey IS NULL

UNION ALL

SELECT
    'Observations - Data Quality',
    COUNT(*)
FROM dbo.gold_fact_observations AS F
LEFT JOIN dbo.gold_dim_data_quality AS D
    ON F.DataQualityKey = D.DataQualityKey
WHERE D.DataQualityKey IS NULL

UNION ALL

SELECT
    'Failure Types - Failure Type',
    COUNT(*)
FROM dbo.gold_fact_failure_types AS F
LEFT JOIN dbo.gold_dim_failure_type AS D
    ON F.FailureTypeKey = D.FailureTypeKey
WHERE D.FailureTypeKey IS NULL

UNION ALL

SELECT
    'Failure Types - Observations',
    COUNT(*)
FROM dbo.gold_fact_failure_types AS F
LEFT JOIN dbo.gold_fact_observations AS O
    ON F.UDI = O.UDI
WHERE O.UDI IS NULL;