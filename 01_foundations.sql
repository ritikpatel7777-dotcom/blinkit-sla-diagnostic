-- (a) WHERE: stores in Mumbai
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';

-- (b) DISTINCT: list of clusters
SELECT DISTINCT cluster
FROM dark_stores;

-- (c) LIKE with %: stores whose name starts with Powai
SELECT *
FROM dark_stores
WHERE store_name LIKE 'Powai%';

-- (d) ORDER BY + LIMIT: 5 slowest orders by delivery_minutes DESC, ties broken by order_id ASC
SELECT *
FROM orders
WHERE delivery_minutes IS NOT NULL
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;

-- (e) BETWEEN: orders delivered in 11 to 15 minutes inclusive
SELECT *
FROM orders
WHERE delivery_minutes BETWEEN 11 AND 15;

-- (f) IS NULL: orders with no delivery time
SELECT *
FROM orders
WHERE delivery_minutes IS NULL;

-- (g) Alias column: delivery_minutes - 10 AS minutes_over_sla for delivered orders
SELECT order_id, store_id, order_date, category, delivery_minutes, delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered';