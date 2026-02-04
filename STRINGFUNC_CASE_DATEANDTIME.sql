USE COMPANY_2;
SHOW TABLES;
SELECT * FROM EMPLOYEES;

-- Part 1: String & Case Functions
-- The Username Creator: Generate a username for each employee.
-- The username should be the first 2 letters of their name in lowercase, 
-- followed by their age, followed by the last 2 letters of their department in uppercase.
-- (e.g., 'PRIYA', 28, 'IT' becomes pr28IT).

SELECT CONCAT(LOWER(SUBSTRING(NAME,1,2)),AGE,UPPER(RIGHT(DEPARTMENT,2))) AS USERNAME
FROM EMPLOYEES;

/*  2. Salary Appraisal Labels: Display the employee name, salary,
 and a new column called Appraisal_Status.
If salary is > 90,000, label it 'Executive'.
If salary is between 50,000 and 90,000, label it 'Senior'.
Otherwise, label it 'Junior'.*/

SELECT SALARY,
      CASE
          WHEN SALARY>90000 THEN "EXCLUSIVE"
          WHEN SALARY BETWEEN 50000 AND 90000 THEN "EXCECUTIVE"
          ELSE "JUNIOR"
	  END AS Appraisal_Status
    FROM EMPLOYEES;


-- 3.Data Masking: Display the employee names (first 2 and last 2 characters),
-- but replace the middle part of the name with '###'. (e.g., 'PRIYA' becomes 'PR###YA').
SELECT CONCAT(LEFT(NAME,2),"###",RIGHT(NAME,2)) AS EMP_NAMES
FROM EMPLOYEES;

-- 4.Department Nicknames: Use a Simple CASE statement to display the department names as follows:
-- 'IT' as 'Tech', 'FINANCE' as 'Accounts', 'HR' as 'People', and all others as 'General'.
SELECT DEPARTMENT, 
      CASE DEPARTMENT
          WHEN "IT" THEN "TECH"
          WHEN "FINANCE" THEN "ACCOUNTS"
          WHEN "HR" THEN "PEOPLE"
          ELSE "GENERAL"
	   END AS DEPT_NICKNAMES
FROM EMPLOYEES;


-- 5.Email Validation: Find all employees whose names contain the letter 'A'.
-- For these employees, display their name and the position of the first 'A'.
SELECT NAME,instr(NAME,"A") AS A_POSITION 
FROM employees;


-- Part 2: Aggregate Functions (Data Insights)
-- Departmental Budgeting: Find the total salary and average salary for each department.
-- Only show departments where the average salary is greater than 55,000.

SELECT DEPARTMENT,SUM(SALARY) AS TOTAL_SALARY,AVG(SALARY) AS AVERAGE_SALARY
FROM EMPLOYEES
GROUP BY DEPARTMENT
HAVING AVG(SALARY)>55000;

-- 7.The Seniority Gap: Calculate the difference between the maximum and minimum age 
-- in the company. Label the result as Age_Spread.
SELECT MAX(AGE)-MIN(AGE) AS AGE_SPREAD
FROM EMPLOYEES;

-- 8.Conditional Counting: Count how many employees 
-- belong to the 'IT' department and earn more than 45,000.
SELECT DEPARTMENT,COUNT(NAME)FROM EMPLOYEES
WHERE DEPARTMENT ="IT" AND SALARY>45000
GROUP BY DEPARTMENT;

-- 9.Salary Rounding: Find the average salary of the entire company and 
-- round it to the nearest whole number.
 SELECT ROUND(AVG(SALARY)) AS ROUNDED_SALARY 
 FROM EMPLOYEES;
 
 -- 10. High-Earner Audit: Find the maximum salary in each department,
 -- but exclude any employee whose name starts with 'S'.
 SELECT DEPARTMENT,MAX(SALARY)
 FROM EMPLOYEES
 WHERE NAME NOT LIKE "S%"
 group by DEPARTMENT;
 
 
 -- Part 3: Date & Time Functions (Tenure & Planning)

-- 1.Probation Period: For each employee, display their name and the
-- date exactly 90 days after they joined. Label this Probation_End.

SELECT NAME,ADDDATE(DATE_OF_JOINING,90)
FROM EMPLOYEES;

-- 2.Experience in Years: Calculate the total number of years each employee
--  has been with the company (Today's Date - Joining Date).

SELECT timestampdiff(YEAR,DATE_OF_JOINING,CURDATE()) AS EXPERIENCE
FROM EMPLOYEES;

-- 3.Weekend Hires: Identify if any employees joined the
-- company on a 'Saturday' or 'Sunday'. Display their names and the day name.
SELECT NAME,DAYNAME(DATE_OF_JOINING) AS DAY_NAME FROM EMPLOYEES
WHERE DAYNAME(DATE_OF_JOINING)="SATURDAY" OR DAYNAME(DATE_OF_JOINING)="SUNDAY";

-- 4.Retirement Planning: Assuming retirement age is 60, 
-- calculate how many years each employee has left until retirement. (60 - Current Age).

SELECT NAME,60-AGE AS YEARS_LEFT 
FROM EMPLOYEES;

-- 5.Joining Summary: Display the name of the employee and the month name they joined
-- (e.g., 'January'), and sort the list by the month they joined (from January to December).
SELECT NAME,monthname((DATE_OF_JOINING)) FROM EMPLOYEES
ORDER BY MONTH(DATE_OF_JOINING);





















