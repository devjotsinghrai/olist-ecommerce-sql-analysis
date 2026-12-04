# Olist Brazilian E-Commerce SQL Analysis

A SQL Server project analyzing the Brazilian Olist e-commerce dataset to understand sales performance, customer purchasing behaviour, product categories, seller performance, delivery operations, payment methods, and customer reviews.

## Project Overview

This project uses Microsoft SQL Server (MSSQL) to answer 27 business questions using relational data from the Olist marketplace. The goal is to turn transactional data into useful business metrics and observations.

The analysis is organized into seven areas:

1. Order analysis
2. Customer analysis
3. Product analysis
4. Seller analysis
5. Delivery analysis
6. Payment analysis
7. Review analysis

## Tools and Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL: joins, aggregate functions, subqueries, CTEs, `CASE`, `GROUP BY`, `HAVING`, `DATEDIFF`, date functions, and `COUNT(DISTINCT ...)`

## Dataset

**Brazilian E-Commerce Public Dataset by Olist**

The dataset contains related tables describing customers, orders, order items, products, sellers, payments, and reviews.

Dataset source: [Brazilian E-Commerce Public Dataset by Olist on Kaggle](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The SQL script expects these imported table names:

- `olist_orders_dataset`
- `olist_customers_dataset`
- `olist_order_items_dataset`
- `olist_products_dataset`
- `olist_sellers_dataset`
- `olist_order_payments_dataset`
- `olist_order_reviews_dataset`

## Business Questions

### Order Analysis
1. How many total orders are present in the dataset?
2. How many orders are delivered, canceled, shipped, and unavailable?
3. What is the total revenue generated from delivered orders?
4. What is the average order value (AOV) for delivered orders?
5. How many orders were placed each year?
6. Which month generated the highest delivered-order revenue?
7. What are the top 10 highest-revenue months?
8. What percentage of orders were successfully delivered?

### Customer Analysis
9. How many unique customers are there?
10. Which 10 cities have the most unique customers?
11. Which states have the most delivered orders?
12. How many customers placed more than one order?
13. What is the average number of orders per unique customer?

### Product Analysis
14. Which 10 product categories generate the highest delivered-order revenue?
15. Which product categories have the highest average item price?
16. Which categories generated more than R$100,000 in delivered-order revenue?
17. Which products have never appeared in an order item?

### Seller Analysis
18. Who are the top 10 sellers by delivered-order item revenue?
19. Which sellers have the highest number of delivered orders?

### Delivery Analysis
20. What is the average delivery time in days?
21. How many delivered orders arrived later than the estimated date?
22. Which states have the highest average delivery time?

### Payment Analysis
23. Which payment methods are used by the highest number of orders?
24. What is the average payment value for each payment method?

### Review Analysis
25. What percentage of reviews have a score of 1 or 2?
26. What is the average review score for each product category?
27. Do late deliveries receive lower review scores than on-time deliveries?

## Key SQL Concepts Demonstrated

- `SELECT`, `WHERE`, `ORDER BY`
- Aggregate functions: `COUNT`, `SUM`, `AVG`
- `GROUP BY` and `HAVING`
- `INNER JOIN` and `LEFT JOIN`
- Subqueries and Common Table Expressions (CTEs)
- `CASE WHEN` conditional logic
- `COUNT(DISTINCT ...)` to avoid counting repeated order/item rows as separate orders
- Date analysis using `YEAR`, `MONTH`, `DATENAME`, and `DATEDIFF`
- `NULLIF` to protect percentage and ratio calculations from division by zero

## Important Metric Definitions

- **Revenue:** Sum of `order_items.price` for orders with status `delivered`. Freight charges are excluded, so this is item-price revenue, not profit or total customer payment.
- **Average Order Value:** Delivered-order item-price revenue divided by the number of delivered orders.
- **Unique customer:** Counted using `customer_unique_id`, not `customer_id`. The latter is associated with an order-level customer record in this dataset.
- **Delivery time:** Calendar-day difference between purchase timestamp and delivered-to-customer timestamp.
- **Late delivery:** A delivered order where the actual delivery timestamp is later than the estimated delivery timestamp.
- **Payment method popularity:** Number of distinct orders using each payment type. An order split across payment types can be counted under more than one type.
- **Category review score:** Calculated using distinct order-category combinations so that repeated items in the same category within one order do not duplicate that order's review.

## Repository Structure

```text
olist-ecommerce-sql-analysis/
├── README.md
├── Olist_SQL_Analysis.sql
└── insights.md
```

## How to Run

1. Download the Olist CSV files from the dataset source.
2. Create or select the SQL Server database named `project` (or change the `USE project` line in the script).
3. Import the required CSV files and confirm the table names match the list in the Dataset section.
4. Open `Olist_SQL_Analysis.sql` in SQL Server Management Studio.
5. Execute the script section by section and review the result sets.
6. Record the verified results and business interpretations in `insights.md`.

## Findings

The analysis questions and metric definitions are documented in this repository. Quantitative business findings should be added to [insights.md](insights.md) after executing the final queries and recording their actual outputs. No result values are assumed or fabricated.

## Project Status

- [x] Dataset imported into SQL Server
- [x] Business questions organized into analysis sections
- [x] SQL queries consolidated and reviewed
- [ ] Final query outputs recorded
- [ ] Quantitative business insights and recommendations finalized
