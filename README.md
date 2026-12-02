# Retail Order & Customer Analysis (SQL)

## Overview
A small portfolio project analysing a fictional online retailer's orders using MySQL. The analysis covers monthly delivered revenue, customer spending, average order value, product/category performance, order status, repeat purchases and payment methods.

All customer names and transactions are fictional sample records created for this project. They do not represent a real company or real customers.

## Business questions
- How does delivered revenue change month by month?
- Which customers contribute the most delivered sales?
- What is the average value of a delivered order?
- Which categories generate the most revenue?
- What proportion of orders are delivered, shipped, processing, cancelled or returned?
- Which customers place repeat orders?
- Which products lead within their category?
- Which payment methods are used for delivered orders?

## Database
- `customers`: customer details and signup date.
- `products`: product catalogue, category and list price.
- `orders`: order date, customer, status and payment method.
- `order_items`: products within each order, quantity, selling price and discount.

Relationships:
- customers 1-to-many orders
- orders 1-to-many order_items
- products 1-to-many order_items

## Requirements
- MySQL 8.0+
- MySQL Workbench or another MySQL client

The product ranking query uses `DENSE_RANK()`, so MySQL 8.0+ is required.

## Run the project
1. Open `retail_order_analysis.sql` in MySQL Workbench.
2. Connect to your local MySQL server.
3. Execute the script from top to bottom.
4. Review the result grids for each analysis query.

The script drops and recreates its own project tables to make rerunning easier. Do not run it in a database containing data you need to keep.

## Metric definitions
- Line revenue = quantity × unit price × (1 − discount percentage / 100)
- Order total = sum of discounted line revenue for an order
- Delivered revenue = sum of order totals for orders with status `Delivered`
- Average order value = average order total across delivered orders

Cancelled, returned, shipped and processing orders are excluded from delivered revenue. The order-status analysis still includes all statuses.

## SQL concepts
SELECT, WHERE, GROUP BY, ORDER BY, HAVING, COUNT, SUM, AVG, ROUND, JOIN, subqueries, CASE, date functions, views and a window function.

## Limitations
- The dataset is synthetic, small and covers six months.
- Taxes, shipping charges, inventory, payment failures and partial refunds are not modelled.
- Returned orders are excluded from delivered revenue; this is a simplified example and does not track return/refund timing.

## Repository contents
- `README.md` – project description and run instructions
- `retail_order_analysis.sql` – schema, sample data, view and analysis queries
- `Retail_Order_Customer_Analysis_Report.pdf` – written project report

## Author
Add your name, course and internship details before publishing.
