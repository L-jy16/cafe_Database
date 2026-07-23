<!-- @format -->

# Cafe Order Database

## 개요

카페 주문 서비스를 주제로 설계한 MySQL 관계형 데이터베이스 프로젝트입니다.

고객, 메뉴, 주문, 주문 상세 정보를 관리하며 기본 조회, JOIN, GROUP BY, 서브쿼리, UPDATE, DELETE, INDEX를 활용한 SQL문을 작성했습니다.

## 프로젝트 주제

카페 주문 관리 데이터베이스

카페에서 고객이 메뉴를 주문하고, 한 번의 주문에 여러 메뉴가 포함될 수 있도록 데이터베이스를 설계했습니다.

## 개발 환경

- OS : macOS
- Database : MySQL 8.4
- Editor : Visual Studio Code
- Extension : Database Client

## 프로젝트 구조

```
cafe
│
├── img
├── README.md
├── 01_schema.sql
├── 02_insert.sql
└── 03_query.sql
```

| 파일명        | 설명                         |
| ------------- | ---------------------------- |
| 01_schema.sql | 데이터베이스 및 테이블 생성  |
| 02_insert.sql | 테스트 데이터 입력           |
| 03_query.sql  | 조회, 수정, 삭제, 인덱스 SQL |

## 데이터베이스

데이터베이스 이름

```sql
cafe_order_db
```

## 테이블 구성

총 4개의 테이블을 사용했습니다.

```sql
mysql> SHOW TABLES;
+-------------------------+
| Tables_in_cafe_order_db |
+-------------------------+
| customer                | --> 고객 정보
| menu                    | --> 메뉴 정보
| order_detail            | --> 주문 정보
| orders                  | --> 주문 상세 정보
+-------------------------+
```

## 테이블 관계

```
customer
   │
   │ 1 : N
   ▼
orders
   │
   │ 1 : N
   ▼
order_detail
   ▲
   │ N : 1
   │
menu
```

### Customer ↔ Orders => 1 : N 구조

- 한 명의 고객은 여러 번 주문할 수 있습니다.
- 하나의 주문은 한 명의 고객에게 속합니다.

### Orders ↔ OrderDetail => 1 : N 구조

- 하나의 주문에는 여러 개의 메뉴가 포함될 수 있습니다.

### Menu ↔ OrderDetail => N : 1 구조

- 하나의 메뉴는 여러 주문에 포함될 수 있습니다.

---

## 테이블 설명

### customer

| 컬럼명      | 타입         | 설명           |
| ----------- | ------------ | -------------- |
| customer_id | INT          | 고객 번호(PK)  |
| name        | VARCHAR(50)  | 고객 이름      |
| phone       | VARCHAR(20)  | 전화번호       |
| email       | VARCHAR(100) | 이메일(UNIQUE) |
| created_at  | DATETIME     | 생성 시간      |

### menu

| 컬럼명    | 타입         | 설명          |
| --------- | ------------ | ------------- |
| menu_id   | INT          | 메뉴 번호(PK) |
| menu_name | VARCHAR(100) | 메뉴명        |
| category  | VARCHAR(50)  | 메뉴 분류     |
| price     | INT          | 가격          |

### orders

| 컬럼명       | 타입        | 설명          |
| ------------ | ----------- | ------------- |
| order_id     | INT         | 주문 번호(PK) |
| customer_id  | INT         | 고객 번호(FK) |
| order_date   | DATETIME    | 주문 시간     |
| order_status | VARCHAR(20) | 주문 상태     |
| total_price  | INT         | 총 주문 금액  |

### order_detail

| 컬럼명    | 타입 | 설명               |
| --------- | ---- | ------------------ |
| detail_id | INT  | 주문 상세 번호(PK) |
| order_id  | INT  | 주문 번호(FK)      |
| menu_id   | INT  | 메뉴 번호(FK)      |
| quantity  | INT  | 주문 수량          |

### 실행 방법

MySQL 서버 실행

```bash
brew services start mysql@8.4
```

MySQL 접속

```bash
mysql -u root -p
```

실행 순서

```
1. 01_schema.sql
2. 02_insert.sql
3. 03_query.sql
```

### 테스트 데이터

입력한 데이터

- 고객 : 10명
- 메뉴 : 16개
- 주문 : 10건
- 주문 상세 : 19건

메뉴 카테고리

- Coffee
- Non-Coffee
- Tea
- Smoothie
- Dessert

## 구현한 SQL

### 1. 기본 조회

- 전체 고객 조회

```sql
SELECT * FROM customer;
```

![메뉴 정상 출력](./img/1.png)

- 가격이 6,000원 이상인 메뉴 조회

```sql
SELECT *
FROM menu
WHERE price >= 6000;
```

![메뉴 정상 출력](./img/2.png)

- 메뉴를 가격이 높은 순으로 조회

```sql
SELECT *
FROM menu
ORDER BY price DESC;
```

![메뉴 정상 출력](./img/3.png)

- 가장 비싼 메뉴 5개 조회

```sql
SELECT *
FROM menu
ORDER BY price DESC
LIMIT 5;
```

![메뉴 정상 출력](./img/4.png)

### 2. JOIN

- 고객별 주문 조회

```sql
SELECT
    c.name AS 고객명,
    o.order_id AS 주문번호,
    o.order_date AS 주문일시,
    o.total_price AS 총금액
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
```

![메뉴 정상 출력](./img/5.png)

- 주문별 메뉴 조회

```sql
SELECT
    o.order_id,
    m.menu_name,
    od.quantity
FROM orders o
INNER JOIN order_detail od
ON o.order_id = od.order_id
INNER JOIN menu m
ON od.menu_id = m.menu_id;
```

