
-- Approach:
-- Combined sales, products, and stores tables into one denormalized table
-- to reduce repeated JOINs and simplify analytical reporting.
--
-- Expected result:
-- Category-wise and region-wise total sales.
-- Verified using SUM(amount), GROUP BY category, region.


CREATE TABLE IF NOT EXISTS q1_sales_denormalized (
    sale_id INT,
    product_id INT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    store_id INT,
    store_name VARCHAR(100),
    region VARCHAR(50),
    sale_date DATE,
    quantity INT,
    amount NUMERIC(10,2)
);

INSERT INTO q1_sales_denormalized
SELECT
    s.sale_id,
    p.product_id,
    p.product_name,
    p.category,
    st.store_id,
    st.store_name,
    st.region,
    s.sale_date,
    s.quantity,
    s.amount
FROM q1_sales s
JOIN q1_products p
    ON s.product_id = p.product_id
JOIN q1_stores st
    ON s.store_id = st.store_id;


SELECT *
FROM q1_sales_denormalized
LIMIT 10;


SELECT
    category,
    region,
    SUM(amount) AS total_sales
FROM q1_sales_denormalized
GROUP BY category, region
ORDER BY total_sales DESC;