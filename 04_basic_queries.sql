-- ============================================================
--  Sales Database Project
--  Author  : Mahmoud Elattar
--  GitHub  : github.com/elattar10
--  File    : 04_basic_queries.sql
--  Desc    : Basic SELECT queries — filtering, sorting, grouping
-- ============================================================

USE sales_db;

-- ──────────────────────────────────────────────────────────
--  1. List all customers (full name + contact)
-- ──────────────────────────────────────────────────────────
SELECT
    customer_id,
    CONCAT(first_name, ' ', last_name) AS full_name,
    phone,
    email,
    city,
    state
FROM sales_customers
ORDER BY last_name, first_name;

-- ──────────────────────────────────────────────────────────
--  2. All products with brand and category names
-- ──────────────────────────────────────────────────────────
SELECT
    p.product_id,
    p.product_name,
    b.brand_name,
    c.category_name,
    p.model_year,
    p.list_price
FROM production_products  p
JOIN production_brands    b ON b.brand_id    = p.brand_id
JOIN production_categories c ON c.category_id = p.category_id
ORDER BY p.list_price DESC;

-- ──────────────────────────────────────────────────────────
--  3. Products priced above $1000
-- ──────────────────────────────────────────────────────────
SELECT product_name, list_price
FROM production_products
WHERE list_price > 1000
ORDER BY list_price DESC;

-- ──────────────────────────────────────────────────────────
--  4. All orders with customer name and store name
-- ──────────────────────────────────────────────────────────
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CASE o.order_status
        WHEN 1 THEN 'Pending'
        WHEN 2 THEN 'Processing'
        WHEN 3 THEN 'Rejected'
        WHEN 4 THEN 'Completed'
    END AS order_status,
    o.order_date,
    o.required_date,
    o.shipped_date,
    s.store_name,
    CONCAT(st.first_name, ' ', st.last_name) AS staff_name
FROM sales_orders        o
JOIN sales_customers     c  ON c.customer_id = o.customer_id
JOIN sales_stores        s  ON s.store_id    = o.store_id
JOIN sales_staffs        st ON st.staff_id   = o.staff_id
ORDER BY o.order_date DESC;

-- ──────────────────────────────────────────────────────────
--  5. Active staff members per store
-- ──────────────────────────────────────────────────────────
SELECT
    st.store_name,
    COUNT(sf.staff_id) AS active_staff_count
FROM sales_staffs sf
JOIN sales_stores st ON st.store_id = sf.store_id
WHERE sf.active = 1
GROUP BY st.store_name
ORDER BY active_staff_count DESC;

-- ──────────────────────────────────────────────────────────
--  6. Product count per category
-- ──────────────────────────────────────────────────────────
SELECT
    c.category_name,
    COUNT(p.product_id) AS product_count
FROM production_categories c
LEFT JOIN production_products p ON p.category_id = c.category_id
GROUP BY c.category_name
ORDER BY product_count DESC;

-- ──────────────────────────────────────────────────────────
--  7. Total stock per product across all stores
-- ──────────────────────────────────────────────────────────
SELECT
    p.product_name,
    SUM(s.quantity) AS total_stock
FROM production_stocks   s
JOIN production_products p ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_stock DESC;

-- ──────────────────────────────────────────────────────────
--  8. Orders placed in 2016
-- ──────────────────────────────────────────────────────────
SELECT
    order_id,
    order_date,
    order_status
FROM sales_orders
WHERE YEAR(order_date) = 2016
ORDER BY order_date;

-- ──────────────────────────────────────────────────────────
--  9. Pending or Processing orders (not shipped yet)
-- ──────────────────────────────────────────────────────────
SELECT
    o.order_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    o.order_date,
    o.required_date
FROM sales_orders    o
JOIN sales_customers c ON c.customer_id = o.customer_id
WHERE o.shipped_date IS NULL
ORDER BY o.required_date;

-- ──────────────────────────────────────────────────────────
--  10. Products with zero stock in any store
-- ──────────────────────────────────────────────────────────
SELECT
    p.product_name,
    st.store_name,
    s.quantity
FROM production_stocks   s
JOIN production_products p  ON p.product_id = s.product_id
JOIN sales_stores        st ON st.store_id  = s.store_id
WHERE s.quantity = 0
ORDER BY p.product_name, st.store_name;
