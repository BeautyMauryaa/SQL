-- DDL - DATA DEFINATION LANG
-- define and modifies database structue
-- CREATE
-- ALTER(modify the existing table structure)
-- DROP : permanetly deletes the entire table including its indexes data and structure
-- TRUNCATE : delete the complete row from the table while keeping its structure

-- DML - data manipulation lang
-- modifies record inside tables
-- INSER UPDATE DELETE

-- DQL - QUERY LANG
-- retrive data without modifying it.
-- SELECT

-- DCL-data control lang
-- control database permission
-- GRANT give privileges to a user (GRANT INSERT ON Employees TO user1;)
--  REVOKE Removes privileges from a user (REVOKE INSERT ON Employees FROM user1;)

-- TCL - transaction control lang
-- manage transactions
-- COMMIT, ROLLBACK, SAVEPOINT


-- Add a new column
ALTER TABLE Employees ADD phone VARCHAR(15);

-- Modify a column's data type
ALTER TABLE Employees MODIFY salary DECIMAL(12, 2); -- MySQL
-- PostgreSQL syntax: ALTER TABLE Employees ALTER COLUMN salary TYPE DECIMAL(12, 2);

-- Rename a column
ALTER TABLE Employees RENAME COLUMN phone TO mobile_no;

-- Drop a column
ALTER TABLE Employees DROP COLUMN mobile_no;

GRANT SELECT, INSERT ON Employees TO analyst_user;
REVOKE INSERT ON Employees FROM analyst_user;
