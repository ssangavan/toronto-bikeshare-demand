-- Q11: Most common routes between two different stations
-- (Uses end station IDs, which the 2025 diagnosis showed are reliable;
-- the 2025 end station names were not, which is why names come from the lookup.)
SELECT
    s1.station_name AS from_station,
    s2.station_name AS to_station,
    COUNT(*)        AS trips
FROM trips t
JOIN stations s1 ON s1.station_id = t.start_station_id
JOIN stations s2 ON s2.station_id = t.end_station_id
WHERE t.start_station_id <> t.end_station_id
GROUP BY t.start_station_id, t.end_station_id, s1.station_name, s2.station_name
ORDER BY trips DESC
LIMIT 15;