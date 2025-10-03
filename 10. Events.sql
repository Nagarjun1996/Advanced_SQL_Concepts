-- Events

DROP EVENT IF EXISTS Vendor_Delete;

DELIMITER $$
CREATE EVENT Vendor_Delete
ON SCHEDULE EVERY 1 DAY
STARTS '2025-10-03 09:00:00'
DO 
	DELETE FROM vendor
    WHERE vendorid IN (
	SELECT vid 
    FROM (
    SELECT v.vendorid as vid
    FROM vendor v
	LEFT JOIN product p
	ON v.vendorid = p.vendorid
	LEFT JOIN soldvia s
	ON p.productid = s.productid
	GROUP BY v.vendorid
	HAVING COALESCE(SUM(s.noofitems),0) = 0
    ) AS vendordelete
)
$$
DELIMITER ;

SHOW VARIABLES LIKE '%event%';

SET GLOBAL event_scheduler = ON;