/*
Project: Retail Sales & Customer Analytics
File: 02_schema_design.sql
Purpose: Create relational database tables
*/

USE retail_analytics;

CREATE TABLE IF NOT EXISTS customers (
    customer_id INT NOT NULL,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE,
    PRIMARY KEY (customer_id)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);