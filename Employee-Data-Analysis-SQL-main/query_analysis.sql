
-- 1. Total Number of Employees in Each Department
SELECT 
    department_name,
    COUNT(emp_id) AS 'Total Employee Cnt per Department'
FROM
    employees
        INNER JOIN
    departments ON employees.department_id = departments.dep_id
GROUP BY department_name;

-- 2. Department with the Most Employees
SELECT 
    d.department_name,
    COUNT(e.emp_id) AS Employees_cnt
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
HAVING COUNT(e.emp_id) = (
    SELECT MAX(emp_count)
    FROM (
        SELECT COUNT(*) AS emp_count
        FROM employees
        GROUP BY department_id
    ) AS dept_counts
);
    
-- 3. Employees Who Have Worked for More Than 5 Years
SELECT 
    emp_id,
    first_name,
    last_name,
    joining_date,
    ROUND(DATEDIFF(CURDATE(), joining_date) / 365,
            0) AS Years_Of_Service
FROM
    employees
WHERE
     joining_date < DATE_SUB(CURDATE(), INTERVAL 5 YEAR)
ORDER BY Years_Of_Service DESC;
    
-- 4. Department with the Highest Average Performance Score
SELECT 
    d.department_name,
    ROUND(AVG(ep.performance_score), 1) AS Avg_Performance
FROM
    departments d
        INNER JOIN
    employees e ON d.dep_id = e.department_id
        INNER JOIN
    employee_performance ep ON e.emp_id = ep.employee_id
GROUP BY d.department_name
ORDER BY Avg_Performance DESC
LIMIT 1;
    

# Salary & Compensation:
-- 5. Average Salary by Department
SELECT 
    department_name, ROUND(AVG(salary), 2) AS 'Avg Salary'
FROM
    departments
        INNER JOIN
    employees ON employees.department_id = departments.dep_id
GROUP BY department_name
ORDER BY department_name;

-- 6. Highest and Lowest Salary in Each Department
SELECT 
    department_name,
    MAX(salary) AS 'Highest Salary',
    MIN(salary) AS 'Lowest Salary'
FROM
    employees
        INNER JOIN
    departments ON employees.department_id = departments.dep_id
GROUP BY department_name;

-- 7. Employees with Salary Greater than the Department Average
SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.department_name
FROM
    employees e
        INNER JOIN
    departments d ON e.department_id = d.dep_id
WHERE
    e.salary > (SELECT 
            AVG(salary)
        FROM
            employees
        WHERE
            e.department_id = d.dep_id
            );
            
-- 8. Total Salary Expenditure by Department
SELECT 
    d.department_name, SUM(e.salary) AS Total_salary
FROM
    departments d
        INNER JOIN
    employees e ON d.dep_id = e.department_id
GROUP BY d.department_name
ORDER BY Total_salary DESC;


# Employee Performance & Engagement:

-- 9. Employees with a Performance Score of 5
SELECT 
    e.emp_id, e.first_name, e.last_name, ep.Performance_Score
FROM
    employees e
        JOIN
    employee_Performance ep ON e.emp_id = ep.employee_ID
WHERE
    ep.Performance_Score = 5;
    
-- 10. Average Performance Score by Department
SELECT 
    d.department_name,
    ROUND(AVG(ep.performance_score), 1) AS avg_performance_score
FROM
    departments d
        INNER JOIN
    employees e ON d.dep_id = e.department_id
        INNER JOIN
    employee_performance ep ON e.emp_id = ep.employee_id
GROUP BY d.department_name
ORDER BY avg_performance_score DESC;
    
-- 11. Employees with the Most Leaves Taken
SELECT 
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(el.leave_id) AS Total_Leaves
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(el.leave_id) = (
    SELECT MAX(leave_count)
    FROM (
        SELECT COUNT(*) AS leave_count
        FROM employee_leave
        GROUP BY employee_id
    ) AS leave_counts
);
-- 12. Employees with No Leaves Taken
SELECT 
    e.emp_id, e.first_name, e.last_name
FROM
    employees e
        LEFT JOIN
    employee_leave el ON e.emp_id = el.employee_id
WHERE
    el.employee_id IS NULL;


# Employee Management:
-- 13. List of Employees with Their Manager's Name
SELECT 
    e.emp_id,
    e.first_name AS employee_first_name,
    e.last_name AS employee_last_name,
    m.first_name AS manager_first_name,
    m.last_name AS manager_last_name
FROM
    departments d
        INNER JOIN
    employees e ON d.dep_id = e.department_id
        LEFT JOIN
    employees m ON d.manager_id = m.emp_id;


-- 14. Find the Second Highest Salary in the Company
SELECT
    MAX(salary) AS Second_Highest_Salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);


-- 15. Find the Third Highest Salary in the Company
SELECT DISTINCT
    salary AS Third_Highest_Salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- 16. Find Employees Earning More Than the Overall Average Salary
SELECT
    emp_id,
    first_name,
    last_name,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


-- 17. Find the Highest-Paid Employee in Each Department
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.department_name,
    e.salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- 18. Find Departments Having More Than 2 Employees
SELECT
    d.department_name,
    COUNT(e.emp_id) AS Total_Employees
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
HAVING COUNT(e.emp_id) > 2;


-- 19. Find Employees Who Joined in the Same Year
SELECT
    e1.emp_id,
    e1.first_name,
    e1.last_name,
    e1.joining_date,
    YEAR(e1.joining_date) AS Joining_Year,
    e2.first_name AS Other_Employee,
    e2.last_name AS Other_Employee_Last_Name
FROM employees e1
INNER JOIN employees e2
    ON YEAR(e1.joining_date) = YEAR(e2.joining_date)
    AND e1.emp_id < e2.emp_id;


-- 20. Find the Most Recently Joined Employee
SELECT
    emp_id,
    first_name,
    last_name,
    joining_date
FROM employees
WHERE joining_date = (
    SELECT MAX(joining_date)
    FROM employees
);


-- 21. Find Employees Whose Departments Do Not Have an Assigned Manager
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
WHERE d.manager_id IS NULL;


-- 22. Find Employees Who Earn the Same Salary
SELECT
    e1.emp_id,
    e1.first_name,
    e1.last_name,
    e1.salary,
    e2.emp_id AS Other_Employee_ID,
    e2.first_name AS Other_Employee_First_Name,
    e2.last_name AS Other_Employee_Last_Name
FROM employees e1
INNER JOIN employees e2
    ON e1.salary = e2.salary
    AND e1.emp_id < e2.emp_id;


-- 23. Find the Department with the Lowest Average Salary
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS Average_Salary
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
ORDER BY Average_Salary ASC
LIMIT 1;


-- 24. Find Employees Earning More Than the Company Average but Less Than Their Department's Highest Salary
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.department_name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
WHERE e.salary > (
    SELECT AVG(salary)
    FROM employees
)
AND e.salary < (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);


-- 25. Find the Total Number of Performance Reviews for Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(ep.performance_id) AS Total_Reviews
FROM employees e
LEFT JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
ORDER BY Total_Reviews DESC;


-- 26. Find Employees Whose Average Performance Score Is Greater Than 4
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    ROUND(AVG(ep.performance_score), 2) AS Average_Score
FROM employees e
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING AVG(ep.performance_score) > 4;


-- 27. Find Departments That Have No Employees
SELECT
    d.dep_id,
    d.department_name
FROM departments d
LEFT JOIN employees e
    ON d.dep_id = e.department_id
WHERE e.emp_id IS NULL;


-- 28. Find Employees Who Have Never Received a Performance Review
SELECT
    e.emp_id,
    e.first_name,
    e.last_name
FROM employees e
LEFT JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE ep.employee_id IS NULL;


-- 29. Find the Total Number of Leave Days Taken by Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COALESCE(
        SUM(DATEDIFF(el.end_date, el.start_date) + 1),
        0
    ) AS Total_Leave_Days
FROM employees e
LEFT JOIN employee_leave el
    ON e.emp_id = el.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
ORDER BY Total_Leave_Days DESC;



