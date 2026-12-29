CREATE OR REPLACE VIEW v_department_cumulative_revenue AS

SELECT
    order_month,
    department_name,
    department_revenue,

    SUM(department_revenue) OVER (
        PARTITION BY department_name
        ORDER BY order_month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_revenue

FROM (

    SELECT
        DATE_FORMAT(o.order_date, '%Y-%m')
            AS order_month,

        d.department_name,

        SUM(o.total_amount)
            AS department_revenue

    FROM orders o

    INNER JOIN departments d
        ON o.department_id = d.id

    WHERE o.status = 'COMPLETED'

    GROUP BY
        DATE_FORMAT(o.order_date, '%Y-%m'),
        d.department_name

) AS monthly_revenue;