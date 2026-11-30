-- ============================================================
-- PHẦN 2: THÊM DỮ LIỆU MẪU
-- ============================================================
USE QuanLyDatTourDuLich;
GO

-- 1. LOAI_TOUR
INSERT INTO LOAI_TOUR (MaLoai, TenLoai, ChiTiet) VALUES
('L01', N'Trong nước', N'Các tour tham quan danh lam thắng cảnh tại Việt Nam'),
('L02', N'Nước ngoài', N'Các tour du lịch quốc tế trọn gói'),
('L03', N'Nghỉ dưỡng', N'Tour resort cao cấp, thư giãn cuối tuần');

-- 2. TOUR
INSERT INTO TOUR (MaTour, MaLoai, TenTour, SoNgay, GiaCoBan, MoTa, TrangThai) VALUES
('T01', 'L01', N'Đà Nẵng - Hội An 4N3Đ', 4, 5000000, N'Khám phá Bà Nà Hills, phố cổ Hội An và bán đảo Sơn Trà', N'Đang mở bán'),
('T02', 'L01', N'Phú Quốc 3N2Đ', 3, 4500000, N'Trải nghiệm cáp treo Hòn Thơm, lặn ngắm san hô Nam Đảo', N'Đang mở bán'),
('T03', 'L02', N'Thái Lan Bangkok - Pattaya 5N4Đ', 5, 8500000, N'Tham quan Hoàng Cung, chùa Vàng và đảo San Hô Coral', N'Đang mở bán');

-- 3. DIEM_DEN
INSERT INTO DIEM_DEN (MaDD, TenDD, TinhThanh, QuocGia, MoTa) VALUES
('DD01', N'Bà Nà Hills', N'Đà Nẵng', N'Việt Nam', N'Khu du lịch trên núi Chúa với Cầu Vàng nổi tiếng'),
('DD02', N'Phố cổ Hội An', N'Quảng Nam', N'Việt Nam', N'Di sản văn hóa thế giới với đèn lồng cổ kính'),
('DD03', N'Đảo Hòn Thơm', N'Kiên Giang', N'Việt Nam', N'Thiên đường biển đảo phía Nam Phú Quốc'),
('DD04', N'Chùa Wat Arun', N'Bangkok', N'Thái Lan', N'Ngôi chùa Bình Minh biểu tượng bên sông Chao Phraya');

-- 4. LICH_TRINH
INSERT INTO LICH_TRINH (MaTour, NgayThu, STT, MaDD, HoatDong, GioBatDau, GioKetThuc, MoTa) VALUES
('T01', 1, 1, 'DD01', N'Tham quan Cầu Vàng - Bà Nà Hills', '08:00', '16:30', N'Đi cáp treo lên đỉnh Bà Nà và ăn trưa buffet'),
('T01', 2, 1, 'DD02', N'Dạo bộ phố cổ Hội An', '15:00', '20:30', N'Tham quan Chùa Cầu, thả đèn hoa đăng sông Hoài'),
('T02', 1, 1, 'DD03', N'Cáp treo Hòn Thơm & công viên nước', '08:30', '16:00', N'Vui chơi Aquatopia và tắm biển Bãi Trào'),
('T03', 1, 1, 'DD04', N'Viếng chùa Wat Arun và du thuyền sông', '09:00', '12:00', N'Tham quan kiến trúc gốm sứ cổ bên bờ sông');

-- 5. LICH_KHOI_HANH
INSERT INTO LICH_KHOI_HANH (MaLKH, MaTour, NgayKhoiHanh, NgayVe, GioKhoiHanh, DiemTapTrung, SoChoToiDa, SoChoDaDat, GiaTour, TrangThai) VALUES
('LKH01', 'T01', '2025-06-10', '2025-06-13', '06:00', N'Sân bay Tân Sơn Nhất - Ga Quốc nội', 20, 4, 5000000, N'Còn chỗ'),
('LKH02', 'T01', '2025-07-15', '2025-07-18', '06:30', N'Sân bay Tân Sơn Nhất - Ga Quốc nội', 15, 1, 5500000, N'Còn chỗ'),
('LKH03', 'T02', '2025-06-20', '2025-06-22', '07:00', N'Bến tàu Rạch Giá / Sân bay Phú Quốc', 10, 3, 4500000, N'Hoàn thành'),
('LKH04', 'T03', '2025-08-05', '2025-08-09', '08:00', N'Sân bay Tân Sơn Nhất - Ga Quốc tế', 25, 2, 9000000, N'Còn chỗ');