-- 30. Find the Highest Salary and Average Salary in Each Department
SELECT
    d.department_name,
    MAX(e.salary) AS Highest_Salary,
    ROUND(AVG(e.salary), 2) AS Average_Salary
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
ORDER BY Highest_Salary DESC;

# Additional Employee Data Analysis Questions (31–100)

-- 31. Calculate the Age of Each Employee
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS Employee_Age
FROM employees
ORDER BY Employee_Age DESC;


-- 32. Find Employees Born Before 1990
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth
FROM employees
WHERE date_of_birth < '1990-01-01';


-- 33. Find the Youngest Employee
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth
FROM employees
WHERE date_of_birth = (
    SELECT MAX(date_of_birth)
    FROM employees
);


-- 34. Find the Oldest Employee
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth
FROM employees
WHERE date_of_birth = (
    SELECT MIN(date_of_birth)
    FROM employees
);


-- 35. Count Male and Female Employees
SELECT
    gender,
    COUNT(emp_id) AS Total_Employees
FROM employees
GROUP BY gender;


-- 36. Calculate Average Salary Based on Gender
SELECT
    gender,
    ROUND(AVG(salary), 2) AS Average_Salary
FROM employees
GROUP BY gender;


-- 37. Find the Number of Employees in Each Work Location
SELECT
    location,
    COUNT(emp_id) AS Total_Employees
FROM employees
GROUP BY location
ORDER BY Total_Employees DESC;


-- 38. Find Employees Working in a Different Location from Their Department
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.location AS Employee_Location,
    d.location AS Department_Location
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
WHERE e.location <> d.location;


-- 39. Count Employees According to Their Job Titles
SELECT
    job_title,
    COUNT(emp_id) AS Total_Employees
FROM employees
GROUP BY job_title
ORDER BY Total_Employees DESC;


-- 40. Find the Highest Salary for Each Job Title
SELECT
    job_title,
    MAX(salary) AS Highest_Salary
FROM employees
GROUP BY job_title
ORDER BY Highest_Salary DESC;


-- 41. Find the Salary Difference Between Highest and Lowest Paid Employees for Each Job Title
SELECT
    job_title,
    MAX(salary) - MIN(salary) AS Salary_Difference
FROM employees
GROUP BY job_title;


-- 42. Count Employees According to Their Birth Month
SELECT
    MONTHNAME(date_of_birth) AS Birth_Month,
    COUNT(emp_id) AS Total_Employees
FROM employees
GROUP BY MONTH(date_of_birth), MONTHNAME(date_of_birth)
ORDER BY MONTH(date_of_birth);


-- 43. Find Employees Whose Birthday Falls in the Current Month
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth
FROM employees
WHERE MONTH(date_of_birth) = MONTH(CURDATE());


-- 44. Calculate the Average Age of Employees in Each Department
SELECT
    d.department_name,
    ROUND(AVG(TIMESTAMPDIFF(YEAR, e.date_of_birth, CURDATE())), 1) AS Average_Age
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name;


-- 45. Find Employees Older Than the Average Age of the Company
SELECT
    emp_id,
    first_name,
    last_name,
    date_of_birth,
    TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS Employee_Age
FROM employees
WHERE TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) > (
    SELECT AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()))
    FROM employees
);


-- 46. Count the Number of Employees Hired in Each Year
SELECT
    YEAR(joining_date) AS Joining_Year,
    COUNT(emp_id) AS Total_Hires
FROM employees
GROUP BY YEAR(joining_date)
ORDER BY Joining_Year;


-- 47. Find Employees Who Joined Before Their Department Manager
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.joining_date,
    m.first_name AS Manager_First_Name,
    m.last_name AS Manager_Last_Name,
    m.joining_date AS Manager_Joining_Date
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
INNER JOIN employees m
    ON d.manager_id = m.emp_id
WHERE e.joining_date < m.joining_date;


-- 48. Find Employees Who Have Not Been Assigned to Any Department
SELECT
    emp_id,
    first_name,
    last_name,
    job_title
