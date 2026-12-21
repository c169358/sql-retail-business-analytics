# Retail Sales & Business Analytics

An end-to-end retail analytics project using MySQL, SQL, and Microsoft Power BI to analyze customer behavior, order activity, product performance, and revenue.

## Project Overview

This project demonstrates how relational database design, SQL queries, and business intelligence reporting can be used to transform retail transaction data into meaningful business insights.

The project includes database development, sample data creation, business analysis queries, data modeling, and an interactive Power BI dashboard.

## Business Objectives

- Identify customers who have placed orders.
- Find customers who have never purchased.
- Analyze order counts by customer.
- Calculate revenue by order and product.
- Identify the highest revenue-generating customers.
- Compare revenue across product categories.
- Analyze sales performance and customer activity.

## Technology Stack

- MySQL 8
- MySQL Workbench
- SQL
- Microsoft Power BI Desktop
- DAX
- Git and GitHub

## Database Design

The project contains four relational tables:

| Table | Purpose |
|---|---|
| customers | Customer information |
| orders | Customer order details |
| products | Product catalog and pricing |
| order_items | Products, quantities, and prices within each order |

### Database Relationships

- customers to orders: One-to-many
- orders to order_items: One-to-many
- products to order_items: One-to-many

These relationships support multi-table analysis and accurate revenue calculations.

## SQL Concepts Implemented

- Database and table creation
- Primary and foreign keys
- Referential integrity
- INNER JOIN and LEFT JOIN
- NULL handling
- Aggregate functions: COUNT and SUM
- GROUP BY and ORDER BY
- LIMIT
- Multi-table joins
- Revenue calculations

## Power BI Dashboard

An interactive Retail Sales & Business Performance dashboard was developed using Power BI.

### Dashboard Features

- Total Revenue
- Total Orders
- Total Customers
- Revenue by Product Category
- Orders by Date
- Revenue by Product
- Revenue by Customer
- City-based filtering using a slicer

### DAX Measures

**Total Revenue**
```dax
Total Revenue =
SUMX(
    'retail_analytics order_items',
    'retail_analytics order_items'[quantity]
        * 'retail_analytics order_items'[unit_price]
)
```

**Total Customers**
```dax
Total Customers =
DISTINCTCOUNT(
    'retail_analytics customers'[customer_id]
)
```

**Total Orders**
```dax
Total Orders =
DISTINCTCOUNT(
    'retail_analytics orders'[order_id]
)
```

### Dashboard Preview

![Retail Sales & Business Performance Dashboard](screenshots/retail_sales_dashboard.png.jpg)

[Open the Power BI Dashboard File](Retail_Sales_Analytics.pbix)

## Sample Business Findings

Based on the illustrative sample dataset:

- Sarah Johnson placed 2 orders.
- John Smith has not placed an order.
- Order 1001 generated $900.
- Order 1002 generated $235.
- Total sample revenue was **$1,135**.
- Electronics generated **$955** in revenue.
- Furniture generated **$180** in revenue.
- Sarah Johnson generated all recorded revenue in this sample.

These findings demonstrate how SQL and Power BI can help analyze customer purchasing activity and product performance.

## Project Structure

```text
sql-retail-business-analytics/
│
├── README.md
├── Retail_Sales_Analytics.pbix
├── inner_join.PNG
├── orders_table.PNG
├── total_revenue.PNG
│
├── screenshots/
│   └── retail_sales_dashboard.png.jpg
│
└── sql/
    ├── 01_database_setup.sql
    ├── 02_schema_design.sql
    ├── 03_sample_data.sql
    └── 04_business_analysis.sql
```

## How to Run

1. Install MySQL 8 and MySQL Workbench.
2. Execute `01_database_setup.sql`.
3. Execute `02_schema_design.sql`.
4. Execute `03_sample_data.sql` on a fresh database.
5. Execute the analysis queries in `04_business_analysis.sql`.
6. Open `Retail_Sales_Analytics.pbix` in Power BI Desktop to explore the dashboard.

**Note:** The sample data script is intended for a fresh database. Do not execute it repeatedly because it inserts fixed primary keys.

## Project Status

- Phase 1: MySQL database design and schema development — Completed.
- Phase 2: SQL business analysis — Completed.
- Phase 3: Power BI data modeling and dashboard development — Completed.
- Phase 4: GitHub documentation and portfolio publishing — In progress.

## Future Enhancements

- Build larger datasets for more meaningful analysis.
- Develop automated data ingestion pipelines.
- Introduce Python and PySpark for data processing.
- Add advanced analytics and forecasting.
