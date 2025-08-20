/*
    Question 13
    How many customers booked ﬂights in more than one city (where they have different
    bookings and each departs from a different city)?
*/
WITH customers AS (
SELECT
c.customer_id
FROM booking b
INNER JOIN customer c ON b.customer_id = c.customer_id
INNER JOIN flight f ON b.flight_id = f.FLIGHT_ID
GROUP BY c.customer_id
HAVING COUNT(DISTINCT f.flight_origin) > 1
)
SELECT
COUNT(customer_id)
FROM customers
ORDER BY customer_id DESC;

/*
    Question 14
    What is the average booking frequency per customer (e.g., bookings per month since signup)?
*/
SELECT
c.customer_name,
COUNT(b.booking_id) AS total_bookings,
ROUND(
    COUNT(b.booking_id) / 
    GREATEST(
        MONTHS_BETWEEN(MAX(b.booking_date), c.customer_signup_date), 1
    ), 2
)
AS avg_bookings_per_month
FROM customer c
LEFT JOIN booking b ON b.customer_id = c.customer_id
GROUP BY c.customer_name, c.customer_signup_date
ORDER BY c.customer_name ASC;

/*
    Question 15
    Which customers booked a ﬂight within 7 days of signing up?
*/
SELECT
c.customer_name
FROM booking b
INNER JOIN customer c ON b.customer_id = c.customer_id
WHERE b.booking_date BETWEEN c.customer_signup_date AND c.customer_signup_date + 7;

/*
    Question 16
    What is the average time between bookings for repeat customers?
*/
WITH booking_diffs AS (
SELECT 
b.customer_id, 
c.customer_name, 
b.booking_date, 
LAG(b.booking_date) OVER (
    PARTITION BY b.customer_id 
    ORDER BY b.booking_date 
) AS prev_booking_date 
FROM booking b 
INNER JOIN customer c ON b.customer_id = c.customer_id 
), 
diffs AS ( 
SELECT 
customer_id, 
customer_name, 
booking_date, 
prev_booking_date, 
booking_date - prev_booking_date AS days_between 
FROM booking_diffs 
WHERE prev_booking_date IS NOT NULL ) 
SELECT 
customer_id, 
customer_name, 
ROUND(AVG(days_between), 2) AS avg_days_between_bookings 
FROM diffs 
GROUP BY customer_id, customer_name 
ORDER BY customer_name ASC;