FROM employees
WHERE department_id IS NULL;


-- 49. Find Employees Who Joined in the Last 10 Years
SELECT
    emp_id,
    first_name,
    last_name,
    joining_date
FROM employees
WHERE joining_date >= DATE_SUB(CURDATE(), INTERVAL 10 YEAR);


-- 50. Find the Number of Employees Hired in Each Month
SELECT
    MONTHNAME(joining_date) AS Joining_Month,
    COUNT(emp_id) AS Total_Hires
FROM employees
GROUP BY MONTH(joining_date), MONTHNAME(joining_date)
ORDER BY MONTH(joining_date);


-- 51. Find Departments Along With Their Total Number of Employees, Including Departments with Zero Employees
SELECT
    d.department_name,
    COUNT(e.emp_id) AS Total_Employees
FROM departments d
LEFT JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
ORDER BY Total_Employees DESC;


-- 52. Find Employees Whose Salary Is Greater Than Their Department Manager's Salary
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary AS Employee_Salary,
    m.first_name AS Manager_First_Name,
    m.last_name AS Manager_Last_Name,
    m.salary AS Manager_Salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
INNER JOIN employees m
    ON d.manager_id = m.emp_id
WHERE e.salary > m.salary;


-- 53. Count the Number of Salary Records for Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(s.salary_id) AS Total_Salary_Records
FROM employees e
LEFT JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
ORDER BY Total_Salary_Records DESC;


-- 54. Find Employees Who Have More Than One Salary Record
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(s.salary_id) AS Total_Salary_Records
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(s.salary_id) > 1;


-- 55. Find the Latest Recorded Salary of Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    s.salary,
    s.effective_date
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
WHERE s.effective_date = (
    SELECT MAX(s2.effective_date)
    FROM salaries s2
    WHERE s2.employee_id = e.emp_id
);


-- 56. Find the Earliest Recorded Salary of Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    s.salary,
    s.effective_date
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
WHERE s.effective_date = (
    SELECT MIN(s2.effective_date)
    FROM salaries s2
    WHERE s2.employee_id = e.emp_id
);


-- 57. Calculate the Salary Difference Between the Earliest and Latest Salary Records of Each Employee

SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    (
        SELECT s.salary
        FROM salaries s
        WHERE s.employee_id = e.emp_id
        ORDER BY s.effective_date DESC, s.salary_id DESC
        LIMIT 1
    ) AS Latest_Salary,
    (
        SELECT s.salary
        FROM salaries s
        WHERE s.employee_id = e.emp_id
        ORDER BY s.effective_date ASC, s.salary_id ASC
        LIMIT 1
    ) AS Earliest_Salary,
    (
        SELECT s.salary
        FROM salaries s
        WHERE s.employee_id = e.emp_id
        ORDER BY s.effective_date DESC, s.salary_id DESC
        LIMIT 1
    ) - (
        SELECT s.salary
        FROM salaries s
        WHERE s.employee_id = e.emp_id
        ORDER BY s.effective_date ASC, s.salary_id ASC
        LIMIT 1
    ) AS Salary_Difference
FROM employees e
WHERE EXISTS (
    SELECT 1
    FROM salaries s
    WHERE s.employee_id = e.emp_id
);


-- 58. Find Employees Whose Latest Recorded Salary Is Greater Than Their Earliest Recorded Salary
SELECT
    e.emp_id,
    e.first_name,
    e.last_name
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING
    MAX(CASE
        WHEN s.effective_date = (
            SELECT MAX(s2.effective_date)
            FROM salaries s2
            WHERE s2.employee_id = e.emp_id
        )
        THEN s.salary
    END)
    >
    MIN(CASE
        WHEN s.effective_date = (
            SELECT MIN(s2.effective_date)
            FROM salaries s2
            WHERE s2.employee_id = e.emp_id
        )
        THEN s.salary
    END);


-- 59. Find Employees Whose Latest Historical Salary Matches Their Current Salary
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary AS Current_Salary,
    s.salary AS Latest_Recorded_Salary
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
WHERE s.effective_date = (
    SELECT MAX(s2.effective_date)
    FROM salaries s2
    WHERE s2.employee_id = e.emp_id
)
AND e.salary = s.salary;


