-- =========================
-- DATABASE
-- =========================
CREATE DATABASE company_db;
USE company_db;

-- =========================
-- CREATE TABLES
-- =========================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- =========================
-- INSERT DATA
-- =========================
INSERT INTO customers VALUES
(1,'Sai','sai@gmail.com','Hyderabad','2024-01-10'),
(2,'Rahul','rahul@gmail.com','Mumbai','2024-02-15'),
(3,'Priya','priya@gmail.com','Bangalore','2024-03-05'),
(4,'Ankit','ankit@gmail.com','Delhi','2024-01-25');

INSERT INTO orders VALUES
(101,1,5000,'2024-03-01'),
(102,2,7000,'2024-03-05'),
(103,1,3000,'2024-03-10'),
(104,3,9000,'2024-03-12');

-- =========================
-- SELECT
-- =========================
SELECT * FROM customers;
SELECT DISTINCT city FROM customers;

-- =========================
-- WHERE + AND OR NOT
-- =========================
SELECT * FROM customers WHERE city='Hyderabad';
SELECT * FROM customers WHERE city='Hyderabad' AND customer_id=1;
SELECT * FROM customers WHERE city='Mumbai' OR city='Delhi';
SELECT * FROM customers WHERE NOT city='Delhi';

-- =========================
-- ORDER BY
-- =========================
SELECT * FROM customers ORDER BY name ASC;

-- =========================
-- INSERT, UPDATE, DELETE
-- =========================
INSERT INTO customers VALUES (5,'Neha','neha@gmail.com','Pune','2024-02-20');

UPDATE customers SET city='Chennai' WHERE customer_id=2;

DELETE FROM customers WHERE customer_id=5;

-- =========================
-- AGGREGATE FUNCTIONS
-- =========================
SELECT COUNT(*) FROM customers;
SELECT SUM(amount) FROM orders;
SELECT AVG(amount) FROM orders;
SELECT MAX(amount) FROM orders;
SELECT MIN(amount) FROM orders;

-- =========================
-- LIKE & WILDCARDS
-- =========================
SELECT * FROM customers WHERE name LIKE 'S%';

-- =========================
-- IN, BETWEEN
-- =========================
SELECT * FROM customers WHERE city IN ('Hyderabad','Mumbai');
SELECT * FROM orders WHERE amount BETWEEN 3000 AND 8000;

-- =========================
-- JOINS
-- =========================
SELECT c.name, o.amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

SELECT c.name, o.amount
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- =========================
-- GROUP BY + HAVING
-- =========================
SELECT customer_id, SUM(amount) AS total
FROM orders
GROUP BY customer_id
HAVING total > 5000;

-- =========================
-- ALIASES
-- =========================
SELECT name AS customer_name FROM customers;

-- =========================
-- UNION
-- =========================
SELECT city FROM customers
UNION
SELECT city FROM customers;

-- =========================
-- EXISTS
-- =========================
SELECT name FROM customers c
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.customer_id = c.customer_id
);

-- =========================
-- CASE
-- =========================
SELECT name,
CASE
    WHEN city='Hyderabad' THEN 'Local'
    ELSE 'Other'
END AS category
FROM customers;

-- =========================
-- NULL HANDLING
-- =========================
SELECT IFNULL(email, 'No Email') FROM customers;

-- =========================
-- ALTER TABLE
-- =========================
ALTER TABLE customers ADD phone VARCHAR(15);

-- =========================
-- DROP TABLE
-- =========================
-- DROP TABLE orders;

-- =========================
-- VIEW
-- =========================
CREATE VIEW customer_orders AS
SELECT c.name, o.amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;