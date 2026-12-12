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