-- 60. Find Employees Whose Latest Historical Salary Does Not Match Their Current Salary
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary AS Current_Salary,
    s.salary AS Latest_Recorded_Salary
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
WHERE s.effective_date = (
    SELECT MAX(s2.effective_date)
    FROM salaries s2
    WHERE s2.employee_id = e.emp_id
)
AND e.salary <> s.salary;


-- 61. Find Employees Who Do Not Have Any Salary History Records
SELECT
    e.emp_id,
    e.first_name,
    e.last_name
FROM employees e
LEFT JOIN salaries s
    ON e.emp_id = s.employee_id
WHERE s.salary_id IS NULL;


-- 62. Find the Highest Historical Salary of Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    MAX(s.salary) AS Highest_Historical_Salary
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name;


-- 63. Find the Lowest Historical Salary of Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    MIN(s.salary) AS Lowest_Historical_Salary
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name;


-- 64. Calculate the Average Historical Salary of Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    ROUND(AVG(s.salary), 2) AS Average_Historical_Salary
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name;


-- 65. Count Salary Records Added in Each Year
SELECT
    YEAR(effective_date) AS Effective_Year,
    COUNT(salary_id) AS Total_Salary_Records
FROM salaries
GROUP BY YEAR(effective_date)
ORDER BY Effective_Year;


-- 66. Calculate the Total Number of Historical Salary Records in Each Department
SELECT
    d.department_name,
    COUNT(s.salary_id) AS Total_Salary_Records
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY d.dep_id, d.department_name;


-- 67. Find the Employee with the Most Salary History Records
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(s.salary_id) AS Total_Salary_Records
FROM employees e
INNER JOIN salaries s
    ON e.emp_id = s.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(s.salary_id) = (
    SELECT MAX(record_count)
    FROM (
        SELECT COUNT(*) AS record_count
        FROM salaries
        GROUP BY employee_id
    ) AS salary_counts
);



-- 68. Find the Number of Performance Reviews Conducted by Each Manager
SELECT
    m.emp_id AS Manager_ID,
    m.first_name,
    m.last_name,
    COUNT(ep.performance_id) AS Total_Reviews
FROM employees m
INNER JOIN employee_performance ep
    ON m.emp_id = ep.manager_id
GROUP BY m.emp_id, m.first_name, m.last_name
ORDER BY Total_Reviews DESC;


-- 69. Calculate the Average Performance Score Given by Each Manager
SELECT
    m.emp_id AS Manager_ID,
    m.first_name,
    m.last_name,
    ROUND(AVG(ep.performance_score), 2) AS Average_Score
FROM employees m
INNER JOIN employee_performance ep
    ON m.emp_id = ep.manager_id
GROUP BY m.emp_id, m.first_name, m.last_name;


-- 70. Count the Number of Performance Reviews with a Score of 1
SELECT
    COUNT(performance_id) AS Total_Score_1_Reviews
FROM employee_performance
WHERE performance_score = 1;


-- 71. Count the Number of Performance Reviews with a Score of 2
SELECT
    COUNT(performance_id) AS Total_Score_2_Reviews
FROM employee_performance
WHERE performance_score = 2;


-- 72. Count the Number of Performance Reviews with a Score of 3
SELECT
    COUNT(performance_id) AS Total_Score_3_Reviews
FROM employee_performance
WHERE performance_score = 3;


-- 73. Count the Number of Performance Reviews with a Score of 4
SELECT
    COUNT(performance_id) AS Total_Score_4_Reviews
FROM employee_performance
WHERE performance_score = 4;


-- 74. Count the Number of Performance Reviews with a Score of 5
SELECT
    COUNT(performance_id) AS Total_Score_5_Reviews
FROM employee_performance
WHERE performance_score = 5;


-- 75. Find the Number of Performance Reviews Conducted in Each Year
SELECT
    YEAR(review_date) AS Review_Year,
    COUNT(performance_id) AS Total_Reviews
