-- Q3: 7-day rolling average and change versus the same weekday last week.
SELECT
    date,
    rides,
    ROUND(AVG(rides) OVER (
        ORDER BY date ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ))                                          AS rides_7day_avg,
    rides - LAG(rides, 7) OVER (ORDER BY date)  AS change_vs_week_ago
FROM daily
ORDER BY date;