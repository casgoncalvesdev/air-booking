/*
    Question 19
    What percentage of customers have had at least one cancelled booking?
*/
WITH cancelled_customers AS (
  SELECT COUNT(DISTINCT customer_id) AS cancelled_count
  FROM booking
  WHERE booking_status = 'cancelled'
),
total_customers AS (
  SELECT COUNT(*) AS total_count FROM customer
)
SELECT
  ROUND((cc.cancelled_count / tc.total_count) * 100, 2) AS percentage_customers_cancelled
FROM cancelled_customers cc
CROSS JOIN total_customers tc;

/*
    Question 20
    Which 5 ﬂights have the highest cancellation rate (cancelled / total bookings)?
*/
SELECT
    b.flight_id,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN b.booking_status = 'cancelled' THEN 1 ELSE 0 END) AS cancelled_bookings,
    ROUND(
        SUM(CASE WHEN b.booking_status = 'cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS cancellation_rate_percent
FROM booking b
GROUP BY b.flight_id
ORDER BY cancellation_rate_percent DESC
FETCH FIRST 5 ROWS ONLY;