-- ============================================================
-- Food Delivery Order Cancellation Analysis
-- Business Question: Why are ~32% of orders cancelled?
-- Method: Hypothesis-driven testing of potential cancellation drivers
-- ============================================================


-- ============================================================
-- 1. City (restaurant location)
-- Result: Ruled out (29.2%-33.4% range)
-- ============================================================
SELECT r.city,
       COUNT(*) AS number_of_orders,
       SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS number_of_cancelled_orders,
       ROUND(SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM restaurants AS r
INNER JOIN orders AS o
    ON r.restaurant_id = o.restaurant_id
GROUP BY r.city;


-- ============================================================
-- 2. Restaurant Rating (bucketed for adequate sample size)
-- Result: Ruled out (29.6%-33.2% range)
-- ============================================================
SELECT
    CASE
        WHEN r.rating < 3.5 THEN '3.0-3.5'
        WHEN r.rating < 4.0 THEN '3.5-4.0'
        WHEN r.rating < 4.5 THEN '4.0-4.5'
        ELSE '4.5-5.0'
    END AS rating_bucket,
    COUNT(*) AS number_of_orders,
    SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS number_of_cancelled_orders,
    ROUND(SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM restaurants AS r
INNER JOIN orders AS o ON r.restaurant_id = o.restaurant_id
GROUP BY rating_bucket
ORDER BY rating_bucket;


-- ============================================================
-- 3. Time-of-Day (order_time)
-- Result: Untestable - order_time has no real time component (always 00:00:00)
-- ============================================================
SELECT HOUR(order_time) AS hour,
       COUNT(*) AS number_of_orders
FROM orders
GROUP BY HOUR(order_time);


-- ============================================================
-- 4. Time-of-Day (delivery_time)
-- Result: Untestable - only 2 distinct hour values exist in the dataset
-- ============================================================
SELECT HOUR(delivery_time) AS hour,
       COUNT(*) AS number_of_orders,
       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
       ROUND(SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM orders
GROUP BY HOUR(delivery_time)
ORDER BY HOUR(delivery_time);


-- ============================================================
-- 5. Day of Week
-- Result: Ruled out (30.0%-34.3% range)
-- ============================================================
SELECT DAYNAME(order_time) AS day_of_week,
       COUNT(*) AS number_of_orders,
       SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
       ROUND(SUM(CASE WHEN status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM orders
GROUP BY DAYNAME(order_time)
ORDER BY cancel_rate_pct DESC;


-- ============================================================
-- 6. Number of Distinct Items per Order
-- Result: Ruled out (31.1%-33.7% range)
-- ============================================================
SELECT
    item_counts.distinct_items,
    COUNT(*) AS number_of_orders,
    SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM orders o
INNER JOIN (
    SELECT order_id, COUNT(DISTINCT item_id) AS distinct_items
    FROM order_items
    GROUP BY order_id
) AS item_counts ON o.order_id = item_counts.order_id
GROUP BY item_counts.distinct_items
ORDER BY item_counts.distinct_items;


-- ============================================================
-- 7. Total Quantity per Order
-- Result: Ruled out (29.7%-35.3% range for reliable sample sizes;
--         62.5% outlier at 12 items excluded - only 16 orders, unreliable)
-- ============================================================
SELECT
    item_counts.total_items,
    COUNT(*) AS number_of_orders,
    SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled,
    ROUND(SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) * 100, 1) AS cancel_rate_pct
FROM orders o
INNER JOIN (
    SELECT order_id, SUM(quantity) AS total_items
    FROM order_items
    GROUP BY order_id
) AS item_counts ON o.order_id = item_counts.order_id
GROUP BY item_counts.total_items
ORDER BY item_counts.total_items;
