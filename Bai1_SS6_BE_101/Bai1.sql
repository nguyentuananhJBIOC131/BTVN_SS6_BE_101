create table Product(
	id serial primary key,
	name varchar(100),
	category varchar(50),
	price numeric(10,2),
	stock int
);

--Thêm 5 sản phẩm vào bảng bằng lệnh INSERT

INSERT INTO Product (name, category, price, stock) VALUES
('Laptop Dell XPS', 'Điện tử', 25000000.00, 10),
('Chuột không dây Logitech', 'Điện tử', 450000.00, 50),
('Bàn phím cơ Keychron', 'Điện tử', 1800000.00, 30),
('Bàn làm việc thông minh', 'Nội thất', 3500000.00, 15),
('Điện thoại Samsung A54', 'Điện tử', 8500000.00, 25);

--Hiển thị danh sách toàn bộ sản phẩm
SELECT * FROM Product;

--Hiển thị 3 sản phẩm có giá cao nhất
SELECT * FROM Product ORDER BY price DESC LIMIT 3;

--Hiển thị các sản phẩm thuộc danh mục “Điện tử” có giá nhỏ hơn 10,000,000
SELECT * FROM Product WHERE category = 'Điện tử' AND price < 10000000;

--Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
SELECT * FROM Product ORDER BY stock ASC;