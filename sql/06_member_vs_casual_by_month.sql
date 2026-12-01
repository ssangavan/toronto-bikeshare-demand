-- Q6: Member vs. casual trips by month (2024-2025 only; 2023 labels are unreliable)
SELECT
    substr(start_date, 1, 7)                                      AS month,
    SUM(user_type = 'Member')                                     AS member_trips,
    SUM(user_type = 'Casual')                                     AS casual_trips,
    ROUND(100.0 * SUM(user_type = 'Casual') / COUNT(*), 1)        AS casual_pct
FROM trips
WHERE user_type IS NOT NULL
GROUP BY month
ORDER BY month;