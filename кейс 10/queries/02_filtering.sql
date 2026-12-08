-- 02: фильтрация

SELECT * FROM orders WHERE status = 'delivered';
SELECT * FROM orders WHERE order_date BETWEEN '2026-01-01' AND '2026-12-31';
SELECT * FROM products WHERE price > 50000 AND is_active;
SELECT * FROM customers WHERE email LIKE '%@mail.kz' AND first_name LIKE 'A%';
SELECT * FROM orders WHERE status IN ('processing','shipped');
SELECT * FROM orders WHERE coupon_id IS NOT NULL;
SELECT * FROM customers WHERE segment_id IS NULL;
SELECT * FROM reviews WHERE rating <= 2;
SELECT * FROM customer_addresses WHERE city IN ('Almaty','Astana') ORDER BY city;
