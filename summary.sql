-- primarykey and unique key
CREATE TABLE user(
    user_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(200) UNIQUE,
    phone INT UNIQUE
)
-primary can be only on in a table
-- unique key can be multiple but UNIQUE


--foriegn key linking to user TABLE
CREATE TABLE order(
    order_id INT PRIMARY KEY,
    user_id INT,
    order_date DATE,
    FOREIGN KEY(user_id) REFERENCES user(user_id)
)


-- execution order: FROM -> WHERE -> SELECT -> DISTINCT -> ORDER BY -> LIMIT
-- writing order: SELECT -> DISTINCT -> FROM -> WHERE -> ORDER BY -> LIMIT

-- DISTINCT -> REMOVES DUPLICATES ROWS FROM THE OUTPUT
-- LIKE -> perform pattern matching on string using wildcard(% for zero or more char) and (_ for a single char)
-- BETWEEN -> BETWEEN INDIVIDUAL RANGE 


-- foundation:
-- selct, distinct, where, order by, limit
-- filtering operation: IN, BETWEEN, LIKE, ISNULL/IS NOT NULL, 


-- AGGREGATES: count(*), count(column), count(DISTINCT COLUMN), sum(), avg(), min(), max(), null, group BY
-- delete, truncate, DROP
-- union vs union ALL
-- NULL
-- where HAVING
-- indexes and acid


--set operation: union,union all, intersect, EXCEPT



--joins:
-- left join, right join , full outer join, cross join, self join, inner JOIN

