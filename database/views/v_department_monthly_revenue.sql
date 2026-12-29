CREATE OR REPLACE VIEW v_department_monthly_revenue AS

SELECT
    order_month,
    department_name,
    department_revenue,
    previous_month_revenue,

    department_revenue - previous_month_revenue
        AS revenue_difference,

    ROUND(
        (department_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS revenue_growth_rate

FROM (

    SELECT
        order_month,
        department_name,
        department_revenue,

        LAG(department_revenue, 1) OVER (
            PARTITION BY department_name
            ORDER BY order_month
        ) AS previous_month_revenue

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

    ) AS monthly_revenue

) AS comparison_revenue;