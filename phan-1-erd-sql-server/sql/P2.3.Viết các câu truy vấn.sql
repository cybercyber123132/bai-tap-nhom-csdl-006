USE QuanLyDatTourDuLich;
GO

-- ============================================================
-- 1. Danh sách lịch khởi hành còn chỗ theo tour và theo ngày
-- ============================================================
SELECT 
    t.MaTour,
    t.TenTour,
    lkh.MaLKH,
    lkh.NgayKhoiHanh,
    lkh.NgayVe,
    lkh.SoChoToiDa,
    lkh.SoChoDaDat,
    (lkh.SoChoToiDa - lkh.SoChoDaDat) AS SoChoConLai,
    lkh.GiaTour,
    lkh.TrangThai
FROM LICH_KHOI_HANH lkh
JOIN TOUR t ON lkh.MaTour = t.MaTour
WHERE (lkh.SoChoToiDa - lkh.SoChoDaDat) > 0
  AND lkh.TrangThai = N'Còn chỗ'
ORDER BY lkh.NgayKhoiHanh ASC, t.MaTour;

-- ============================================================
-- 2. Chi tiết một booking (ví dụ BK001): khách đi, loại vé,
--    dịch vụ, khuyến mãi, tổng tiền và số tiền đã thanh toán
-- ============================================================
-- 2a. Thông tin tổng quan booking + khuyến mãi + số tiền đã thanh toán
SELECT 
    bk.MaBK,
    kh.HoTen AS NguoiDat,
    t.TenTour,
    lkh.NgayKhoiHanh,
    km.TenKM,
    bk.SoNguoi,
    bk.TongTienGoc,
    bk.TienGiam,
    bk.TongTien,
    ISNULL(SUM(CASE 
        WHEN tt.LoaiGiaoDich IN ('DAT_COC', 'THANH_TOAN') AND tt.TrangThai = N'Thành công' THEN tt.SoTien
        WHEN tt.LoaiGiaoDich = 'HOAN_TIEN' AND tt.TrangThai = N'Thành công' THEN -tt.SoTien
        ELSE 0 
    END), 0) AS DaThanhToan,
    bk.TongTien - ISNULL(SUM(CASE 
        WHEN tt.LoaiGiaoDich IN ('DAT_COC', 'THANH_TOAN') AND tt.TrangThai = N'Thành công' THEN tt.SoTien
        WHEN tt.LoaiGiaoDich = 'HOAN_TIEN' AND tt.TrangThai = N'Thành công' THEN -tt.SoTien
        ELSE 0 
    END), 0) AS ConNo
FROM BOOKING bk
JOIN KHACH_HANG kh      ON bk.MaKH  = kh.MaKH
JOIN LICH_KHOI_HANH lkh ON bk.MaLKH = lkh.MaLKH
JOIN TOUR t             ON lkh.MaTour = t.MaTour
LEFT JOIN KHUYEN_MAI km ON bk.MaKM  = km.MaKM
LEFT JOIN THANH_TOAN tt ON bk.MaBK  = tt.MaBK
WHERE bk.MaBK = 'BK001'
GROUP BY bk.MaBK, kh.HoTen, t.TenTour, lkh.NgayKhoiHanh, km.TenKM,
         bk.SoNguoi, bk.TongTienGoc, bk.TienGiam, bk.TongTien;

-- 2b. Danh sách khách đi và loại vé của booking BK001
SELECT 
    ct.STT,
    ct.HoTen AS TenKhachDi,
    lv.TenLV AS LoaiVe,
    ct.DonGia
FROM CHI_TIET_BOOKING ct
JOIN LOAI_VE lv ON ct.MaLV = lv.MaLV
WHERE ct.MaBK = 'BK001'
ORDER BY ct.STT;

-- 2c. Danh sách dịch vụ đi kèm của booking BK001
SELECT 
    dv.MaDV,
    dv.TenDV,
    bkdv.SoLuong,
    bkdv.DonGia,
    (bkdv.SoLuong * bkdv.DonGia) AS ThanhTienDichVu
FROM BOOKING_DICHVU bkdv
JOIN DICH_VU dv ON bkdv.MaDV = dv.MaDV
WHERE bkdv.MaBK = 'BK001';

-- ============================================================
-- 3. Doanh thu theo tour, theo loại tour và theo tháng
--    (Không tính các booking có trạng thái 'Đã hủy')
-- ============================================================
-- 3a. Doanh thu theo Tour
SELECT 
    t.MaTour,
    t.TenTour,
    COUNT(bk.MaBK) AS SoBookingHopLe,
    ISNULL(SUM(bk.TongTien), 0) AS TongDoanhThu
FROM TOUR t
LEFT JOIN LICH_KHOI_HANH lkh ON t.MaTour = lkh.MaTour
LEFT JOIN BOOKING bk ON lkh.MaLKH = bk.MaLKH AND bk.TrangThai <> N'Đã hủy'
GROUP BY t.MaTour, t.TenTour
ORDER BY TongDoanhThu DESC;

