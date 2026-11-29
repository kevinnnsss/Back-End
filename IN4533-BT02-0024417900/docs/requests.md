# Kiểm thử API bằng `curl`

> Yêu cầu: Tối thiểu 4 lệnh `curl` tương ứng với 4 chức năng ở mục 2.1, kèm mã trạng thái dự kiến.

## 1. Xem danh sách đăng ký của một khoá học
- **Mã trạng thái dự kiến:** `200 OK`
```bash
curl -i http://localhost:5000/api/v1/courses/2/registrations
```

## 2. Tạo đăng ký
- **Mã trạng thái dự kiến:** `201 Created` *(hoặc `409 Conflict` nếu gọi trùng lần 2)*
```bash
curl -i -X POST http://localhost:5000/api/v1/courses/2/registrations \
  -H "Content-Type: application/json" -d '{"memberId": 3}'
```

## 3. Xác nhận đăng ký
- **Mã trạng thái dự kiến:** `200 OK`
```bash
curl -i -X PATCH http://localhost:5000/api/v1/registrations/2 \
  -H "Content-Type: application/json" -d '{"status": "confirmed"}'
```

## 4. Huỷ đăng ký
- **Mã trạng thái dự kiến:** `204 No Content`
```bash
curl -i -X DELETE http://localhost:5000/api/v1/registrations/6
```
