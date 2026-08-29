# Bài 4: Quản lý thư viện (Quan hệ N - N)
## 1. Thành phần hệ thống
* **Thực thể 1:** `DocGia` (Thuộc tính: *MaDG*, TenDG)
* **Thực thể 2:** `Sach` (Thuộc tính: *MaSach*, TenSach)
* **Bảng trung gian:** `MuonSach` (Liên kết mã độc giả và mã sách để quản lý lượt mượn)

## 2. Mối quan hệ
* Mối quan hệ giữa **DocGia** và **Sach** là quan hệ **N - N** (Một độc giả mượn nhiều sách, một cuốn sách được nhiều độc giả mượn).

## 3. Sơ đồ ERD
```mermaid
erDiagram
    DocGia ||--o{ MuonSach : "muon"
    Sach ||--o{ MuonSach : "duoc_muon"
    DocGia {
        string MaDG PK
        string TenDG
    }
    Sach {
        string MaSach PK
        string TenSach
    }
    MuonSach {
        string MaDG FK
        string MaSach FK
    }
```