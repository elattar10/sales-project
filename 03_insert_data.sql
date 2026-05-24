-- ============================================================
--  Sales Database Project
--  Author  : Mahmoud Elattar
--  GitHub  : github.com/elattar10
--  File    : 03_insert_data.sql
--  Desc    : Insert realistic sample data into all tables
-- ============================================================

USE sales_db;

-- ──────────────────────────────────────────────────────────
--  PRODUCTION DATA
-- ──────────────────────────────────────────────────────────

INSERT INTO production_categories (category_name) VALUES
    ('Children Bicycles'),
    ('Comfort Bicycles'),
    ('Cruisers Bicycles'),
    ('Cyclocross Bicycles'),
    ('Electric Bikes'),
    ('Mountain Bikes'),
    ('Road Bikes');

INSERT INTO production_brands (brand_name) VALUES
    ('Electra'),
    ('Haro'),
    ('Heller'),
    ('Pure Cycles'),
    ('Ritchey'),
    ('Strider'),
    ('Sun Bicycles'),
    ('Surly'),
    ('Trek');

INSERT INTO production_products (product_name, brand_id, category_id, model_year, list_price) VALUES
    ('Trek 820 - 2016',                   9, 6, 2016,  379.99),
    ('Ritchey Timberwolf Frameset - 2016', 5, 6, 2016,  749.99),
    ('Surly Wednesday Frameset - 2016',    8, 6, 2016, 1549.99),
    ('Trek Fuel EX 8 29 - 2016',          9, 6, 2016, 2899.99),
    ('Heller Shagamaw Frame - 2016',      3, 6, 2016, 1320.99),
    ('Surly Ice Cream Truck Frameset - 2016', 8, 6, 2016, 1320.99),
    ('Trek Slash 8 27.5 - 2016',          9, 6, 2016, 3999.99),
    ('Trek Remedy 29 - 2016',             9, 6, 2016, 3299.99),
    ('Trek Conduit+ - 2016',              9, 5, 2016, 2999.99),
    ('Electra Townie Original 21D - 2016',1, 3, 2016,  549.99),
    ('Electra Cruiser 1 (24-Inch) - 2016',1, 3, 2016,  269.99),
    ('Haro Beasley PC 26 - 2016',         2, 1, 2016,  299.99),
    ('Sun Bicycles Cruz 7 - 2016',        7, 3, 2016,  349.99),
    ('Trek Boy''s Kickster - 2017',       9, 1, 2017,  299.99),
    ('Strider 12 Sport Balance Bike - 2018', 6, 1, 2018, 299.99),
    ('Electra Townie Original 7D EQ - 2016', 1, 2, 2016, 599.99),
    ('Pure Cycles William - 2018',        4, 7, 2018,  449.99),
    ('Trek Emonda ALR 5 - 2018',          9, 7, 2018, 1399.99),
    ('Trek Domane AL 2 - 2018',           9, 7, 2018,  749.99),
    ('Trek Crossrip+ - 2018',             9, 4, 2018, 1999.99);

-- ──────────────────────────────────────────────────────────
--  STORES
-- ──────────────────────────────────────────────────────────

INSERT INTO sales_stores (store_name, phone, email, street, city, state, zip_code) VALUES
    ('Santa Cruz Bikes',  '(831) 476-4321', 'santacruz@bikes.shop',  '3700 Portola Drive', 'Santa Cruz', 'CA', '95060'),
    ('Baldwin Bikes',     '(516) 379-8888', 'baldwin@bikes.shop',    '4200 Chestnut Lane', 'Baldwin',    'NY', '11432'),
    ('Rowlett Bikes',     '(972) 530-5555', 'rowlett@bikes.shop',    '8000 Fairground Blvd', 'Rowlett',  'TX', '75088');

-- ──────────────────────────────────────────────────────────
--  STAFFS
-- ──────────────────────────────────────────────────────────

INSERT INTO sales_staffs (first_name, last_name, email, phone, active, store_id, manager_id) VALUES
    ('Fabiola', 'Jackson',  'fabiola.jackson@bikes.shop',  '(831) 555-5554', 1, 1, NULL),
    ('Mireya',  'Copeland', 'mireya.copeland@bikes.shop',  '(831) 555-5555', 1, 1, 1),
    ('Genna',   'Serrano',  'genna.serrano@bikes.shop',    '(831) 555-5556', 1, 1, 2),
    ('Virgie',  'Noble',    'virgie.noble@bikes.shop',     '(516) 379-4444', 1, 2, 1),
    ('Jannette', 'David',   'jannette.david@bikes.shop',   '(516) 379-4445', 1, 2, 4),
    ('Marcelene','Boyer',   'marcelene.boyer@bikes.shop',  '(972) 530-5554', 1, 3, 1),
    ('Venita',  'Daniel',   'venita.daniel@bikes.shop',    '(972) 530-5555', 1, 3, 6),
    ('Kali',    'Vargas',   'kali.vargas@bikes.shop',      '(972) 530-5556', 1, 3, 6),
    ('Layla',   'Terrell',  'layla.terrell@bikes.shop',    '(516) 379-4446', 0, 2, 4),
    ('Bernardine','Houston','bernardine.houston@bikes.shop','(972) 530-5557', 1, 3, 6);

