-- Post-execution validation
-- Bronze and Silver record counts and UDI uniqueness

SELECT
    'Bronze' AS DataLayer,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT UDI) AS UniqueUDI,
    COUNT(*) - COUNT(DISTINCT UDI) AS DuplicateOrNullUDI
FROM dbo.bronze_manufacturing_raw

UNION ALL

SELECT
    'Silver' AS DataLayer,
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT UDI) AS UniqueUDI,
    COUNT(*) - COUNT(DISTINCT UDI) AS DuplicateOrNullUDI
FROM dbo.silver_manufacturing_validated;