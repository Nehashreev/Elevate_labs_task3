-- ============================================================
-- Project: Ecommerce SQL Data Analysis
-- Dataset: Brazilian E-Commerce Public Dataset by Olist
-- Database: SQLite (DB Browser for SQLite)
--
-- Tables used:
-- customers, orders, order_items, payments, reviews,
-- products, sellers, category_translation
--
-- Run these queries in DB Browser for SQLite.
-- ============================================================


-- ------------------------------------------------------------
-- 1. SELECT: Display 10 customer records
-- ------------------------------------------------------------
SELECT *
FROM customers
LIMIT 10;


-- ------------------------------------------------------------
-- 2. WHERE: Find customers from Sao Paulo
-- ------------------------------------------------------------
SELECT
    customer_id,
    customer_city,
    customer_state
FROM customers
WHERE customer_city = 'sao paulo'
LIMIT 10;


-- ------------------------------------------------------------
-- 3. ORDER BY: Sort customers alphabetically by city
-- ------------------------------------------------------------
SELECT
    customer_id,
    customer_city,
    customer_state
FROM customers
ORDER BY customer_city ASC
LIMIT 15;


-- ------------------------------------------------------------
-- 4. SUM: Calculate total payment value (revenue proxy)
-- Note: payment_value is the sum of payment records, not
-- necessarily the same as an order-item sales total.
-- ------------------------------------------------------------
SELECT
    SUM(payment_value) AS total_payment_value
FROM payments;


-- ------------------------------------------------------------
-- 5. AVG: Calculate average payment value per payment row
-- ------------------------------------------------------------
SELECT
    AVG(payment_value) AS average_payment_value
FROM payments;


-- ------------------------------------------------------------
-- 6. GROUP BY: Payment method transaction count and totals
-- ------------------------------------------------------------
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    SUM(payment_value) AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;


-- ------------------------------------------------------------
-- 7. INNER JOIN: Match orders with their customers
-- ------------------------------------------------------------
SELECT
    o.order_id,
    o.customer_id,
    c.customer_city,
    o.order_status
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
LIMIT 10;


-- ------------------------------------------------------------
-- 8. LEFT JOIN: Keep all customers, including those without
-- a matching order (if any)
-- ------------------------------------------------------------
SELECT
    c.customer_id,
    c.customer_city,
    o.order_id,
    o.order_status
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
LIMIT 15;


-- ------------------------------------------------------------
-- 9. RIGHT JOIN equivalent in SQLite:
-- Keep all orders by reversing the table order and using
-- LEFT JOIN. This is equivalent to customers RIGHT JOIN orders.
-- ------------------------------------------------------------
SELECT
    o.order_id,
    o.order_status,
    c.customer_id,
    c.customer_city
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
LIMIT 15;


-- ------------------------------------------------------------
-- 10. SUBQUERY: Find payment records above the average payment
-- ------------------------------------------------------------
SELECT
    order_id,
    payment_value
FROM payments
WHERE payment_value > (
    SELECT AVG(payment_value)
    FROM payments
)
LIMIT 15;


-- ------------------------------------------------------------
-- 11. VIEW: Create payment summary by payment type
-- IF NOT EXISTS avoids an error if the view was created before.
-- ------------------------------------------------------------
CREATE VIEW IF NOT EXISTS payment_revenue_analysis AS
SELECT
    payment_type,
    COUNT(*) AS total_transactions,
    SUM(payment_value) AS total_revenue,
    AVG(payment_value) AS average_payment
FROM payments
GROUP BY payment_type;


-- ------------------------------------------------------------
-- 12. VIEW: Query the saved view
-- ------------------------------------------------------------
SELECT *
FROM payment_revenue_analysis
ORDER BY total_revenue DESC;


-- ------------------------------------------------------------
-- 13. INDEX: Create an index on orders.customer_id
-- IF NOT EXISTS avoids an error if the index already exists.
-- ------------------------------------------------------------
CREATE INDEX IF NOT EXISTS idx_orders_customer_id
ON orders(customer_id);


-- ------------------------------------------------------------
-- 14. INDEX VERIFICATION: List indexes on the orders table
-- ------------------------------------------------------------
PRAGMA index_list('orders');


-- ------------------------------------------------------------
-- 15. QUERY PLAN: Check whether SQLite uses the index
-- ------------------------------------------------------------
EXPLAIN QUERY PLAN
SELECT *
FROM orders
WHERE customer_id = (
    SELECT customer_id
    FROM orders
    LIMIT 1
);


-- ============================================================
-- End of project queries
-- ============================================================
