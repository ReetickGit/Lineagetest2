INSERT INTO fact_orders (order_id, customer_key, date_key, order_amount, status)
SELECT
    ro.order_id,
    dc.customer_key,
    dd.date_key,
    CAST(ro.order_amount AS DECIMAL(10,2)) AS order_amount,
    ro.status
FROM raw_orders ro
JOIN dim_customer dc
    ON ro.customer_id = dc.customer_id
JOIN dim_date dd
    ON CAST(ro.order_date AS DATE) = dd.full_date
WHERE
    TRY_CAST(ro.order_amount AS DECIMAL(10,2)) IS NOT NULL;