-- 6. KHACH_HANG
INSERT INTO KHACH_HANG (MaKH, HoTen, SDT, Email, CCCD_HoChieu, NgaySinh, GioiTinh, DiaChi, QuocTich) VALUES
('KH01', N'Nguyễn Văn An', '0901234561', 'an.nguyen@gmail.com', '079090001111', '1990-03-15', N'Nam', N'Quận 1, TP.HCM', N'Việt Nam'),
('KH02', N'Trần Thị Bình', '0901234562', 'binh.tran@gmail.com', '079192002222', '1992-07-20', N'Nữ', N'Quận 3, TP.HCM', N'Việt Nam'),
('KH03', N'Lê Minh Châu', '0901234563', 'chau.le@gmail.com', '079195003333', '1995-11-05', N'Nữ', N'Hải Châu, Đà Nẵng', N'Việt Nam'),
('KH04', N'Phạm Quốc Bảo', '0901234564', 'bao.pham@gmail.com', '079088004444', '1988-01-25', N'Nam', N'Cầu Giấy, Hà Nội', N'Việt Nam');

-- 7. KHUYEN_MAI
INSERT INTO KHUYEN_MAI (MaKM, TenKM, LoaiGiam, GiaTri, GiamToiDa, DieuKien, NgayBatDau, NgayKetThuc, TrangThai) VALUES
('KM01', N'Ưu đãi mùa hè 10%', 'PHAN_TRAM', 10, 1000000, 5000000, '2025-01-01', '2025-12-31', N'Đang áp dụng'),
('KM02', N'Giảm trực tiếp 500K', 'SO_TIEN', 500000, NULL, 4000000, '2025-01-01', '2025-12-31', N'Đang áp dụng');

-- 8. LOAI_VE
INSERT INTO LOAI_VE (MaLV, TenLV, TyLeGia) VALUES
('LV01', N'Người lớn', 1.00),
('LV02', N'Trẻ em',    0.75),
('LV03', N'Em bé',     0.20);

-- 9. DICH_VU
INSERT INTO DICH_VU (MaDV, TenDV, DonGia) VALUES
('DV01', N'Đưa đón sân bay', 250000),
('DV02', N'Bảo hiểm du lịch mở rộng', 150000),
('DV03', N'Phụ thu phòng đơn', 1200000);

-- 10. BOOKING
INSERT INTO BOOKING (MaBK, MaKH, MaLKH, MaKM, NgayDat, TrangThai, SoNguoi, TongTienGoc, TienGiam, TongTien, NgayHuy, LyDoHuy, GhiChu) VALUES
('BK001', 'KH01', 'LKH01', 'KM01', '2025-05-01', N'Hoàn thành',  2,  9550000,  955000,  8595000, NULL, NULL, N'Khách yêu cầu phòng gần nhau'),
('BK002', 'KH02', 'LKH01', 'KM02', '2025-05-05', N'Hoàn thành',  2, 11200000,  500000, 10700000, NULL, NULL, NULL),
('BK003', 'KH01', 'LKH02', NULL,   '2025-06-01', N'Đã xác nhận', 1,  5500000,       0,  5500000, NULL, NULL, N'Đã cọc trước'),
('BK004', 'KH03', 'LKH03', 'KM02', '2025-05-15', N'Hoàn thành',  3,  9225000,  500000,  8725000, NULL, NULL, N'Gia đình có em bé'),
('BK005', 'KH04', 'LKH04', 'KM01', '2025-06-18', N'Đã xác nhận', 2, 18500000, 1000000, 17500000, NULL, NULL, N'Áp dụng trần giảm tối đa 1 triệu'),
('BK006', 'KH02', 'LKH04', NULL,   '2025-06-20', N'Đã hủy',      1,  9000000,       0,  9000000, '2025-06-22', N'Thay đổi lịch cá nhân', N'Hoàn cọc 100%');

-- 11. CHI_TIET_BOOKING
INSERT INTO CHI_TIET_BOOKING (MaBK, STT, MaLV, HoTen, NgaySinh, GioiTinh, CCCD_HoChieu, DonGia) VALUES
('BK001', 1, 'LV01', N'Nguyễn Văn An',  '1990-03-15', N'Nam', '079090001111', 5000000),
('BK001', 2, 'LV02', N'Nguyễn Gia Huy', '2016-08-10', N'Nam', NULL,           3750000),
('BK002', 1, 'LV01', N'Trần Thị Bình',  '1992-07-20', N'Nữ',  '079192002222', 5000000),
('BK002', 2, 'LV01', N'Trần Minh Khoa', '1991-04-12', N'Nam', '079091005555', 5000000),
('BK003', 1, 'LV01', N'Nguyễn Văn An',  '1990-03-15', N'Nam', '079090001111', 5500000),
('BK004', 1, 'LV01', N'Lê Minh Châu',   '1995-11-05', N'Nữ',  '079195003333', 4500000),
('BK004', 2, 'LV02', N'Lê Ngọc Hân',    '2017-02-14', N'Nữ',  NULL,           3375000),
('BK004', 3, 'LV03', N'Lê Bảo Nam',     '2024-01-10', N'Nam', NULL,            900000),
('BK005', 1, 'LV01', N'Phạm Quốc Bảo',  '1988-01-25', N'Nam', '079088004444', 9000000),
('BK005', 2, 'LV01', N'Vũ Thu Hà',      '1989-09-18', N'Nữ',  '079189006666', 9000000),
('BK006', 1, 'LV01', N'Trần Thị Bình',  '1992-07-20', N'Nữ',  '079192002222', 9000000);

