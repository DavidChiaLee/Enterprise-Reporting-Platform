
-- =====================================================
-- Enterprise Reporting Platform
-- Database Schema Version: 1.0
-- Database: MySQL 8.0
-- =====================================================

-- -----------------------------------------------------
-- 1. customers：客戶資料
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS customers (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '客戶編號',
    customer_name VARCHAR(100) NOT NULL COMMENT '客戶名稱',
    email VARCHAR(150) DEFAULT NULL COMMENT 'Email',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '建立日期',

    PRIMARY KEY (id),
    UNIQUE KEY uk_customers_email (email)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='客戶資料表';


-- -----------------------------------------------------
-- 2. departments：部門資料
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS departments (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '部門編號',
    department_name VARCHAR(100) NOT NULL COMMENT '部門名稱',

    PRIMARY KEY (id),
    UNIQUE KEY uk_departments_name (department_name)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='部門資料表';


-- -----------------------------------------------------
-- 3. products：產品資料
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS products (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '產品編號',
    product_name VARCHAR(150) NOT NULL COMMENT '產品名稱',
    unit_price DECIMAL(12,2) NOT NULL COMMENT '產品單價',

    PRIMARY KEY (id),

    CONSTRAINT chk_products_unit_price
        CHECK (unit_price >= 0)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='產品資料表';


-- -----------------------------------------------------
-- 4. orders：訂單資料
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS orders (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '訂單編號',
    customer_id BIGINT NOT NULL COMMENT '客戶編號',
    product_id BIGINT NOT NULL COMMENT '產品編號',
    department_id BIGINT NOT NULL COMMENT '部門編號',

    quantity INT NOT NULL COMMENT '訂購數量',
    unit_price DECIMAL(12,2) NOT NULL COMMENT '成交單價',
    total_amount DECIMAL(12,2) NOT NULL COMMENT '訂單總金額',

    status VARCHAR(30) NOT NULL DEFAULT 'PENDING' COMMENT '訂單狀態',
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '訂單日期',

    PRIMARY KEY (id),

    -- 外鍵：客戶
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- 外鍵：產品
    CONSTRAINT fk_orders_product
        FOREIGN KEY (product_id)
        REFERENCES products(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- 外鍵：部門
    CONSTRAINT fk_orders_department
        FOREIGN KEY (department_id)
        REFERENCES departments(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    -- 數量及金額檢查
    CONSTRAINT chk_orders_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_orders_unit_price
        CHECK (unit_price >= 0),

    CONSTRAINT chk_orders_total_amount
        CHECK (total_amount >= 0),

    -- 報表查詢索引
    INDEX idx_orders_order_date (order_date),
    INDEX idx_orders_customer_id (customer_id),
    INDEX idx_orders_product_id (product_id),
    INDEX idx_orders_department_id (department_id),
    INDEX idx_orders_status (status)

) ENGINE=InnoDB
  DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_unicode_ci
  COMMENT='訂單資料表';


-- =====================================================
-- End of Database Schema Version 1.0
-- =====================================================
