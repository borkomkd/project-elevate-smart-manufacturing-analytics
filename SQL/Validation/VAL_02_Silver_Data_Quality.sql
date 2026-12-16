-- Step 6.4.6.3.7.8.2
-- Post-execution Silver data quality validation

SELECT
    DataQualityStatus,
    COUNT(*) AS TotalRecords,
    SUM(DQ_FailureFlagMismatch) AS FailureFlagMismatches
FROM dbo.silver_manufacturing_validated
GROUP BY DataQualityStatus
ORDER BY DataQualityStatus;