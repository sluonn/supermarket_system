USE supermarket_db;

INSERT INTO category (category_name) VALUES
('饮料'),
('零食'),
('日用品'),
('粮油'),
('生鲜');

INSERT INTO supplier (supplier_name, contact_name, phone, address) VALUES
('桂林食品供应商', '张三', '13800000001', '桂林市七星区'),
('广西日用品批发商', '李四', '13800000002', '南宁市青秀区'),
('华南粮油配送中心', '王五', '13800000003', '广州市天河区');

INSERT INTO product 
(product_name, category_id, supplier_id, unit, purchase_price, sale_price, stock_quantity, low_stock_threshold)
VALUES
('可口可乐', 1, 1, '瓶', 2.50, 3.50, 100, 20),
('矿泉水', 1, 1, '瓶', 1.00, 2.00, 150, 30),
('薯片', 2, 1, '袋', 4.00, 6.00, 80, 15),
('抽纸', 3, 2, '包', 3.50, 5.00, 60, 10),
('洗衣液', 3, 2, '瓶', 12.00, 18.00, 40, 8),
('大米', 4, 3, '袋', 45.00, 58.00, 30, 5),
('食用油', 4, 3, '桶', 50.00, 65.00, 25, 5);

INSERT INTO purchase_order (supplier_id, total_amount, remark) VALUES
(1, 250.00, '首次进货');

INSERT INTO purchase_detail (purchase_id, product_id, quantity, purchase_price, subtotal) VALUES
(1, 1, 50, 2.50, 125.00),
(1, 3, 30, 4.00, 120.00);

INSERT INTO sale_order (total_amount, remark) VALUES
(25.00, '测试销售');

INSERT INTO sale_detail (sale_id, product_id, quantity, sale_price, subtotal) VALUES
(1, 1, 5, 3.50, 17.50),
(1, 2, 4, 2.00, 8.00);