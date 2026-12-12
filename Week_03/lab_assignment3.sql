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


