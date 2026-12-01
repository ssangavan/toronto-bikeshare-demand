-- Q1: How do monthly trip counts and average daily rides change across years?
SELECT
    substr(date, 1, 4)        AS year,
    substr(date, 6, 2)        AS month,
    SUM(rides)                AS trips,
    ROUND(AVG(rides))         AS avg_daily_rides
FROM daily
GROUP BY year, month
ORDER BY year, month;