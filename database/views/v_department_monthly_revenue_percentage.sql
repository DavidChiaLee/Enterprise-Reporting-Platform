
CREATE OR REPLACE VIEW v_department_monthly_revenue_percentage AS
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
        d.department_name,
        SUM(o.total_amount) AS department_revenue
    FROM orders o
    INNER JOIN departments d
        ON o.department_id = d.id
    WHERE o.status = 'COMPLETED'
    GROUP BY
        DATE_FORMAT(o.order_date, '%Y-%m'),
        d.department_name
),
monthly_total AS (
    SELECT
        order_month,
        SUM(department_revenue) AS monthly_total_revenue
    FROM monthly_revenue
    GROUP BY order_month
)
SELECT
    mr.order_month,
    mr.department_name,
    mr.department_revenue,
    mt.monthly_total_revenue,
    ROUND(
        mr.department_revenue /
        mt.monthly_total_revenue * 100,
        2
    ) AS revenue_percentage
FROM monthly_revenue mr
INNER JOIN monthly_total mt
    ON mr.order_month = mt.order_month;
