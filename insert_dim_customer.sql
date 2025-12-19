
INSERT INTO dim_customer (customer_id, first_name, last_name, email, country, signup_date)
SELECT DISTINCT
    customer_id,
    LEFT(full_name, CHARINDEX(' ', full_name + ' ') - 1) AS first_name,
    SUBSTRING(full_name, CHARINDEX(' ', full_name + ' ') + 1, LEN(full_name)) AS last_name,
    email,
    country,
    TRY_CAST(signup_date AS DATE) AS signup_date
FROM raw_customers
WHERE TRY_CAST(signup_date AS DATE) IS NOT NULL;
