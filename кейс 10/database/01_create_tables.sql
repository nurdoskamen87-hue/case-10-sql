-- CASE 10: E-Commerce Customer Analytics (PostgreSQL)
-- 01: создание таблиц (PK и NOT NULL; FK/CHECK/индексы -> 03_constraints.sql)

DROP TABLE IF EXISTS customer_activity, return_items, returns, reviews, payments,
  order_items, orders, discounts, coupons, products, categories,
  customer_addresses, customers, customer_segments, registration_sources CASCADE;

CREATE TABLE registration_sources (
    source_id    INT PRIMARY KEY,
    source_name  VARCHAR(50) NOT NULL
);

CREATE TABLE customer_segments (
    segment_id    INT PRIMARY KEY,
    segment_name  VARCHAR(30) NOT NULL,
    description   VARCHAR(200)
);

CREATE TABLE customers (
    customer_id        INT PRIMARY KEY,
    first_name         VARCHAR(50) NOT NULL,
    last_name          VARCHAR(50) NOT NULL,
    email              VARCHAR(100) NOT NULL,
    phone              VARCHAR(20),
    birth_date         DATE,
    gender             CHAR(1),
    registration_date  DATE NOT NULL,
    source_id          INT,
    segment_id         INT
);

CREATE TABLE customer_addresses (
    address_id   INT PRIMARY KEY,
    customer_id  INT NOT NULL,
    country      VARCHAR(50) NOT NULL,
    city         VARCHAR(50) NOT NULL,
    street       VARCHAR(100),
    postal_code  VARCHAR(10),
    is_default   BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE categories (
    category_id         INT PRIMARY KEY,
    category_name       VARCHAR(50) NOT NULL,
    parent_category_id  INT
);

CREATE TABLE products (
    product_id    INT PRIMARY KEY,
    product_name  VARCHAR(100) NOT NULL,
    category_id   INT NOT NULL,
    price         NUMERIC(12,2) NOT NULL,
    cost          NUMERIC(12,2) NOT NULL,
    stock_qty     INT NOT NULL DEFAULT 0,
    is_active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE coupons (
    coupon_id         INT PRIMARY KEY,
    code              VARCHAR(30) NOT NULL,
    discount_percent  NUMERIC(5,2) NOT NULL,
    valid_from        DATE NOT NULL,
    valid_to          DATE NOT NULL,
    usage_limit       INT
);

CREATE TABLE discounts (
    discount_id       INT PRIMARY KEY,
    product_id        INT NOT NULL,
    discount_percent  NUMERIC(5,2) NOT NULL,
    start_date        DATE NOT NULL,
    end_date          DATE NOT NULL
);

CREATE TABLE orders (
    order_id      INT PRIMARY KEY,
    customer_id   INT NOT NULL,
    address_id    INT,
    order_date    DATE NOT NULL,
    status        VARCHAR(20) NOT NULL,
    coupon_id     INT,
    total_amount  NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id  INT PRIMARY KEY,
    order_id       INT NOT NULL,
    product_id     INT NOT NULL,
    quantity       INT NOT NULL,
    unit_price     NUMERIC(12,2) NOT NULL
);

CREATE TABLE payments (
    payment_id    INT PRIMARY KEY,
    order_id      INT NOT NULL,
    payment_date  DATE NOT NULL,
    method        VARCHAR(20) NOT NULL,
    amount        NUMERIC(14,2) NOT NULL,
    status        VARCHAR(20) NOT NULL
);

CREATE TABLE reviews (
    review_id    INT PRIMARY KEY,
    product_id   INT NOT NULL,
    customer_id  INT NOT NULL,
    rating       INT NOT NULL,
    comment      VARCHAR(300),
    review_date  DATE NOT NULL
);

CREATE TABLE returns (
    return_id    INT PRIMARY KEY,
    order_id     INT NOT NULL,
    return_date  DATE NOT NULL,
    reason       VARCHAR(100),
    status       VARCHAR(20) NOT NULL
);

CREATE TABLE return_items (
    return_item_id  INT PRIMARY KEY,
    return_id       INT NOT NULL,
    order_item_id   INT NOT NULL,
    quantity        INT NOT NULL,
    refund_amount   NUMERIC(12,2) NOT NULL
);

CREATE TABLE customer_activity (
    activity_id    INT PRIMARY KEY,
    customer_id    INT NOT NULL,
    activity_type  VARCHAR(30) NOT NULL,
    activity_date  TIMESTAMP NOT NULL,
    device         VARCHAR(20)
);
