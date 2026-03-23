create table Course(
	id serial primary key,
	title varchar(100),
	instructor varchar(50),
	price numeric(10,2),
	duration int
);

--Thêm ít nhất 6 khóa học vào bảng
INSERT INTO Course (title, instructor, price, duration) VALUES
('Khóa học lập trình Demo', 'Nguyễn A', 100000.00, 10),
('Làm chủ sql cơ bản', 'Trần B', 800000.00, 20),
('Học SQL nâng cao', 'Lê C', 1500000.00, 35),
('Lập trình Python', 'Phạm D', 2500000.00, 40),
('Javascript từ Zero', 'Hoàng E', 600000.00, 25),
('Thiết kế Web Frontend', 'Vũ F', 1200000.00, 15),
('Phân tích dữ liệu', 'Đinh G', 1900000.00, 25);

--Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
UPDATE Course SET price = price * 1.15 WHERE duration > 30;

--Xóa khóa học có tên chứa từ khóa “Demo”
DELETE FROM Course WHERE title LIKE '%Demo%';

--Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
SELECT * FROM Course WHERE title ILIKE '%SQL%';

--Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
SELECT * FROM Course WHERE price BETWEEN 500000 AND 2000000 ORDER BY price DESC LIMIT 3;