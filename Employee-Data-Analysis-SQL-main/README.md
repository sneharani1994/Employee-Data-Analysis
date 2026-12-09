# 📊 Employee Data Analysis Using MySQL

![SQL](https://img.shields.io/badge/Database-MySQL-blue?logo=mysql)
![SQL Project](https://img.shields.io/badge/Project-SQL%20Analysis-orange)
![Status](https://img.shields.io/badge/Status-Completed-success)

## 📌 Project Overview

The **Employee Data Analysis Project** is a SQL-based data analysis project designed to extract meaningful business insights from employee-related data.

The project focuses on analyzing employee demographics, departmental distribution, salary structures, performance evaluations, leave records, and employee-manager relationships.

Using MySQL queries, this project helps understand workforce distribution, compensation patterns, employee performance, and organizational structure.

## 🎯 Project Objectives

- Analyze employee distribution across different departments.
- Identify departments with the highest number of employees.
- Calculate average, highest, and lowest salaries.
- Analyze employee performance scores.
- Identify employees with the highest leave records.
- Understand employee-manager relationships.
- Generate meaningful insights using SQL queries.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Query Language:** SQL
- **Tools:** MySQL Workbench
- **Version Control:** Git & GitHub

## 🗂️ Database Schema

The project consists of five relational tables:

| Table Name | Description |
|---|---|
| `employees` | Stores employee details, salary, designation, and department |
| `departments` | Stores department names, managers, and locations |
| `salaries` | Maintains historical salary records |
| `employee_performance` | Stores employee performance scores and review details |
| `employee_leave` | Maintains employee leave records |

### 🔗 Database Relationships

- One department can have multiple employees.
- One employee can have multiple salary records.
- One employee can have multiple performance reviews.
- One employee can have multiple leave records.
- Managers are also linked through employee records.

## 💡 SQL Concepts Implemented

This project demonstrates practical implementation of the following SQL concepts:

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate Functions (COUNT, SUM, AVG, MAX, MIN)
- Subqueries
- Self Join
- Date Functions (DATEDIFF, CURDATE)
- Primary Keys and Foreign Keys
- Aliases and LIMIT

## 📈 Business Questions Solved

The project contains 13 SQL queries divided into four major categories.

### 1️⃣ Employee Demographics & Department Overview

1. Find the total number of employees in each department.
2. Identify the department with the most employees.
3. Find employees who have worked for more than five years.
4. Identify the department with the highest average performance score.

### 2️⃣ Salary & Compensation Analysis

5. Calculate the average salary by department.
6. Find the highest and lowest salary in each department.
7. Identify employees earning more than their department's average salary.
8. Calculate total salary expenditure by department.

### 3️⃣ Employee Performance & Engagement

9. Find employees with a performance score of 5.
10. Calculate the average performance score by department.
11. Identify the employee who has taken the most leaves.
12. Find employees who have not taken any leaves.

### 4️⃣ Employee Management

13. Display employees along with their respective managers' names.

## 📂 Project Structure

```text
Employee-Data-Analysis-SQL/
│
├── README.md
│
├── schema_and_data.sql
│
└── query_analysis.sql
```

**File Description:**

- `schema_and_data.sql` – Creates the database tables, relationships, and sample records.
- `query_analysis.sql` – Contains all 13 SQL queries used for employee data analysis.
- `README.md` – Provides project documentation and execution instructions.

## ⚙️ How to Run the Project

### Step 1: Install MySQL

Install MySQL Server and MySQL Workbench.

### Step 2: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/Employee-Data-Analysis-SQL.git
```

### Step 3: Open MySQL Workbench

Connect to your local MySQL server.

### Step 4: Create Database and Insert Data

Open and execute:

```text
schema_and_data.sql
```

This script creates the required tables and inserts sample data.

### Step 5: Execute SQL Queries

Open:

```text
query_analysis.sql
```

Execute the queries to perform employee data analysis.

## 📚 Key Learnings

Through this project, I gained practical experience in:

- Designing relational database structures.
- Writing SQL queries to solve business problems.
- Joining multiple tables to retrieve meaningful information.
- Using aggregate functions for data analysis.
- Applying subqueries to solve complex analytical questions.
- Understanding employee data and generating business-oriented insights.

## 🚀 Future Improvements

- Increase the dataset to analyze larger employee records.
- Implement advanced SQL concepts such as CTEs and Window Functions.
- Add more complex analytical queries.
- Create a dashboard to visualize employee data and business insights.

## 👨‍💻 Author

**Arnav Raj**

Computer Science & Engineering (AIML)

GitHub: [Visit My GitHub](https://github.com/arnav7850)

LinkedIn: [Connect with Me](https://www.linkedin.com/in/arnav-raj-32156a299/)

---

⭐ If you find this project useful, feel free to explore the repository!