create table Employee(
	id serial primary key,
	full_name varchar(100),
	department varchar(50),
	salary numeric(10,2),
	hire_date date
);

--Thêm 6 nhân viên mới
INSERT INTO Employee (full_name, department, salary, hire_date) VALUES
('Nguyễn Văn An', 'IT', 15000000.00, '2023-05-15'),
('Trần Thị Thanh', 'Nhân sự', 5500000.00, '2022-11-01'),
('Lê Hoàng anh', 'Marketing', 8000000.00, '2023-08-20'),
('Phạm Minh Tuấn', 'IT', 20000000.00, '2021-03-10'),
('Vũ Thị Lan', 'Kế toán', 7000000.00, '2024-01-15'),
('Hoàng Cảnh', 'Bảo vệ', 5000000.00, '2023-12-01');

--Cập nhật mức lương tăng 10% cho nhân viên thuộc phòng IT
UPDATE Employee SET salary = salary * 1.10 WHERE department = 'IT';

--Xóa nhân viên có mức lương dưới 6,000,000
DELETE FROM Employee WHERE salary < 6000000;

--Liệt kê các nhân viên có tên chứa chữ “An” (không phân biệt hoa thường)
SELECT * FROM Employee WHERE full_name ILIKE '%An%';

--Hiển thị các nhân viên có ngày vào làm việc trong khoảng từ '2023-01-01' đến '2023-12-31'
SELECT * FROM Employee WHERE hire_date BETWEEN '2023-01-01' AND '2023-12-31';