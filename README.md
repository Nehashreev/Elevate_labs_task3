# Elevate_labs_task3
Elevate labs internships third task
Ecommerce SQL Data Analysis
Project Overview
This project uses SQL to explore and analyse the Brazilian E-Commerce Public Dataset by Olist. It demonstrates common SQL skills used in data analysis, including filtering, sorting, aggregation, joins, subqueries, views, and index-based query optimization.
Objective
To extract and analyse structured ecommerce data using SQLite and document the queries and their outputs.
Tools Used
- DB Browser for SQLite – to create the database, run SQL queries, and inspect results.
- SQLite – database engine.
- GitHub – project version control and submission.
Dataset
Brazilian E-Commerce Public Dataset by Olist

Dataset source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The project database contains these eight imported tables:
- customers
- orders
- order_items
- payments
- reviews
- products
- sellers
- category_translation
The geolocation CSV was not imported because it was not required for the analyses in this project.
Analysis Performed
The SQL queries in [queries.sql](queries.sql) demonstrate:
1. SELECT – retrieve customer records.
2. WHERE – filter customers by city.
3. ORDER BY – sort customer records by city.
4. Aggregate functions – calculate total and average payment values using SUM() and AVG().
5. GROUP BY – summarise transaction counts and payment values by payment type.
6. INNER JOIN – combine orders with matching customer records.
7. LEFT JOIN – retain all customers and include matching order details where available.
8. RIGHT JOIN equivalent – use a reversed LEFT JOIN to retain all orders. This approach is compatible with SQLite versions that do not support RIGHT JOIN.
9. Subquery – identify payment records above the average payment value.
10. View – create and query payment_revenue_analysis, a payment-type summary.
11. Indexing and query plan – create an index on orders.customer_id, inspect indexes with PRAGMA index_list, and review execution with EXPLAIN QUERY PLAN.
Repository Structure
Task-3-SQL/
├── ecommerce_analysis.db
├── queries.sql
├── README.md
└── Screenshots/
    ├── 01_SELECT.png
    ├── 02_WHERE.png
    ├── 03_GROUP_BY.png
    ├── 04_INNER_JOIN.png
    ├── 05_SUBQUERY.png
    ├── 06_VIEW.png
    ├── 07_INDEX.png
    └── 08_QUERY_PLAN.png
How to Run
1. Download or clone this repository.
2. Open ecommerce_analysis.db using DB Browser for SQLite.
3. Select the Execute SQL tab.
4. Open queries.sql in the SQL editor (or copy and run its statements).
5. Execute the statements in order. The view and index statements use IF NOT EXISTS so they can be rerun without duplicate-object errors.
Notes
- payment_value is analysed as recorded in the payments table. The total of payment records is described as total payment value; it should not automatically be interpreted as order-item sales revenue.
- The RIGHT JOIN demonstration is written as a reversed LEFT JOIN for SQLite compatibility.
- The screenshots folder contains evidence of the executed queries and their outputs.
- Query results depend on the imported dataset.
Learning Outcomes
Through this project, I practised retrieving, filtering, sorting, grouping, and joining relational data; using aggregate functions and subqueries; creating reusable SQL views; and inspecting query execution plans to understand index usage.
