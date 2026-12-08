-- 06: бизнес-аналитика. Опорная дата: DATE '2026-12-08'
-- Во всех запросах отменённые заказы исключены.

-- 1. RFM-сегментация
WITH rfm AS (
  SELECT c.customer_id, c.first_name,
         DATE '2026-12-08' - MAX(o.order_date) AS recency_days,
         COUNT(*)                              AS frequency,
         SUM(o.total_amount)                   AS monetary
  FROM customers c
  JOIN orders o ON o.customer_id = c.customer_id AND o.status <> 'cancelled'
  GROUP BY c.customer_id, c.first_name
), scored AS (
  SELECT *,
    NTILE(3) OVER (ORDER BY recency_days DESC) AS r_score,  -- 3 = недавно
    NTILE(3) OVER (ORDER BY frequency)         AS f_score,
    NTILE(3) OVER (ORDER BY monetary)          AS m_score
  FROM rfm
)
SELECT customer_id, first_name, recency_days, frequency, monetary,
       r_score, f_score, m_score,
       CASE WHEN r_score + f_score + m_score >= 8 THEN 'VIP'
            WHEN r_score >= 2 AND f_score >= 2    THEN 'Loyal'
            WHEN r_score = 3 AND f_score = 1      THEN 'New'
            WHEN r_score = 1 AND recency_days > 365 THEN 'Lost'
            ELSE 'At Risk' END AS segment
FROM scored ORDER BY monetary DESC;

-- 1b. Записать сегменты в customers
WITH rfm AS (
  SELECT o.customer_id, DATE '2026-12-08' - MAX(o.order_date) AS recency_days,
         COUNT(*) AS frequency, SUM(o.total_amount) AS monetary
  FROM orders o WHERE o.status <> 'cancelled' GROUP BY o.customer_id
), scored AS (
  SELECT *, NTILE(3) OVER (ORDER BY recency_days DESC) r,
            NTILE(3) OVER (ORDER BY frequency) f,
            NTILE(3) OVER (ORDER BY monetary) m
  FROM rfm
), seg AS (
  SELECT customer_id,
    CASE WHEN r+f+m >= 8 THEN 1 WHEN r >= 2 AND f >= 2 THEN 2
         WHEN r = 3 AND f = 1 THEN 3 WHEN r = 1 AND recency_days > 365 THEN 5
         ELSE 4 END AS segment_id
  FROM scored
)
UPDATE customers c SET segment_id = seg.segment_id
FROM seg WHERE seg.customer_id = c.customer_id;

-- 2. VIP-клиенты: топ-3 по чистой выручке (с учётом возвратов)
SELECT c.customer_id, c.first_name, c.last_name,
       SUM(o.total_amount) - COALESCE(SUM(rf.refunded),0) AS net_revenue
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id AND o.status <> 'cancelled'
LEFT JOIN (SELECT r.order_id, SUM(ri.refund_amount) AS refunded
           FROM returns r JOIN return_items ri ON ri.return_id = r.return_id
           GROUP BY r.order_id) rf ON rf.order_id = o.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY net_revenue DESC LIMIT 3;

-- 3. Повторные покупки
SELECT COUNT(*) FILTER (WHERE orders_cnt >= 2) AS repeat_customers,
       COUNT(*) AS buyers,
       ROUND(100.0 * COUNT(*) FILTER (WHERE orders_cnt >= 2) / COUNT(*), 1) AS repeat_rate_pct
FROM (SELECT customer_id, COUNT(*) AS orders_cnt FROM orders
      WHERE status <> 'cancelled' GROUP BY customer_id) t;

-- 3b. Среднее число дней между заказами
SELECT customer_id,
       ROUND(AVG(order_date - prev_date),1) AS avg_days_between_orders
FROM (SELECT customer_id, order_date,
             LAG(order_date) OVER (PARTITION BY customer_id ORDER BY order_date) AS prev_date
      FROM orders WHERE status <> 'cancelled') t
WHERE prev_date IS NOT NULL GROUP BY customer_id;

-- 4. Эффективность промокодов
SELECT COALESCE(cp.code,'NO COUPON') AS coupon,
       COUNT(*) AS orders_cnt,
       SUM(o.total_amount) AS revenue,
       ROUND(AVG(o.total_amount),2) AS avg_order_value
FROM orders o LEFT JOIN coupons cp ON cp.coupon_id = o.coupon_id
WHERE o.status <> 'cancelled'
GROUP BY cp.code ORDER BY revenue DESC;

