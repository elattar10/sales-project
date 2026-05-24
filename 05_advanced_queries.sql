-- ============================================================
--  Sales Database Project
--  Author  : Mahmoud Elattar
--  GitHub  : github.com/elattar10
--  File    : 05_advanced_queries.sql
--  Desc    : JOINs, aggregations, subqueries, views, procedures
-- ============================================================

USE sales_db;

-- ──────────────────────────────────────────────────────────
--  1. Revenue per order  (quantity × price × (1 – discount))
-- ──────────────────────────────────────────────────────────
SELECT
    oi.order_id,
    CONCAT(c.first_name, ' ', c.last_name)               AS customer_name,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount))  AS order_total
FROM sales_order_items oi
JOIN sales_orders      o  ON o.order_id    = oi.order_id
JOIN sales_customers   c  ON c.customer_id = o.customer_id
GROUP BY oi.order_id, customer_name
ORDER BY order_total DESC;

-- ──────────────────────────────────────────────────────────
--  2. Total revenue per store
-- ──────────────────────────────────────────────────────────
SELECT
    st.store_name,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_revenue
FROM sales_order_items oi
JOIN sales_orders o  ON o.order_id  = oi.order_id
JOIN sales_stores st ON st.store_id = o.store_id
GROUP BY st.store_name
ORDER BY total_revenue DESC;

-- ──────────────────────────────────────────────────────────
--  3. Revenue per brand
-- ──────────────────────────────────────────────────────────
SELECT
    b.brand_name,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS total_revenue,
    SUM(oi.quantity)                                      AS units_sold
FROM sales_order_items    oi
JOIN production_products  p ON p.product_id = oi.product_id
JOIN production_brands    b ON b.brand_id   = p.brand_id
GROUP BY b.brand_name
ORDER BY total_revenue DESC;

-- ──────────────────────────────────────────────────────────
--  4. Top 5 best-selling products by quantity
-- ──────────────────────────────────────────────────────────
SELECT
    p.product_name,
    b.brand_name,
    SUM(oi.quantity) AS total_qty_sold
FROM sales_order_items   oi
JOIN production_products p ON p.product_id = oi.product_id
JOIN production_brands   b ON b.brand_id   = p.brand_id
GROUP BY p.product_name, b.brand_name
ORDER BY total_qty_sold DESC
LIMIT 5;

-- ──────────────────────────────────────────────────────────
--  5. Monthly revenue trend
-- ──────────────────────────────────────────────────────────
SELECT
    YEAR(o.order_date)  AS order_year,
    MONTH(o.order_date) AS order_month,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount)) AS monthly_revenue
FROM sales_order_items oi
JOIN sales_orders      o ON o.order_id = oi.order_id
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

-- ──────────────────────────────────────────────────────────
--  6. Staff performance — orders handled + revenue generated
-- ──────────────────────────────────────────────────────────
SELECT
    CONCAT(sf.first_name, ' ', sf.last_name)              AS staff_name,
    st.store_name,
    COUNT(DISTINCT o.order_id)                            AS orders_handled,
    SUM(oi.quantity * oi.list_price * (1 - oi.discount))  AS revenue_generated
FROM sales_staffs      sf
JOIN sales_stores      st ON st.store_id  = sf.store_id
JOIN sales_orders      o  ON o.staff_id   = sf.staff_id
JOIN sales_order_items oi ON oi.order_id  = o.order_id
GROUP BY sf.staff_id, staff_name, st.store_name
ORDER BY revenue_generated DESC;

-- ──────────────────────────────────────────────────────────
--  7. Customers who placed more than one order
-- ──────────────────────────────────────────────────────────
SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    COUNT(o.order_id)                       AS total_orders
FROM sales_customers c
JOIN sales_orders    o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, customer_name
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;

-- ──────────────────────────────────────────────────────────
--  8. Products never ordered (subquery with NOT IN)
-- ──────────────────────────────────────────────────────────
SELECT product_id, product_name, list_price
FROM production_products
WHERE product_id NOT IN (
    SELECT DISTINCT product_id FROM sales_order_items
)
ORDER BY list_price;

-- ──────────────────────────────────────────────────────────
--  9. Staff hierarchy (self-join — manager → subordinates)
-- ──────────────────────────────────────────────────────────
SELECT
    CONCAT(mgr.first_name, ' ', mgr.last_name) AS manager_name,
    CONCAT(sf.first_name,  ' ', sf.last_name)  AS staff_name,
    s.store_name
FROM sales_staffs sf
JOIN sales_staffs mgr ON mgr.staff_id = sf.manager_id
JOIN sales_stores s   ON s.store_id   = sf.store_id
ORDER BY manager_name, staff_name;

-- ──────────────────────────────────────────────────────────
--  10. Average discount per category
-- ──────────────────────────────────────────────────────────
SELECT
    c.category_name,
    ROUND(AVG(oi.discount) * 100, 2) AS avg_discount_pct
FROM sales_order_items     oi
JOIN production_products   p ON p.product_id  = oi.product_id
JOIN production_categories c ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY avg_discount_pct DESC;

-- ══════════════════════════════════════════════════════════
--  VIEWS
-- ══════════════════════════════════════════════════════════

