<!-- @format -->

# ☕ Cafe Order Database

카페 주문 서비스를 주제로 설계한 MySQL 관계형 데이터베이스 프로젝트입니다.

고객, 메뉴, 주문, 주문 상세 정보를 관리하며 기본 조회, JOIN, GROUP BY, 서브쿼리, UPDATE, DELETE, INDEX를 활용한 SQL문을 작성했습니다.

---

# 📌 프로젝트 주제

카페 주문 관리 데이터베이스

카페에서 고객이 메뉴를 주문하고, 한 번의 주문에 여러 메뉴가 포함될 수 있도록 데이터베이스를 설계했습니다.

---

# 💻 개발 환경

- OS : macOS
- Database : MySQL 8.4
- Editor : Visual Studio Code
- Extension : Database Client

---

# 📂 프로젝트 구조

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

---

# 🗂 데이터베이스

데이터베이스 이름

```sql
cafe_order_db
```

---

# 📊 테이블 구성

총 4개의 테이블을 사용했습니다.

| 테이블       | 설명           |
| ------------ | -------------- |
| customer     | 고객 정보      |
| menu         | 메뉴 정보      |
| orders       | 주문 정보      |
| order_detail | 주문 상세 정보 |

---

# 🔗 테이블 관계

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

### Customer ↔ Orders

- 한 명의 고객은 여러 번 주문할 수 있습니다.
- 하나의 주문은 한 명의 고객에게 속합니다.

### Orders ↔ OrderDetail

- 하나의 주문에는 여러 개의 메뉴가 포함될 수 있습니다.

### Menu ↔ OrderDetail

- 하나의 메뉴는 여러 주문에 포함될 수 있습니다.

---

# 📋 테이블 설명

## customer

| 컬럼명      | 타입         | 설명           |
| ----------- | ------------ | -------------- |
| customer_id | INT          | 고객 번호(PK)  |
| name        | VARCHAR(50)  | 고객 이름      |
| phone       | VARCHAR(20)  | 전화번호       |
| email       | VARCHAR(100) | 이메일(UNIQUE) |
| created_at  | DATETIME     | 생성 시간      |

---

## menu

| 컬럼명    | 타입         | 설명          |
| --------- | ------------ | ------------- |
| menu_id   | INT          | 메뉴 번호(PK) |
| menu_name | VARCHAR(100) | 메뉴명        |
| category  | VARCHAR(50)  | 메뉴 분류     |
| price     | INT          | 가격          |

---

## orders

| 컬럼명       | 타입        | 설명          |
| ------------ | ----------- | ------------- |
| order_id     | INT         | 주문 번호(PK) |
| customer_id  | INT         | 고객 번호(FK) |
| order_date   | DATETIME    | 주문 시간     |
| order_status | VARCHAR(20) | 주문 상태     |
| total_price  | INT         | 총 주문 금액  |

---

## order_detail

| 컬럼명    | 타입 | 설명               |
| --------- | ---- | ------------------ |
| detail_id | INT  | 주문 상세 번호(PK) |
| order_id  | INT  | 주문 번호(FK)      |
| menu_id   | INT  | 메뉴 번호(FK)      |
| quantity  | INT  | 주문 수량          |

---

# 🚀 실행 방법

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

---

# 📥 테스트 데이터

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

---

# 🔍 구현한 SQL

## 1. 기본 조회

- 전체 고객 조회
- 가격이 6,000원 이상인 메뉴 조회
- 메뉴 가격 내림차순 조회
- 가장 비싼 메뉴 5개 조회

---

## 2. JOIN

- 고객별 주문 조회
- 주문별 메뉴 조회
- 고객이 주문한 메뉴 조회
- 주문이 없는 고객 조회(LEFT JOIN)

---

## 3. GROUP BY

- 고객별 주문 횟수
- 메뉴별 판매 수량
- 카테고리별 평균 가격

사용한 집계 함수

- COUNT()
- SUM()
- AVG()

---

## 4. 서브쿼리

평균 가격보다 비싼 메뉴 조회

```sql
SELECT *
FROM menu
WHERE price >
(
    SELECT AVG(price)
    FROM menu
);
```

---

## 5. UPDATE

아메리카노 가격 변경

```sql
UPDATE menu
SET price = 4800
WHERE menu_name = '아메리카노';
```

---

## 6. DELETE

주문 상세 삭제

```sql
DELETE
FROM order_detail
WHERE detail_id = 19;
```

---

## 7. INDEX

고객 이름 검색 성능 향상을 위한 인덱스 생성

```sql
CREATE INDEX idx_customer_name
ON customer(name);
```

인덱스 확인

```sql
SHOW INDEX FROM customer;
```

---

# 📝 주요 SQL 예시

## 고객별 주문 조회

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

---

## 메뉴별 판매 수량

```sql
SELECT
    m.menu_name,
    SUM(od.quantity) AS 판매수량
FROM menu m
INNER JOIN order_detail od
ON m.menu_id = od.menu_id
GROUP BY m.menu_id, m.menu_name;
```

---

## 평균 가격보다 비싼 메뉴

```sql
SELECT *
FROM menu
WHERE price >
(
    SELECT AVG(price)
    FROM menu
);
```

---

# ⚙️ 사용한 제약조건

- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- AUTO_INCREMENT
- DEFAULT CURRENT_TIMESTAMP

---

# 📸 실행 결과

추후 실행 결과 이미지를 추가할 예정입니다.

예시

- 테이블 생성 결과

- 고객 조회 결과
- JOIN 실행 결과
- GROUP BY 실행 결과
- INDEX 생성 결과

---

# 📚 프로젝트를 통해 배운 점

이번 프로젝트를 통해 관계형 데이터베이스의 기본 구조를 설계하고, PRIMARY KEY와 FOREIGN KEY를 활용하여 테이블 간 관계를 설정하는 방법을 학습했습니다.

또한 JOIN, GROUP BY, 서브쿼리를 이용하여 여러 테이블의 데이터를 조회하는 방법과 UPDATE, DELETE를 이용한 데이터 수정 및 삭제를 실습했습니다.

마지막으로 INDEX를 생성하여 검색 성능을 향상시키는 방법을 익히며 MySQL의 기본적인 데이터베이스 설계와 SQL 활용 방법을 학습했습니다.
