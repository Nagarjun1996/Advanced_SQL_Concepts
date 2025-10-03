
SELECT *
FROM soldvia;



-- Aliasing
SELECT productid AS ProductID, SUM(noofitems) AS TotalItems
FROM soldvia
GROUP BY productid
HAVING SUM(noofitems) > 10
;