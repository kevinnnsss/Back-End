-- sql/03-queries.sql
-- Lưu ý: Mỗi truy vấn kèm một dòng chú thích mô tả.

-- (a) Họ tên thành viên và tên khoá học của các phiếu confirmed, sắp xếp theo họ tên
SELECT m.full_name, c.title
FROM registrations r
JOIN members m ON r.member_id = m.id
JOIN courses c ON r.course_id = c.id
WHERE r.status = 'confirmed'
ORDER BY m.full_name;

-- (b) Số phiếu đăng ký của từng khoá học, kể cả khoá chưa có phiếu nào
SELECT c.title, COUNT(r.id) AS so_dang_ky
FROM courses c
LEFT JOIN registrations r ON r.course_id = c.id
GROUP BY c.id, c.title;
-- Giải thích: Dùng LEFT JOIN để giữ lại cả những khoá học chưa có phiếu đăng ký nào (đếm ra 0), còn JOIN (INNER JOIN) sẽ làm mất các khoá học đó.

-- (c) Các thành viên chưa đăng ký khoá nào
SELECT m.id, m.full_name, m.email
FROM members m
LEFT JOIN registrations r ON r.member_id = m.id
WHERE r.id IS NULL;