CREATE DATABASE IF NOT EXISTS QuanLyThuVien;
USE QuanLyThuVien;

-- 1. Tạo bảng DocGia
CREATE TABLE DocGia (
    MaDG VARCHAR(20) PRIMARY KEY,
    TenDG VARCHAR(100) NOT NULL
);

-- 2. Tạo bảng Sach
CREATE TABLE Sach (
    MaSach VARCHAR(20) PRIMARY KEY,
    TenSach VARCHAR(100) NOT NULL
);

-- 3. Tạo bảng trung gian MuonSach để giải quyết quan hệ N - N
CREATE TABLE MuonSach (
    MaDG VARCHAR(20),
    MaSach VARCHAR(20),
    PRIMARY KEY (MaDG, MaSach),
    FOREIGN KEY (MaDG) REFERENCES DocGia(MaDG),
    FOREIGN KEY (MaSach) REFERENCES Sach(MaSach)
);