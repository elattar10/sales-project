# 🗄️ Sales Database Project

> A fully structured relational database for a **bicycle sales business** — designed, implemented, and documented by **Mahmoud Elattar**.

---

## 📌 Project Overview

This project designs and implements a complete relational database system that manages:
- 🛒 **Sales operations** — customers, orders, stores, staff
- 🚲 **Product catalog** — bikes categorized by brand and type
- 📦 **Inventory** — stock levels per product per store

Built as part of a portfolio project to demonstrate real-world SQL skills including schema design, complex queries, views, and stored procedures.

---

## 🗂️ Project Structure

```
sales_db_project/
│
├── schema/
│   ├── 01_create_schemas.sql     ← Create database
│   └── 02_create_tables.sql      ← All tables with constraints & FK relations
│
├── data/
│   └── 03_insert_data.sql        ← Realistic sample data (15 customers, 20 products, 20 orders...)
│
├── queries/
│   ├── 04_basic_queries.sql      ← SELECT, WHERE, GROUP BY, ORDER BY
│   └── 05_advanced_queries.sql   ← JOINs, subqueries, views, stored procedures
│
├── docs/
│   └── ERD.png                   ← Entity Relationship Diagram
│
└── README.md
```

---

## 🏗️ Database Schema

The database is divided into two logical schemas:

### 🔵 Sales Schema
| Table | Description |
|---|---|
| `sales_customers` | Customer personal and contact information |
| `sales_stores` | Store locations and contact details |
| `sales_staffs` | Staff members with store assignment and manager hierarchy |
| `sales_orders` | Order headers with status, dates, and references |
| `sales_order_items` | Order line items linking orders to products |

### 🔴 Production Schema
| Table | Description |
|---|---|
| `production_categories` | Product categories (Mountain, Road, Electric...) |
| `production_brands` | Bike brands (Trek, Electra, Surly...) ⬅️ *Added* |
| `production_products` | Full product catalog with pricing |
| `production_stocks` | Quantity of each product per store |

> **Note:** `production_brands` and `sales_order_items` were added to complete the schema — `brands` was implied by `brand_id` in `products`, and `order_items` is essential to link orders to products.

---

## 🔗 Entity Relationship Diagram

```
production_categories ──< production_products >── production_brands
                               │
                               │
                    production_stocks >── sales_stores ──< sales_staffs
                                               │                 │
                                          sales_orders ──────────┘
                                               │
                                     sales_order_items
                                               │
                                        sales_customers
```

### Key Relationships
| Relationship | Type |
|---|---|
| Customer → Orders | One-to-Many |
| Store → Orders | One-to-Many |
| Store → Staffs | One-to-Many |
| Staff → Staff (manager) | Self-referencing |
| Order → Order Items | One-to-Many |
| Product → Order Items | One-to-Many |
| Product → Stocks | One-to-Many |
| Brand → Products | One-to-Many |
| Category → Products | One-to-Many |

---

## 📊 Sample Data Summary

| Table | Records |
|---|---|
| Categories | 7 |
| Brands | 9 |
| Products | 20 |
| Stores | 3 |
| Staffs | 10 |
| Customers | 15 |
| Orders | 20 |
| Order Items | 26 |
| Stocks | 60 (3 stores × 20 products) |

---

## 🧠 Queries Covered

### Basic (`04_basic_queries.sql`)
- List all customers with contact info
- All products with brand and category
- Products above a certain price
- Orders with customer, store, and staff details
- Active staff count per store
- Product count per category
- Total stock per product across all stores
- Orders by year
- Unshipped (pending) orders
- Products with zero stock

### Advanced (`05_advanced_queries.sql`)
- Revenue per order
- Total revenue per store
- Revenue per brand
- Top 5 best-selling products
- Monthly revenue trend
- Staff performance (orders + revenue)
- Customers with multiple orders
- Products never ordered (subquery)
- Staff hierarchy (self-join)
- Average discount per category

### Views
| View | Description |
|---|---|
| `vw_order_details` | Complete order information with all JOINs |
| `vw_stock_status` | Stock levels with status labels (Out/Low/Medium/Well Stocked) |

### Stored Procedures
| Procedure | Parameters | Description |
|---|---|---|
| `sp_get_customer_orders` | `customer_id` | All orders for a specific customer |
| `sp_get_store_stock` | `store_id` | Stock status for a specific store |
| `sp_sales_summary` | `start_date, end_date` | Revenue summary by store for a date range |

---

## 🚀 How to Run

### Prerequisites
- MySQL 8.0+ or compatible (MariaDB, PostgreSQL with minor syntax changes)

### Execution Order
```bash
# 1. Create the database
mysql -u root -p < schema/01_create_schemas.sql

# 2. Create all tables
mysql -u root -p sales_db < schema/02_create_tables.sql

# 3. Insert sample data
mysql -u root -p sales_db < data/03_insert_data.sql

# 4. Run queries
mysql -u root -p sales_db < queries/04_basic_queries.sql
mysql -u root -p sales_db < queries/05_advanced_queries.sql
```

Or run each file inside MySQL Workbench / DBeaver / any SQL client.

---

## 🛠️ Tech Stack

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)

---

## 👨‍💻 Author

**Mahmoud Elattar**
[![GitHub](https://img.shields.io/badge/GitHub-elattar10-181717?style=flat&logo=github)](https://github.com/elattar10)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Mahmoud_Elattar-0A66C2?style=flat&logo=linkedin)](https://www.linkedin.com/in/mahmoud-elattar-227438283/)
