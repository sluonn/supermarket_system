USE supermarket_db;

DELIMITER //

CREATE PROCEDURE get_low_stock_products()
BEGIN
    SELECT 
        p.product_id,
        p.product_name,
        c.category_name,
        s.supplier_name,
        p.stock_quantity,
        p.low_stock_threshold
    FROM product p
    JOIN category c ON p.category_id = c.category_id
    JOIN supplier s ON p.supplier_id = s.supplier_id
    WHERE p.stock_quantity <= p.low_stock_threshold;
END //

CREATE PROCEDURE get_sales_statistics()
BEGIN
    SELECT 
        p.product_name,
        SUM(sd.quantity) AS total_quantity,
        SUM(sd.subtotal) AS total_sales
    FROM sale_detail sd
    JOIN product p ON sd.product_id = p.product_id
    JOIN sale_order so ON sd.sale_id = so.sale_id
    GROUP BY p.product_id, p.product_name
    ORDER BY total_sales DESC;
END //

DELIMITER ;