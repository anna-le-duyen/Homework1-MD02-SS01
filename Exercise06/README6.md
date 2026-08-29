# Bài 6: Quản lý Bán hàng

## 1. Thành phần hệ thống
* **KhachHang:** `MaKH` (PK), TenKH, SoDienThoai
* **SanPham:** `MaSP` (PK), TenSP, GiaBan
* **DonHang:** `MaDH` (PK), NgayMua, TongTien, MaKH (FK)
* **ChiTietDonHang:** `MaDH` (FK), `MaSP` (FK), SoLuong

## 2. Mối quan hệ
* **KhachHang - DonHang (1 - N):** Một khách hàng có thể có nhiều đơn hàng.
* **DonHang - SanPham (N - N):** Một đơn hàng chứa nhiều sản phẩm và một sản phẩm có thể xuất hiện trong nhiều đơn hàng (được giải quyết qua bảng trung gian **ChiTietDonHang**).

## 3. Sơ đồ ERD
```mermaid
erDiagram
    KhachHang ||--o{ DonHang : "dat"
    DonHang ||--o{ ChiTietDonHang : "co"
    SanPham ||--o{ ChiTietDonHang : "thuoc"

    KhachHang {
        string MaKH PK
        string TenKH
        string SoDienThoai
    }
    SanPham {
        string MaSP PK
        string TenSP
        float GiaBan
    }
    DonHang {
        string MaDH PK
        date NgayMua
        float TongTien
        string MaKH FK
    }
    ChiTietDonHang {
        string MaDH FK
        string MaSP FK
        int SoLuong
    }
```