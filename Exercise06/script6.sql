CREATE DATABASE IF NOT EXISTS QuanLyBanHang;
USE QuanLyBanHang;

-- 1. Tạo bảng KhachHang
CREATE TABLE KhachHang (
    MaKH VARCHAR(20) PRIMARY KEY,
    TenKH VARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15)
);

-- 2. Tạo bảng SanPham
CREATE TABLE SanPham (
    MaSP VARCHAR(20) PRIMARY KEY,
    TenSP VARCHAR(100) NOT NULL,
    GiaBan DECIMAL(10,2) NOT NULL
);

-- 3. Tạo bảng DonHang (Mối quan hệ 1-N với KhachHang)
CREATE TABLE DonHang (
    MaDH VARCHAR(20) PRIMARY KEY,
    NgayMua DATE NOT NULL,
    TongTien DECIMAL(12,2) DEFAULT 0,
    MaKH VARCHAR(20),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH)
);

-- 4. Tạo bảng ChiTietDonHang (Bảng trung gian giải quyết quan hệ N-N giữa DonHang và SanPham)
CREATE TABLE ChiTietDonHang (
    MaDH VARCHAR(20),
    MaSP VARCHAR(20),
    SoLuong INT NOT NULL CHECK (SoLuong > 0),
    PRIMARY KEY (MaDH, MaSP),
    FOREIGN KEY (MaDH) REFERENCES DonHang(MaDH),
    FOREIGN KEY (MaSP) REFERENCES SanPham(MaSP)
);