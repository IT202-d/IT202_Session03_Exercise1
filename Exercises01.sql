CREATE DATABASE ss03_baitap1;
USE ss03_baitap1;

CREATE TABLE PRODUCTS (
	ProducID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    OriginalPrice DECIMAL(18, 2)
);
 INSERT INTO PRODUCTS (ProducID, ProductName, Category, OriginalPrice)
 VALUES
(1, 'Phone 15', 'ELectronics', 20000000),
(2, 'Samsung Refrigerator', 'ELectronics', 15000000),
(3, 'Water Spainach', 'Food', 10000),
(4, 'Filtered frech Milk 4', 'Food', 28000);

SET SQL_SAFE_UPDATES = 0; -- Tắt chế độ an toàn 

-- CODE CHỈNH SỬA
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'ELectronics'; -- Nguyên nhân: toàn bộ mặt hàng bị giảm giá là do câu lệnh UPDATE thiếu WHERE

SET SQL_SAFE_UPDATES = 1; -- bật lại chế độ an toàn