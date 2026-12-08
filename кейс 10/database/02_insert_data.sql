-- 02: тестовые данные. Опорная дата анализа: 2026-12-08

INSERT INTO registration_sources VALUES
(1,'Instagram'),(2,'Google Ads'),(3,'Referral'),(4,'Organic'),(5,'Email campaign');

INSERT INTO customer_segments VALUES
(1,'VIP','Высокие R, F, M'),
(2,'Loyal','Регулярные покупатели'),
(3,'New','Недавно совершили первую покупку'),
(4,'At Risk','Давно не покупали'),
(5,'Lost','Потерянные клиенты');

INSERT INTO customers VALUES
(1,'Aigerim','Sadykova','aigerim@mail.kz','+77010000001','1992-04-12','F','2024-12-20',1,NULL),
(2,'Nurlan','Bekov','nurlan@mail.kz','+77010000002','1988-09-03','M','2025-01-05',2,NULL),
(3,'Dana','Omarova','dana@mail.kz','+77010000003','1995-01-25','F','2025-03-15',3,NULL),
(4,'Arman','Kassymov','arman@mail.kz','+77010000004','1990-07-18','M','2025-04-10',4,NULL),
(5,'Madina','Tulegen','madina@mail.kz','+77010000005','1999-11-30','F','2025-05-01',1,NULL),
(6,'Timur','Akhmetov','timur@mail.kz','+77010000006','1985-02-14','M','2025-12-01',5,NULL),
(7,'Zhanar','Iskakova','zhanar@mail.kz','+77010000007','1993-06-09','F','2025-07-20',2,NULL),
(8,'Ruslan','Dauletov','ruslan@mail.kz','+77010000008','1997-12-21','M','2026-02-10',3,NULL),
(9,'Aliya','Nurpeisova','aliya@mail.kz','+77010000009','2000-03-05','F','2026-11-25',1,NULL),
(10,'Berik','Zhaksylykov','berik@mail.kz','+77010000010','1991-08-16','M','2025-08-30',4,NULL),
(11,'Saule','Mukanova','saule@mail.kz','+77010000011','1994-10-02','F','2026-05-05',2,NULL),
(12,'Daniyar','Esenov','daniyar@mail.kz','+77010000012','1996-05-27','M','2026-08-15',5,NULL);

INSERT INTO customer_addresses VALUES
(1,1,'Kazakhstan','Almaty','Abay 10','050000',TRUE),
(2,2,'Kazakhstan','Astana','Kabanbay 5','010000',TRUE),
(3,3,'Kazakhstan','Almaty','Satpayev 22','050010',TRUE),
(4,4,'Kazakhstan','Shymkent','Tauke Khan 8','160000',TRUE),
(5,5,'Kazakhstan','Karaganda','Bukhar Zhyrau 3','100000',TRUE),
(6,6,'Kazakhstan','Astana','Turan 15','010001',TRUE),
(7,7,'Kazakhstan','Almaty','Dostyk 40','050020',TRUE),
(8,8,'Kazakhstan','Shymkent','Kazybek Bi 12','160001',TRUE),
(9,9,'Kazakhstan','Almaty','Nauryz 7','050030',TRUE),
(10,10,'Kazakhstan','Karaganda','Ermekov 9','100001',TRUE),
(11,11,'Kazakhstan','Astana','Syganak 1','010002',TRUE),
(12,12,'Kazakhstan','Almaty','Al-Farabi 77','050040',TRUE);

INSERT INTO categories VALUES
(1,'Electronics',NULL),(2,'Smartphones',1),(3,'Laptops',1),(4,'Accessories',1),
(5,'Clothing',NULL),(6,'Shoes',NULL),(7,'Home Appliances',NULL),(8,'Books',NULL);

INSERT INTO products VALUES
(1,'Smartphone X',2,300000,240000,50,TRUE),
(2,'Laptop Pro 15',3,550000,450000,20,TRUE),
(3,'Wireless Headphones',4,25000,15000,100,TRUE),
(4,'Basic T-Shirt',5,8000,3000,300,TRUE),
(5,'Slim Jeans',5,15000,7000,150,TRUE),
(6,'Running Sneakers',6,30000,18000,80,TRUE),
(7,'Coffee Maker',7,40000,28000,40,TRUE),
(8,'Blender',7,20000,12000,60,TRUE),
(9,'Bestseller Novel',8,5000,2500,200,TRUE),
(10,'Smartwatch',4,90000,65000,35,TRUE);

INSERT INTO coupons VALUES
(1,'WELCOME10',10,'2025-01-01','2026-12-31',1000),
(2,'SALE20',20,'2026-01-01','2026-06-30',500),
(3,'NY2027',15,'2026-12-01','2027-01-15',300);

INSERT INTO discounts VALUES
(1,4,10,'2026-06-01','2026-06-30'),
(2,6,15,'2026-11-20','2026-11-30'),
(3,3,20,'2026-11-25','2026-11-30');

