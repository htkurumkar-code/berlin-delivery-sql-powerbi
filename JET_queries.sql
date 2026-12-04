-- JET sample project: Berlin Delivery Performance and Promo Analysis
-- Data is synthetic sample data (not real Lieferando data).

-- Q1 (basic): Orders, revenue and average basket by district
SELECT r.district,
       COUNT(*) AS orders,
       ROUND(SUM(o.basket_value),0) AS revenue,
       ROUND(AVG(o.basket_value),2) AS avg_basket
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.district
ORDER BY revenue DESC;

-- Q2 (CASE WHEN): Late delivery rate by district
SELECT r.district,
       COUNT(*) AS orders,
       SUM(CASE WHEN o.delivery_minutes > o.promised_minutes THEN 1 ELSE 0 END) AS late_orders,
       ROUND(100.0 * SUM(CASE WHEN o.delivery_minutes > o.promised_minutes THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.district
ORDER BY late_pct DESC;

-- Q3 (HAVING): Peak hours with more than 150 orders and their late rate
SELECT order_hour,
       COUNT(*) AS orders,
       ROUND(100.0 * SUM(CASE WHEN delivery_minutes > promised_minutes THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_hour
HAVING COUNT(*) > 150
ORDER BY late_pct DESC;

-- Q4 (promotions): Promo vs non-promo basket value and delivery time
SELECT CASE WHEN promo_used = 1 THEN 'Promo' ELSE 'No promo' END AS order_type,
       COUNT(*) AS orders,
       ROUND(AVG(basket_value),2) AS avg_basket,
       ROUND(AVG(basket_value - discount_amount),2) AS avg_paid,
       ROUND(AVG(delivery_minutes),1) AS avg_delivery_min
FROM orders
WHERE status = 'Delivered'
GROUP BY promo_used;

-- Q5 (grocery angle): Restaurant vs Grocery (Lieferando Express style)
SELECT r.category,
       COUNT(*) AS orders,
       ROUND(AVG(o.basket_value),2) AS avg_basket,
       ROUND(AVG(o.delivery_minutes),1) AS avg_delivery_min,
       ROUND(100.0 * SUM(CASE WHEN o.delivery_minutes > o.promised_minutes THEN 1 ELSE 0 END) / COUNT(*), 1) AS late_pct
FROM orders o
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE o.status = 'Delivered'
GROUP BY r.category;

-- Q6 (CTE + window function): Top 3 restaurants by revenue in each district
WITH rest_rev AS (
    SELECT r.district, r.restaurant_name,
           ROUND(SUM(o.basket_value),0) AS revenue
    FROM orders o
    JOIN restaurants r ON o.restaurant_id = r.restaurant_id
    WHERE o.status = 'Delivered'
    GROUP BY r.district, r.restaurant_name
),
ranked AS (
    SELECT district, restaurant_name, revenue,
           RANK() OVER (PARTITION BY district ORDER BY revenue DESC) AS rnk
    FROM rest_rev
)
SELECT * FROM ranked WHERE rnk <= 3 ORDER BY district, rnk;

-- Q7 (window function LAG): Weekly orders and week-over-week growth
WITH weekly AS (
    SELECT strftime('%Y-%W', order_date) AS week, COUNT(*) AS orders
    FROM orders GROUP BY week
)
SELECT week, orders,
       LAG(orders) OVER (ORDER BY week) AS prev_week,
       ROUND(100.0 * (orders - LAG(orders) OVER (ORDER BY week)) / LAG(orders) OVER (ORDER BY week), 1) AS growth_pct
FROM weekly;
