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