INSERT INTO orders (order_id,customer_id,address_id,order_date,status,coupon_id) VALUES
(1,1,1,'2025-01-15','delivered',NULL),
(2,1,1,'2025-03-20','delivered',NULL),
(3,1,1,'2025-06-10','delivered',1),
(4,1,1,'2026-10-05','delivered',NULL),
(5,1,1,'2026-11-20','delivered',NULL),
(6,2,2,'2025-02-10','delivered',NULL),
(7,2,2,'2026-09-15','delivered',NULL),
(8,3,3,'2025-04-01','delivered',NULL),
(9,3,3,'2025-04-25','delivered',NULL),
(10,3,3,'2026-11-01','delivered',NULL),
(11,4,4,'2025-05-05','delivered',NULL),
(12,5,5,'2025-05-20','cancelled',NULL),
(13,5,5,'2025-07-07','delivered',NULL),
(14,6,6,'2026-01-10','delivered',NULL),
(15,6,6,'2026-06-18','delivered',NULL),
(16,6,6,'2026-11-28','shipped',NULL),
(17,7,7,'2025-08-08','delivered',NULL),
(18,8,8,'2026-03-03','delivered',2),
(19,9,9,'2026-12-01','delivered',3),
(20,9,9,'2026-12-05','processing',NULL),
(21,10,10,'2025-09-09','delivered',NULL),
(22,2,2,'2026-11-10','delivered',NULL);

INSERT INTO order_items VALUES
(1,1,1,1,300000),(2,2,3,2,25000),(3,3,10,1,90000),(4,3,4,2,8000),
(5,4,2,1,550000),(6,5,6,1,30000),(7,5,9,3,5000),(8,6,5,2,15000),
(9,7,7,1,40000),(10,8,2,1,550000),(11,9,3,1,25000),(12,10,10,1,90000),
(13,11,1,1,300000),(14,12,4,3,8000),(15,13,8,1,20000),(16,13,9,2,5000),
(17,14,6,2,30000),(18,15,5,1,15000),(19,15,4,1,8000),(20,16,3,1,25000),
(21,17,7,1,40000),(22,18,1,1,300000),(23,19,9,4,5000),(24,20,8,1,20000),
(25,21,5,1,15000),(26,22,3,2,25000);

-- итоговая сумма заказа = сумма позиций с учётом купона
UPDATE orders o
SET total_amount = ROUND(
    (SELECT SUM(oi.quantity * oi.unit_price) FROM order_items oi WHERE oi.order_id = o.order_id)
    * (1 - COALESCE((SELECT c.discount_percent FROM coupons c WHERE c.coupon_id = o.coupon_id),0) / 100.0), 2);

-- платежи по всем заказам, кроме отменённых
INSERT INTO payments (payment_id, order_id, payment_date, method, amount, status)
SELECT
  order_id,                                                                       -- 1: payment_id (integer)
  order_id,                                                                       -- 2: order_id (integer)
  order_date,                                                                     -- 3: payment_date (date)
  CASE order_id % 3 WHEN 0 THEN 'card' WHEN 1 THEN 'kaspi' ELSE 'cash' END,       -- 4: method (varchar)
  total_amount,                                                                   -- 5: amount (numeric)
  CASE WHEN status IN ('processing','shipped') THEN 'pending' ELSE 'paid' END      -- 6: status (varchar)
FROM orders
WHERE status <> 'cancelled';

INSERT INTO reviews VALUES
(1,1,1,5,'Great phone','2025-01-25'),
(2,3,1,4,'Good sound','2025-03-30'),
(3,2,3,5,'Fast laptop','2025-04-10'),
(4,2,1,4,'Solid build','2026-10-15'),
(5,6,6,2,'Size runs small','2026-01-20'),
(6,10,3,5,'Love it','2026-11-10'),
(7,1,4,4,'Good value','2025-05-15'),
(8,5,2,3,'Average quality','2025-02-20'),
(9,7,7,4,'Makes good coffee','2025-08-18'),
(10,1,8,5,'Excellent','2026-03-12');

INSERT INTO returns VALUES
(1,5,'2026-11-25','Wrong size','approved'),
(2,14,'2026-01-20','Defective','approved'),
(3,8,'2025-04-15','Defective','refunded');

INSERT INTO return_items
SELECT v.ri, v.rid, oi.order_item_id, v.q, v.q * oi.unit_price
FROM (VALUES (1,1,5,6,1),(2,2,14,6,1),(3,3,8,2,1)) AS v(ri,rid,oid,pid,q)
JOIN order_items oi ON oi.order_id = v.oid AND oi.product_id = v.pid;

INSERT INTO customer_activity VALUES
(1,1,'login','2026-11-20 10:00','mobile'),
(2,1,'view_product','2026-11-20 10:05','mobile'),
(3,1,'purchase','2026-11-20 10:12','mobile'),
(4,2,'login','2026-11-10 19:00','desktop'),
(5,2,'add_to_cart','2026-11-10 19:10','desktop'),
(6,3,'login','2026-11-01 14:00','mobile'),
(7,4,'login','2025-06-01 09:00','desktop'),
(8,5,'login','2025-07-07 20:00','mobile'),
(9,6,'view_product','2026-11-28 12:00','mobile'),
(10,7,'login','2025-08-08 18:00','tablet'),
(11,9,'login','2026-12-05 11:00','mobile'),
(12,9,'purchase','2026-12-05 11:20','mobile'),
(13,11,'login','2026-05-06 13:00','desktop'),
(14,11,'view_product','2026-05-06 13:05','desktop'),
(15,12,'login','2026-08-16 16:00','mobile');
