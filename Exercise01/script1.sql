-- 1. Tạo mới Cơ sở dữ liệu (Nếu chưa có)
CREATE DATABASE IF NOT EXISTS QuanLySinhVien;
USE QuanLySinhVien;

-- 2. Xóa bảng cũ nếu đã tồn tại để tránh lỗi trùng lặp khi chạy lại
DROP TABLE IF EXISTS SinhVien;

-- 3. Tạo bảng SinhVien chuẩn MySQL Workbench
CREATE TABLE SinhVien (
    MaSV VARCHAR(20) NOT NULL,
    TenSV VARCHAR(100) NOT NULL,
    NgaySinh DATE NULL,
    GioiTinh VARCHAR(10) NULL,
    QueQuan VARCHAR(255) NULL,
    PRIMARY KEY (MaSV)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Chèn dữ liệu mẫu kiểm tra
INSERT INTO SinhVien (MaSV, TenSV, NgaySinh, GioiTinh, QueQuan) 
VALUES ('SV001', 'Le Thi Duyen', '1989-01-01', 'Nu', 'Ha Noi');

-- 5. Truy vấn kiểm tra kết quả hiển thị trên Grid View
SELECT * FROM SinhVien;