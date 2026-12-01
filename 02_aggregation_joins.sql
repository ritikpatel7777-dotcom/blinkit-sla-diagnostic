-- (a) Overall compliance (<= 10 on Delivered orders) and < 10 rule comparison
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS overall_compliance_pct
FROM orders
WHERE status = 'Delivered';

SELECT ROUND(
    (SELECT COUNT(*) * 100.0 / (SELECT COUNT(delivery_minutes) FROM orders)
     FROM orders
     WHERE delivery_minutes < 10),
    2
) AS strict_under_10_pct;

-- (b) Compliance by city and by cluster (INNER JOIN to dark_stores, GROUP BY)
SELECT d.city,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
JOIN dark_stores d ON o.store_id = d.store_id
WHERE o.status = 'Delivered'
GROUP BY d.city
ORDER BY compliance_pct ASC;

SELECT d.city,
       d.cluster,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
JOIN dark_stores d ON o.store_id = d.store_id
WHERE o.status = 'Delivered'
GROUP BY d.city, d.cluster
ORDER BY compliance_pct ASC;

-- (c) Compliance by hour band (JOIN orders to hour_bands ON STRFTIME('%H', o.order_ts) = h.hour_text)
SELECT h.band,
       COUNT(o.delivery_minutes) AS delivered_orders,
       ROUND(SUM(o.within_sla) * 100.0 / COUNT(o.delivery_minutes), 2) AS compliance_pct
FROM orders o
JOIN hour_bands h ON STRFTIME('%H', o.order_ts) = h.hour_text
WHERE o.status = 'Delivered'
GROUP BY h.band
ORDER BY compliance_pct ASC;

-- (d) Compliance by category with HAVING delivered_orders > 1000
SELECT category,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(delivery_minutes) > 1000
ORDER BY compliance_pct ASC;

-- (e) LEFT JOIN of dark_stores to orders showing orders_handled ascending
SELECT d.store_id,
       d.store_name,
       d.city,
       d.cluster,
       COUNT(o.order_id) AS orders_handled
FROM dark_stores d
LEFT JOIN orders o ON d.store_id = o.store_id
GROUP BY d.store_id, d.store_name, d.city, d.cluster
ORDER BY orders_handled ASC, d.store_id ASC;