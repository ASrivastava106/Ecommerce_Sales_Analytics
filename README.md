# E-Commerce Sales Analytics
**Tools:** MySQL · Excel · Power BI (optional)

An end-to-end data analytics project simulating a real-world e-commerce business scenario — from database design and SQL querying to Excel dashboarding.

---

## Project Overview

This project models an Indian e-commerce business with customers, products, orders, and transactions. It demonstrates the full data analyst workflow:

1. **Database design** — normalized relational schema in MySQL
2. **Data querying** — 10 business-driven SQL queries
3. **Dashboarding** — 5-sheet Excel workbook with KPIs and charts

---

## Files

| File | Description |
|---|---|
| `ecommerce_schema_fixed.sql` | MySQL schema + sample data + 10 analysis queries |
| `Ecommerce_Sales_Analytics.xlsx` | Excel dashboard with KPIs, charts, and geographic breakdown |

---

## Dashboard Preview

![Power BI Dashboard](Dashboard.png)

---

## Database Schema

4 tables with foreign key relationships:

```
customers ──< orders ──< order_items >── products
```

| Table | Key Columns |
|---|---|
| `customers` | customer_id, full_name, email, age, gender, city, state |
| `products` | product_id, product_name, category, cost_price, sell_price |
| `orders` | order_id, customer_id, order_date, payment_mode, status |
| `order_items` | item_id, order_id, product_id, quantity, discount_pct |

---

## SQL Queries Included

1. Overall revenue, profit, and margin
2. Revenue and profit by product category
3. Monthly revenue trend
4. Top 10 customers by revenue
5. Revenue by payment method
6. Orders by status (Delivered / Returned / Cancelled)
7. Customer segmentation by age group
8. Revenue by gender
9. Geographic revenue breakdown by state
10. Top 5 products by profit margin

---

## Excel Dashboard

5 sheets covering:

- **KPI Summary** — total revenue (₹7.16L), profit, and margin %
- **Customer Analysis** — age groups, gender split, payment methods
- **Geographic Analysis** — revenue by state
- **Charts & Insights** — visual summaries of all key metrics
- **Raw Data** — flattened join of all 4 tables

---

## How to Run the SQL File

1. Open [OneCompiler MySQL](https://onecompiler.com/mysql) or [DB Fiddle](https://www.db-fiddle.com/)
2. Paste the contents of `ecommerce_schema_fixed.sql`
3. Run — tables, sample data, and all 10 queries execute in order

---

## Key Business Insights

- **Electronics** is the top revenue category (~68% of total sales)
- **UPI** is the most used payment method (~33% of orders)
- Customers aged **25–34** drive the most orders
- Peak revenue month visible in the monthly trend query

---

## Skills Demonstrated

- Relational database design (normalization, foreign keys, constraints)
- SQL aggregations, JOINs, GROUP BY, CASE statements
- Business KPI calculation (revenue, profit, margin, discount impact)
- Excel dashboard design with multi-sheet reporting
