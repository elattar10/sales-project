-- ============================================================
--  Sales Database Project
--  Author  : Mahmoud Elattar
--  GitHub  : github.com/elattar10
--  File    : 01_create_schemas.sql
--  Desc    : Create database and two schemas (sales, production)
-- ============================================================

CREATE DATABASE IF NOT EXISTS sales_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE sales_db;

-- MySQL doesn't have CREATE SCHEMA like SQL Server,
-- so we use prefixed table names: sales_* and production_*
-- If you're using PostgreSQL, uncomment the two lines below:
-- CREATE SCHEMA IF NOT EXISTS sales;
-- CREATE SCHEMA IF NOT EXISTS production;
