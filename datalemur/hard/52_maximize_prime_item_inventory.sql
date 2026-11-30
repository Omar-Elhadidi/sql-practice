-- Problem: Maximize Prime Item Inventory (DataLemur - Hard)
-- URL: https://datalemur.com/questions/prime-warehouse-storage
-- Pattern: Single-scan GROUP BY summary CTE with floored batch allocation and modulo remainder via UNION ALL.

WITH summary AS (
  SELECT
    item_type,
    SUM(square_footage) AS total_sqft,
    COUNT(*) AS item_count
  FROM inventory
  GROUP BY item_type
)
SELECT
  'prime_eligible' AS item_type,
  FLOOR(500000 / total_sqft) * item_count AS item_count
FROM summary
WHERE item_type = 'prime_eligible'

UNION ALL

SELECT
  'not_prime' AS item_type,
  FLOOR((500000 % (SELECT total_sqft FROM summary WHERE item_type = 'prime_eligible')) / total_sqft) * item_count AS item_count
FROM summary
WHERE item_type = 'not_prime'

ORDER BY item_count DESC;
