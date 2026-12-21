
SET NAMES utf8mb4;

INSERT INTO orders (
    customer_id,
    product_id,
    department_id,
    quantity,
    unit_price,
    total_amount,
    status,
    order_date
)
WITH RECURSIVE seq AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1
    FROM seq
    WHERE n < 100
),
customer_list AS (
    SELECT id,
           ROW_NUMBER() OVER (ORDER BY id) AS rn
    FROM customers
),
product_list AS (
    SELECT id,
           unit_price,
           ROW_NUMBER() OVER (ORDER BY id) AS rn
    FROM products
),
department_list AS (
    SELECT id,
           ROW_NUMBER() OVER (ORDER BY id) AS rn
    FROM departments
)
SELECT
    c.id,
    p.id,
    d.id,
    MOD(s.n - 1, 10) + 1,
    p.unit_price,
    p.unit_price * (MOD(s.n - 1, 10) + 1),
    CASE MOD(s.n - 1, 4)
        WHEN 0 THEN 'COMPLETED'
        WHEN 1 THEN 'PENDING'
        WHEN 2 THEN 'PROCESSING'
        WHEN 3 THEN 'CANCELLED'
    END,
    DATE_ADD(
        '2026-01-01 09:00:00',
        INTERVAL (s.n - 1) DAY
    )
FROM seq s
JOIN customer_list c
    ON c.rn = MOD(s.n - 1, 20) + 1
JOIN product_list p
    ON p.rn = MOD(s.n - 1, 15) + 1
JOIN department_list d
    ON d.rn = MOD(s.n - 1, 5) + 1;
