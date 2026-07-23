CREATE DATABASE cafe_order_db;
USE cafe_order_db;

-- 고객 테이블(고객 번호, 이름, 번호, 메일, 생성 시간)
CREATE TABLE customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    email VARCHAR(100) UNIQUE,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 메뉴 테이블(메뉴 번호, 이름, 카테고리(분류(커피, 에이드, 차 등)), 가격)
CREATE TABLE menu (
    menu_id INT AUTO_INCREMENT PRIMARY KEY,
    menu_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price INT NOT NULL
);

-- 주문 테이블(주문 번호, 고객 번호, 주문 시간, 주문 상태, 총 금액)
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(20) DEFAULT 'ORDERED',
    total_price INT DEFAULT 0,

-- CONSTRAINT => 제약 조건의 이름을 규정, REFERENCES => 참조할 테이블의 특정 컬럼을 지정
-- 제약 조건  fk_orders_customer 외래키 이름으로 지정하고 customer_id를 외래키로 설정하고 customer의 customer_id를 참조한다.
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer(customer_id)
);

-- 상세 주문 테이블(상세 주문 번호, 주문 번호, 메뉴 번호, 주문 수량, 메뉴 가격)
CREATE TABLE order_detail (
    detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    menu_id INT NOT NULL,
    quantity INT NOT NULL,

-- 제약 조건  fk_order_detail_orders 외래키 이름으로 지정하고 order_id를 외래키로 설정하고 orders의 order_id를 참조한다.
    CONSTRAINT fk_order_detail_orders 
        FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

-- 제약 조건  fk_order_detail_menu 외래키 이름으로 지정하고 menu_id를 외래키로 설정하고 menu의 menu_id를 참조한다.
    CONSTRAINT fk_order_detail_menu
        FOREIGN KEY (menu_id)
        REFERENCES menu(menu_id)
);