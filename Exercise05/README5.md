# Bài 5: Quản lý Sinh viên - Môn học (Quan hệ N - N)

## 1. Thành phần hệ thống
* **Thực thể 1:** `SinhVien` (Thuộc tính: *MaSV*, HoTen, NgaySinh, GioiTinh)
* **Thực thể 2:** `MonHoc` (Thuộc tính: *MaMon*, TenMon, SoTinChi)
* **Bảng trung gian:** `DangKy` (Liên kết mã sinh viên và mã môn để quản lý việc đăng ký học)

## 2. Mối quan hệ
* Mối quan hệ giữa **SinhVien** và **MonHoc** là quan hệ **N - N** (Một sinh viên đăng ký nhiều môn học, một môn học có nhiều sinh viên đăng ký).

## 3. Sơ đồ ERD
```mermaid
erDiagram
    SinhVien ||--o{ DangKy : "dang_ky"
    MonHoc ||--o{ DangKy : "duoc_dang_ky"
    SinhVien {
        string MaSV PK
        string HoTen
        date NgaySinh
        string GioiTinh
    }
    MonHoc {
        string MaMon PK
        string TenMon
        int SoTinChi
    }
    DangKy {
        string MaSV FK
        string MaMon FK
    }
```