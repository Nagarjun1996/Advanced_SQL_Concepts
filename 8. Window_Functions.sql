-- WINDOW FUNCTIONS

SELECT *
FROM product;

WITH Top_Performing_Products(Product_Name, Revenue, No_Units_Sold) AS 
(
SELECT productname, 
sum(productprice*noofitems) , 
count(noofitems)
FROM product p
JOIN soldvia s
ON p.productid = s.productid
GROUP BY productname
),
Products_Ranked AS
(
SELECT Product_Name, Revenue, No_Units_Sold,
DENSE_RANK() OVER(ORDER BY Revenue DESC) AS Revenue_Rank
FROM Top_Performing_Products
)
SELECT *
FROM Products_Ranked
WHERE Revenue_Rank <= 10
;