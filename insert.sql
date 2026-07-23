-- cafe_order_db 사용
USE cafe_order_db;

INSERT INTO customer (name, phone, email) VALUES
('김지민', '010-1111-1111', 'jimin@test.com'),
('이서연', '010-2222-2222', 'seoyeon@test.com'),
('박민수', '010-3333-3333', 'minsu@test.com'),
('최하늘', '010-4444-4444', 'haneul@test.com'),
('정유진', '010-5555-5555', 'yujin@test.com'),
('강도윤', '010-6666-6666', 'doyun@test.com'),
('윤지호', '010-7777-7777', 'jiho@test.com'),
('한소희', '010-8888-8888', 'sohee@test.com'),
('오준서', '010-9999-9999', 'junseo@test.com'),
('신예린', '010-0000-0000', 'yerin@test.com');

INSERT INTO menu (menu_name, category, price) VALUES
('아메리카노', 'Coffee', 4500),
('카페라떼', 'Coffee', 5000),
('바닐라라떼', 'Coffee', 5500),
('카푸치노', 'Coffee', 5200),
('콜드브루', 'Coffee', 5300),
('초코라떼', 'Non-Coffee', 5500),
('녹차라떼', 'Non-Coffee', 5600),
('카모마일', 'Tea',5500),
('페퍼민트', 'Tea', 5500),
('히비스커스', 'Tea', 5500),
('딸기스무디', 'Smoothie', 6500),
('망고스무디', 'Smoothie', 6500),
('스모어쿠키', 'Dessert', 3500),
('르뱅쿠키', 'Dessert', 3500),
('오페라', 'Dessert', 9000),
('치즈케이크', 'Dessert', 8000);

INSERT INTO orders (customer_id, total_price) VALUES
(1, 12500),
(2, 10500),
(3, 13000),
(4, 10700),
(5, 12000),
(6, 11100),
(7, 17000),
(8, 9000),
(9, 13300),
(10, 18000);

INSERT INTO order_detail (order_id, menu_id, quantity) VALUES
(1, 1, 1),
(1, 16, 1),
(2, 2, 1),
(2, 3, 1),
(3, 11, 2),
(4, 4, 1),
(4, 8, 1),
(5, 6, 1),
(5, 12, 1),
(6, 7, 1),
(6, 9, 1),
(7, 15, 1),
(7, 16, 1),
(8, 13, 1),
(8, 10, 1),
(9, 5, 1),
(9, 14, 1),
(9, 1, 1),
(10, 15, 2);