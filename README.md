# DataPulse-Sales-Analytics-using-MySQL

# 🗄️ SQL Mastery — 33 Queries: Easy to Hard

![SQL](https://img.shields.io/badge/SQL-MySQL-blue?style=flat-square&logo=mysql)
![Level](https://img.shields.io/badge/Level-Beginner%20to%20Intermediate-green?style=flat-square)
![Queries](https://img.shields.io/badge/Queries-33-teal?style=flat-square)
![Tool](https://img.shields.io/badge/Tool-MySQL%20Workbench-orange?style=flat-square)

## 📌 Project Overview

This project contains **33 SQL queries** written on a real-world **Sales Dataset** using **MySQL Workbench**.
The queries range from beginner SELECT statements all the way to intermediate subqueries and HAVING filters —
covering the core skills expected of a Junior Data Analyst.

---

## 📂 Dataset

**Table Name:** `sales_practice_dataset_sql`

| Column | Data Type | Description |
|---|---|---|
| Order_ID | VARCHAR | Unique order identifier |
| Customer_ID | VARCHAR | Unique customer code |
| Customer_Name | VARCHAR | Full name of customer |
| City | VARCHAR | City where order was placed |
| Product | VARCHAR | Product purchased |
| Category | VARCHAR | Product category |
| Quantity | INT | Units ordered |
| Price | DECIMAL | Price per unit |
| Payment_Mode | VARCHAR | UPI / Cash / Card |
| Order_Date | DATE | Date of order |

---

## 🛠️ Tools Used

- **MySQL** — relational database management system
- **MySQL Workbench** — SQL IDE for writing and running queries

---

## 📋 Queries List

### ✅ Easy (Q1–Q16)

| # | Question |
|---|---|
| Q1 | Show all records from sales table |
| Q2 | Show only Order_ID, Customer_Name, and City |
| Q3 | Count total number of orders |
| Q4 | Show distinct cities |
| Q5 | Show distinct payment modes |
| Q6 | Show distinct payment modes and their count |
| Q7 | Show orders from Mumbai |
| Q8 | Show orders where Quantity ≥ 4 |
| Q9 | Show orders where Price > 20000 |
| Q10 | Sort orders by Order_Date ascending |
| Q11 | Sort by Price descending |
| Q12 | Show top 10 highest priced orders |
| Q13 | Find minimum price |
| Q14 | Find maximum price |
| Q15 | Find average price |
| Q16 | Show orders between Jan 1–31, 2025 |

### 🔶 Intermediate (Q17–Q33)

| # | Question |
|---|---|
| Q17 | Calculate total revenue of all orders |
| Q18 | Calculate total revenue per city |
| Q19 | Calculate total revenue per category |
| Q20 | Count total orders per city |
| Q21 | Count total orders per payment mode |
| Q22 | Find total quantity sold per product |
| Q23 | Find top 5 customers by total spending |
| Q24 | Find city with highest revenue |
| Q25 | Find product with lowest total quantity sold |
| Q26 | Find average order value per city |
| Q27 | Show monthly revenue (group by month) |
| Q28 | Show monthly total quantity sold |
| Q29 | Find customers who placed more than 5 orders |
| Q30 | Find products with total revenue > 100,000 |
| Q31 | Find customers who paid via both UPI and Cash |
| Q32 | Find orders above average price (Subquery) |
| Q33 | Find top 3 cities by revenue |

---

## 🧠 SQL Concepts Covered

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `DISTINCT`
- `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`
- `GROUP BY`, `HAVING`
- `BETWEEN`, `IN`, `IN with HAVING`
- `MONTHNAME()` for date grouping
- **Subqueries** — nested SELECT for dynamic comparisons

---

## 🚀 How to Run

1. Install MySQL and MySQL Workbench
2. Create a new database:

CREATE DATABASE sql_prac;
USE sql_prac;

3. Import the dataset CSV using Table Data Import Wizard in MySQL Workbench
4. Open queries.sql and run any query

---

## 📬 Connect with Me

- 💼 LinkedIn: www.linkedin.com/in/khush-panchal-96b557352
- 📧 Email: khushpanchal3521@gmail.com
---

⭐ If this project helped you, please star the repo!
