-- Q4: What do the 10 busiest days have in common?
WITH ranked AS (
    SELECT
        d.date,
        d.rides,
        w.mean_temp_c,
        w.precip_mm,
        CAST(strftime('%w', d.date) AS INTEGER) AS dow,
        RANK() OVER (ORDER BY d.rides DESC)     AS rnk
    FROM daily d
    JOIN weather w ON w.date = d.date
)
SELECT
    rnk,
    date,
    CASE dow WHEN 0 THEN 'Sun' WHEN 1 THEN 'Mon' WHEN 2 THEN 'Tue'
             WHEN 3 THEN 'Wed' WHEN 4 THEN 'Thu' WHEN 5 THEN 'Fri'
             ELSE 'Sat' END AS weekday,
    rides,
    mean_temp_c,
    precip_mm
FROM ranked
WHERE rnk <= 10
ORDER BY rnk;