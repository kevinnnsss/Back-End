# Thiết kế REST API — EduHub mini

## 2.1. Bảng thiết kế các endpoint của `registrations`

> Lưu ý đề bài: URI dùng **danh từ số nhiều**, **không chứa động từ**.

| Chức năng | Method | URI | Mã thành công | Các mã lỗi có thể gặp |
| :--- | :--- | :--- | :--- | :--- |
| Xem danh sách đăng ký của một khoá học | `GET` | `/api/v1/courses/{courseId}/registrations` | `200 OK` | `400 Bad Request`, `404 Not Found` |
| Tạo đăng ký | `POST` | `/api/v1/courses/{courseId}/registrations` | `201 Created` | `400 Bad Request`, `404 Not Found`, `409 Conflict` |
| Xác nhận đăng ký | `PATCH` | `/api/v1/registrations/{id}` | `200 OK` | `400 Bad Request`, `404 Not Found`, `409 Conflict` |
| Huỷ đăng ký | `DELETE` | `/api/v1/registrations/{id}` | `204 No Content` | `404 Not Found`, `409 Conflict` |

---

## 2.2. Mẫu JSON Request & Response cho chức năng Tạo đăng ký

### Request
```http
POST /api/v1/courses/2/registrations
Content-Type: application/json

{ "memberId": 3 }
```

### Response thành công (`201 Created`)
```json
{ "id": 7, "memberId": 3, "courseId": 2, "status": "pending" }
```

### Response lỗi trùng đăng ký (`409 Conflict` — RFC 9457 `application/problem+json`)
```json
{
  "type": "https://eduhub.vn/probs/duplicate-registration",
  "title": "Duplicate Registration",
  "status": 409,
  "detail": "Thành viên có id = 3 đã đăng ký khoá học có id = 2 trước đó.",
  "instance": "/api/v1/courses/2/registrations"
}
```
