-- Q9: Which 15 stations have the most trips starting from them (2023-2025)?
SELECT
    s.station_name,
    COUNT(*) AS trips,
    ROUND(100.0 * COUNT(*) /
          (SELECT COUNT(*) FROM trips WHERE start_station_id IS NOT NULL), 2) AS pct_of_trips
FROM trips t
LEFT JOIN stations s ON s.station_id = t.start_station_id
WHERE t.start_station_id IS NOT NULL
GROUP BY t.start_station_id, s.station_name
ORDER BY trips DESC
LIMIT 15;