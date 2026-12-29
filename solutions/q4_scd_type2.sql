-- Q4: Slowly Changing Dimension (SCD Type 2)
-- Approach:
-- Store each customer update as a separate historical version.
-- LEAD() determines when each version stops being valid.
-- Expected result: Customer history with validity dates
-- and an indicator showing the current version.

-- Step 1: Create the customer dimension table

CREATE TABLE IF NOT EXISTS q4_customer_dimension (
    customer_id INT,
    name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(100),
    valid_from TIMESTAMP,
    valid_to TIMESTAMP,
    is_current BOOLEAN
);

-- Step 2: Load customer history

TRUNCATE TABLE q4_customer_dimension;

INSERT INTO q4_customer_dimension (
    customer_id,
    name,
    email,
    city,
    valid_from,
    valid_to,
    is_current
)
SELECT
    c.customer_id,
    c.name,
    u.email,
    u.city,
    u.updated_at AS valid_from,
    LEAD(u.updated_at) OVER (
        PARTITION BY u.customer_id
        ORDER BY u.updated_at, u.update_id
    ) AS valid_to,
    CASE
        WHEN LEAD(u.updated_at) OVER (
            PARTITION BY u.customer_id
            ORDER BY u.updated_at, u.update_id
        ) IS NULL THEN TRUE
        ELSE FALSE
    END AS is_current
FROM q4_customers c
JOIN q4_customer_updates u
    ON c.customer_id = u.customer_id;

-- Step 3: Display complete customer history

SELECT *
FROM q4_customer_dimension
ORDER BY customer_id, valid_from;