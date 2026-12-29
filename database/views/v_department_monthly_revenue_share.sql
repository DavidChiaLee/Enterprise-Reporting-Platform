
CREATE OR REPLACE VIEW v_department_monthly_revenue_share AS

SELECT
    order_month,
    department_name,
    department_revenue,
    monthly_total_revenue,

    ROUND(
        department_revenue
        / NULLIF(monthly_total_revenue, 0) * 100,
        2
    ) AS revenue_share_percentage

FROM (

    SELECT
        order_month,
        department_name,
        department_revenue,

        SUM(department_revenue) OVER (
            PARTITION BY order_month
        ) AS monthly_total_revenue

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

) AS monthly_department_revenue;
