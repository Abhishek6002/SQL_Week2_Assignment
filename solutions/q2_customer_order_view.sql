-- Approach:
-- Use a VIEW to calculate total order value for each customer.
-- Expected result: Customer details with their total spending.

CREATE OR REPLACE VIEW q2_customer_order_summary AS
SELECT
    c.customer_id,
    c.name,
    c.email,
    SUM(o.amount) AS total_order_value
FROM q2_customers c
JOIN q2_orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.name,
    c.email;

SELECT *
FROM q2_customer_order_summary
ORDER BY total_order_value DESC;


SELECT
    customer_id,
    SUM(amount) AS actual_total
FROM q2_orders
GROUP BY customer_id
ORDER BY customer_id;