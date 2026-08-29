CREATE DATABASE IF NOT EXISTS QuanLySinhVienMonHoc;
USE QuanLySinhVienMonHoc;

-- 1. Tạo bảng SinhVien
CREATE TABLE SinhVien (
    MaSV VARCHAR(20) PRIMARY KEY,
    HoTen VARCHAR(100) NOT NULL,
    NgaySinh DATE,
    GioiTinh VARCHAR(10)
);

-- 2. Tạo bảng MonHoc
CREATE TABLE MonHoc (
    MaMon VARCHAR(20) PRIMARY KEY,
    TenMon VARCHAR(100) NOT NULL,
    SoTinChi INT
);

-- 3. Tạo bảng trung gian DangKy để giải quyết quan hệ N - N
CREATE TABLE DangKy (
    MaSV VARCHAR(20),
    MaMon VARCHAR(20),
    PRIMARY KEY (MaSV, MaMon),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV),
    FOREIGN KEY (MaMon) REFERENCES MonHoc(MaMon)
);