create table Customer(
	id serial primary key,
	name varchar(100),
	email varchar(100),
	phone varchar(20),
	points int
);

--Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO Customer (name, email, phone, points) VALUES
('Nguyễn Văn A', 'a.nguyen@example.com', '0901234567', 150),
('Trần Thị B', 'b.tran@example.com', '0912345678', 200),
('Lê Hoàng C', 'c.le@example.com', '0923456789', 50),
('Phạm Minh D', NULL, '0934567890', 300), -- Khách hàng không có email
('Nguyễn Văn A', 'a2.nguyen@example.com', '0945678901', 120), -- Trùng tên với người đầu tiên
('Vũ Hữu E', 'e.vu@example.com', '0956789012', 500),
('Đinh Quang F', 'f.dinh@example.com', '0967890123', 250);

--Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name FROM Customer;

--Tìm các khách hàng chưa có email (IS NULL)
SELECT * FROM Customer WHERE email IS NULL;

--Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT * FROM Customer ORDER BY points DESC LIMIT 3 OFFSET 1;

--Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT * FROM Customer ORDER BY name DESC;