FROM employee_performance
GROUP BY YEAR(review_date)
ORDER BY Review_Year;


-- 76. Find Employees Who Have Received More Than One Performance Review
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(ep.performance_id) AS Total_Reviews
FROM employees e
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(ep.performance_id) > 1;


-- 77. Find Employees Who Received a Performance Score Below 3
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    ep.performance_score,
    ep.review_date
FROM employees e
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE ep.performance_score < 3;


-- 78. Find the Highest Individual Performance Score in Each Department
SELECT
    d.department_name,
    MAX(ep.performance_score) AS Highest_Performance_Score
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
GROUP BY d.dep_id, d.department_name;


-- 79. Find Employees Whose Performance Score Is Equal to Their Department's Average Performance Score
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.department_name,
    ep.performance_score
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE ep.performance_score = (
    SELECT AVG(ep2.performance_score)
    FROM employees e2
    INNER JOIN employee_performance ep2
        ON e2.emp_id = ep2.employee_id
    WHERE e2.department_id = e.department_id
);



-- 80. Count the Number of Leave Records for Each Leave Type
SELECT
    leave_type,
    COUNT(leave_id) AS Total_Leave_Records
FROM employee_leave
GROUP BY leave_type
ORDER BY Total_Leave_Records DESC;


-- 81. Calculate Total Leave Days for Each Leave Type
SELECT
    leave_type,
    SUM(DATEDIFF(end_date, start_date) + 1) AS Total_Leave_Days
FROM employee_leave
GROUP BY leave_type;


-- 82. Calculate the Average Duration of Each Leave Type
SELECT
    leave_type,
    ROUND(AVG(DATEDIFF(end_date, start_date) + 1), 2) AS Average_Leave_Days
FROM employee_leave
GROUP BY leave_type;


-- 83. Find the Longest Individual Leave Record
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.leave_type,
    el.start_date,
    el.end_date,
    DATEDIFF(el.end_date, el.start_date) + 1 AS Leave_Duration
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE DATEDIFF(el.end_date, el.start_date) = (
    SELECT MAX(DATEDIFF(end_date, start_date))
    FROM employee_leave
);


-- 84. Find the Shortest Individual Leave Record
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.leave_type,
    el.start_date,
    el.end_date,
    DATEDIFF(el.end_date, el.start_date) + 1 AS Leave_Duration
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE DATEDIFF(el.end_date, el.start_date) = (
    SELECT MIN(DATEDIFF(end_date, start_date))
    FROM employee_leave
);


-- 85. Count Leave Records Submitted in Each Year
SELECT
    YEAR(start_date) AS Leave_Year,
    COUNT(leave_id) AS Total_Leave_Records
FROM employee_leave
GROUP BY YEAR(start_date)
ORDER BY Leave_Year;


-- 86. Count Leave Records Starting in Each Month
SELECT
    MONTHNAME(start_date) AS Leave_Month,
    COUNT(leave_id) AS Total_Leave_Records
FROM employee_leave
GROUP BY MONTH(start_date), MONTHNAME(start_date)
ORDER BY MONTH(start_date);


-- 87. Find Employees Who Have Taken Vacation Leave
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.start_date,
    el.end_date
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE el.leave_type = 'Vacation';


-- 88. Find Employees Who Have Taken Sick Leave
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.start_date,
    el.end_date
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE el.leave_type = 'Sick Leave';


-- 89. Find Employees Who Have Taken More Than One Type of Leave
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    COUNT(DISTINCT el.leave_type) AS Different_Leave_Types
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
GROUP BY e.emp_id, e.first_name, e.last_name
HAVING COUNT(DISTINCT el.leave_type) > 1;


-- 90. Find Employees Who Have Taken an Individual Leave Longer Than 10 Days
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.leave_type,
    DATEDIFF(el.end_date, el.start_date) + 1 AS Leave_Duration
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE DATEDIFF(el.end_date, el.start_date) + 1 > 10;


