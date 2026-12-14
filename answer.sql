-- ==========================================================
-- PLP Database Systems - Week 1 Assignment
-- Topic: Retail Food Shop & Inventory Management
-- Database Name: retail_food_shop
-- ==========================================================

-- 1. Create and select the database
CREATE DATABASE IF NOT EXISTS retail_food_shop;
USE retail_food_shop;

-- 2. Create the products table
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    last_restocked DATE
);

-- 3. Create the sales_transactions table
CREATE TABLE sales_transactions (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity_sold INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- 4. Insert sample staple food and household items
INSERT INTO products (product_name, category, unit_price, stock_quantity, last_restocked)
VALUES
    ('Maize Flour (2kg)', 'Staples', 180.00, 45, '2026-12-10'),
    ('Wheat Flour (2kg)', 'Staples', 210.00, 30, '2026-12-10'),
    ('White Rice (1kg)', 'Grains', 165.00, 50, '2026-12-11'),
    ('Dry Beans (1kg)', 'Legumes', 150.00, 40, '2026-12-11'),
    ('Cooking Oil (1L)', 'Pantry', 340.00, 25, '2026-12-12'),
    ('Sugar (1kg)', 'Pantry', 175.00, 35, '2026-12-12'),
    ('Washing Soap (Bar)', 'Household', 95.00, 60, '2026-12-13');

-- 5. Record sample daily sales
INSERT INTO sales_transactions (product_id, quantity_sold, total_amount)
VALUES
    (1, 3, 540.00),
    (3, 2, 330.00),
    (5, 1, 340.00);

-- 6. Verify database objects and data
SHOW DATABASES;
SHOW TABLES;
SELECT * FROM products;
SELECT * FROM sales_transactions;
