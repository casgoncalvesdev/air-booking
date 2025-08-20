/*
    Question 5
    What’s the total revenue per month from January to June 2023?
 */
SELECT
TO_CHAR(booking_date, 'Month') as month,
SUM(booking_price) AS totals_revenue_month
FROM booking
WHERE EXTRACT(YEAR FROM booking_date) = 2023 and EXTRACT(MONTH FROM booking_date) BETWEEN 1 AND 6
GROUP BY month, EXTRACT(MONTH FROM booking_date)
ORDER BY EXTRACT(MONTH FROM booking_date) ASC;

/*
   QUestion 6
   What is the cancellation rate by airline?
*/
SELECT
f.flight_airline,
COUNT(CASE WHEN b.booking_status = 'cancelled' THEN 1 END) AS cancelled_bookings,
COUNT(*) AS airline_cancelation,
ROUND(
    COUNT(CASE WHEN b.booking_status = 'cancelled' THEN 1 END) * 100.0 / COUNT(*),
    2
  ) AS cancellation_rate_percent
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
GROUP BY f.flight_airline;

/*
    Question 7
    Which ﬂight routes have generated the most revenue?
*/
SELECT
f.flight_airline,
COUNT(*) AS airline_confirmed,
SUM(b.booking_price) AS total_price
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
WHERE b.booking_status = 'confirmed'
GROUP BY f.flight_airline
ORDER BY total_price DESC
FETCH FIRST 1 ROWS ONLY;

/*
    Question 8
    What is the average booking value by country of the customer?
*/
SELECT
c.customer_country,
ROUND(AVG(b.booking_price),2) AS avg_price
FROM booking b
INNER JOIN customer c ON b.customer_id = c.customer_id
GROUP BY c.customer_country
ORDER BY c.customer_country ASC;