-- ──────────────────────────────────────────────────────────
--  CUSTOMERS
-- ──────────────────────────────────────────────────────────

INSERT INTO sales_customers (first_name, last_name, phone, email, street, city, state, zip_code) VALUES
    ('Debra',    'Burks',    NULL,             'debra.burks@yahoo.com',    '9273 Thorne Ave.',   'Orchard Park', 'NY', '14127'),
    ('Kasha',    'Todd',     NULL,             'kasha.todd@yahoo.com',     '910 Vine Street',    'Campbell',     'CA', '95008'),
    ('Tameka',   'Fisher',   NULL,             'tameka.fisher@aol.com',    '769C Honey Creek St.','Redondo Beach','CA','90278'),
    ('Daryl',    'Spence',   NULL,             'daryl.spence@aol.com',     '988 Pearl St.',      'Uniondale',    'NY', '11553'),
    ('Charolette','Rice',    '(916) 381-6003', 'charolette.rice@msn.com',  '107 River Dr.',      'Sacramento',   'CA', '95820'),
    ('Lyndsey',  'Bean',     '(260) 460-9294', 'lyndsey.bean@hotmail.com', '769 West Road',      'Fort Wayne',   'IN', '46801'),
    ('Latasha',  'Hays',     '(612) 608-4703', 'latasha.hays@hotmail.com', '7793 Terrace Dr.',   'Minneapolis',  'MN', '55407'),
    ('Jacqueline','Duncan',  '(209) 534-2489', 'jacqueline.duncan@msn.com','6965 Harbor Lights Blvd.','Modesto','CA','95354'),
    ('Genoveva', 'Baldwin',  '(209) 355-0314', 'genoveva.baldwin@msn.com', '8316 Polk St. Suite 7','Modesto',   'CA', '95354'),
    ('Pamelia',  'Newman',   '(408) 717-5905', 'pamelia.newman@gmail.com', '476 Edgewood Rd.',   'San Jose',     'CA', '95128'),
    ('Lindsay',  'Sandoval', '(972) 530-7648', 'lindsay.sandoval@gmail.com','2765 Farm Ct.',     'Rowlett',      'TX', '75088'),
    ('Emmitt',   'Sanchez',  '(516) 379-5885', 'emmitt.sanchez@gmail.com', '3875 Oak Ln.',       'Baldwin',      'NY', '11432'),
    ('Junita',   'Griffith', '(831) 476-2390', 'junita.griffith@yahoo.com','4420 Ocean View Dr.','Santa Cruz',   'CA', '95060'),
    ('Doris',    'Underwood','(972) 548-7643', 'doris.underwood@yahoo.com','6775 Sunset Blvd.',  'Garland',      'TX', '75040'),
    ('Dolores',  'Hicks',    '(516) 748-3204', 'dolores.hicks@hotmail.com','985 Silver Spur Rd.','Valley Stream','NY','11580');

-- ──────────────────────────────────────────────────────────
--  ORDERS
-- ──────────────────────────────────────────────────────────

