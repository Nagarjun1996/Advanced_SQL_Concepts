-- String Functions

SELECT customername, LENGTH(customername)
FROM customer
ORDER BY LENGTH(customername);

SELECT customername, UPPER(customername)
FROM customer;


SELECT tdate,
LEFT(tdate,4) AS Transaction_Year,
SUBSTRING(tdate,6,2) AS Transaction_Month,
RIGHT(tdate,2) AS Transaction_day_of_Month
FROM salestransaction;

SELECT REPLACE(storeid, 'S', 'Store') AS StoreID
FROM store;

SELECT productid, tid,
CONCAT(productid,'_',tid) AS SoldViaID
FROM soldvia
ORDER BY productid;

