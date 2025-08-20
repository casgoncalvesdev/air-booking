/*
    Question 9
    What are the top 5 most-booked destinations?
*/
SELECT
f.flight_destination,
COUNT(*) AS num_bookings
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
GROUP BY f.flight_destination
ORDER BY f.flight_destination
FETCH FIRST 5 ROWS ONLY;

/*
    Question 10
    What are the top 3 cities for outbound ﬂights?
*/
SELECT
f.flight_origin,
COUNT(*) AS num_flights
FROM flight f
GROUP BY f.flight_origin
ORDER BY num_flights DESC
FETCH FIRST 3 ROWS ONLY;

/*
    Question 11
    Which ﬂights have had the highest cancellation counts?
*/
SELECT
f.flight_origin || '-' || f.flight_destination AS flight, 
COUNT(*) as num_cancelation
FROM booking b
INNER JOIN flight f ON b.flight_id = f.flight_id
WHERE b.booking_status = 'cancelled'
GROUP BY flight  
ORDER BY num_cancelation DESC
FETCH FIRST 5 ROWS ONLY;

/*
    Question 12
    Which customers have had multiple cancellations?
*/
SELECT
c.customer_name,
COUNT(*) AS num_cancelations
FROM booking b
LEFT JOIN customer c ON b.customer_id = c.customer_id
GROUP BY c.customer_name
HAVING num_cancelations > 1
ORDER BY num_cancelations DESC;
