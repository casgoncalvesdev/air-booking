CREATE TABLE customer (
    customer_id NUMBER,
    customer_name VARCHAR2(50),
    customer_signup_date DATE,
    customer_country VARCHAR2(50),
    CONSTRAINT pk_customer PRIMARY KEY (customer_id)
);

CREATE TABLE flight (
    flight_id NUMBER,
    flight_airline VARCHAR2(50),
    flight_origin VARCHAR2(25),
    flight_destination VARCHAR2(250),
    CONSTRAINT pk_flight PRIMARY KEY (flight_id)
);

CREATE TABLE booking (
    booking_id NUMBER,
    customer_id NUMBER,
    flight_id NUMBER,
    booking_price NUMBER(5, 2),
    booking_status VARCHAR2(25),
    booking_date DATE,
    CONSTRAINT pk_booking PRIMARY KEY (booking_id),
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    CONSTRAINT fk_flight FOREIGN KEY (flight_id) REFERENCES flight (flight_id)
);

