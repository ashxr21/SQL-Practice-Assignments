--Working with SELECT Statement--

--SQL Script 1: List employee number, last name, first name, middle initial  where middle initial 
--of employee's name  is null. 

SELECT
      empNo AS 'Employee Number',
      lastName AS 'Last Name',
      firstNme AS 'First Name'
      midInit AS 'Middle Initial'
FROM 
      emp
WHERE 
      midInit IS NULL;

--SQL Script 2:  List  lastname, first name and birthdate sorted by last name.  Concatenate last 
--name with comma-space and first name, respectively.  Use alias name "Name" as the column 
--name of the concatenated names. 

SELECT 
      lastName || ',' || firstNme AS 'Name',
      birthDate AS 'Birth Date'
FROM 
      emp
ORDER BY 
      lastName ASC;

--SQL Script 3: Display employee number, last name, first name, hire date of all employees 
--which were hired between 1990 and 2000.  Sort results  by hiredate 

SELECT
      empNo 'Employee Number',
      lastName AS 'Last Name',
      firstNme AS 'First Name',
      hireDate AS 'Hire Date',
FROM 
      emp
WHERE 
      hireDate BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY 
      hireDate DESC;

--SQL Script 4: Display work dept, last name, first name, salary sorted by work dept and last 
--name filtered with salary ranging from 30,000 and 50,000.  

SELECT 
      workDept AS 'Work Department',
      lastName AS 'Last Name',
      firstNme AS 'First Name',
      VARCHAR_FORMAT(salary, '$999,999.99') AS 'Salary'
FROM
      emp
WHERE 
      salary BETWEEN 30000 AND 50000
ORDER BY 
      workDept,
      lastName;      



