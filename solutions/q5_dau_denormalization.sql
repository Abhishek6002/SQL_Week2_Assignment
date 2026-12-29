-- Q5: Daily Active Users (DAU) Denormalization
-- Approach:
-- Combine user details with login activity into one daily activity table.
-- Store only one record per user per day, even if they log in multiple times.
-- Primary key and foreign key constraints maintain data integrity.
--
-- Expected result:
-- Daily active user counts using COUNT(*) grouped by activity_date.

-- Step 1: Create the denormalized daily activity table

CREATE TABLE IF NOT EXISTS q5_daily_user_activity (
    user_id INT,
    username VARCHAR(100),
    signup_date DATE,
    activity_date DATE,
    login_count INT,
    PRIMARY KEY (user_id, activity_date),
    FOREIGN KEY (user_id) REFERENCES q5_users(user_id),
    CHECK (login_count > 0)
);

-- Step 2: Insert daily user activity

TRUNCATE TABLE q5_daily_user_activity;

INSERT INTO q5_daily_user_activity (
    user_id,
    username,
    signup_date,
    activity_date,
    login_count
)
SELECT
    u.user_id,
    u.username,
    u.signup_date,
    l.login_at::DATE AS activity_date,
    COUNT(*) AS login_count
FROM q5_users u
JOIN q5_logins l
    ON u.user_id = l.user_id
GROUP BY
    u.user_id,
    u.username,
    u.signup_date,
    l.login_at::DATE;

-- Step 3: Calculate Daily Active Users

SELECT
    activity_date,
    COUNT(*) AS daily_active_users
FROM q5_daily_user_activity
GROUP BY activity_date
ORDER BY activity_date;

-- Step 4: Verify that each user has only one record per day

SELECT
    user_id,
    activity_date,
    COUNT(*) AS record_count
FROM q5_daily_user_activity
GROUP BY user_id, activity_date
HAVING COUNT(*) > 1;