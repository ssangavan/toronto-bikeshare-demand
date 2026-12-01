-- Q2: In June-August, how much do rainy days reduce ridership?
-- Summer only, because comparing all days would mix rain with winter cold.
WITH daily_rides AS (
    SELECT start_date AS date, COUNT(*) AS rides
    FROM trips
    GROUP BY start_date
)
SELECT
    CASE WHEN w.precip_mm >= 1 THEN 'Wet (1 mm or more)'
         ELSE 'Dry (under 1 mm)' END AS day_type,
    COUNT(*)                         AS days,
    ROUND(AVG(r.rides))              AS avg_rides
FROM daily_rides r
JOIN weather w ON w.date = r.date
WHERE w.precip_mm IS NOT NULL
  AND substr(r.date, 6, 2) IN ('06', '07', '08')
GROUP BY day_type;