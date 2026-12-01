SELECT COUNT(*) AS dark_stores_count FROM dark_stores;
SELECT COUNT(*) AS hour_bands_count FROM hour_bands;
SELECT COUNT(*) AS orders_count FROM orders;
SELECT status, COUNT(*) AS status_count FROM orders GROUP BY status;
-- Verification Results:
-- dark_stores_count: 13
-- hour_bands_count: 17
-- orders_count: 6000
-- Cancelled: 384, Delivered: 5616