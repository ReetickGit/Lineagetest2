INSERT INTO rejected_records (record_type, record_id, reason)
SELECT
    'CUSTOMER',
    customer_id,
    'Invalid signup date'
FROM raw_customers
WHERE TRY_CAST(signup_date AS DATE) IS NULL;
