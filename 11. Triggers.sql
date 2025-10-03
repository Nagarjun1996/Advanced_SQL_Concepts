-- Triggers

CREATE TABLE product_price_audit (
    Audit_ID INT AUTO_INCREMENT PRIMARY KEY,
    ProductID INT,
    OldVendorID INT,
    NewVendorID INT,
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$
CREATE TRIGGER reset_product_price_on_vendor_change
BEFORE UPDATE ON PRODUCT
FOR EACH ROW
BEGIN
    IF OLD.VendorID <> NEW.VendorID THEN
        -- Reset the price
        SET NEW.ProductPrice = 0.00;
        INSERT INTO product_price_audit (ProductID, OldVendorID, NewVendorID)
        VALUES (OLD.ProductID, OLD.VendorID, NEW.VendorID);
    END IF;
END$$
DELIMITER ;


