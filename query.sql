-- cafe_order_db 사용
USE cafe_order_db;

-- 기본 조회 (4개)

-- 1. 모든 고객 조회
SELECT * FROM customer;

-- 2. 가격이 6,000원 이상인 메뉴 조회
SELECT *
FROM menu
WHERE price >= 6000;

-- 3. 메뉴를 가격이 높은 순으로 조회
SELECT *
FROM menu
ORDER BY price DESC;

-- 4. 가장 비싼 메뉴 5개 조회
SELECT *
FROM menu
ORDER BY price DESC
LIMIT 5;

-- JOIN (4개)

-- 5. 고객별 주문 내역 조회
SELECT
    c.name AS 고객명,
    o.order_id AS 주문번호,
    o.order_date AS 주문일시,
    o.total_price AS 총금액
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

-- 6. 주문별 메뉴 조회
SELECT
    o.order_id,
    m.menu_name,
    od.quantity
FROM orders o
INNER JOIN order_detail od
ON o.order_id = od.order_id
INNER JOIN menu m
ON od.menu_id = m.menu_id;

-- 7. 고객이 주문한 메뉴 조회
SELECT
    c.name,
    m.menu_name,
    od.quantity
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id
INNER JOIN order_detail od
ON o.order_id = od.order_id
INNER JOIN menu m
ON od.menu_id = m.menu_id;

-- 8. 주문이 없는 고객도 포함하여 조회
SELECT
    c.name,
    o.order_id
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

-- GROUP BY (3개)

-- 9. 고객별 주문 횟수
SELECT
    c.name,
    COUNT(o.order_id) AS 주문횟수
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

-- 10. 메뉴별 판매 수량
SELECT
    m.menu_name,
    SUM(od.quantity) AS 판매수량
FROM menu m
INNER JOIN order_detail od
ON m.menu_id = od.menu_id
GROUP BY m.menu_id, m.menu_name;

-- 11. 카테고리별 평균 가격
SELECT
    category,
    AVG(price) AS 평균가격
FROM menu
GROUP BY category;

-- 서브쿼리 (1개)

-- 12. 평균 가격보다 비싼 메뉴 조회
SELECT *
FROM menu
WHERE price >
(
    SELECT AVG(price)
    FROM menu
);

-- UPDATE

-- 13. 아메리카노 가격 수정
UPDATE menu
SET price = 4800
WHERE menu_name = '아메리카노';

SELECT *
FROM menu
WHERE menu_name = '아메리카노';

-- DELETE

-- 14. 주문 상세(detail_id = 19) 삭제
DELETE
FROM order_detail
WHERE detail_id = 19;

SELECT *
FROM order_detail;

-- INDEX

-- 15. 고객 이름 검색 성능 향상을 위한 인덱스 생성 => 기본키를 주로 사용함.
CREATE INDEX idx_customer_name
ON customer(name);

-- => 인덱스는 한번에 찾아갈 수 있게 하기 위한 것인데 name이 같을 경우가 같은 이름이 있을 수 있어서 적합하지 않음.
--CREATE INDEX idx_customer_name
--ON customer(id);

-- customer 테이블에서 이름으로 검색하는 경우가 많으므로
-- customer.name 컬럼에 인덱스를 생성하였다.

SHOW INDEX FROM customer;