![메뉴 정상 출력](./img/6.png)

- 고객이 주문한 메뉴 조회

```sql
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
```

![메뉴 정상 출력](./img/7.png)

- 주문이 없는 고객 조회(LEFT JOIN)

```sql
SELECT
    c.name,
    o.order_id
FROM customer c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
```

![메뉴 정상 출력](./img/8.png)

### 3. GROUP BY

사용한 집계 함수

- COUNT()
- SUM()
- AVG()

- 고객별 주문 횟수 (COUNT() 사용)

```sql
SELECT
    c.name,
    COUNT(o.order_id) AS 주문횟수
FROM customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;
```

![메뉴 정상 출력](./img/9.png)

- 메뉴별 판매 수량 (SUM() 사용)

```sql
SELECT
    m.menu_name,
    SUM(od.quantity) AS 판매수량
FROM menu m
INNER JOIN order_detail od
ON m.menu_id = od.menu_id
GROUP BY m.menu_id, m.menu_name;
```

![메뉴 정상 출력](./img/10.png)

- 카테고리별 평균 가격 (AVG() 사용)

```sql
SELECT
    category,
    AVG(price) AS 평균가격
FROM menu
GROUP BY category;
```

![메뉴 정상 출력](./img/11.png)

### 4. 서브쿼리

- 평균 가격보다 비싼 메뉴 조회

```sql
SELECT *
FROM menu
WHERE price >
(
    SELECT AVG(price)
    FROM menu
);
```

![메뉴 정상 출력](./img/12.png)

### 5. UPDATE

아메리카노 가격 변경

```sql
UPDATE menu
SET price = 4800
WHERE menu_name = '아메리카노';
```

![메뉴 정상 출력](./img/13.png)

### 6. DELETE

주문 상세 삭제

```sql
DELETE
FROM order_detail
WHERE detail_id = 19;
```

![메뉴 정상 출력](./img/14.png)

### 7. INDEX

고객 이름 검색 성능 향상을 위한 인덱스 생성

```sql
CREATE INDEX idx_customer_name
ON customer(name);
```

인덱스 확인

```sql
SHOW INDEX FROM customer;
```

![메뉴 정상 출력](./img/15.png)

## 사용한 제약조건

- PRIMARY KEY : 각 행을 고유하게 식별하기 위한 기본키로 중복이나 NULL 값을 허용하지 않습니다.
- FOREIGN KEY : 다른 테이블의 기본키를 참조하여 테이블 간의 관계를 설정합니다.
- UNIQUE : 중복된 값을 허용하지 않아 데이터의 유일성을 보장합니다.
- AUTO_INCREMENT : 새로운 데이터가 추가될 때 기본키 값을 자동으로 1씩 증가시킵니다.
- DEFAULT CURRENT_TIMESTAMP : 데이터가 생성될 때 현재 날짜와 시간을 자동으로 저장합니다.

## INNER JOIN과 LEFT JOIN 차이

- INNER JOIN은 두 테이블에 모두 존재하는 데이터만 조회합니다.
- LEFT JOIN은 왼쪽 테이블의 모든 데이터를 조회하며, 오른쪽 테이블에 없는 데이터는 NULL로 표시됩니다.

예를 들어 주문이 없는 고객은 INNER JOIN에서는 조회되지 않지만 LEFT JOIN에서는 조회됩니다.

## 개발 중 어려웠던 점

### 1. FOREIGN KEY 생성 오류

처음에는 부모 테이블보다 먼저 자식 테이블을 생성하여 외래키 오류가 발생했습니다.

→ customer → menu → orders → order_detail 순으로 생성하여 해결했습니다.

### 2. Duplicate key 오류

인덱스를 여러 번 생성하여

Duplicate key name 'idx_customer_name'

오류가 발생했습니다.

→ SHOW INDEX로 확인한 뒤 인덱스는 한 번만 생성하도록 수정했습니다.

### 3. No database selected 오류

USE cafe_order_db;를 실행하지 않아 발생했습니다.

→ 데이터베이스를 먼저 선택하도록 수정했습니다.

## 엘셀과 데이터베이스의 비교

```
| 엑셀                                          | 데이터베이스                                                         |
|----------------------------------------------|------------------------------------------------------------------ |
| 데이터를 한 장의 표에 저장합니다.                    | 데이터를 여러 개의 테이블로 나누어 저장합니다.                               |
| 같은 정보를 여러 번 입력해야 하는 경우가 많습니다.       | 테이블을 분리하여 같은 정보를 한 번만 저장하므로 중복을 줄일 수 있습니다.          |
| 테이블 간 관계를 연결하기 어렵습니다.                 | PRIMARY KEY와 FOREIGN KEY를 이용하여 테이블 간 관계를 쉽게 연결할 수 있습니다. |
| 데이터가 많아질수록 관리가 어려워집니다.               | 많은 데이터를 체계적으로 관리할 수 있습니다.                                 |
```

## 프로젝트를 통해 배운 점

이번 프로젝트를 통해 관계형 데이터베이스의 기본 구조를 설계하고, PRIMARY KEY와 FOREIGN KEY를 활용하여 테이블 간 관계를 설정하는 방법을 학습했습니다.

또한 JOIN, GROUP BY, 서브쿼리를 이용하여 여러 테이블의 데이터를 조회하는 방법과 UPDATE, DELETE를 이용한 데이터 수정 및 삭제를 실습했습니다.

마지막으로 INDEX를 생성하여 검색 성능을 향상시키는 방법을 익히며 MySQL의 기본적인 데이터베이스 설계와 SQL 활용 방법을 학습했습니다.
