-- Q5: Average trips per hour of day, weekdays vs. weekends (commute peaks?)
WITH hourly AS (
    SELECT
        start_date,
        CASE WHEN strftime('%w', start_date) IN ('0', '6')
             THEN 'Weekend' ELSE 'Weekday' END       AS day_type,
        CAST(substr(start_time, 12, 2) AS INTEGER)   AS hour,
        COUNT(*)                                     AS trips
    FROM trips
    GROUP BY start_date, day_type, hour
)
SELECT
    day_type,
    hour,
    ROUND(AVG(trips)) AS avg_trips_in_hour
FROM hourly
GROUP BY day_type, hour
ORDER BY day_type, hour;