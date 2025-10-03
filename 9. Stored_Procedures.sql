-- Stored Procedures

DELIMITER $$
CREATE PROCEDURE Revenue_IN_Region 
(IN region_param VARCHAR(50), IN start_date_param DATE, IN end_date_param DATE)
BEGIN
IF region_param = 'ALL' 
THEN
	SELECT regionname AS Region,
	SUM(productprice*noofitems) AS Revenue,
	SUM(noofitems) AS Items_Sold
	FROM product p
	JOIN soldvia s
	ON p.productid = s.productid
	JOIN salestransaction t
	ON s.tid = t.tid
	JOIN store st
	ON t.storeid = st.storeid
	JOIN region r
	ON st.regionid = r.regionid
	WHERE t.tdate BETWEEN start_date_param AND end_date_param
	GROUP BY regionname
    ORDER BY Revenue DESC;
ELSE
	SELECT regionname AS Region,
	SUM(productprice*noofitems) AS Revenue,
	SUM(noofitems) AS Items_Sold
	FROM product p
	JOIN soldvia s
	ON p.productid = s.productid
	JOIN salestransaction t
	ON s.tid = t.tid
	JOIN store st
	ON t.storeid = st.storeid
	JOIN region r
	ON st.regionid = r.regionid
	WHERE regionname = region_param 
	AND t.tdate BETWEEN start_date_param AND end_date_param
	GROUP BY regionname;
END IF;
END $$
DELIMITER ;

CALL Revenue_IN_Region('Indiana', '2013-01-01', '2013-01-07' );
CALL Revenue_IN_Region('ALL', '2013-01-01', '2013-01-07' );
