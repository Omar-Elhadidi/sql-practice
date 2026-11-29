-- Problem: Marketing Touch Streak (DataLemur - Hard)
-- URL: https://datalemur.com/questions/marketing-touch-streak
-- Pattern: Deduplicating to (contact_id, week) grain with DATE_TRUNC before LEAD window checks across consecutive weeks.

WITH cte AS (
  SELECT DISTINCT
    contact_id,
    DATE_TRUNC('week', event_date) AS week_one
  FROM marketing_touches
),
consecutive_dates AS (
  SELECT
    contact_id,
    week_one,
    LEAD(week_one) OVER (PARTITION BY contact_id ORDER BY week_one) AS week_two,
    LEAD(week_one, 2) OVER (PARTITION BY contact_id ORDER BY week_one) AS week_three
  FROM cte
)
SELECT DISTINCT email
FROM consecutive_dates cd
JOIN crm_contacts cc
  ON cd.contact_id = cc.contact_id
WHERE week_one + INTERVAL '1 week' = week_two
  AND week_two + INTERVAL '1 week' = week_three
  AND cd.contact_id IN (
    SELECT contact_id
    FROM marketing_touches
    WHERE event_type = 'trial_request'
  );
