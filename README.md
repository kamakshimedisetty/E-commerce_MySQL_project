## Overview
This project is a simple E-Commerce database system built using SQL. It demonstrates how to design relational tables and perform data analysis using queries.
The project focuses on managing customers, products, and purchase transactions, and extracting useful insights such as total sales, top-selling products, and high-value customers.

 ## Project Structure
- The repository contains the following SQL files:
- Aggregation table.sql – Queries using aggregate functions like SUM and COUNT
- JOINS table.sql – SQL JOIN operations between multiple tables
- product table.sql – Product table creation and data
- product_description table.sql – Product category details
- purchase table.sql – Purchase transaction records
- e-commerce database and customer_table.sql – Database and customer table setup

## Database Schema
### Customer Table
- customer_id – Unique ID of the customer
- customer_name – Name of the customer
### Product Table
- product_id – Unique ID of the product
- product_name – Name of the product
- price – Price of the product
### Product Description Table
- product_id – Product reference
- category – Category of the product
### Purchase Table
- purchase_id – Unique purchase ID
- customer_id – Reference to customer
- product_id – Reference to product
- quantity – Quantity purchased

 ## Key Concepts Used
- SELECT queries
- INNER JOIN
- GROUP BY
-ORDER BY
- HAVING clause
- Aggregate functions (SUM, COUNT)
