# Bài 1: Phân tích thực thể SinhVien và Sơ đồ ERD

## 1. Xác định thực thể (Entity)
* **SinhVien** (Quản lý thông tin cơ bản của sinh viên)

## 2. Danh sách thuộc tính (Attributes)
* `MaSV` (Mã sinh viên) - **Thuộc tính khóa chính (Primary Key)**
* `TenSV` (Tên sinh viên) - Không được để trống (Not Null)
* `NgaySinh` (Ngày sinh)
* `GioiTinh` (Giới tính)
* `QueQuan` (Quê quán)

## 3. Sơ đồ ERD (Entity-Relationship Diagram)
```mermaid
erDiagram
    SinhVien {
        string MaSV PK
        string TenSV
        date NgaySinh
        string GioiTinh
        string QueQuan
    }
```