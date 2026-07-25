# 🛢 Online Book Store Database Analysis (SQL Project)

**An end-to-end SQL project that builds a relational Online Book Store database from raw CSV data and uses it to answer real business questions about sales, inventory, and customers.**

## Overview
This project is an end-to-end SQL exercise centered on an Online Book Store. It covers the full workflow from database design to business analysis: designing a relational schema, importing raw CSV data into PostgreSQL, and writing SQL queries to derive meaningful insights around sales performance, customer behavior, and inventory management.

## Problem Statement
An online book store generates data across three core areas — its catalog, its customers, and its orders — but this data is only useful if it can be connected and queried together. Without a structured database and the right queries, it's difficult to answer basic operational questions: Which books and genres sell best? Who are the highest-value customers? How much stock is left after fulfilling orders? This project solves that by building a normalized database and writing SQL queries that turn raw transactional data into actionable business insights.

## Dataset, Tools and Technologies
- **Database:** PostgreSQL
- **Dataset:** Three relational CSV sources — `Books.csv`, `Customers.csv`, `Orders.csv`
- **SQL** — schema design, data import, and analytical querying
- **COPY command** — bulk CSV data import

## Methods
1. **Database Design** — Created three relational tables: `books`, `customers`, and `orders`, with `Book_ID` and `Customer_ID` as primary keys and foreign key relationships linking `orders` to both `books` and `customers`.
2. **Schema Refinement** — Adjusted column data types (e.g., widening `Title` and `Country` to `varchar(100)`) after discovering import errors caused by text exceeding the original column limits.
3. **Data Import** — Used PostgreSQL's `COPY` command to bulk-load the `books`, `customers`, and `orders` CSV files into their respective tables.
4. **Data Integrity** — Enforced primary key and foreign key constraints across all three tables to maintain referential integrity between books, customers, and orders.
5. **Business Analysis** — Wrote a series of SQL queries using joins, aggregations, filtering, and sorting to answer specific sales, inventory, and customer questions.

## Key Insights
**📊 Sales & Revenue Analysis**
- Calculated total quantity of books sold by genre and by author
- Identified the most frequently ordered book
- Found top-spending customers and customers who placed multiple repeat orders

**📚 Inventory & Product Insights**
- Calculated remaining stock for each book after fulfilling all orders (using a `LEFT JOIN` and `COALESCE` to handle books with no orders)
- Found the average price of books within the "Fantasy" genre
- Identified the top 3 most expensive books in the "Fantasy" genre

**🌍 Customer Insights**
- Identified cities where customers with high order totals are located
- Found customers who placed at least 2 orders
- Ranked customers by total amount spent across all their orders

## SQL Skills Demonstrated
- `JOIN` (INNER JOIN & LEFT JOIN)
- `GROUP BY`, `HAVING`
- Aggregate functions: `SUM()`, `AVG()`, `COUNT()`
- Filtering with `WHERE`
- Sorting and limiting results with `ORDER BY`, `LIMIT`
- Handling missing data with `COALESCE`
- Real-world problem solving: inventory reconciliation and revenue/customer analysis

## Dashboard / Model / Output
The output of this project is a PostgreSQL database (`books`, `customers`, `orders`) plus a set of analytical SQL queries (see `datasql.sql`) that return business-ready result sets — including revenue by genre, top customers, most-ordered books, and remaining stock per title — directly from the command line or any SQL client connected to the database.

## How to Run This Project?
1. Install and set up **PostgreSQL** (or connect to an existing PostgreSQL instance).
2. Clone or download this repository, which includes `datasql.sql` and the three source CSV files (`Books.csv`, `Customers.csv`, `Orders.csv`).
3. Open `datasql.sql` in your SQL client (e.g., pgAdmin, DBeaver, or `psql`).
4. Run the table creation statements at the top of the script to create the `books`, `customers`, and `orders` tables.
5. Update the file paths in each `COPY` statement to point to the location of your local CSV files, then run the `COPY` commands to import the data.
6. Run the analysis queries in the "Advance Questions" section to reproduce the sales, inventory, and customer insights.

## What This Project Taught Me
This project strengthened my understanding of how SQL is used in real business scenarios — from data ingestion and schema design to answering actionable questions around sales performance, customer behavior, and stock management.
