CREATE TABLE DonHang (
    ma_don_hang INT,
    ma_khach_hang INT,
    ngay_dat_hang DATE,
    tong_gia_tri DECIMAL(12, 2)
);
INSERT INTO DonHang (ma_don_hang, ma_khach_hang, ngay_dat_hang, tong_gia_tri) VALUES
(1, 101, '2023-01-20', 350000.00),
(2, 102, '2023-02-10', 1250000.00),
(3, 103, '2023-02-15', 180000.00),
(4, 101, '2023-03-05', 450000.00),
(5, 104, '2023-03-22', 850000.00),
(6, 102, '2023-04-11', 980000.00),
(7, 105, '2023-04-18', 250000.00),
(8, 101, '2023-05-25', 220000.00),
(9, 103, '2023-06-01', 320000.00),
(10, 104, '2023-06-30', 1500000.00),
(11, 102, '2023-07-14', 750000.00),
(12, 101, '2023-08-09', 650000.00),
(13, 106, '2023-09-01', 2800000.00),
(14, 103, '2023-09-20', 250000.00),
(15, 102, '2023-10-10', 1150000.00),
(16, 104, '2023-11-05', 450000.00),
(17, 101, '2023-11-28', 150000.00),
(18, 102, '2023-12-15', 2100000.00);
-- 1. Xây dựng Bảng Dữ liệu Phân tích Khách hàng
	select ma_khach_hang, sum(tong_gia_tri) as tong_chi_tieu, count(ma_don_hang) as tong_so_don_hang,
    avg(tong_gia_tri) as chi_tieu_trung_binh, min(ngay_dat_hang) as ngay_dau_tien, max(ngay_dat_hang) as ngay_gan_nhat
    from DonHang
    group by ma_khach_hang;
-- 2. Thiết kế Hệ thống Phân hạng và Lập luận
/*
                               HỆ THỐNG PHÂN HẠNG KHÁCH HÀNG (Bạc / Vàng / Bạch Kim) 
- HẠNG BẠC
	+ Tiêu chí: tong_chi_tieu < 1,000,000 VND HOẶC tong_so_don_hang < 3
	+ Quyền lợi đề xuất (tăng dần theo hạng):Ưu đãi sinh nhật: mã giảm 10% (một lần) + Tham gia chương trình tích điểm cơ bản (1 điểm = 1.000 VND)
Ghi chú: Hạng Bạc là khách hàng mới, hoặc chi tiêu thấp/không ổn định — mục tiêu là kích hoạt mua lại.
- HẠNG VÀNG
	+ Tiêu chí:1,000,000 VND ≤ tong_chi_tieu < 2,500,000 VND VÀ tong_so_don_hang ≥ 3 VÀ/HOẶC ngay_gan_nhat trong 180 ngày gần nhất (hoạt động tương đối gần)
	+ Quyền lợi đề xuất:Giảm 10–15% cho 1 đơn hàng mỗi tháng (mã dành riêng cho hội viên Vàng) + Miễn phí nâng cấp kích cỡ đồ uống 1 lần/tuần (hoặc ưu đãi tương đương) + Ưu tiên nhận khuyến mãi & thông tin sản phẩm mới
Ghi chú: Vàng là nhóm khách trung thành có mức chi tiêu và tần suất vừa đủ — mục tiêu là chuyển sang Bạch Kim.
- HẠNG BẠCH KIM
	+ Tiêu chí (nhóm cao cấp, nhỏ):tong_chi_tieu ≥ 2,500,000 VND VÀ tong_so_don_hang ≥ 5 VÀ ngay_gan_nhat trong 90 ngày gần nhất (hoạt động thường xuyên)
	+ Quyền lợi đề xuất:Giảm 20% cho mỗi đơn đầu tiên trong tháng (hoặc 1 mã 20%/tháng) + Quà tặng sinh nhật cao cấp (voucher giá trị / đồ uống miễn phí)+ Ưu tiên đặt chỗ/đặt trước (nếu có dịch vụ đặt hàng trước), truy cập sự kiện VIP, chương trình dùng thử sản phẩm mới
Ghi chú: Bạch Kim là nhóm tạo ra phần lớn doanh thu trên đầu khách — ưu tiên giữ chân và khuyến khích giới thiệu bạn bè.
										LẬP LUẬN CHUNG VỀ NGƯỠNG VÀ TIÊU CHÍ 
- Tại sao chọn các chỉ số trên:
	+tong_chi_tieu đo lường giá trị khách hàng (lifetime/period value) — trực tiếp liên quan đến doanh thu.
	+tong_so_don_hang đo tần suất/độ gắn bó — giúp phân biệt khách "vung tiền ít nhưng mua nhiều" và khách "một lần chi lớn".
	+ngay_gan_nhat dùng để đo mức độ hoạt động hiện tại (recency) — rất quan trọng để phân biệt khách còn tích cực hay đã rời.
	+chi_tieu_trung_binh có thể trợ giúp khi cân nhắc khuyến nghị cá nhân (ví dụ, ưu tiên sản phẩm upsell).
- Tại sao các ngưỡng vậy:
	+Mục tiêu là tạo 3 nhóm có ý nghĩa thương mại: Bạch Kim là nhóm nhỏ nhưng có tác động lớn (high-value), Vàng là nhóm tiềm năng để phát triển, Bạc là nhóm mục tiêu cho kích hoạt lại.
	+Các ngưỡng cụ thể (1,000,000 VND, 2,500,000 VND, 3 đơn, 5 đơn, recency 90/180 ngày) là hợp lý cho chuỗi cà phê hướng tới sinh viên — mức giá trung bình đơn hàng thường vài chục ngàn VND, do đó tổng chi tiêu hàng quý/vài tháng ở ngưỡng triệu là phù hợp.
	+ sau khi chạy truy vấn thực tế thấy phân bổ quá chệch (ví dụ quá ít Bạch Kim hoặc quá nhiều Bạc), nên điều chỉnh ngưỡng theo phần trăm (ví dụ top 10% = Bạch Kim, tiếp 20% = Vàng, còn lại = Bạc).
- Cách triển khai thực tế:
	+Chạy truy vấn Bước 1, tính phân phối (percentiles) của tong_chi_tieu và tong_so_don_hang.
	+Nếu cần, chuyển sang ngưỡng dựa trên phần trăm: ví dụ Bạch Kim = top 10% theo tong_chi_tieu kết hợp frequency.
	+Áp dụng quyền lợi theo từng hạng, theo dõi KPI (tăng tần suất, tăng ARPU) trong 1–3 tháng, sau đó điều chỉnh.
*/