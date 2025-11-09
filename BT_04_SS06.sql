--1. Thêm 5 đơn hàng mẫu với tổng tiền khác nhau
INSERT INTO OrderInfo (customer_id, order_date, total, status) VALUES
(1, '2024-10-15', 450000, 'Completed'),
(2, '2024-10-20', 650000, 'Pending'),
(3, '2024-10-25', 320000, 'Completed'),
(4, '2024-11-01', 890000, 'Completed'),
(5, '2024-11-03', 150000, 'Cancelled');
--2. Truy vấn các đơn hàng có tổng tiền lớn hơn 500,000
SELECT *
FROM OrderInfo
WHERE total > 500000;
--3. Truy vấn các đơn hàng có ngày đặt trong tháng 10 năm 2024
SELECT *
FROM OrderInfo
WHERE order_date >= '2024-10-01' 
  AND order_date <= '2024-10-31';
--4. Liệt kê các đơn hàng có trạng thái khác "Completed"
SELECT *
FROM OrderInfo
WHERE status != 'Completed';
--5. Lấy 2 đơn hàng mới nhất
SELECT *
FROM OrderInfo
ORDER BY order_date DESC
LIMIT 2;