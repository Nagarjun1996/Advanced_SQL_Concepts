-- TEMPORARY TABLES

CREATE TEMPORARY TABLE Total_Amount_by_Region
SELECT r.regionname, sum(productprice*noofitems) AS Total_Transaction
FROM region r
JOIN 
store st
ON r.regionid = st.regionid
JOIN 
salestransaction t
ON st.storeid = t.storeid
JOIN 
soldvia s
ON t.tid = s.tid
JOIN 
product p
ON s.productid = p.productid
GROUP BY regionname
ORDER BY Total_Transaction DESC;


SELECT *
FROM Total_Amount_by_Region;