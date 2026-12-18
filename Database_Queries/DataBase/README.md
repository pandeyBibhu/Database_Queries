# SQL query lessons

These beginner examples use **Microsoft SQL Server (T-SQL)**. The SQL files include comments explaining what the statements do.

- `00_setup.sql` creates sample customer, product, and order `#temp` tables. They are scoped to the current SQL Server connection and do not modify permanent tables.
- `01_basic_queries.sql` covers selecting columns, filtering, sorting, and basic `INSERT`, `UPDATE`, and `DELETE`.
- `02_functions.sql` demonstrates text, numeric, date, and aggregate functions.
- `03_joins.sql` demonstrates `INNER JOIN`, `LEFT JOIN`, and joining multiple related tables.
- `04_query_patterns.sql` covers `IN`, `BETWEEN`, `LIKE`, `NULL`, `CASE`, subqueries, CTEs, and `UNION`.

## Running the examples

In SQL Server Management Studio (SSMS), open `00_setup.sql` in a query window and click **Execute**. Then, in the same query window/connection, open and execute one lesson file. Run the setup file again before another lesson if you have run a lesson that changes sample data. If you use a different query window, run the setup there as well because it may use a different connection.
