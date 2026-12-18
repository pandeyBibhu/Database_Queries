-- JOINS
-- A JOIN combines related rows from two tables.
-- Run 00_setup.sql first in the same SQL Server connection.

-- INNER JOIN returns rows where the customer_id matches in both tables.
-- c and o are short aliases that make table references easier to read.
SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.order_date
FROM #customers AS c
INNER JOIN #orders AS o
    ON c.customer_id = o.customer_id;

-- LEFT JOIN returns every customer, including those without an order.
-- Columns from orders are NULL when there is no matching order.
SELECT
    c.first_name,
    c.last_name,
    o.order_id,
    o.status
FROM #customers AS c
LEFT JOIN #orders AS o
    ON c.customer_id = o.customer_id
ORDER BY c.customer_id, o.order_id;

-- Find customers who have no orders: the unmatched order_id is NULL.
SELECT
    c.first_name,
    c.last_name
FROM #customers AS c
LEFT JOIN #orders AS o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Join several tables to show what each customer ordered.
-- Each ON clause describes how the next table is related to the previous ones.
SELECT
    c.first_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    p.price,
    oi.quantity * p.price AS line_total
FROM #customers AS c
INNER JOIN #orders AS o
    ON c.customer_id = o.customer_id
INNER JOIN #order_items AS oi
    ON o.order_id = oi.order_id
INNER JOIN #products AS p
    ON oi.product_id = p.product_id
ORDER BY o.order_id, p.product_name;

-- Count orders for each customer. GROUP BY combines rows with the same customer.
-- LEFT JOIN keeps customers who have zero orders; COUNT(order_id) then returns 0.
SELECT
    c.first_name,
    COUNT(o.order_id) AS order_count
FROM #customers AS c
LEFT JOIN #orders AS o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name
ORDER BY c.customer_id;
