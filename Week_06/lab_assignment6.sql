--VIEW
--IMPORTANT:  DO NOT USE CROSS-JOIN IN YOUR SOLUTIONS 
--Example of Cross JOIN:  SELECT E.empNo, E.lastName, D.deptName 
--FROM emp E, dept d 
--WHERE E.workDept= D.deptNO 

--SQL SCRIPT 1:   Create a view that counts the number of hires for each month.  Sort the list by year then 
--by month with its number of hires.

CREATE VIEW Monthly_Hires_View AS
SELECT 
      YEAR(hireDate) AS "Hire Year",
      MONTH(hireDate) AS "Hire Month",
      COUNT(*) AS "Number of Hires"
FROM  
      employee 
GROUP BY 
      YEAR(hireDate), 
      MONTH(hireDate); 
SELECT * FROM Monthly_Hires_View 
ORDER BY  
      "Hire Year" ASC, 
      "Hire Month" ASC;

--SQL SCRIPT 2: Formulate a view that counts that number of sales transactions a customer has entered.  
--You must display the customer number, customer name, and the total number of sales transactions.  
--Sort the list from highest to lowest count. 
