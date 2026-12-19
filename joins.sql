
-- LEFT JOIN	All left records
-- RIGHT JOIN	All right records
-- FULL OUTER JOIN	All records from both
-- SELF JOIN	Join same table


-- JOIN combines data from multiple tables.

-- Subquery uses the result of one query inside another.


-- ### UNION vs UNION ALL
-- - Combines results of multiple SELECT statements and removes duplicate rows.
-- - Combines results without removing duplicates.

-- ### CASE WHEN
-- - used to apply conditional logic inside sql queries.
-- SELECT
--     name,
--     salary,
--     CASE
--         WHEN salary >= 50000 THEN 'High Salary'
--         WHEN salary >= 30000 THEN 'Medium Salary'
--         ELSE 'Low Salary'
--     END AS salary_category
-- FROM employees;

-- 1. RESET DATABASE TABLES
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS users;

-- 2. CREATE USERS TABLE
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    name VARCHAR(100)
);

-- 3. CREATE ORDERS TABLE
CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    amount INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


 
-- 4. INSERT USERS
INSERT INTO users (user_id, name)
VALUES
(1, 'BEAUTY'),
(2, 'RIU'),
(3, 'RIYA'),
(4, 'VIKASH'),
(5, 'ROHAN');


 
-- 5. INSERT ORDERS
INSERT INTO orders (order_id, user_id, amount)
VALUES
(101, 1, 500),
(102, 2, 800),
(103, 1, 300),
(104, 3, 1000),
(105, NULL, 700);


 
-- 6. INNER JOIN
-- Returns only matching records
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
INNER JOIN orders
ON users.user_id = orders.user_id;


 
-- 7. LEFT JOIN
-- Returns all users + matching orders
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
LEFT JOIN orders
ON users.user_id = orders.user_id;


 
-- 8. LEFT OUTER JOIN
-- Same as LEFT JOIN
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
LEFT OUTER JOIN orders
ON users.user_id = orders.user_id;


 
-- 9. RIGHT JOIN
-- Returns all orders + matching users
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
RIGHT JOIN orders
ON users.user_id = orders.user_id;


 
-- 10. RIGHT OUTER JOIN
-- Same as RIGHT JOIN
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
RIGHT OUTER JOIN orders
ON users.user_id = orders.user_id;


 
-- 11. FULL OUTER JOIN
-- Returns all records from both tables
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
FULL OUTER JOIN orders
ON users.user_id = orders.user_id;


 
-- 12. CROSS JOIN
-- Every possible combination
SELECT
    users.user_id,
    users.name,
    orders.order_id,
    orders.amount
FROM users
CROSS JOIN orders;


 
-- 13. SELF JOIN
-- Joining users table with itself
SELECT
    u1.user_id AS first_user_id,
    u1.name AS first_user,
    u2.user_id AS second_user_id,
    u2.name AS second_user
FROM users u1
INNER JOIN users u2
ON u1.user_id < u2.user_id;



-- 14. BONUS: USERS WITHOUT ORDERS
SELECT
    users.user_id,
    users.name
FROM users
LEFT JOIN orders
ON users.user_id = orders.user_id
WHERE orders.order_id IS NULL;

-- 15. BONUS: ORDERS WITHOUT USERS
SELECT
    orders.order_id,
    orders.user_id,
    orders.amount
FROM orders
LEFT JOIN users
ON orders.user_id = users.user_id
WHERE users.user_id IS NULL;

