/*
toàn bộ biểu thức NOT IN (1,2,NULL) không bao giờ có thể trả về TRUE. Kết quả cuối cùng là FALSE/UNKNOWN, dẫn đến việc truy vấn ngoài không trả về dòng nào.
*/
/*
Để tránh sập do dữ liệu rác NULL, ta cần lọc bỏ NULL ngay trong Subquery.
Vá bằng mệnh đề:
WHERE course_id IS NOT NULL
*/
SELECT *
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollments e
    WHERE e.course_id = c.id
);