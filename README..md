# 📊 Task 8: SQL Window Functions — Ranking & Running Totals

## 📌 Project Overview
This project demonstrates the practical use of **SQL Window Functions** to perform advanced analytical operations such as **ranking**, **running totals**, and **month-on-month growth analysis** on a real-world sales dataset.

The task is implemented using **MySQL 8+** in **MySQL Workbench**, following an industry-standard workflow.

---

## 🛠 Tools & Technologies
* **Database:** MySQL 8+
* **SQL Client:** MySQL Workbench
* **Dataset:** Global Superstore (CSV)
* **SQL Concepts Used:**
  * `GROUP BY` aggregation
  * Window Functions (`ROW_NUMBER`, `RANK`, `DENSE_RANK`)
  * Running totals using `SUM() OVER()`
  * Time-series analysis using `LAG()`
  * Common Table Expressions (CTEs)

---

## 📊 Dataset Description

The **Global Superstore dataset** contains transactional sales data with attributes such as:
* Order Date
* Customer Name
* Region
* Category
* Product Name
* Sales
This dataset is well-suited for customer ranking, cumulative analysis, and sales trend evaluation.

---

## ✅ Tasks Performed
* Imported CSV dataset into MySQL using MySQL Workbench
* Verified column names and data types
* Calculated total sales per customer
* Ranked customers by sales within each region using window functions
* Compared `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`
* Calculated running total of sales over time
* Performed Month-on-Month (MoM) sales growth analysis using `LAG()`
* Exported final analytical results as CSV files
* Documented business insights

---

## 📤 Output Files
* **`ranked_customers.csv`**
  Contains customer-wise sales ranking within each region.
* **`mom_growth.csv`**
  Contains monthly sales, previous month sales, and MoM growth percentage.

---

## 🧾 SQL Script
All SQL queries used for this task are consolidated in:
task8_window.sql
The script includes aggregation queries, window function queries, and CTE-based analysis.

---

## 🎯 Learning Outcomes
* Hands-on experience with SQL Window Functions
* Understanding of ranking and tie-handling mechanisms
* Practical exposure to time-series sales analysis
* Improved ability to write clean, readable, and reusable SQL queries

---

## 🚀 Conclusion
This project showcases how SQL window functions can be used to perform advanced analytics on business data. These techniques are commonly used in **data analysis**, **business intelligence**, and **reporting workflows**.

---

## 👩‍💻 Author

**Pranita Vilas Mothe** [mothepranita@gmail.com]  

---    