INSERT INTO sales_orders (customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id) VALUES
    (1,  4, '2016-01-01', '2016-01-03', '2016-01-03', 1, 2),
    (2,  4, '2016-01-01', '2016-01-04', '2016-01-03', 2, 6),
    (3,  4, '2016-01-02', '2016-01-05', '2016-01-03', 2, 7),
    (4,  4, '2016-01-03', '2016-01-06', '2016-01-05', 1, 3),
    (5,  4, '2016-01-04', '2016-01-07', '2016-01-06', 2, 6),
    (6,  4, '2016-01-05', '2016-01-08', '2016-01-07', 3, 7),
    (7,  4, '2016-01-06', '2016-01-09', '2016-01-08', 1, 2),
    (8,  4, '2016-01-07', '2016-01-10', '2016-01-09', 2, 6),
    (9,  4, '2016-01-08', '2016-01-11', '2016-01-10', 3, 8),
    (10, 4, '2016-01-09', '2016-01-12', '2016-01-11', 1, 3),
    (11, 4, '2016-01-10', '2016-01-13', '2016-01-12', 3, 7),
    (12, 4, '2016-01-11', '2016-01-14', '2016-01-13', 2, 5),
    (13, 4, '2016-01-12', '2016-01-15', '2016-01-14', 1, 2),
    (14, 4, '2016-01-13', '2016-01-16', '2016-01-15', 3, 8),
    (15, 4, '2016-01-14', '2016-01-17', '2016-01-16', 2, 4),
    (1,  4, '2016-02-01', '2016-02-04', '2016-02-03', 1, 3),
    (3,  4, '2016-02-05', '2016-02-08', '2016-02-07', 2, 5),
    (5,  4, '2016-03-01', '2016-03-04', '2016-03-03', 3, 8),
    (7,  1, '2018-12-20', '2018-12-25', NULL,          1, 2),
    (9,  2, '2018-12-22', '2018-12-27', NULL,          3, 7);

-- ──────────────────────────────────────────────────────────
--  ORDER ITEMS
-- ──────────────────────────────────────────────────────────

INSERT INTO sales_order_items (order_id, item_id, product_id, quantity, list_price, discount) VALUES
    (1, 1, 20, 1, 1999.99, 0.20),
    (1, 2, 8,  2, 3299.99, 0.07),
    (2, 1, 4,  1, 2899.99, 0.05),
    (2, 2, 18, 1, 1399.99, 0.05),
    (3, 1, 10, 1,  549.99, 0.05),
    (3, 2, 16, 2,  599.99, 0.05),
    (4, 1, 5,  1, 1320.99, 0.10),
    (5, 1, 9,  1, 2999.99, 0.05),
    (5, 2, 20, 1, 1999.99, 0.10),
    (6, 1, 3,  1, 1549.99, 0.05),
    (6, 2, 15, 2,  299.99, 0.00),
    (7, 1, 1,  1,  379.99, 0.05),
    (7, 2, 12, 2,  299.99, 0.05),
    (8, 1, 17, 1,  449.99, 0.10),
    (9, 1, 7,  1, 3999.99, 0.10),
    (10, 1, 2, 1,  749.99, 0.05),
    (11, 1, 6, 1, 1320.99, 0.05),
    (12, 1, 14, 1, 299.99, 0.05),
    (13, 1, 19, 1, 749.99, 0.10),
    (14, 1, 11, 1, 269.99, 0.00),
    (15, 1, 13, 1, 349.99, 0.05),
    (16, 1, 4,  1, 2899.99, 0.10),
    (17, 1, 9,  1, 2999.99, 0.07),
    (18, 1, 20, 1, 1999.99, 0.05),
    (19, 1, 18, 2, 1399.99, 0.00),
    (20, 1, 7,  1, 3999.99, 0.05);

-- ──────────────────────────────────────────────────────────
--  STOCKS
-- ──────────────────────────────────────────────────────────

INSERT INTO production_stocks (store_id, product_id, quantity) VALUES
    (1,  1, 27), (1,  2, 5),  (1,  3, 6),  (1,  4, 23), (1,  5, 22),
    (1,  6, 0),  (1,  7, 8),  (1,  8, 0),  (1,  9, 0),  (1, 10, 0),
    (1, 11, 4),  (1, 12, 3),  (1, 13, 0),  (1, 14, 0),  (1, 15, 10),
    (1, 16, 2),  (1, 17, 0),  (1, 18, 4),  (1, 19, 2),  (1, 20, 7),
    (2,  1, 5),  (2,  2, 10), (2,  3, 2),  (2,  4, 6),  (2,  5, 3),
    (2,  6, 12), (2,  7, 2),  (2,  8, 3),  (2,  9, 5),  (2, 10, 8),
    (2, 11, 0),  (2, 12, 4),  (2, 13, 2),  (2, 14, 5),  (2, 15, 7),
    (2, 16, 3),  (2, 17, 0),  (2, 18, 8),  (2, 19, 4),  (2, 20, 2),
    (3,  1, 0),  (3,  2, 8),  (3,  3, 15), (3,  4, 0),  (3,  5, 7),
    (3,  6, 1),  (3,  7, 0),  (3,  8, 6),  (3,  9, 3),  (3, 10, 0),
    (3, 11, 9),  (3, 12, 0),  (3, 13, 5),  (3, 14, 3),  (3, 15, 0),
    (3, 16, 6),  (3, 17, 4),  (3, 18, 1),  (3, 19, 0),  (3, 20, 3);