-- 91. Find Employees Who Have Taken Leave in the Current Year
SELECT DISTINCT
    e.emp_id,
    e.first_name,
    e.last_name
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE YEAR(el.start_date) = YEAR(CURDATE());


-- 92. Find the Most Recent Leave Record for Each Employee
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    el.leave_type,
    el.start_date,
    el.end_date
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
WHERE el.start_date = (
    SELECT MAX(el2.start_date)
    FROM employee_leave el2
    WHERE el2.employee_id = e.emp_id
);


-- 93. Count the Total Leave Records in Each Department
SELECT
    d.department_name,
    COUNT(el.leave_id) AS Total_Leave_Records
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
GROUP BY d.dep_id, d.department_name;


-- 94. Calculate Total Leave Days According to Employee Gender
SELECT
    e.gender,
    SUM(DATEDIFF(el.end_date, el.start_date) + 1) AS Total_Leave_Days
FROM employees e
INNER JOIN employee_leave el
    ON e.emp_id = el.employee_id
GROUP BY e.gender;

-- 95. Find Employees Earning Above Their Department Average and Having a Performance Score of 4 or Higher
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary,
    ep.performance_score
FROM employees e
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
)
AND ep.performance_score >= 4;


-- 96. Find Employees Whose Performance Reviews Were Conducted by Their Department Manager
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    m.first_name AS Manager_First_Name,
    m.last_name AS Manager_Last_Name,
    ep.performance_score
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
INNER JOIN employees m
    ON ep.manager_id = m.emp_id
WHERE ep.manager_id = d.manager_id;


-- 97. Find Departments Where the Average Current Salary Is Greater Than the Average Historical Salary
SELECT
    d.department_name,
    ROUND(AVG(e.salary), 2) AS Average_Current_Salary,
    ROUND((
        SELECT AVG(s.salary)
        FROM employees e2
        INNER JOIN salaries s
            ON e2.emp_id = s.employee_id
        WHERE e2.department_id = d.dep_id
    ), 2) AS Average_Historical_Salary
FROM departments d
INNER JOIN employees e
    ON d.dep_id = e.department_id
GROUP BY d.dep_id, d.department_name
HAVING AVG(e.salary) > (
    SELECT AVG(s.salary)
    FROM employees e2
    INNER JOIN salaries s
        ON e2.emp_id = s.employee_id
    WHERE e2.department_id = d.dep_id
);


-- 98. Find Employees Whose Current Salary Is Higher Than Their Department Manager's Salary and Whose Performance Score Is 5
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    e.salary,
    ep.performance_score,
    m.first_name AS Manager_First_Name,
    m.last_name AS Manager_Last_Name
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.dep_id
INNER JOIN employees m
    ON d.manager_id = m.emp_id
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE e.salary > m.salary
AND ep.performance_score = 5;


-- 99. Find Employees Whose Performance Score Is Greater Than the Overall Average Performance Score
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    ep.performance_score
FROM employees e
INNER JOIN employee_performance ep
    ON e.emp_id = ep.employee_id
WHERE ep.performance_score > (
    SELECT AVG(performance_score)
    FROM employee_performance
);


-- 100. Generate an Employee Summary Showing Current Salary, Average Performance Score and Total Leave Days
SELECT
    e.emp_id,
    e.first_name,
    e.last_name,
    d.department_name,
    e.salary AS Current_Salary,
    COALESCE(p.Average_Performance_Score, 0) AS Average_Performance_Score,
    COALESCE(l.Total_Leave_Days, 0) AS Total_Leave_Days
FROM employees e
LEFT JOIN departments d
    ON e.department_id = d.dep_id
LEFT JOIN (
    SELECT
        employee_id,
        ROUND(AVG(performance_score), 2) AS Average_Performance_Score
    FROM employee_performance
    GROUP BY employee_id
) p
    ON e.emp_id = p.employee_id
LEFT JOIN (
    SELECT
        employee_id,
        SUM(DATEDIFF(end_date, start_date) + 1) AS Total_Leave_Days
    FROM employee_leave
    GROUP BY employee_id
) l
    ON e.emp_id = l.employee_id
ORDER BY e.emp_id;

    
