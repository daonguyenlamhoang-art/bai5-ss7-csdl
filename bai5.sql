-- Scalar Subquery trong SELECT = gắn thêm dữ liệu tổng quan vào từng dòng chi tiết
SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM Courses
    ) AS Price_Difference
FROM Courses;