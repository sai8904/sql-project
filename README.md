# SQL Customer Database Project

## 📌 Overview
This project demonstrates fundamental and intermediate SQL concepts using a sample **Customer-Order database**.  
It includes table creation, data insertion, querying, joins, and other essential SQL operations.

---

## 🛠️ Technologies Used
- SQL (MySQL/PostgreSQL compatible)
- Relational Database Concepts

---

## 📂 Database Structure

### 1. Customers Table
Stores customer details:
- customer_id (Primary Key)
- name
- email
- city
- registration_date

### 2. Orders Table
Stores order details:
- order_id (Primary Key)
- customer_id (Foreign Key)
- amount
- order_date

---

## 🚀 Features Covered

### 🔹 Basic Queries
- SELECT, DISTINCT
- WHERE, AND, OR, NOT
- ORDER BY

### 🔹 Data Manipulation
- INSERT
- UPDATE
- DELETE

### 🔹 Aggregate Functions
- COUNT(), SUM(), AVG(), MIN(), MAX()

### 🔹 Filtering
- LIKE, IN, BETWEEN

### 🔹 Joins
- INNER JOIN
- LEFT JOIN

### 🔹 Grouping
- GROUP BY
- HAVING

### 🔹 Advanced Concepts
- CASE statements
- EXISTS
- UNION
- NULL handling (IFNULL)

### 🔹 Database Operations
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE
- VIEW creation

---

## 📊 Sample Queries

```sql
-- Get all customers
SELECT * FROM customers;

-- Get total order amount per customer
SELECT customer_id, SUM(amount)
FROM orders
GROUP BY customer_id;
