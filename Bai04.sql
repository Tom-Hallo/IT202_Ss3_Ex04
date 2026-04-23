-- Giải pháp 1 (Hard Delete): Dùng lệnh DELETE FROM CUSTOMERS WHERE ....
-- •	Thao tác này sẽ xóa vĩnh viễn các dòng dữ liệu khỏi ổ cứng.
-- Giải pháp 2 (Soft Delete): Dùng lệnh UPDATE CUSTOMERS SET is_deleted = 1 WHERE ....
-- •	Chúng ta thêm một cột mới (thường là kiểu TINYINT hoặc BOOLEAN) để đánh dấu trạng thái. Dữ liệu vẫn nằm đó nhưng sẽ bị "ẩn" đi trong các câu lệnh truy vấn bán hàng.

-- Tiêu chí	Hard Delete (Xóa thật)	Soft Delete (Xóa tạm/Ẩn)
-- Giải phóng dung lượng	Tốt. Dữ liệu mất đi, giải phóng ngay không gian ổ cứng. (Hard-Del) | 	Kém. Dữ liệu vẫn tồn tại, chiếm dung lượng như cũ. (Soft-Del)
-- Tốc độ truy vấn	Nhanh hơn vì bảng nhẹ hơn, ít bản ghi phải quét qua hơn. (Hard-Del)	Chậm hơn đôi chút vì phải thêm điều kiện WHERE is_deleted = 0. (Soft-Del)
-- Lịch sử kế toán	Nguy hiểm. Nếu xóa khách hàng đã từng mua hàng, các báo cáo doanh thu cũ có thể bị lỗi (mất thông tin liên kết). (Hard-Del)	Tuyệt vời. Giữ trọn vẹn lịch sử. Có thể khôi phục lại (Restore) chỉ trong 1 giây nếu xóa nhầm. (Soft-Del)

-- Nhưng cách 2 lại tốt hơn vì siêu thị là kinh doanh cần tính toán kĩ lưỡng và an toàn  dùng hard delete là không hợp lý  Soft delete sẽ đảm bảo dữ liệu kế toán luôn toàn vẹn

-- CODE:
ALTER TABLE CUSTOMERS ADD COLUMN is_deleted TINYINT(1) DEFAULT 0;
UPDATE CUSTOMERS SET is_deleted = 1 WHERE Email IS NULL OR Status = 'Locked';
SELECT FullName, Email FROM CUSTOMERS WHERE is_deleted = 0  AND Status = 'Active' AND LastPurchaseDate < '2026-04-01';
