--Columns and Groupings--

--SQL SCRIPT 1:  What is the summary count of customers paying cash-on-delivery, 30-day, and 
--45-day notice in California? Note:  CA is the code for California.

SELECT * FROM CUSTOMER;

SELECT payterm, COUNT(custno) AS 'Total Count'
FROM customer
WHERE address LIKE '% CA %'
GROUP BY payterm;

--SQL SCRIPT 2: How many current male and female does the company have? 
SELECT 
      gender, 
      COUNT(male) AS "Total"
FROM 
      personnel
GROUP BY
      gender;

--SQL SCRIPT 3: Which transaction has the biggest number of total quantities delivered?  Refer 
--to the SALESDETAIL table.  Sort from the highest to the lowest quantity.  

SELECT
      transNo AS 'Transaction Number',
      SUM(quantity) AS 'Total Quantities'
FROM 
      receiptDetail
GROUP BY
      transNo
ORDER BY
      SUM(quantity) DESC;
