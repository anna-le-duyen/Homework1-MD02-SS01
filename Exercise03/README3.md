# Bài 3: Quản lý sinh viên và lớp học

## 1. Thành phần hệ thống
* **Thực thể 1:** `Lop` (Thuộc tính: *MaLop*, TenLop)
* **Thực thể N:** `SinhVien` (Thuộc tính: *MaSV*, TenSV, NgaySinh, GioiTinh, MaLop)

## 2. Mối quan hệ
* Mối quan hệ giữa **Lop** và **SinhVien** là quan hệ **1 - N** (Một lớp có nhiều sinh viên).

## 3. Sơ đồ ERD
```mermaid
erDiagram
    Lop ||--o{ SinhVien : "chua"
    Lop {
        string MaLop PK
        string TenLop
    }
    SinhVien {
        string MaSV PK
        string TenSV
        date NgaySinh
        string GioiTinh
        string MaLop FK
    }
```