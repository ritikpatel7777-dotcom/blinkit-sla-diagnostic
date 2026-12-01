-- (a) Daily compliance for all 28 days (2026-10-05 to 2026-11-01), ordered by date
SELECT order_date,
       COUNT(delivery_minutes) AS delivered_orders,
       ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date ASC;

-- (b) First 7 days vs last 7 days overall compliance
SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS first_7_days_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-05' AND '2026-10-11';

SELECT ROUND(SUM(within_sla) * 100.0 / COUNT(delivery_minutes), 2) AS last_7_days_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-26' AND '2026-11-01';