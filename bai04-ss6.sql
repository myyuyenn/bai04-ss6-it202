-- Input: bookings(hotel_id, status, total_price)
-- Output: hotel_id có:
--   + >= 50 đơn COMPLETED
--   + AVG(total_price) > 3,000,000

-- Cách 1: Lọc trễ (bad practice)
-- - GROUP BY toàn bộ dữ liệu
-- - HAVING để lọc điều kiện
-- - Tốn RAM, CPU do xử lý cả dữ liệu không cần

SELECT hotel_id
FROM bookings
GROUP BY hotel_id
HAVING 
    SUM(CASE WHEN status = 'COMPLETED' THEN 1 ELSE 0 END) >= 50
    AND AVG(CASE WHEN status = 'COMPLETED' THEN total_price END) > 3000000;


-- Cách 2: Lọc sớm (tối ưu)
-- - WHERE lọc COMPLETED trước
-- - Ít dữ liệu → nhanh hơn

SELECT hotel_id
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING COUNT(*) >= 50
   AND AVG(total_price) > 3000000;