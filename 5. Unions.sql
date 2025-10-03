-- Unions

SELECT CONCAT(vendorid,'_', categoryid) AS Vendor, avg(productprice) AS AverageVendorPrice
FROM product
WHERE categoryid = 'CP'
GROUP BY vendorid
UNION ALL 
SELECT CONCAT(vendorid,'_', categoryid) AS Vendor, avg(productprice) AS AverageVendorPrice
FROM product
WHERE categoryid = 'CY'
GROUP BY vendorid;