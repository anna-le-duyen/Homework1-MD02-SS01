CREATE DATABASE IF NOT EXISTS QuanLyTruongHoc;
USE QuanLyTruongHoc;

-- 1. Tạo bảng Lop trước (Thực thể 1)
CREATE TABLE Lop (
    MaLop VARCHAR(20) PRIMARY KEY,
    TenLop VARCHAR(100) NOT NULL
);

-- 2. Tạo bảng SinhVien sau (Thực thể N - Chứa khóa ngoại)
CREATE TABLE SinhVien (
    MaSV VARCHAR(20) PRIMARY KEY,
    TenSV VARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh VARCHAR(10),
    MaLop VARCHAR(20),
    FOREIGN KEY (MaLop) REFERENCES Lop(MaLop)
);