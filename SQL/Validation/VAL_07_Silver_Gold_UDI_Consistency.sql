-- Step 6.4.6.4.6.6.3
-- Post-execution Silver-to-Gold UDI consistency
-- Validate UDI preservation in both directions

WITH SilverOnly AS (

    SELECT UDI
    FROM dbo.silver_manufacturing_validated

    EXCEPT

    SELECT UDI
    FROM dbo.gold_fact_observations

),

GoldOnly AS (

    SELECT UDI
    FROM dbo.gold_fact_observations

    EXCEPT

    SELECT UDI
    FROM dbo.silver_manufacturing_validated

)

SELECT
    'Silver Only' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM SilverOnly

UNION ALL

SELECT
    'Gold Only' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM GoldOnly;