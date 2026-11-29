-- sql/02-seed.sql: Dữ liệu mẫu cho hệ thống EduHub mini

-- Xoá dữ liệu cũ và đặt lại bộ đếm ID về 1 để chạy lại nhiều lần không lỗi
TRUNCATE TABLE registrations, courses, members RESTART IDENTITY CASCADE;

-- 1. Thêm 5 thành viên (thành viên thứ 5 chưa đăng ký khoá học nào)
INSERT INTO members (full_name, email) VALUES
    ('Trần Phước Sang', 'sang.tran@eduhub.vn'),
    ('Nguyễn Minh Anh', 'minhanh.nguyen@eduhub.vn'),
    ('Lê Hoàng Nam', 'hoangnam.le@eduhub.vn'),
    ('Phạm Thuỳ Trang', 'thuytrang.pham@eduhub.vn'),
    ('Võ Quốc Huy', 'quochuy.vo@eduhub.vn');

-- 2. Thêm 4 khoá học (khoá học thứ 4 chưa có phiếu đăng ký nào để kiểm tra LEFT JOIN)
INSERT INTO courses (title, capacity) VALUES
    ('Lập trình Back End với ASP.NET Core', 40),
    ('Thiết kế Cơ sở dữ liệu PostgreSQL', 35),
    ('Phát triển RESTful Web API thực chiến', 30),
    ('Triển khai ứng dụng với Docker cơ bản', 25);

-- 3. Thêm 6 phiếu đăng ký (đủ 3 trạng thái; thành viên số 5 chưa đăng ký khoá nào)
INSERT INTO registrations (member_id, course_id, status) VALUES
    (1, 1, 'confirmed'),
    (1, 2, 'pending'),
    (2, 1, 'confirmed'),
    (2, 2, 'cancelled'),
    (3, 1, 'confirmed'),
    (4, 3, 'pending');
