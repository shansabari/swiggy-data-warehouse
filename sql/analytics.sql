SELECT table_name
FROM information_schema.tables
WHERE table_schema='public'
ORDER BY table_name;

SELECT table_name
FROM information_schema.tables
WHERE table_schema='public';

SELECT current_user;

SELECT table_name
FROM information_schema.tables
WHERE table_schema='public'
ORDER BY table_name;

SELECT * FROM dim_customer;

SELECT * FROM dim_restaurant;

SELECT * FROM dim_rider;

SELECT * FROM dim_date;

SELECT * FROM fact_delivery;

SELECT
    c.city,
    AVG(f.delivery_duration) AS avg_delivery_time
FROM fact_delivery f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.city;

SELECT
    r.restaurant_name,
    COUNT(*) AS total_orders
FROM fact_delivery f
JOIN dim_restaurant r
ON f.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;

SELECT table_name
FROM information_schema.tables
WHERE table_schema='public';

SELECT COUNT(*) FROM fact_delivery;

SELECT COUNT(*) FROM dim_customer;

SELECT COUNT(*) FROM dim_restaurant;

SELECT COUNT(*) FROM dim_rider;

SELECT COUNT(*) FROM dim_date;

SELECT COUNT(*) FROM fact_delivery;

SELECT
AVG(delivery_duration) AS avg_delivery_time
FROM fact_delivery;

SELECT
r.restaurant_name,
COUNT(*) AS total_orders
FROM fact_delivery f
JOIN dim_restaurant r
ON f.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;

SELECT
c.city,
COUNT(*) AS total_orders
FROM fact_delivery f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.city;

SELECT
r.rider_name,
COUNT(*) AS deliveries
FROM fact_delivery f
JOIN dim_rider r
ON f.rider_id = r.rider_id
GROUP BY r.rider_name
ORDER BY deliveries DESC;

SELECT
    EXTRACT(MONTH FROM order_time) AS month,
    COUNT(*) AS total_orders,
    SUM(order_amount) AS total_revenue
FROM fact_delivery
GROUP BY month
ORDER BY month;

SELECT *
FROM dim_date;

SELECT
    EXTRACT(MONTH FROM order_time) AS month,
    COUNT(*) AS total_orders
FROM fact_delivery
GROUP BY month
ORDER BY month;

SELECT
    c.customer_name,
    COUNT(*) AS total_orders
FROM fact_delivery f
JOIN dim_customer c
ON f.customer_id = c.customer_id
GROUP BY c.customer_name
ORDER BY total_orders DESC;

SELECT
    r.restaurant_name,
    COUNT(*) AS total_orders
FROM fact_delivery f
JOIN dim_restaurant r
ON f.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY total_orders DESC;

SELECT
    r.rider_name,
    COUNT(*) AS deliveries
FROM fact_delivery f
JOIN dim_rider r
ON f.rider_id = r.rider_id
GROUP BY r.rider_name
ORDER BY deliveries DESC;

SELECT
    r.restaurant_name,
    SUM(f.order_amount) AS revenue
FROM fact_delivery f
JOIN dim_restaurant r
ON f.restaurant_id = r.restaurant_id
GROUP BY r.restaurant_name
ORDER BY revenue DESC;

SELECT
    ROUND(AVG(order_amount),2) AS avg_order_value
FROM fact_delivery;