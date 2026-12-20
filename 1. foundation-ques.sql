
DROP TABLE IF EXISTS department;
DROP TABLE IF EXISTS employees;


CREATE TABLE department(id INT PRIMARY KEY, dept_name TEXT);
CREATE TABLE employees(
    id INT PRIMARY KEY,
    name TEXT,
    dept_id INT,
    salary INT,
    bonus INT,
    manager_id INT,
    email TEXT
)

INSERT INTO departments
VALUES (1, 'IT'),
(2, 'HR'),
(3, 'Sales'),
(4, 'Legal');

INSERT INTO employees
VALUES (1, 'Ravi', 1, 50000, 5000, NULL, 'ravi@x.com'),
    (2, 'Neha', 1, 70000, NULL, 1, 'neha@x.com'),
    (3, 'Amit', 2, 30000, 2000, NULL, 'amit@x.com'),
    (4, 'Pooja', 2, 35000, NULL, 3, 'pooja@x.com'),
    (5, 'Karan', 3, 25000, 1000, NULL, 'karan@x.com'),
    (6, 'Sana', 3, 40000, NULL, 5, 'sana@x.com'),
    (7, 'Neha', 1, 70000, 3000, 1, 'neha@x.com'),
    (8, 'Dev', NULL, 45000, NULL, 2, 'dev@x.com');


