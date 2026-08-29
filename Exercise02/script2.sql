-- BÀI 2: Quản lý Môn học
-- Hệ quản trị CSDL: MySQL Workbench

USE QuanLySinhVien;

-- 1. Xóa bảng cũ nếu đã tồn tại để tránh lỗi trùng lặp
DROP TABLE IF EXISTS DiemSo;
DROP TABLE IF EXISTS MonHoc;

-- 2. Tạo bảng MonHoc (Môn học)
CREATE TABLE MonHoc (
    MaMH VARCHAR(20) NOT NULL,
    TenMH VARCHAR(100) NOT NULL,
    SoTinChi INT NOT NULL CHECK (SoTinChi > 0),
    PRIMARY KEY (MaMH)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Tạo bảng DiemSo (Bảng điểm - kết nối SinhVien và MonHoc)
CREATE TABLE DiemSo (
    MaSV VARCHAR(20) NOT NULL,
    MaMH VARCHAR(20) NOT NULL,
    DiemQuaTrinh DECIMAL(4,2) NULL CHECK (DiemQuaTrinh BETWEEN 0 AND 10),
    DiemThi DECIMAL(4,2) NULL CHECK (DiemThi BETWEEN 0 AND 10),
    -- Tự động tính điểm tổng kết theo công thức (30% quá trình + 70% điểm thi)
    DiemTongKet DECIMAL(4,2) GENERATED ALWAYS AS ((DiemQuaTrinh * 0.3) + (DiemThi * 0.7)) STORED,
    PRIMARY KEY (MaSV, MaMH),
    FOREIGN KEY (MaSV) REFERENCES SinhVien(MaSV) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Chèn dữ liệu mẫu cho bảng MonHoc
INSERT INTO MonHoc (MaMH, TenMH, SoTinChi) VALUES 
('MH001', 'Co so du lieu', 3),
('MH002', 'Lap trinh Web', 3),
('MH003', 'Toan roi rac', 4);

-- 5. Chèn dữ liệu mẫu cho bảng DiemSo (Dữ liệu khớp với SV001 của Bài 1)
INSERT INTO DiemSo (MaSV, MaMH, DiemQuaTrinh, DiemThi) VALUES 
('SV001', 'MH001', 8.5, 8.0),
('SV001', 'MH002', 9.0, 8.5);

-- 6. Truy vấn hiển thị bảng điểm chi tiết của sinh viên (Kiểm tra kết quả)
SELECT 
    s.MaSV, 
    s.TenSV, 
    m.TenMH, 
    d.DiemQuaTrinh, 
    d.DiemThi, 
    d.DiemTongKet
FROM DiemSo d
JOIN SinhVien s ON d.MaSV = s.MaSV
JOIN MonHoc m ON d.MaMH = m.MaMH;