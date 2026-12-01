-- Q7: Average daily rides by temperature band
SELECT
    CASE WHEN mean_temp_c < -5 THEN '1: below -5'
         WHEN mean_temp_c < 0  THEN '2: -5 to 0'
         WHEN mean_temp_c < 5  THEN '3: 0 to 5'
         WHEN mean_temp_c < 10 THEN '4: 5 to 10'
         WHEN mean_temp_c < 15 THEN '5: 10 to 15'
         WHEN mean_temp_c < 20 THEN '6: 15 to 20'
         WHEN mean_temp_c < 25 THEN '7: 20 to 25'
         ELSE '8: 25 and above' END AS temp_band,
    COUNT(*)            AS days,
    ROUND(AVG(rides))   AS avg_rides
FROM daily
WHERE mean_temp_c IS NOT NULL
GROUP BY temp_band
ORDER BY temp_band;