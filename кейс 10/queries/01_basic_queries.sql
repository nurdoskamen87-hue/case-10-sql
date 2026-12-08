-- 01: базовые запросы

SELECT * FROM customers;
SELECT first_name, last_name, email FROM customers;
SELECT DISTINCT city FROM customer_addresses;
SELECT product_name, price FROM products ORDER BY price DESC;
SELECT product_name, price FROM products ORDER BY price DESC LIMIT 3;
SELECT first_name || ' ' || last_name AS full_name, registration_date
FROM customers ORDER BY registration_date;
SELECT COUNT(*) AS total_customers FROM customers;
