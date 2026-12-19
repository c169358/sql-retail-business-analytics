
# Retail Sales & Customer Analytics – Data Dictionary

## 1. Customers Table

Stores customer registration and location details.

| Column | Data Type | Description |
|---|---|---|
| customer_id | INT | Unique customer identifier (Primary Key) |
| customer_name | VARCHAR(100) | Customer's full name |
| city | VARCHAR(50) | Customer's city |
| signup_date | DATE | Customer registration date |

## 2. Orders Table

Stores customer order information.

| Column | Data Type | Description |
|---|---|---|
| order_id | INT | Unique order identifier (Primary Key) |
| customer_id | INT | References customers.customer_id (Foreign Key) |
| order_date | DATE | Date the order was placed |

## 3. Products Table

Stores product catalog and pricing information.

| Column | Data Type | Description |
|---|---|---|
| product_id | INT | Unique product identifier (Primary Key) |
| product_name | VARCHAR(100) | Product name |
| category | VARCHAR(50) | Product category |
| price | DECIMAL(10,2) | Current product price |

## 4. Order Items Table

Stores individual products purchased within each order.

| Column | Data Type | Description |
|---|---|---|
| order_item_id | INT | Unique order item identifier (Primary Key) |
| order_id | INT | References orders.order_id (Foreign Key) |
| product_id | INT | References products.product_id (Foreign Key) |
| quantity | INT | Number of units purchased |
| unit_price | DECIMAL(10,2) | Actual unit price at purchase |

## Relationships

- One customer can place multiple orders.
- One order can contain multiple order items.
- One product can appear in multiple order items.
- Foreign keys maintain referential integrity between related tables.

## Revenue Calculation

Revenue is calculated using:

Revenue = Quantity × Unit Price

Order revenue = SUM(Quantity × Unit Price) for each order.
