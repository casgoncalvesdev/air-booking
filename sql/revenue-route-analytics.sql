/*
    Question 17
    What is the total revenue per airline for the ﬁrst half of 2023?
*/
SELECT
f.flight_airline,
SUM(b.booking_price) AS total_revenue_for_first_6_months
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
WHERE b.booking_date BETWEEN TO_DATE('01-01-2023', 'DD-MM-YYYY') AND TO_DATE('30-06-2023', 'DD-MM-YYYY')
GROUP BY f.flight_airline
ORDER BY f.flight_airline ASC;

/*
    Question 18
    What is the average booking value per route (origin → destination)?
*/
SELECT
f.flight_origin || '->' || f.flight_destination as route,
AVG(b.booking_price) AS avg_booking_value
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
GROUP BY route
ORDER BY route ASC;
