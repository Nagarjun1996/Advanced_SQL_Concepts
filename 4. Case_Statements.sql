-- CASE STATEMENTS

SELECT productid, SUM(noofitems) AS Total_Items,
CASE 
	WHEN SUM(noofitems)<=5 THEN 'Less Popular'
    WHEN SUM(noofitems) BETWEEN 5 AND 10 THEN 'Moderately Popular'
    WHEN SUM(noofitems)>=10 THEN 'Popular'
END AS Popularity

FROM soldvia
GROUP BY productid;