-- 12. BOOKING_DICHVU
INSERT INTO BOOKING_DICHVU (MaBK, MaDV, SoLuong, DonGia) VALUES
('BK001', 'DV01', 2,  250000),
('BK001', 'DV02', 2,  150000),
('BK002', 'DV03', 1, 1200000),
('BK004', 'DV02', 3,  150000),
('BK005', 'DV01', 2,  250000);

-- 13. THANH_TOAN
INSERT INTO THANH_TOAN (MaTT, MaBK, NgayTT, SoTien, PhuongThuc, LoaiGiaoDich, TrangThai, MaGiaoDich) VALUES
('TT01', 'BK001', '2025-05-01',  3000000, N'Chuyển khoản', 'DAT_COC',    N'Thành công', 'GD20250501_001'),
('TT02', 'BK001', '2025-06-05',  5595000, N'Thẻ tín dụng', 'THANH_TOAN', N'Thành công', 'GD20250605_002'),
('TT03', 'BK002', '2025-05-05', 10700000, N'Chuyển khoản', 'THANH_TOAN', N'Thành công', 'GD20250505_003'),
('TT04', 'BK003', '2025-06-01',  2000000, N'Tiền mặt',     'DAT_COC',    N'Thành công', 'GD20250601_004'),
('TT05', 'BK004', '2025-05-15',  8725000, N'Chuyển khoản', 'THANH_TOAN', N'Thành công', 'GD20250515_005'),
('TT06', 'BK005', '2025-06-18',  5000000, N'Thẻ tín dụng', 'DAT_COC',    N'Thành công', 'GD20250618_006'),
('TT07', 'BK006', '2025-06-20',  2000000, N'Chuyển khoản', 'DAT_COC',    N'Thành công', 'GD20250620_007'),
('TT08', 'BK006', '2025-06-22',  2000000, N'Chuyển khoản', 'HOAN_TIEN',  N'Thành công', 'GD20250622_008');

-- 14. HUONG_DAN_VIEN
INSERT INTO HUONG_DAN_VIEN (MaHDV, HoTen, SDT, Email, SoTheHDV, NgaySinh, GioiTinh, KinhNghiem, TrangThai) VALUES
('HDV01', N'Hoàng Đức Mạnh', '0912345601', 'manh.hdv@tour.vn',  'HDV-QT-001', '1989-05-12', N'Nam', 7, N'Đang hoạt động'),
('HDV02', N'Nguyễn Thị Lan', '0912345602', 'lan.hdv@tour.vn',   'HDV-QT-002', '1993-10-08', N'Nữ',  5, N'Đang hoạt động'),
('HDV03', N'Trần Quốc Tuấn', '0912345603', 'tuan.hdv@tour.vn',  'HDV-ND-003', '1996-02-20', N'Nam', 3, N'Đang hoạt động');

-- 15. NGON_NGU
INSERT INTO NGON_NGU (MaNN, TenNN) VALUES
('NN01', N'Tiếng Việt'),
('NN02', N'Tiếng Anh'),
('NN03', N'Tiếng Thái');

-- 16. HDV_NGONNGU
INSERT INTO HDV_NGONNGU (MaHDV, MaNN) VALUES
('HDV01', 'NN01'), ('HDV01', 'NN02'),
('HDV02', 'NN01'), ('HDV02', 'NN02'), ('HDV02', 'NN03'),
('HDV03', 'NN01');

-- 17. PHAN_CONG
INSERT INTO PHAN_CONG (MaLKH, MaHDV, VaiTro, NgayPhanCong) VALUES
('LKH01', 'HDV01', N'HDV chính',   '2025-06-01'),
('LKH02', 'HDV01', N'HDV chính',   '2025-07-01'),
('LKH03', 'HDV02', N'HDV chính',   '2025-06-10'),
('LKH03', 'HDV03', N'HDV phụ',     '2025-06-10'),
('LKH04', 'HDV02', N'Trưởng đoàn', '2025-07-20');

-- 18. DANH_GIA (chỉ đánh giá các booking đã hoàn thành)
INSERT INTO DANH_GIA (MaDG, MaBK, MaHDV, DiemTour, DiemHDV, NhanXet, NgayDG) VALUES
('DG01', 'BK001', 'HDV01', 5, 5, N'Tour tổ chức chu đáo, HDV nhiệt tình vui vẻ', '2025-06-14'),
('DG02', 'BK002', 'HDV01', 4, 5, N'Lịch trình hợp lý, HDV hỗ trợ rất tốt',      '2025-06-15'),
('DG03', 'BK004', 'HDV02', 5, 4, N'Biển đẹp, gia đình rất hài lòng',            '2025-06-23');
GO