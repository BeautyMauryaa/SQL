-- DBMS VS RDBMS - dbms store and retrive data as file (ex xml, json or file systen ) and rdbms store data in structure table and uses keys to link the TABLE
-- table/row/col  ->  consider an application with a db named company_db
-- database=> collection of organized in rows and columns
-- schema=> structure/defination of database object
-- row => one complete record
-- col=> one attribute of a record

-- what is sql and rdbms:
-- sql =>  struct query lang 
-- rdmbs => it is platform or we can say db management system that store data in the form of row and colum and establishes relationship btw tables using keys

-- ex of rdbms:
-- mysql,postgresql,oracle db and microsft sql server

-- is sql programming lang-
-- not totally it is kind of query lang in this we write what data we want rather then step by step instruction or algorithm to restrive the data

-- diff btw sql and mysql
-- sql is the lang used to communicate with data base whereas mysql is the system(rdbms) or platfrom that uses the sql 

-- pk, fk, uk, candidate key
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


-- ck can be primary key but pk cann't be Ck


-- CONSTRAINT : rules applied to column that control what kind of data a db can store.
-- NOT NULL: a column cann't be null but can be empty string
CREATE TABLE stud(
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(200) NOT NULL
)

INSERT INTO stud VALUES(2,'','beauty@gmail.com'),(1,'beauty','beauty1@gmail.com')

-- UNIQUE(BOTH CONSTRAINT AND KEY)
DROP TABLE stud IF EXISTS
CREATE TABLE stud (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE
);

-- CHECK: validate the column meet the specified condition before saving
DROP TABLE stud IF EXISTS
CREATE TABLE stud (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT CHECK(age>=18),
    email VARCHAR(200) NOT NULL UNIQUE
);


-- DEFAULT: automatically assign default value to a column when insert statment doesn't specified value.
DROP TABLE stud IF EXISTS
CREATE TABLE stud (
    id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    age INT CHECK(age>=18),
    status VARCHAR(20) DEFAULT' active',
    email VARCHAR(200) NOT NULL UNIQUE
);

