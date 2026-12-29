# Week 2: Data Warehousing and Advanced SQL

## Project Overview

This project demonstrates SQL concepts used in data warehousing, analytical reporting, and data management using PostgreSQL.

## Questions and Approaches

### Q1. Retail Sales Denormalization

**Problem:** Sales, product, and store information was stored in three separate tables. Repeated joins could make analytical reporting more complex and slower.

**Approach:** Created `q1_sales_denormalized` by combining sales, products, and stores using JOIN operations.

**Expected Result:** Category-wise and region-wise sales reports using `SUM(amount)` and `GROUP BY`.

**Performance Benefit:** Reduces repeated joins during reporting and simplifies analytical queries.

**Trade-off:** Requires additional storage and maintenance when source details change.

### Q2. Customer Order Summary Using Views

**Approach:** Created a view named `q2_customer_order_summary` to combine customer details with their orders.

**Expected Result:** Total order value for each customer using `SUM()` and `GROUP BY`.

**Benefit:** Reusable query logic without repeatedly writing JOIN operations.

### Q3. Employee Salary History Using Stored Procedures

**Approach:** Created a stored procedure to generate employee salary history and store the results in a report table.

**Concepts Used:** PL/pgSQL, `LAG()`, `PARTITION BY`, and stored procedures.

**Expected Result:** Employee-wise previous salary, current salary, and salary difference.

### Q4. Slowly Changing Dimension (SCD Type 2)

**Approach:** Created a customer dimension table that preserves historical versions of customer details instead of overwriting previous records.

**Concepts Used:** `LEAD()`, `valid_from`, `valid_to`, and `is_current`.

**Expected Result:** Customer history with validity periods and an indicator for the current version.

### Q5. Social Media Daily Active Users (DAU)

**Approach:** Combined user details and login activity into a daily activity table, storing one record per user per day.

**Concepts Used:** `GROUP BY`, `COUNT()`, primary key, foreign key, and CHECK constraints.

**Expected Result:** Daily Active Users calculated by counting distinct user activity records per date.

**Performance Benefit:** Pre-aggregated daily activity simplifies DAU reporting while constraints help maintain data integrity.

## Technologies Used

- PostgreSQL
- SQL
- PL/pgSQL
- VS Code
- SQLTools

## Project Structure

```text
week2_data_warehouse/
│
├── seed/
│   └── week2_assignment_seed.sql
│
├── solutions/
│   ├── q1.sql
│   ├── q2.sql
│   ├── q3.sql
│   ├── q4.sql
│   └── q5.sql
│
└── README.md
```

## Execution Order

1. Create the assignment database.
2. Execute the seed SQL script.
3. Execute each solution file from Q1 to Q5.
4. Verify the outputs using the SELECT queries included in each solution.

## Conclusion

This assignment demonstrates practical applications of denormalization, views, stored procedures, window functions, Slowly Changing Dimensions, and data integrity constraints in PostgreSQL.