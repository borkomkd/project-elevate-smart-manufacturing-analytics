-- Step 6.4.6.3.7.8.3
-- Post-execution Bronze-to-Silver UDI consistency

WITH BronzeOnly AS (

    SELECT UDI
    FROM dbo.bronze_manufacturing_raw

    EXCEPT

    SELECT UDI
    FROM dbo.silver_manufacturing_validated

),

SilverOnly AS (

    SELECT UDI
    FROM dbo.silver_manufacturing_validated

    EXCEPT

    SELECT UDI
    FROM dbo.bronze_manufacturing_raw

)

SELECT
    'Bronze Only' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM BronzeOnly

UNION ALL

SELECT
    'Silver Only' AS ValidationCheck,
    COUNT(*) AS DifferenceRecords
FROM SilverOnly;