# Olist E-Commerce Analysis — Business Insights

This document is the results log for the SQL analysis. It is intentionally separated from the query script so that business conclusions can be traced to executed SQL outputs.

> **Important:** The uploaded SQL file contains query definitions, not the result sets for all 27 questions. Therefore, this document does not invent totals, percentages, rankings, or business conclusions. Fill in the result fields after running the final script in SQL Server.

## 1. Executive KPI Summary

| KPI | Verified result |
|---|---:|
| Total orders | Pending query output (Q01) |
| Delivered-order item revenue (R$) | Pending query output (Q03) |
| Average order value (R$) | Pending query output (Q04) |
| Delivered-order percentage | Pending query output (Q08) |
| Unique customers | Pending query output (Q09) |
| Average delivery time (days) | Pending query output (Q20) |
| Late delivered orders | Pending query output (Q21) |
| Overall average review score | Pending additional KPI query |

## 2. Findings by Business Area

### Sales and Order Performance
- Highest-revenue month: **Pending Q06 output.**
- Revenue trend across the top 10 months: **Pending Q07 output.**
- Delivered-order share: **Pending Q08 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Customer Behaviour
- Number of unique customers: **Pending Q09 output.**
- Cities with the largest customer counts: **Pending Q10 output.**
- State with the highest delivered-order volume: **Pending Q11 output.**
- Customers with more than one order: **Pending Q12 output.**
- Average orders per unique customer: **Pending Q13 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Product Performance
- Highest-revenue categories: **Pending Q14 output.**
- Categories with the highest average item prices: **Pending Q15 output.**
- Categories exceeding R$100,000 in delivered item-price revenue: **Pending Q16 output.**
- Products with no matching order-item record: **Pending Q17 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Seller Performance
- Top sellers by delivered item-price revenue: **Pending Q18 output.**
- Sellers with the highest number of delivered orders: **Pending Q19 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Delivery Performance
- Average delivery time: **Pending Q20 output.**
- Late delivered-order count: **Pending Q21 output.**
- States with the longest average delivery time: **Pending Q22 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Payment Behaviour
- Most frequently used payment types by distinct order count: **Pending Q23 output.**
- Average payment value by payment type: **Pending Q24 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

### Customer Reviews
- Percentage of low reviews (scores 1 or 2): **Pending Q25 output.**
- Average review score by product category: **Pending Q26 output.**
- Average review score for late versus on-time deliveries: **Pending Q27 output.**
- Interpretation and business implication: Add after reviewing the actual outputs.

## 3. Business Questions to Answer From the Results

Once the outputs are available, the final analysis should address:

1. Which months and product categories contribute most to delivered item-price revenue?
2. Is customer purchasing behaviour mainly one-time or repeat purchasing?
3. Are order volumes concentrated in particular cities or states?
4. Which sellers contribute most to delivered sales?
5. Which states show comparatively longer delivery times?
6. Is late delivery associated with lower average review scores?
7. Which payment types are most commonly used?

## 4. Recommendations

Recommendations will be written only after the result tables above are populated. They should be linked to observed patterns, for example:
- Improving logistics in states with consistently longer delivery times.
- Investigating categories with high sales but comparatively low review scores.
- Reviewing seller performance using both revenue and order volume.
- Developing customer-retention initiatives if repeat purchasing is low.

## 5. Methodology Notes and Limitations

- Revenue uses `order_items.price` for delivered orders and excludes freight charges.
- Revenue is not the same as profit; product costs, operating costs, refunds, and other expenses are not deducted.
- The AOV calculation uses delivered-order item-price revenue divided by delivered orders.
- Customer-level analysis uses `customer_unique_id` to identify the same customer across order-level customer IDs.
- Payment-method counts use distinct orders per payment type. One order can have more than one payment type.
- Delivery and review comparisons are descriptive. They can show an association but do not prove that delivery delays cause lower ratings.
- The average review score by category uses distinct order-category pairs because one order can contain multiple products.
