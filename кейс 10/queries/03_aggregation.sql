-- 03: агрегация

-- выручка и средний чек (без отменённых)
SELECT COUNT(*) AS orders_cnt, SUM(total_amount) AS revenue, ROUND(AVG(total_amount),2) AS avg_check
FROM orders WHERE status <> 'cancelled';

-- заказы по статусам
SELECT status, COUNT(*) AS cnt FROM orders GROUP BY status ORDER BY cnt DESC;

-- выручка по способу оплаты
SELECT method, COUNT(*) AS payments_cnt, SUM(amount) AS total
FROM payments WHERE status = 'paid' GROUP BY method;

-- средний рейтинг по товарам (>=1 отзыв)
SELECT product_id, ROUND(AVG(rating),2) AS avg_rating, COUNT(*) AS reviews_cnt
FROM reviews GROUP BY product_id ORDER BY avg_rating DESC;

-- клиенты с >=2 заказами (HAVING)
SELECT customer_id, COUNT(*) AS orders_cnt, SUM(total_amount) AS spent
FROM orders WHERE status <> 'cancelled'
GROUP BY customer_id HAVING COUNT(*) >= 2 ORDER BY spent DESC;

-- клиенты по источникам регистрации
SELECT rs.source_name, COUNT(*) AS customers_cnt
FROM customers c JOIN registration_sources rs ON rs.source_id = c.source_id
GROUP BY rs.source_name ORDER BY customers_cnt DESC;

-- причины возвратов
SELECT reason, COUNT(*) AS cnt FROM returns GROUP BY reason;
