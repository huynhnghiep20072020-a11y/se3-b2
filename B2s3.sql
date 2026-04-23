-- PHẦN 1: THIẾT LẬP MÔI TRƯỜNG (DDL)
-- Xóa và tạo mới Database để hệ thống luôn sạch sẽ
DROP DATABASE IF EXISTS SupermarketDB;
CREATE DATABASE SupermarketDB;
USE SupermarketDB;

-- Tạo bảng SHIPPERS với Khóa chính tự động tăng (AUTO_INCREMENT)
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT, -- Mã định danh duy nhất 
    ShipperName VARCHAR(255) NOT NULL,       -- Tên đối tác (Không được để trống)
    Phone VARCHAR(20)                         -- Số điện thoại (Dùng VARCHAR để giữ số 0 ở đầu)
);
-- PHẦN 2: THỰC THI NHẬP LIỆU (DML)
-- SỬA LỖI 1: Bổ sung dấu nháy đơn đóng cho chuỗi văn bản 
INSERT INTO SHIPPERS (ShipperName, Phone) 
VALUES ('Giao Hàng Nhanh', '0901234567'); 

-- SỬA LỖI 2: Liệt kê tên cột cụ thể để tránh việc cột Phone bị NULL 
-- Việc chỉ định rõ cột giúp "cỗ máy" biết chính xác dữ liệu cần đổ vào đâu.
INSERT INTO SHIPPERS (ShipperName, Phone) 
VALUES ('Viettel Post', '0987654321');

-- CÁCH TỐI ƯU: Chèn nhiều bản ghi cùng lúc (Bulk Insert) để tiết kiệm thời gian 
-- Giúp hệ thống vận hành thần tốc hơn khi có hàng nghìn đối tác.
INSERT INTO SHIPPERS (ShipperName, Phone) VALUES 
('J&T Express', '0911222333'),
('Ninja Van', '0944555666');
-- PHẦN 3: TRUY XUẤT KIỂM TRA (DQL)
-- Xem toàn bộ danh sách để đảm bảo không còn cột nào bị trống (NULL) [
SELECT * FROM SHIPPERS;