-- 5. CLV (историческая): выручка - возвраты по клиенту
SELECT c.customer_id, c.first_name,
       COALESCE(SUM(o.total_amount),0) - COALESCE(SUM(rf.refunded),0) AS clv
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id AND o.status <> 'cancelled'
LEFT JOIN (SELECT r.order_id, SUM(ri.refund_amount) AS refunded
           FROM returns r JOIN return_items ri ON ri.return_id = r.return_id
           GROUP BY r.order_id) rf ON rf.order_id = o.order_id
GROUP BY c.customer_id, c.first_name ORDER BY clv DESC;

-- 5b. CLV (прогноз) = средний чек * заказов в год * срок жизни (3 года)
SELECT ROUND(AVG(o.total_amount),2) AS avg_order_value,
       ROUND(COUNT(*)::numeric / COUNT(DISTINCT o.customer_id),2) AS orders_per_customer,
       ROUND(AVG(o.total_amount) * COUNT(*)::numeric / COUNT(DISTINCT o.customer_id) * 3 / 2,2) AS predicted_clv_3y
FROM orders o WHERE o.status <> 'cancelled';
-- (данные охватывают ~2 года, поэтому делим на 2 для перехода к году)

-- 6. Динамика среднего чека по месяцам
SELECT DATE_TRUNC('month', order_date)::date AS month,
       COUNT(*) AS orders_cnt,
       ROUND(AVG(total_amount),2) AS avg_check,
       ROUND(100.0 * (AVG(total_amount) - LAG(AVG(total_amount)) OVER (ORDER BY DATE_TRUNC('month', order_date)))
             / NULLIF(LAG(AVG(total_amount)) OVER (ORDER BY DATE_TRUNC('month', order_date)),0),1) AS change_pct
FROM orders WHERE status <> 'cancelled'
GROUP BY DATE_TRUNC('month', order_date) ORDER BY month;

-- 7. Churn Rate: клиент "ушёл", если последний заказ > 180 дней назад
WITH last_order AS (
  SELECT customer_id, MAX(order_date) AS last_date
  FROM orders WHERE status <> 'cancelled' GROUP BY customer_id
)
SELECT COUNT(*) AS buyers,
       COUNT(*) FILTER (WHERE DATE '2026-12-08' - last_date > 180) AS churned,
       ROUND(100.0 * COUNT(*) FILTER (WHERE DATE '2026-12-08' - last_date > 180) / COUNT(*),1) AS churn_rate_pct
FROM last_order;

-- 7b. Список пассивных клиентов
SELECT c.customer_id, c.first_name, c.email, lo.last_date,
       DATE '2026-12-08' - lo.last_date AS days_inactive
FROM customers c
JOIN (SELECT customer_id, MAX(order_date) AS last_date
      FROM orders WHERE status <> 'cancelled' GROUP BY customer_id) lo
  ON lo.customer_id = c.customer_id
WHERE DATE '2026-12-08' - lo.last_date > 180
ORDER BY days_inactive DESC;

-- 8. Самые прибыльные сегменты (после выполнения 1b)
SELECT cs.segment_name, COUNT(DISTINCT c.customer_id) AS customers_cnt,
       SUM(o.total_amount) AS revenue,
       ROUND(AVG(o.total_amount),2) AS avg_check
FROM customers c
JOIN customer_segments cs ON cs.segment_id = c.segment_id
JOIN orders o ON o.customer_id = c.customer_id AND o.status <> 'cancelled'
GROUP BY cs.segment_name ORDER BY revenue DESC;

-- 9. Прибыль по категориям (маржа)
SELECT cat.category_name,
       SUM(oi.quantity * (oi.unit_price - p.cost)) AS gross_profit
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id AND o.status <> 'cancelled'
JOIN products p ON p.product_id = oi.product_id
JOIN categories cat ON cat.category_id = p.category_id
GROUP BY cat.category_name ORDER BY gross_profit DESC;

-- 10. Доля возвратов по товарам
SELECT p.product_name,
       SUM(oi.quantity) AS sold,
       COALESCE(SUM(ri.quantity),0) AS returned,
       ROUND(100.0 * COALESCE(SUM(ri.quantity),0) / SUM(oi.quantity),1) AS return_rate_pct
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
LEFT JOIN return_items ri ON ri.order_item_id = oi.order_item_id
GROUP BY p.product_name HAVING COALESCE(SUM(ri.quantity),0) > 0
ORDER BY return_rate_pct DESC;
