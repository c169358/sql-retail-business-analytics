# sql-retail-business-analytics
End-to-end retail sales and customer analytics using MySQL, SQL and business intelligence.

# Retail Sales & Customer Analytics

## Project Overview
A MySQL-based retail analytics project designed to analyze customer behavior, order activity, product sales, and revenue performance using relational database concepts and SQL.

## Business Objectives
- Identify customers who have placed orders.
- Find customers who have never purchased.
- Analyze order counts by customer.
- Calculate revenue by order.
- Identify the highest revenue-generating customers.

## Technology Stack
- MySQL 8
- MySQL Workbench
- SQL
- Git and GitHub

## Database Design

The project contains four relational tables:

| Table | Purpose |
|---|---|
| customers | Customer information |
| orders | Customer order details |
| products | Product catalog and pricing |
| order_items | Products and quantities within each order |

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

## Project Structure

```text
sql-retail-business-analytics/
│
├── README.md
└── sql/
    ├── 01_database_setup.sql
    ├── 02_schema_design.sql
    ├── 03_sample_data.sql
    └── 04_business_analysis.sql
```

## Sample Business Findings

Based on the sample dataset:
- Sarah Johnson placed 2 orders.
- John Smith has not placed an order.
- Order 1001 generated $900.
- Order 1002 generated $235.
- Total sample revenue was $1,135.

## How to Run
1. Install MySQL 8 and MySQL Workbench.
2. Execute `01_database_setup.sql`.
3. Execute `02_schema_design.sql`.
4. Execute `03_sample_data.sql` on a fresh database.
5. Execute the analysis queries in `04_business_analysis.sql`.

**Note:** The sample data script is intended for a fresh database. Do not execute it repeatedly because it inserts fixed primary keys.

## Project Status
Phase 1: MySQL database design and retail business analytics completed.
## Project Screenshots

### Database Tables
![Orders Table](orders_table.PNG)

### INNER JOIN Results
![INNER JOIN](inner_join.PNG)

### Total Revenue
![Total Revenue](total_revenue.PNG)
