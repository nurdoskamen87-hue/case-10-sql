# Дерекқор құжаттамасы: TechMarket E-Commerce

## 1. Деректер схемасына шолу
Дерекқор PostgreSQL ДҚБЖ үшін 3-ші қалыпты түрде (3НФ) жобаланған және **15 өзара байланысты кестені** қамтиды. Олар клиент профилін, тауарлар каталогын, тапсырыстар воронкасын, қаржыны, қайтарымдарды және пайдаланушы белсенділігін сипаттайды.

## 2. Кестелер сипаттамасы

### 1-блок: Клиенттер және маркетинг
1. **`registration_sources`** — клиенттерді тарту арналарының анықтамалығы (`Instagram`, `Google Ads`, `Referral`, `Organic`, `Email campaign`).
   * `source_id` (INT, PK) — дереккөздің бірегей идентификаторы.
   * `source_name` (VARCHAR(50), UNIQUE, NOT NULL) — арна атауы.
2. **`customer_segments`** — RFM-сегменттер анықтамалығы (`VIP`, `Loyal`, `New`, `At Risk`, `Lost`).
   * `segment_id` (INT, PK) — сегмент идентификаторы.
   * `segment_name` (VARCHAR(30), UNIQUE, NOT NULL) — сегмент атауы.
   * `description` (VARCHAR(200)) — сегментке ену критерийлері.
3. **`customers`** — пайдаланушылардың негізгі кестесі.
   * `customer_id` (INT, PK) — клиент идентификаторы.
   * `first_name`, `last_name` (VARCHAR(50), NOT NULL) — аты және тегі.
   * `email` (VARCHAR(100), UNIQUE, NOT NULL) — электрондық пошта.
   * `phone` (VARCHAR(20)) — байланыс телефоны.
   * `birth_date` (DATE) — туған күні.
   * `gender` (CHAR(1), CHECK `M`/`F`) — жынысы.
   * `registration_date` (DATE, NOT NULL) — тіркелген күні.
   * `source_id` (INT, FK -> `registration_sources`) — тіркелу көзі.
   * `segment_id` (INT, FK -> `customer_segments`) — клиенттің ағымдағы сегменті.
4. **`customer_addresses`** — клиенттердің жеткізу мекенжайлары.
   * `address_id` (INT, PK), `customer_id` (INT, FK -> `customers`), `country`, `city`, `street`, `postal_code`, `is_default` (BOOLEAN).
5. **`customer_activity`** — платформадағы пайдаланушы әрекеттерінің журналы (`login`, `view_product`, `add_to_cart`, `purchase`).
   * `activity_id` (INT, PK), `customer_id` (INT, FK -> `customers`), `activity_type`, `activity_date` (TIMESTAMP), `device` (`mobile`, `desktop`, `tablet`).

### 2-блок: Каталог және жеңілдіктер
6. **`categories`** — тауар санаттарының иерархиялық анықтамалығы (`parent_category_id` арқылы ішкі санаттарды қолдайды).
   * `category_id` (INT, PK), `category_name` (VARCHAR(50)), `parent_category_id` (INT, FK -> `categories`).
7. **`products`** — дүкеннің тауар матрицасы.
   * `product_id` (INT, PK), `product_name` (VARCHAR(100)), `category_id` (INT, FK -> `categories`), `price` (NUMERIC), `cost` (NUMERIC, `cost <= price`), `stock_qty` (INT), `is_active` (BOOLEAN).
8. **`coupons`** — жеңілдік промокодтары.
   * `coupon_id` (INT, PK), `code` (VARCHAR(30), UNIQUE), `discount_percent` (NUMERIC 0..100), `valid_from`, `valid_to`, `usage_limit`.
9. **`discounts`** — нақты тауарларға арналған акциялар.
   * `discount_id` (INT, PK), `product_id` (INT, FK -> `products`), `discount_percent`, `start_date`, `end_date`.

### 3-блок: Тапсырыстар, төлемдер және қайтарымдар
10. **`orders`** — тапсырыстар тақырыптары.
    * `order_id` (INT, PK), `customer_id` (INT, FK), `address_id` (INT, FK), `order_date` (DATE), `status` (`processing`, `shipped`, `delivered`, `cancelled`), `coupon_id` (INT, FK), `total_amount` (NUMERIC).
11. **`order_items`** — тапсырыс ішіндегі тауар позициялары.
    * `order_item_id` (INT, PK), `order_id` (INT, FK), `product_id` (INT, FK), `quantity` (INT > 0), `unit_price` (NUMERIC).
12. **`payments`** — тапсырыстарды төлеу транзакциялары.
    * `payment_id` (INT, PK), `order_id` (INT, FK), `payment_date` (DATE), `method` (`card`, `kaspi`, `cash`), `amount` (NUMERIC), `status` (`pending`, `paid`, `failed`, `refunded`).
13. **`reviews`** — клиенттердің тауарларға берген пікірлері мен бағалары.
    * `review_id` (INT, PK), `product_id` (INT, FK), `customer_id` (INT, FK), `rating` (INT 1..5), `comment`, `review_date`.
14. **`returns`** — тапсырыстарды қайтару өтінімдері.
    * `return_id` (INT, PK), `order_id` (INT, FK), `return_date` (DATE), `reason`, `status` (`requested`, `approved`, `refunded`, `rejected`).
15. **`return_items`** — қайтарылатын тауарлар мен өтемақы сомаларын нақтылау.
    * `return_item_id` (INT, PK), `return_id` (INT, FK), `order_item_id` (INT, FK), `quantity` (INT), `refund_amount` (NUMERIC).

## 3. Индекстер және оңтайландыру
Аналитикалық іріктеулер мен кестелерді біріктіруді (JOIN) жылдамдату үшін сыртқы кілттер мен күндер бойынша B-Tree индекстері құрылды:
* `idx_orders_customer`, `idx_orders_date`
* `idx_oi_order`, `idx_oi_product`
* `idx_reviews_product`
* `idx_activity_cust`