create table Orders(
	id serial primary key,
	customer_id int,
	order_date date,
	total_amount numeric(10,2)
);

INSERT INTO Orders (customer_id, order_date, total_amount) VALUES
(1, '2023-05-10', 60000000.00), 
(2, '2024-02-15', 25000000.00), 
(3, '2025-01-20', 18000000.00), 
(1, '2024-06-05', 15000000.00), 
(4, '2024-09-12', 12000000.00), 
(2, '2024-11-25', 8000000.00),  
(5, '2025-03-08', 5000000.00),  
(3, '2025-04-10', 2000000.00);  

--Hiển thị tổng doanh thu, số đơn hàng, giá trị trung bình mỗi đơn (dùng SUM, COUNT, AVG) - Đặt bí danh cột lần lượt là total_revenue, total_orders, average_order_value
SELECT 
    SUM(total_amount) AS total_revenue,
    COUNT(id) AS total_orders,
    ROUND(AVG(total_amount), 2) AS average_order_value
FROM Orders;

--Nhóm dữ liệu theo năm đặt hàng, hiển thị doanh thu từng năm (GROUP BY EXTRACT(YEAR FROM order_date))
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year, 
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY order_year DESC;
--Chỉ hiển thị các năm có doanh thu trên 50 triệu (HAVING)
SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year, 
    SUM(total_amount) AS yearly_revenue
FROM Orders
GROUP BY EXTRACT(YEAR FROM order_date)
HAVING SUM(total_amount) > 50000000
ORDER BY order_year DESC;
--Hiển thị 5 đơn hàng có giá trị cao nhất (dùng ORDER BY + LIMIT)
SELECT *
FROM Orders
ORDER BY total_amount DESC
LIMIT 5;