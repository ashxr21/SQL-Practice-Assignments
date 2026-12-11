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


