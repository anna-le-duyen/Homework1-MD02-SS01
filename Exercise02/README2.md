# Bài 2: Thực thể Môn Học, Điểm Số và Mối quan hệ

## 1. Xác định thực thể mới
* **MonHoc** (Quản lý thông tin các môn học)
* **DiemSo** (Thực thể yếu / Mối quan hệ thực thể hóa giữa SinhVien và MonHoc)

## 2. Danh sách thuộc tính và Ràng buộc
* **Bảng MonHoc:**
  * `MaMH` - **Khóa chính (PK)**
  * `TenMH` - Tên môn học
  * `SoTinChi` - Số tín chỉ (Điều kiện: > 0)
* **Bảng DiemSo:**
  * `MaSV` - **Khóa ngoại (FK)** nối từ bảng SinhVien
  * `MaMH` - **Khóa ngoại (FK)** nối từ bảng MonHoc
  * `DiemQuaTrinh`, `DiemThi` - Điểm số (Điều kiện: Từ 0 đến 10)
  * `DiemTongKet` - Thuộc tính dẫn xuất (Tự động tính: 30% Quá trình + 70% Điểm thi)

## 3. Sơ đồ quan hệ ERD mở rộng
```mermaid
erDiagram
    SinhVien ||--o{ DiemSo : "co"
    MonHoc ||--o{ DiemSo : "thuoc"
    
    SinhVien {
        string MaSV PK
    }
    MonHoc {
        string MaMH PK
    }
    DiemSo {
        string MaSV FK
        string MaMH FK
        float DiemQuaTrinh
        float DiemThi
        float DiemTongKet
    }
```