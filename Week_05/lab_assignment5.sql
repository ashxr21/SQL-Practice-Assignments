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
