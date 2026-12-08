-- 05: CASE, UPDATE, DELETE

-- CASE: ценовая категория товара
SELECT product_name, price,
  CASE WHEN price >= 300000 THEN 'Premium'
       WHEN price >= 30000  THEN 'Middle'
       ELSE 'Budget' END AS price_tier
FROM products;

-- CASE: размер заказа
SELECT order_id, total_amount,
  CASE WHEN total_amount >= 300000 THEN 'Large'
       WHEN total_amount >= 50000  THEN 'Medium'
       ELSE 'Small' END AS order_size
FROM orders;

-- UPDATE: повысить цену аксессуаров на 5%
UPDATE products SET price = ROUND(price * 1.05, 2)
WHERE category_id = 4;

-- UPDATE: перевести обработку в отправленные
UPDATE orders SET status = 'shipped' WHERE status = 'processing' AND order_date < '2026-12-06';

-- UPDATE: платёж по доставленному заказу -> paid
UPDATE payments SET status = 'paid'
WHERE order_id IN (SELECT order_id FROM orders WHERE status = 'delivered');

-- DELETE (в транзакции, с откатом)
BEGIN;
DELETE FROM customer_activity WHERE activity_date < '2025-07-01';
SELECT COUNT(*) AS rows_left FROM customer_activity;
ROLLBACK;

BEGIN;
DELETE FROM discounts WHERE end_date < '2026-12-01';
ROLLBACK;
