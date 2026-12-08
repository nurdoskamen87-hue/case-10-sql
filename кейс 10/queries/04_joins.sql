-- 04: JOIN

-- заказы с именем клиента и городом
SELECT o.order_id, c.first_name, c.last_name, a.city, o.order_date, o.total_amount
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN customer_addresses a ON a.address_id = o.address_id
ORDER BY o.order_date;

-- позиции заказов с товаром и категорией
SELECT oi.order_id, p.product_name, cat.category_name, oi.quantity, oi.unit_price,
       oi.quantity * oi.unit_price AS line_total
FROM order_items oi
JOIN products p   ON p.product_id = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id;

-- LEFT JOIN: клиенты, которые ни разу не заказывали
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- LEFT JOIN: товары без отзывов
SELECT p.product_id, p.product_name
FROM products p LEFT JOIN reviews r ON r.product_id = p.product_id
WHERE r.review_id IS NULL;

-- SELF JOIN: категория и её родитель
SELECT c.category_name, p.category_name AS parent_category
FROM categories c LEFT JOIN categories p ON p.category_id = c.parent_category_id;

-- возвраты с клиентом и товаром
SELECT r.return_id, cu.first_name, p.product_name, ri.quantity, ri.refund_amount, r.reason
FROM returns r
JOIN return_items ri ON ri.return_id = r.return_id
JOIN order_items oi  ON oi.order_item_id = ri.order_item_id
JOIN products p      ON p.product_id = oi.product_id
JOIN orders o        ON o.order_id = r.order_id
JOIN customers cu    ON cu.customer_id = o.customer_id;

-- выручка по категориям
SELECT cat.category_name, SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id AND o.status <> 'cancelled'
JOIN products p ON p.product_id = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id
GROUP BY cat.category_name ORDER BY revenue DESC;
