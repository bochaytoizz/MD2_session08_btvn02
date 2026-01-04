USE  session08_DB;

CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY, -- mã sản phẩm (khóa chính)
    product_name VARCHAR(255) NOT NULL,         -- tên sản phẩm
    price DECIMAL(10,2) NOT NULL,                -- giá bán
    category VARCHAR(100) NOT NULL               -- loại sản phẩm
);
INSERT INTO products (product_name, price, category)
VALUES
('Chuột không dây Logitech', 450000.00, 'Thiết bị ngoại vi'),
('Bàn phím cơ Keychron K6', 1890000.00, 'Thiết bị ngoại vi'),
('Tai nghe Sony WH-1000XM5', 7990000.00, 'Âm thanh');

DELIMITER $$
CREATE procedure sp_get_products_by_category( IN category_in VARCHAR(100))
begin
      SELECT * 
      FROM products
      WHERE category = category_in ;
end $$
DELIMITER ;
-- gọi procedere
CALL sp_get_products_by_category('Âm thanh');