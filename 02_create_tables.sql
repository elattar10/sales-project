-- ============================================================
--  Sales Database Project
--  Author  : Mahmoud Elattar
--  GitHub  : github.com/elattar10
--  File    : 02_create_tables.sql
--  Desc    : Create all tables with constraints & relationships
-- ============================================================

USE sales_db;

-- ──────────────────────────────────────────────────────────
--  PRODUCTION SCHEMA
-- ──────────────────────────────────────────────────────────

-- 1. categories
CREATE TABLE IF NOT EXISTS production_categories (
    category_id   INT           NOT NULL AUTO_INCREMENT,
    category_name VARCHAR(255)  NOT NULL,
    CONSTRAINT pk_categories PRIMARY KEY (category_id)
);

-- 2. brands  ← (ADDED — products references brand_id)
CREATE TABLE IF NOT EXISTS production_brands (
    brand_id   INT          NOT NULL AUTO_INCREMENT,
    brand_name VARCHAR(255) NOT NULL,
    CONSTRAINT pk_brands PRIMARY KEY (brand_id)
);

-- 3. products
CREATE TABLE IF NOT EXISTS production_products (
    product_id   INT            NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(255)   NOT NULL,
    brand_id     INT            NOT NULL,
    category_id  INT            NOT NULL,
    model_year   SMALLINT       NOT NULL,
    list_price   DECIMAL(10, 2) NOT NULL,
    CONSTRAINT pk_products    PRIMARY KEY (product_id),
    CONSTRAINT fk_prod_brand  FOREIGN KEY (brand_id)
        REFERENCES production_brands (brand_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_prod_cat    FOREIGN KEY (category_id)
        REFERENCES production_categories (category_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_list_price CHECK (list_price >= 0)
);

-- ──────────────────────────────────────────────────────────
--  SALES SCHEMA
-- ──────────────────────────────────────────────────────────

-- 4. customers
CREATE TABLE IF NOT EXISTS sales_customers (
    customer_id INT          NOT NULL AUTO_INCREMENT,
    first_name  VARCHAR(255) NOT NULL,
    last_name   VARCHAR(255) NOT NULL,
    phone       VARCHAR(25)      NULL,
    email       VARCHAR(255) NOT NULL,
    street      VARCHAR(255)     NULL,
    city        VARCHAR(50)      NULL,
    state       VARCHAR(25)      NULL,
    zip_code    VARCHAR(5)       NULL,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_cust_email UNIQUE (email)
);

-- 5. stores
CREATE TABLE IF NOT EXISTS sales_stores (
    store_id   INT          NOT NULL AUTO_INCREMENT,
    store_name VARCHAR(255) NOT NULL,
    phone      VARCHAR(25)      NULL,
    email      VARCHAR(255)     NULL,
    street     VARCHAR(255)     NULL,
    city       VARCHAR(255)     NULL,
    state      VARCHAR(10)      NULL,
    zip_code   VARCHAR(5)       NULL,
    CONSTRAINT pk_stores PRIMARY KEY (store_id)
);

-- 6. staffs
CREATE TABLE IF NOT EXISTS sales_staffs (
    staff_id   INT          NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50)  NOT NULL,
    last_name  VARCHAR(50)  NOT NULL,
    email      VARCHAR(255) NOT NULL,
    phone      VARCHAR(25)      NULL,
    active     TINYINT(1)   NOT NULL DEFAULT 1,  -- 1 = active, 0 = inactive
    store_id   INT          NOT NULL,
    manager_id INT              NULL,             -- NULL = top-level manager
    CONSTRAINT pk_staffs      PRIMARY KEY (staff_id),
    CONSTRAINT uq_staff_email UNIQUE (email),
    CONSTRAINT fk_staff_store FOREIGN KEY (store_id)
        REFERENCES sales_stores (store_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_staff_mgr   FOREIGN KEY (manager_id)
        REFERENCES sales_staffs (staff_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- 7. orders
CREATE TABLE IF NOT EXISTS sales_orders (
    order_id      INT      NOT NULL AUTO_INCREMENT,
    customer_id   INT      NOT NULL,
    order_status  TINYINT  NOT NULL,  -- 1=Pending 2=Processing 3=Rejected 4=Completed
    order_date    DATE     NOT NULL,
    required_date DATE     NOT NULL,
    shipped_date  DATE         NULL,
    store_id      INT      NOT NULL,
    staff_id      INT      NOT NULL,
    CONSTRAINT pk_orders      PRIMARY KEY (order_id),
    CONSTRAINT fk_ord_cust    FOREIGN KEY (customer_id)
        REFERENCES sales_customers (customer_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ord_store   FOREIGN KEY (store_id)
        REFERENCES sales_stores (store_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_ord_staff   FOREIGN KEY (staff_id)
        REFERENCES sales_staffs (staff_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT chk_order_status CHECK (order_status BETWEEN 1 AND 4)
);

-- 8. order_items  ← (ADDED — needed to link orders ↔ products)
CREATE TABLE IF NOT EXISTS sales_order_items (
    order_id   INT            NOT NULL,
    item_id    INT            NOT NULL,        -- line number within the order
    product_id INT            NOT NULL,
    quantity   INT            NOT NULL,
    list_price DECIMAL(10,2)  NOT NULL,
    discount   DECIMAL(4,2)   NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_order_items  PRIMARY KEY (order_id, item_id),
    CONSTRAINT fk_oi_order     FOREIGN KEY (order_id)
        REFERENCES sales_orders (order_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_oi_product   FOREIGN KEY (product_id)
        REFERENCES production_products (product_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_quantity    CHECK (quantity > 0),
    CONSTRAINT chk_discount    CHECK (discount BETWEEN 0.00 AND 1.00)
);

-- 9. stocks
CREATE TABLE IF NOT EXISTS production_stocks (
    store_id   INT NOT NULL,
    product_id INT NOT NULL,
    quantity   INT     NULL,
    CONSTRAINT pk_stocks      PRIMARY KEY (store_id, product_id),
    CONSTRAINT fk_stk_store   FOREIGN KEY (store_id)
        REFERENCES sales_stores (store_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_stk_product FOREIGN KEY (product_id)
        REFERENCES production_products (product_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
