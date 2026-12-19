DROP TABLE IF EXISTS team_a;
DROP TABLE IF EXISTS team_b;

CREATE TABLE team_a (
    user_id INTEGER,
    name VARCHAR(100)
);

CREATE TABLE team_b (
    user_id INTEGER,
    name VARCHAR(100)
);

INSERT INTO team_a VALUES
(1, 'BEAUTY'),
(2, 'RIU'),
(3, 'RIYA'),
(4, 'VIKASH');

INSERT INTO team_b VALUES
(3, 'RIYA'),
(4, 'VIKASH'),
(5, 'ROHAN'),
(6, 'AMAN');


  
-- 1. UNION
-- Combines results and removes duplicates
SELECT user_id, name FROM team_a
UNION
SELECT user_id, name FROM team_b;


  
-- 2. UNION ALL
-- Combines results and keeps duplicates
SELECT user_id, name FROM team_a
UNION ALL
SELECT user_id, name FROM team_b;


  
-- 3. INTERSECT
-- Returns common records
SELECT user_id, name FROM team_a
INTERSECT
SELECT user_id, name FROM team_b;


  
-- 4. EXCEPT
-- Returns records in team_a
-- that do not exist in team_b
SELECT user_id, name FROM team_a
EXCEPT
SELECT user_id, name FROM team_b;


  
-- 5. REVERSE EXCEPT
-- Returns records in team_b
-- that do not exist in team_a
SELECT user_id, name FROM team_b
EXCEPT
SELECT user_id, name FROM team_a;