-- View 1: Full order details
CREATE OR REPLACE VIEW vw_order_details AS
SELECT
    o.order_id,
    o.order_date,
    CASE o.order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
    END                                                   AS status,
    CONCAT(c.first_name, ' ', c.last_name)                AS customer_name,
    c.email                                               AS customer_email,
    st.store_name,
    CONCAT(sf.first_name, ' ', sf.last_name)              AS staff_name,
    p.product_name,
    b.brand_name,
    oi.quantity,
    oi.list_price,
    oi.discount,
    ROUND(oi.quantity * oi.list_price * (1 - oi.discount), 2) AS line_total
FROM sales_orders          o
JOIN sales_customers       c  ON c.customer_id  = o.customer_id
JOIN sales_stores          st ON st.store_id    = o.store_id
JOIN sales_staffs          sf ON sf.staff_id    = o.staff_id
JOIN sales_order_items     oi ON oi.order_id    = o.order_id
JOIN production_products   p  ON p.product_id   = oi.product_id
JOIN production_brands     b  ON b.brand_id     = p.brand_id
JOIN production_categories cat ON cat.category_id = p.category_id;

-- View 2: Stock status per product per store
CREATE OR REPLACE VIEW vw_stock_status AS
SELECT
    st.store_name,
    p.product_name,
    b.brand_name,
    c.category_name,
    sk.quantity,
    CASE
        WHEN sk.quantity = 0      THEN 'Out of Stock'
        WHEN sk.quantity < 5      THEN 'Low Stock'
        WHEN sk.quantity < 15     THEN 'Medium Stock'
        ELSE                           'Well Stocked'
    END AS stock_status
FROM production_stocks     sk
JOIN sales_stores          st ON st.store_id    = sk.store_id
JOIN production_products   p  ON p.product_id   = sk.product_id
JOIN production_brands     b  ON b.brand_id     = p.brand_id
JOIN production_categories c  ON c.category_id  = p.category_id
ORDER BY st.store_name, sk.quantity;

-- ══════════════════════════════════════════════════════════
--  STORED PROCEDURES
-- ══════════════════════════════════════════════════════════

DELIMITER $$

-- Procedure 1: Get all orders for a specific customer
CREATE PROCEDURE IF NOT EXISTS sp_get_customer_orders(IN p_customer_id INT)
BEGIN
    SELECT
        o.order_id,
        o.order_date,
        CASE o.order_status
            WHEN 1 THEN 'Pending'
            WHEN 2 THEN 'Processing'
            WHEN 3 THEN 'Rejected'
            WHEN 4 THEN 'Completed'
        END             AS status,
        o.shipped_date,
        st.store_name,
        ROUND(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2) AS order_total
    FROM sales_orders        o
    JOIN sales_stores        st ON st.store_id  = o.store_id
    JOIN sales_order_items   oi ON oi.order_id  = o.order_id
    WHERE o.customer_id = p_customer_id
    GROUP BY o.order_id, o.order_date, status, o.shipped_date, st.store_name
    ORDER BY o.order_date DESC;
END$$

-- Procedure 2: Get stock status for a specific store
CREATE PROCEDURE IF NOT EXISTS sp_get_store_stock(IN p_store_id INT)
BEGIN
    SELECT
        p.product_name,
        b.brand_name,
        c.category_name,
        sk.quantity,
        CASE
            WHEN sk.quantity = 0  THEN 'Out of Stock'
            WHEN sk.quantity < 5  THEN 'Low Stock'
            ELSE                       'In Stock'
        END AS stock_status
    FROM production_stocks     sk
    JOIN production_products   p ON p.product_id  = sk.product_id
    JOIN production_brands     b ON b.brand_id    = p.brand_id
    JOIN production_categories c ON c.category_id = p.category_id
    WHERE sk.store_id = p_store_id
    ORDER BY sk.quantity ASC;
END$$

-- Procedure 3: Sales summary for a date range
CREATE PROCEDURE IF NOT EXISTS sp_sales_summary(
    IN p_start_date DATE,
    IN p_end_date   DATE
)
BEGIN
    SELECT
        st.store_name,
        COUNT(DISTINCT o.order_id)                                    AS total_orders,
        SUM(oi.quantity)                                              AS total_units,
        ROUND(SUM(oi.quantity * oi.list_price * (1 - oi.discount)), 2) AS total_revenue
    FROM sales_orders        o
    JOIN sales_stores        st ON st.store_id = o.store_id
    JOIN sales_order_items   oi ON oi.order_id = o.order_id
    WHERE o.order_date BETWEEN p_start_date AND p_end_date
    GROUP BY st.store_name
    ORDER BY total_revenue DESC;
END$$

DELIMITER ;

-- ──────────────────────────────────────────────────────────
--  Example calls
-- ──────────────────────────────────────────────────────────
-- CALL sp_get_customer_orders(1);
-- CALL sp_get_store_stock(1);
-- CALL sp_sales_summary('2016-01-01', '2016-12-31');

-- SELECT * FROM vw_order_details;
-- SELECT * FROM vw_stock_status WHERE stock_status = 'Out of Stock';
