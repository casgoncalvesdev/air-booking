/*
    Question 1
    Who are our top 10 customers by total booking spend?
*/
SELECT
co.customer_name,
SUM(b.booking_price) AS total_spend
FROM
customer co
INNER JOIN
booking b ON co.customer_id = b.customer_id
GROUP BY
co.customer_id, co.customer_name
ORDER BY
total_spend DESC
FETCH FIRST 10 ROWS ONLY;

/*
    Question 2
    How many customers have made more than one booking?
*/
WITH customer_bookings AS (
    SELECT
    co.customer_id,
    co.customer_name,
    COUNT(b.booking_id) AS num_bookings_per_customer
    FROM customer co
    INNER JOIN booking b ON co.customer_id = b.customer_id
    GROUP BY co.customer_id, co.customer_name
    HAVING num_bookings_per_customer > 1
    ORDER BY co.customer_id ASC
)
SELECT
COUNT(customer_id) AS num_customers_with_more_than_one_booking
FROM customer_bookings;

/*
    Question 3
    What is the average time between signup and ﬁrst booking, by customer?
*/
SELECT
co.customer_name,
AVG(b.booking_date-co.customer_signup_date) OVER (PARTITION BY co.customer_name) AS avg_days
FROM customer co
INNER JOIN booking b ON co.customer_id = b.customer_id
WHERE co.customer_id = 14
ORDER BY co.customer_name ASC;

/*
    Question 4
    How many customers haven’t booked anything since signing up?
*/
SELECT
SUM(COUNT(*)) OVER () as sum_customer_no_booking
FROM customer co
LEFT JOIN booking b ON co.customer_id = b.customer_id
WHERE b.booking_id IS NULL
ORDER BY customer_name ASC;