-- 3b. Doanh thu theo Loại tour
SELECT 
    lt.MaLoai,
    lt.TenLoai,
    COUNT(bk.MaBK) AS SoBookingHopLe,
    ISNULL(SUM(bk.TongTien), 0) AS TongDoanhThu
FROM LOAI_TOUR lt
LEFT JOIN TOUR t ON lt.MaLoai = t.MaLoai
LEFT JOIN LICH_KHOI_HANH lkh ON t.MaTour = lkh.MaTour
LEFT JOIN BOOKING bk ON lkh.MaLKH = bk.MaLKH AND bk.TrangThai <> N'Đã hủy'
GROUP BY lt.MaLoai, lt.TenLoai
ORDER BY TongDoanhThu DESC;

-- 3c. Doanh thu theo Tháng (dựa trên NgayDat)
SELECT 
    YEAR(bk.NgayDat)  AS Nam,
    MONTH(bk.NgayDat) AS Thang,
    COUNT(bk.MaBK)    AS SoBookingHopLe,
    SUM(bk.TongTien)  AS TongDoanhThu
FROM BOOKING bk
WHERE bk.TrangThai <> N'Đã hủy'
GROUP BY YEAR(bk.NgayDat), MONTH(bk.NgayDat)
ORDER BY Nam, Thang;

-- ============================================================
-- 4. Lịch làm việc của hướng dẫn viên và điểm đánh giá trung bình
-- ============================================================
-- 4a. Lịch làm việc của từng HDV
SELECT 
    hdv.MaHDV,
    hdv.HoTen,
    pc.VaiTro,
    lkh.MaLKH,
    t.TenTour,
    lkh.NgayKhoiHanh,
    lkh.NgayVe
FROM HUONG_DAN_VIEN hdv
JOIN PHAN_CONG pc       ON hdv.MaHDV = pc.MaHDV
JOIN LICH_KHOI_HANH lkh ON pc.MaLKH  = lkh.MaLKH
JOIN TOUR t             ON lkh.MaTour = t.MaTour
ORDER BY hdv.MaHDV, lkh.NgayKhoiHanh;

-- 4b. Điểm đánh giá trung bình và số ngôn ngữ của từng HDV
SELECT 
    hdv.MaHDV,
    hdv.HoTen,
    COUNT(DISTINCT dg.MaDG) AS SoLuotDanhGia,
    CAST(AVG(CAST(dg.DiemHDV AS FLOAT)) AS DECIMAL(3,2)) AS DiemHDV_TrungBinh,
    CAST(AVG(CAST(dg.DiemTour AS FLOAT)) AS DECIMAL(3,2)) AS DiemTour_TrungBinh
FROM HUONG_DAN_VIEN hdv
LEFT JOIN DANH_GIA dg ON hdv.MaHDV = dg.MaHDV
GROUP BY hdv.MaHDV, hdv.HoTen
ORDER BY DiemHDV_TrungBinh DESC;

-- ============================================================
-- 5. Tỷ lệ lấp đầy chỗ (SoChoDaDat / SoChoToiDa) của từng lịch khởi hành
-- ============================================================
SELECT 
    lkh.MaLKH,
    t.TenTour,
    lkh.NgayKhoiHanh,
    lkh.SoChoDaDat,
    lkh.SoChoToiDa,
    CAST(lkh.SoChoDaDat * 100.0 / lkh.SoChoToiDa AS DECIMAL(5,2)) AS TyLeLapDay_PhanTram
FROM LICH_KHOI_HANH lkh
JOIN TOUR t ON lkh.MaTour = t.MaTour
ORDER BY TyLeLapDay_PhanTram DESC;

-- ============================================================
-- 6. Mức độ sử dụng khuyến mãi và dịch vụ đi kèm
-- ============================================================
-- 6a. Thống kê mức độ sử dụng khuyến mãi
SELECT 
    km.MaKM,
    km.TenKM,
    COUNT(bk.MaBK) AS SoLanSuDung,
    ISNULL(SUM(bk.TienGiam), 0) AS TongTienDaGiam
FROM KHUYEN_MAI km
LEFT JOIN BOOKING bk ON km.MaKM = bk.MaKM AND bk.TrangThai <> N'Đã hủy'
GROUP BY km.MaKM, km.TenKM
ORDER BY SoLanSuDung DESC;

-- 6b. Thống kê mức độ sử dụng dịch vụ đi kèm
SELECT 
    dv.MaDV,
    dv.TenDV,
    COUNT(bkdv.MaBK) AS SoBookingSuDung,
    ISNULL(SUM(bkdv.SoLuong), 0) AS TongSoLuong,
    ISNULL(SUM(bkdv.SoLuong * bkdv.DonGia), 0) AS TongDoanhThuDichVu
FROM DICH_VU dv
LEFT JOIN BOOKING_DICHVU bkdv ON dv.MaDV = bkdv.MaDV
LEFT JOIN BOOKING bk ON bkdv.MaBK = bk.MaBK AND bk.TrangThai <> N'Đã hủy'
GROUP BY dv.MaDV, dv.TenDV
ORDER BY TongDoanhThuDichVu DESC;
GO