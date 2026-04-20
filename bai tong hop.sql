-- Lỗi xảy ra vì hiểu sai thứ tự ưu tiên AND/OR
-- khóa bẫy : Luôn dùng dấu ngoặc () khi kết hợp AND + OR
-- SQL : 

SELECT
    order_id,
    total_amount,
    status,
    note,
    user_id,
    CASE
        WHEN total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level
FROM Orders
WHERE
    total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND (
        note LIKE '%gấp%'
        OR user_id IS NULL
    )
ORDER BY total_amount DESC
LIMIT 20 OFFSET 40;