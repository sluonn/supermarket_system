USE supermarket_db;

DELIMITER //

CREATE TRIGGER trg_after_purchase_insert
AFTER INSERT ON purchase_detail
FOR EACH ROW
BEGIN
    UPDATE product
    SET stock_quantity = stock_quantity + NEW.quantity
    WHERE product_id = NEW.product_id;
END //

CREATE TRIGGER trg_after_sale_insert
AFTER INSERT ON sale_detail
FOR EACH ROW
BEGIN
    UPDATE product
    SET stock_quantity = stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;