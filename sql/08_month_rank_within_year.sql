-- Q8: Rank each month by total trips within its year (window function with PARTITION BY)
WITH monthly AS (
    SELECT
        substr(date, 1, 4) AS year,
        substr(date, 6, 2) AS month,
        SUM(rides)         AS trips
    FROM daily
    GROUP BY year, month
)
SELECT
    year,
    month,
    trips,
    RANK() OVER (PARTITION BY year ORDER BY trips DESC) AS rank_in_year
FROM monthly
ORDER BY year, rank_in_year;