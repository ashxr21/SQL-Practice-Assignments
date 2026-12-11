--SQL Script 1: Provide a query to retrieve the employee number, last name, first name, and 
--middle initial for all employees who don't have a middle initial.

SELECT 
      empNo AS 'Employee Number',
      lastName AS 'Last Name', 
      firstName AS 'First Name', 
      midInit AS 'Middle Initial'
FROM 
      emp;

--SQL Script 2:  Create a query to display the birthdate of each employee along with a single 
--column, aliased as 'EMP_NAME', that combines their last and first names in the format 'Last 
--Name, First Name'. The results should be sorted alphabetically by last name. 

SELECT 
      birthDate AS 'Birth Date', 
      lastName || ', ' || firstName AS EMP_NAME
FROM 
      employee
ORDER BY 
      lastName ASC

--SQL Script 3: Write a query to list the employee number, last name, and hire date for all 
--employees hired after the year 2000. Sort the results alphabetically by last name.

SELECT 
      empNo AS 'Employee Number',
      lastName AS 'Last Name',
      hireDate AS 'Hire Date'
WHERE 
      hireDate > '2000-12-31'
ORDER BY 
      lastName ASC;


--SQL Script 4: Write a query to show the workdept, employee's full name (lastName, first 
--name), and salary of those earning between 50,000 and 60,000. Ensure the results are 
--organized first by workdept and then by last name. Use VARCHAR_FORMAT for the salary.

SELECT 
      workDept AS 'Work Department', 
      lastName || ',' || firstName AS 'Employee Name', 
      VARCHAR_FORMAT(salary,'999,999.99') AS "Salary"
FROM 
      emp
WHERE 
    salary BETWEEN 50000 AND 60000
ORDER BY 
    workDept ASC, lastName ASC;

--SQL Script 5: Write a SQL query to list workdept, employee number, full name (formatted as 
--'First Name Last Name'), and current salary. Additionally, calculate and display the projected 
--salary after a 5% increase, labeled as 'Projected Salary'. Include only employees earning 
--between 40,000 and 50,000, and sort the output by last name in ascending order. Use 
--VARCHAR_FORMAT for the salary and projected salary.

SELECT
      workDept AS 'Work Department',
      empNo AS 'Employee Number',
      firstName || ',' || lastName AS 'Full Name',
      VARCHAR_FORMAT(salary,'999,999.99') AS 'Current Salary'
      VARCHAR_FORMAT(salary * 1.05, '999,999.99') AS 'Projected Salary'
FROM 
      emp
WHERE
      salary BETWEEN 40000 AND 50000
ORDER BY
      lastName ASC;



