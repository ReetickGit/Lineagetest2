INSERT INTO rejected_records (record_type, record_id, reason)
SELECT
    'ORDER',
    order_id,
    'Invalid order date'
FROM raw_orders
WHERE TRY_CAST(order_date AS DATE) IS NULL;
