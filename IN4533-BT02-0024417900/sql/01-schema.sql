-- sql/01-schema.sql: Tạo cấu trúc 3 bảng cho hệ thống EduHub mini

-- Xoá bảng cũ theo thứ tự bảng con -> bảng cha để có thể chạy lại từ đầu
DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS members;

-- 1. Bảng thành viên
CREATE TABLE members (
    id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email     VARCHAR(150) NOT NULL UNIQUE
);

-- 2. Bảng khoá học
CREATE TABLE courses (
    id       INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title    VARCHAR(150) NOT NULL,
    capacity INT NOT NULL CHECK (capacity > 0)
);

-- 3. Bảng phiếu đăng ký
CREATE TABLE registrations (
    id            INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    member_id     INT NOT NULL REFERENCES members(id),
    course_id     INT NOT NULL REFERENCES courses(id),
    status        VARCHAR(20) NOT NULL DEFAULT 'pending'
                  CHECK (status IN ('pending', 'confirmed', 'cancelled')),
    registered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (member_id, course_id)
);
