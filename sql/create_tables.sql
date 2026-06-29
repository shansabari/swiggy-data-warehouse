CREATE TABLE dim_customer(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE dim_restaurant(
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE dim_rider(
    rider_id INT PRIMARY KEY,
    rider_name VARCHAR(100)
);

CREATE TABLE dim_date(
    date_id DATE PRIMARY KEY,
    day INT,
    month INT,
    year INT
);
CREATE TABLE fact_delivery(
    delivery_id INT PRIMARY KEY,
    order_id INT,
    customer_id INT,
    restaurant_id INT,
    rider_id INT,
    order_amount NUMERIC(10,2),
    order_time TIMESTAMP,
    pickup_time TIMESTAMP,
    delivery_time TIMESTAMP,
    delivery_duration NUMERIC(10,2)
);
SELECT table_name
FROM information_schema.tables
WHERE table_schema='public';
CREATE TABLE dim_customer(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(100)
);
CREATE TABLE dim_restaurant(
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100),
    city VARCHAR(100)
);
CREATE TABLE dim_rider(
    rider_id INT PRIMARY KEY,
    rider_name VARCHAR(100)
);