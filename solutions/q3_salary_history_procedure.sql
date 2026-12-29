-- Q3: Employee Salary History
-- Approach:
-- Use a stored procedure to combine employee details with salary changes.
-- LAG() retrieves the previous salary for comparison.
-- Expected result: Employee-wise salary history with salary differences.

-- Step 1: Create a table to store the calculated salary history

CREATE TABLE IF NOT EXISTS q3_salary_history_report (
    employee_id INT,
    employee_name VARCHAR(100),
    effective_date DATE,
    previous_salary NUMERIC(12,2),
    current_salary NUMERIC(12,2),
    salary_change NUMERIC(12,2),
    reason VARCHAR(255)
);

-- Step 2: Create the stored procedure

CREATE OR REPLACE PROCEDURE q3_generate_salary_history()
LANGUAGE plpgsql
AS $$
BEGIN
    TRUNCATE TABLE q3_salary_history_report;

    INSERT INTO q3_salary_history_report
    SELECT
        e.employee_id,
        e.name,
        s.effective_date,
        LAG(s.salary) OVER (
            PARTITION BY e.employee_id
            ORDER BY s.effective_date, s.change_id
        ) AS previous_salary,
        s.salary AS current_salary,
        s.salary - LAG(s.salary) OVER (
            PARTITION BY e.employee_id
            ORDER BY s.effective_date, s.change_id
        ) AS salary_change,
        s.reason
    FROM q3_employees e
    JOIN q3_salary_changes s
        ON e.employee_id = s.employee_id;
END;
$$;

-- Step 3: Execute the procedure

CALL q3_generate_salary_history();

-- Step 4: Display the salary history

SELECT *
FROM q3_salary_history_report
ORDER BY employee_id, effective_date;


SELECT *
FROM q3_salary_history_report
WHERE previous_salary IS NULL;