-- Step 6.4.6.4.6.6.2
-- Post-execution Silver-to-Gold record integrity
-- Validate record counts and UDI uniqueness

SELECT
    'Silver' AS DataLayer,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT UDI) AS UniqueUDI,
    COUNT(*) - COUNT(DISTINCT UDI) AS DuplicateOrNullUDI
FROM dbo.silver_manufacturing_validated

UNION ALL

SELECT
    'Gold' AS DataLayer,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT UDI) AS UniqueUDI,
    COUNT(*) - COUNT(DISTINCT UDI) AS DuplicateOrNullUDI
FROM dbo.gold_fact_observations;