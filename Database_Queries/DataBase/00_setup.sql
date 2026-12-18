-- SQL Server practice setup (T-SQL).
-- Tables whose names begin with # are temporary tables. They exist only for
-- your current SQL Server connection and do not change permanent tables.
-- Run this file before a lesson. Running it again resets the sample data.

IF OBJECT_ID('tempdb..#order_items') IS NOT NULL DROP TABLE #order_items;
IF OBJECT_ID('tempdb..#orders') IS NOT NULL DROP TABLE #orders;
IF OBJECT_ID('tempdb..#products') IS NOT NULL DROP TABLE #products;
IF OBJECT_ID('tempdb..#customers') IS NOT NULL DROP TABLE #customers;

CREATE TABLE #customers (
    customer_id INT PRIMARY KEY,
    first_name NVARCHAR(50) NOT NULL,
    last_name NVARCHAR(50) NOT NULL,
    city NVARCHAR(50) NULL
);

CREATE TABLE #products (
    product_id INT PRIMARY KEY,
    product_name NVARCHAR(100) NOT NULL,
    category NVARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

CREATE TABLE #orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    status NVARCHAR(30) NOT NULL
);

CREATE TABLE #order_items (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL
);

INSERT INTO #customers (customer_id, first_name, last_name, city) VALUES
    (1, N'Ava', N'Patel', N'London'),
    (2, N'Noah', N'Kim', N'Toronto'),
    (3, N'Mia', N'Garcia', N'London'),
    (4, N'Leo', N'Chen', NULL);

INSERT INTO #products (product_id, product_name, category, price) VALUES
    (1, N'Notebook', N'Stationery', 4.50),
    (2, N'Pen', N'Stationery', 1.25),
    (3, N'Water Bottle', N'Accessories', 12.00),
    (4, N'Backpack', N'Accessories', 35.00),
    (5, N'Desk Lamp', N'Home', 22.50);

INSERT INTO #orders (order_id, customer_id, order_date, status) VALUES
    (101, 1, '2026-01-10', N'shipped'),
    (102, 2, '2026-01-12', N'processing'),
    (103, 1, '2026-02-02', N'shipped'),
    (104, 3, '2026-02-14', N'cancelled');

INSERT INTO #order_items (order_item_id, order_id, product_id, quantity) VALUES
    (1, 101, 1, 2),
    (2, 101, 2, 3),
    (3, 102, 4, 1),
    (4, 103, 3, 2),
    (5, 103, 5, 1),
    (6, 104, 2, 4);
