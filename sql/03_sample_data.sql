
/*
Project: Retail Sales & Customer Analytics
File: 03_sample_data.sql
Purpose: Insert sample retail business data
*/

USE retail_analytics;

-- Customers
INSERT INTO customers
    (customer_id, customer_name, city, signup_date)
VALUES
    (2, 'Sarah Johnson', 'Charlotte', '2026-12-01'),
    (3, 'John Smith', 'Dallas', '2026-12-15');

-- Orders
INSERT INTO orders
    (order_id, customer_id, order_date)
VALUES
    (1001, 2, '2026-12-10'),
    (1002, 2, '2026-12-12');

-- Products
INSERT INTO products
    (product_id, product_name, category, price)
VALUES
    (101, 'Laptop', 'Electronics', 850.00),
    (102, 'Wireless Mouse', 'Electronics', 25.00),
    (103, 'Office Chair', 'Furniture', 180.00),
    (104, 'Desk Lamp', 'Furniture', 45.00),
    (105, 'Keyboard', 'Electronics', 55.00);

-- Order Items
INSERT INTO order_items
    (order_item_id, order_id, product_id, quantity, unit_price)
VALUES
    (1, 1001, 101, 1, 850.00),
    (2, 1001, 102, 2, 25.00),
    (3, 1002, 103, 1, 180.00),
    (4, 1002, 105, 1, 55.00);
