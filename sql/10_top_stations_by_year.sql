-- Q10: Top 5 starting stations in each year (window function inside a CTE)
WITH counts AS (
    SELECT data_year, start_station_id, COUNT(*) AS trips
    FROM trips
    WHERE start_station_id IS NOT NULL
    GROUP BY data_year, start_station_id
),
ranked AS (
    SELECT
        data_year,
        start_station_id,
        trips,
        RANK() OVER (PARTITION BY data_year ORDER BY trips DESC) AS rnk
    FROM counts
)
SELECT r.data_year, r.rnk, s.station_name, r.trips
FROM ranked r
LEFT JOIN stations s ON s.station_id = r.start_station_id
WHERE r.rnk <= 5
ORDER BY r.data_year, r.rnk;