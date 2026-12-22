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

CREATE VIEW Customer_Sales_View AS 
SELECT
      C.custno AS "Customer Number",
      C.custname AS "Customer Name",
      COUNT(S.transNo) AS "Total Number of Sales Transactions"
FROM 
      customer C 
INNER JOIN 
      sales S ON C.custno = S.custno
GROUP BY
      C.custno,
      C.custname;

SELECT * FROM Customer_Sales_View 
ORDER BY "Total Number of Sales Transactions" DESC;

--SQL SCRIPT 3: What is the average salary of  each job position?  Exclude manager, vice president, and 
--president from the generated list.  Your view must display the job code, job description, and the average 
--salary of each job.  

CREATE VIEW Average_Job_Salary_View AS 
SELECT  
      J.jobCode AS "Job Code", 
      J.jobDesc AS "Job Description", 
      VARCHAR_FORMAT(AVG(JH.salary), '$999,999.99') AS "Job Salary"
FROM
      job J
INNER JOIN   
      jobHistory JH ON J.jobCode = JH.jobCode 
WHERE 
      j.jobDesc NOT IN ('Manager', 'Vice President', 'President') 
GROUP BY 
      J.jobCode, 
      J.jobDesc;

SELECT * FROM Average_Job_Salary_View;

--SQL SCRIPT 4: Design a view will determine products that have undergone price changes.  Sort the list 
--from highest to lowest count which also displays the product code and product description.  Exclude 
--products that have no price change. 

CREATE VIEW Product_Price_Changes_View AS 
SELECT 
      P.prodCode AS "Product Code", 
      P.description AS "Product Description", 
      COUNT(PH.unitPrice) AS "Price Change Count" 
FROM 
      product P
INNER JOIN
      priceHist PH ON P.prodCode = PH.prodCode 
GROUP BY
      P.prodCode,
      P.description
HAVING
      COUNT(PH.unitPrice) > 1;

SELECT * FROM Product_Price_Changes_View 
ORDER BY  
      "Price Change Count" DESC;

