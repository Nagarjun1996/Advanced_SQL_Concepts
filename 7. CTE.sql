-- CTEs

WITH Transaction_Amount(Tid, Transaction_Total) AS ( 
SELECT t.tid, sum(productprice*noofitems) AS Total_Transaction
FROM product p
JOIN 
soldvia s
ON p.productid = s.productid
JOIN 
salestransaction t
ON s.tid = t.tid
GROUP BY tid)
SELECT *
FROM Transaction_Amount
;

