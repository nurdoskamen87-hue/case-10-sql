-- 03: внешние ключи, CHECK, UNIQUE и индексы

-- UNIQUE
ALTER TABLE customers ADD CONSTRAINT uq_customers_email UNIQUE (email);
ALTER TABLE coupons   ADD CONSTRAINT uq_coupons_code    UNIQUE (code);
ALTER TABLE registration_sources ADD CONSTRAINT uq_source_name UNIQUE (source_name);
ALTER TABLE customer_segments    ADD CONSTRAINT uq_segment_name UNIQUE (segment_name);

-- FOREIGN KEY
ALTER TABLE customers ADD CONSTRAINT fk_cust_source  FOREIGN KEY (source_id)  REFERENCES registration_sources(source_id);
ALTER TABLE customers ADD CONSTRAINT fk_cust_segment FOREIGN KEY (segment_id) REFERENCES customer_segments(segment_id);
ALTER TABLE customer_addresses ADD CONSTRAINT fk_addr_cust FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE categories ADD CONSTRAINT fk_cat_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id);
ALTER TABLE products   ADD CONSTRAINT fk_prod_cat   FOREIGN KEY (category_id) REFERENCES categories(category_id);
ALTER TABLE discounts  ADD CONSTRAINT fk_disc_prod  FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE orders ADD CONSTRAINT fk_ord_cust   FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE orders ADD CONSTRAINT fk_ord_addr   FOREIGN KEY (address_id)  REFERENCES customer_addresses(address_id);
ALTER TABLE orders ADD CONSTRAINT fk_ord_coupon FOREIGN KEY (coupon_id)   REFERENCES coupons(coupon_id);
ALTER TABLE order_items ADD CONSTRAINT fk_oi_order FOREIGN KEY (order_id)   REFERENCES orders(order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_oi_prod  FOREIGN KEY (product_id) REFERENCES products(product_id);
ALTER TABLE payments ADD CONSTRAINT fk_pay_order FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE reviews  ADD CONSTRAINT fk_rev_prod  FOREIGN KEY (product_id)  REFERENCES products(product_id);
ALTER TABLE reviews  ADD CONSTRAINT fk_rev_cust  FOREIGN KEY (customer_id) REFERENCES customers(customer_id);
ALTER TABLE returns  ADD CONSTRAINT fk_ret_order FOREIGN KEY (order_id) REFERENCES orders(order_id);
ALTER TABLE return_items ADD CONSTRAINT fk_ri_return FOREIGN KEY (return_id)     REFERENCES returns(return_id);
ALTER TABLE return_items ADD CONSTRAINT fk_ri_item   FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id);
ALTER TABLE customer_activity ADD CONSTRAINT fk_act_cust FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

-- CHECK
ALTER TABLE customers ADD CONSTRAINT ck_gender CHECK (gender IN ('M','F'));
ALTER TABLE products  ADD CONSTRAINT ck_price  CHECK (price > 0 AND cost >= 0 AND cost <= price);
ALTER TABLE products  ADD CONSTRAINT ck_stock  CHECK (stock_qty >= 0);
ALTER TABLE coupons   ADD CONSTRAINT ck_coupon_pct   CHECK (discount_percent BETWEEN 0 AND 100);
ALTER TABLE coupons   ADD CONSTRAINT ck_coupon_dates CHECK (valid_to >= valid_from);
ALTER TABLE discounts ADD CONSTRAINT ck_disc_pct   CHECK (discount_percent BETWEEN 0 AND 100);
ALTER TABLE discounts ADD CONSTRAINT ck_disc_dates CHECK (end_date >= start_date);
ALTER TABLE orders ADD CONSTRAINT ck_order_status CHECK (status IN ('processing','shipped','delivered','cancelled'));
ALTER TABLE orders ADD CONSTRAINT ck_order_total  CHECK (total_amount >= 0);
ALTER TABLE order_items ADD CONSTRAINT ck_oi_qty   CHECK (quantity > 0);
ALTER TABLE order_items ADD CONSTRAINT ck_oi_price CHECK (unit_price >= 0);
ALTER TABLE payments ADD CONSTRAINT ck_pay_method CHECK (method IN ('card','kaspi','cash'));
ALTER TABLE payments ADD CONSTRAINT ck_pay_status CHECK (status IN ('pending','paid','failed','refunded'));
ALTER TABLE reviews  ADD CONSTRAINT ck_rating CHECK (rating BETWEEN 1 AND 5);
ALTER TABLE returns  ADD CONSTRAINT ck_ret_status CHECK (status IN ('requested','approved','refunded','rejected'));
ALTER TABLE return_items ADD CONSTRAINT ck_ri_qty CHECK (quantity > 0 AND refund_amount >= 0);

-- индексы для аналитики
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_date     ON orders(order_date);
CREATE INDEX idx_oi_order        ON order_items(order_id);
CREATE INDEX idx_oi_product      ON order_items(product_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);
CREATE INDEX idx_activity_cust   ON customer_activity(customer_id);
