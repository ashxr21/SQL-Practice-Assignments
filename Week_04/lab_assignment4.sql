--Columns and Groupings--

--SQL SCRIPT 1:  What is the summary count of customers paying cash-on-delivery, 30-day, and 
--45-day notice in California? Note:  CA is the code for California.

SELECT * FROM CUSTOMER;

SELECT payterm AS 'Payment Terms',
       COUNT(custno) AS 'Total Count'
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

--SQL SCRIPT 4: Generate the total payment made per transaction each year.  Exclude a total 
--amount less than 1,000 dollars. List year, transaction number, total Payment. The listing should 
--be grouped by year with the highest amount first on that year. 

SELECT 
      YEAR(payDate) AS 'Year', 
      transNo AS 'Transaction Number',
      SUM(amount) AS 'Total Payment'
FROM 
      payment
GROUP BY 
      YEAR(payDate), transNo
HAVING 
      SUM(amount) >= 1000
ORDER BY 
      YEAR(payDate), SUM(amount) DESC;


--SQL SCRIPT 5: Which product code has multiple changes in prices in PRICEHIST table?  

SELECT 
      prodCode AS 'Product Code', 
      COUNT(unitPrice) "Number of changes in price"
FROM 
      priceHist
GROUP BY 
      prodCode
HAVING 
      COUNT(unitPrice) > 1;
