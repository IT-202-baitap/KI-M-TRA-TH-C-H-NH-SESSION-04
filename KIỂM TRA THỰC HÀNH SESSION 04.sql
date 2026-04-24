CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories(
	category_id INT AUTO_INCREMENT PRIMARY KEY, 
    category_name VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE Products(
	product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    stock INT DEFAULT 0,
    category_id INT
);

INSERT INTO Categories
VALUES (1, 'Điện tử'),
       (2, 'Thời trang');
       
INSERT INTO Products
VALUES (1, 'iPhone 15', 'Giá: 25000000', 'Kho: 10', 'Danh mục: 1'),
       (2, 'Samsung S23', 'Giá: 20000000', 'Kho: 5', 'Danh mục: 1'),
       (3, 'Áo sơ mi nam', 'Giá: 500000', 'Kho: 50', 'Danh mục: 2'),
       (4, 'Giày thể thao', 'Giá: 1200000', 'Kho: 20', 'Danh mục: 2');

UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = (
    SELECT category_id 
    FROM Categories 
    WHERE category_name = 'Điện tử'
);

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

SELECT c.product
from Products