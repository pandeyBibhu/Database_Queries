-- SQL FUNCTIONS
-- Run 00_setup.sql first in the same SQL Server connection.
-- Scalar functions work on individual values; aggregate functions summarize rows.

-- UPPER and LOWER change the letter case of text.
Use DataEngineer
Go

Select * from customers;
select * from orders;
SELECT
    first_name,
    UPPER(first_name) AS uppercase_name,
    LOWER(last_name) AS lowercase_last_name
FROM customers;

-- LEN counts characters. ROUND rounds a number to the requested decimal places.
SELECT
    product_name,
    LEN(product_name) AS name_length,
    CAST(ROUND(price * 1.10, 2) AS DECIMAL(10, 2)) AS price_after_10_percent_increase
FROM products;

-- COALESCE returns the first value that is not NULL.
-- Here, customers without a city are displayed as 'Unknown'.
SELECT
    first_name,
    COALESCE(city, 'Unknown') AS city_name
FROM customers;

-- COUNT, AVG, MIN, MAX, and SUM summarize multiple rows.
SELECT
    COUNT(*) AS product_count,
    ROUND(AVG(price), 2) AS average_price,
    MIN(price) AS lowest_price,
    MAX(price) AS highest_price,
    SUM(price) AS sum_of_prices
FROM products;

-- GROUP BY makes one summary row for each category.
SELECT
    category,
    COUNT(*) AS number_of_products,
    ROUND(AVG(price), 2) AS average_price
FROM products
GROUP BY category;

-- WHERE filters rows before grouping; HAVING filters the groups afterward.
SELECT
    category,
    COUNT(*) AS number_of_products
FROM products
WHERE price >= 1
GROUP BY category
HAVING COUNT(*) > 1;

-- CONVERT with style 23 formats a date as YYYY-MM-DD.
SELECT
    order_id,
    CONVERT(CHAR(10), order_date, 23) AS formatted_order_date
FROM orders;
