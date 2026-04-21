-- cách 1
--   1. WHERE: lọc sớm chỉ giữ COMPLETED (giảm dữ liệu xử lý)
--   2. GROUP BY hotel_id
--   3. HAVING: kiểm tra COUNT & AVG
-- cách 2
--   - WHERE: chỉ giữ COMPLETED  giảm dữ liệu ngay từ đầu
--   - GROUP BY: theo hotel_id
--   - HAVING: kiểm tra COUNT & AVG
-- so sánh
-- Cách 1
-- Gây áp lực lớn lên CPU + RAM + I/O
-- cách 2
-- Tối ưu tài nguyên và chuẩn production
 
 SELECT 
    hotel_id
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;