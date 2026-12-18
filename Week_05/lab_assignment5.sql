--JOIN Statements 

--SQL SCRIPT 1: List the transaction number, sales date, product code, description, unit 
--and quantity from the hope database.  Sort according to transaction number and product 
--code. Use LEFT JOIN in your solution. 

SELECT  
        S.transNo AS "Transaction Number", 
        S.salesDate AS "Sales Date", 
        PR.prodCode AS "Product Code", 
        PR.description AS "Description", 
        PR.unit AS "Unit", 
        SD.quantity AS "Quantity" 
FROM 
      sales S  
LEFT JOIN 
      salesdetail SD 
ON 
      S.transNo = SD.transNo 
LEFT JOIN 
      product PR  
ON 
      SD.prodCode = PR.prodCode 
ORDER BY  
      S.transNo ASC,  
      PR.prodCode ASC; 

--SQL SCRIPT 2: Display the employee number, last name, first name, job description, 
--and effectivity date from the job history of the employee. Sort last name and effectivity 
--date (last date first). Use LEFT JOIN. 

SELECT  
        E.empno AS "Employee Number", 
        E.lastname AS "Last Name", 
        E.firstname AS "First Name", 
        J.jobDesc AS "Job Description", 
        JH.effDate AS "Effectivity Date" 
FROM 
        employee E 
LEFT JOIN 
        jobHistory JH 
ON 
        E.empno = JH.empno 
LEFT JOIN 
        job J 
ON 
        JH.jobCode = J.jobCode 
ORDER BY  
        E.lastname ASC, 
        JH.effDate DESC; 

--SQL SCRIPT 3: Show total quantity sold from product table.  Display product code, 
--description, unit, quantity. Use RIGHT JOIN.  Sort according to the most product sold.

SELECT  
        PR.prodCode AS "Product Code", 
        PR.description AS "Decription", 
        PR.unit AS "Unit", 
        SUM(SD.quantity) AS "Total Quantity Sold" 
FROM 
        salesDetail SD 
RIGHT JOIN 
        product PR  
ON 
        SD.prodCode = PR.prodCode 
GROUP BY  
        PR.prodCode,  
        PR.description,  
        PR.unit 
ORDER BY 
        "Total Quantity Sold" DESC;

--SQL SCRIPT 4:  Generate the detailed payments made by customers for specific 
--transactions.  Display customer number, customer name, payment date, official receipt 
--no, transaction number and payment amount. Sort according  to the customer name. 
--Use LEFT JOIN.

SELECT  
        C.custno AS "Customer Number", 
        C.custname AS "Customer Name", 
        P.payDate AS "Payment Date", 
        P.orNo AS "Official Receipt No", 
        S.transNo AS "Transaction Number", 
        VARCHAR_FORMAT(P.amount, '$999,999.99') AS "Payment Amount" 
FROM 
        customer C 
LEFT JOIN 
        sales S 
ON 
        C.custno = S.custNo 
LEFT JOIN 
        payment P 
ON 
        S.transNo = P.transNo 
ORDER BY 
        C.custname ASC; 

--SQL SCRIPT 5:  What is the current price of  each product?  Display product 
--code, product description, unit, and its current price. Always assume that NOT 
--ALL products HAVE unit price BUT you need to display it even if it has no unit 
--price on it. DO NOT USE INNER JOIN. 
--HINT:  You will use MAX(). This is a nested join. Your list should consist only of 
--57 rows. 

SELECT  
        PR.prodCode AS "Product Code", 
        PR.description AS "Description", 
        PR.unit AS "Unit", 
        PH.unitPrice AS "Current Price" 
FROM 
        product PR 
LEFT JOIN (SELECT PH.prodCode, PH.unitPrice 
        FROM priceHist PH 
        JOIN (SELECT prodCode, MAX(effDate) AS maxEffDate 
        FROM priceHist 
GROUP BY prodCode)  
          maxPH ON PH.prodCode = maxPH.prodCode AND PH.effDate = maxPH.maxEffDate) 
          PH ON PR.prodCode = PH.prodCode;

