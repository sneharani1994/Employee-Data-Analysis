# 📊 SQL Practice Repository – 100 Questions Using MySQL

## 📌 Repository Overview

This repository contains 100 SQL practice questions and solutions based on employee-related data using MySQL.

The purpose of this repository is to strengthen SQL fundamentals and develop practical problem-solving skills through real-world, employee-related database scenarios.

The questions cover employee demographics, departmental distribution, salary analysis, performance evaluations, leave records, and employee-manager relationships.

## 🎯 Learning Objectives

- Practice writing SQL queries to retrieve and analyze data.
- Understand relationships between multiple database tables.
- Solve business-oriented SQL problems.
- Improve knowledge of aggregate functions and grouping.
- Practice joins and subqueries.
- Develop logical thinking and SQL problem-solving skills.

## 🛠️ Technologies Used

- **Database:** MySQL
- **Query Language:** SQL
- **Database Tool:** MySQL Workbench
- **Version Control:** Git and GitHub

## 🗂️ Database Schema

The repository uses five relational tables:

| Table Name | Description |
|---|---|
| employees | Stores employee details, salary, designation, and department |
| departments | Stores department names, managers, and locations |
| salaries | Maintains historical salary records |
| employee_performance | Stores employee performance scores and review details |
| employee_leave | Maintains employee leave records |

## 🔗 Database Relationships

- One department can have multiple employees.
- One employee can have multiple salary records.
- One employee can have multiple performance reviews.
- One employee can have multiple leave records.
- Managers are also linked through employee records.

## 💡 SQL Concepts Practiced

This repository covers the following SQL concepts:

- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- SELF JOIN
- Aggregate Functions (COUNT, SUM, AVG, MAX, MIN)
- Subqueries
- Date Functions (DATEDIFF, CURDATE)
- Primary Keys and Foreign Keys
- Aliases
- LIMIT

## 📚 Practice Questions – 100 SQL Queries

The repository contains 100 SQL practice questions with their corresponding solutions.

The questions are based on different employee data analysis scenarios, including:

### 1. Employee Demographics & Department Analysis
Practice queries related to employee details, department distribution, and employee experience.

### 2. Salary & Compensation Analysis
Practice calculating average salaries, identifying salary differences, and analyzing departmental salary expenditure.

### 3. Employee Performance Analysis
Analyze employee performance scores, performance reviews, and departmental performance.

### 4. Employee Leave Analysis
Practice queries related to employee leave records, leave counts, and employees who have not taken leave.

### 5. Employee & Manager Relationships
Practice self joins and queries involving employee-manager relationships.

### 6. Advanced SQL Practice
Solve problems using joins, aggregate functions, subqueries, and other SQL concepts.

## 📂 Repository Structure

```text
SQL-Practice/
│
├── README.md
│
├── schema_and_data.sql
│
└── query_analysis.sql
```

### File Description

- **schema_and_data.sql** – Contains database creation, table structures, relationships, and sample records.
- **query_analysis.sql** – Contains 100 SQL practice questions and their corresponding solutions.
- **README.md** – Provides repository documentation and execution instructions.

## ⚙️ How to Run

### Step 1: Install MySQL

Install MySQL Server and MySQL Workbench.

### Step 2: Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/YOUR_REPOSITORY_NAME.git
```

### Step 3: Open MySQL Workbench

Connect to your local MySQL Server.

### Step 4: Create Database and Insert Data

Open and execute:

```sql
schema_and_data.sql
```

This script creates the database tables and inserts sample records.

### Step 5: Execute SQL Practice Queries

Open:

```sql
query_analysis.sql
```

Execute the queries to practice SQL concepts and analyze employee-related data.

## 📈 Learning Outcomes

Through this SQL practice repository, I aim to:

- Strengthen my SQL fundamentals.
- Improve query-writing and problem-solving skills.
- Understand relational database concepts.
- Gain practical experience with joins and subqueries.
- Learn to solve business-oriented database problems.
- Build confidence in writing SQL queries for technical assessments and interviews.

## 🚀 Future Improvements

- Add more SQL practice questions.
- Practice Common Table Expressions (CTEs).
- Explore Window Functions.
- Work with larger datasets.
- Practice more complex SQL interview questions.

## 👩‍💻 Author

**Sneha Rani**

Computer Science & Engineering (AIML)

- GitHub: [Visit My GitHub](https://github.com/sneharani1994)
- LinkedIn: [Connect with Me](www.linkedin.com/in/sneha-rani-433676370)

---

⭐ If you find this repository useful, feel free to explore the SQL practice questions and solutions!
