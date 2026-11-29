# IN4533 - Bài tập 02: EduHub mini (PostgreSQL & REST API)

## 1. Thông tin sinh viên
- **Họ và tên:** Trần Phước Sang
- **MSSV:** 0024417900
- **Học phần:** Lập trình Back End (IN4533)

## 2. Cài đặt và kết nối PostgreSQL (Mục 1.1)
- **Cách cài đặt:** Cài đặt trực tiếp PostgreSQL 18.6 trên Windows (chạy dịch vụ ở cổng `5432`), kết nối bằng công cụ dòng lệnh `psql` / `pgAdmin 4` với tài khoản `postgres` và khởi tạo cơ sở dữ liệu `eduhub`.
- **Ảnh chụp màn hình kết nối thành công:**

![Kết nối PostgreSQL thành công](docs/images/psql-connect.png)

## 3. Hướng dẫn chạy bài tập

### 3.1. Chạy cơ sở dữ liệu (Phần 1)
Chạy lần lượt 3 tệp SQL theo thứ tự:
```powershell
psql -h localhost -p 5432 -U postgres -d eduhub -f sql/01-schema.sql
psql -h localhost -p 5432 -U postgres -d eduhub -f sql/02-seed.sql
psql -h localhost -p 5432 -U postgres -d eduhub -f sql/03-queries.sql
```

### 3.2. Chạy Minimal API & Kiểm thử (Phần 3)
1. Cấu hình mật khẩu kết nối PostgreSQL qua biến môi trường hoặc tệp cục bộ `src/appsettings.Development.json` (tệp này đã được loại trừ trong `.gitignore` để không đưa mật khẩu thật lên GitHub):
```powershell
$env:ConnectionStrings__Default="Host=localhost;Port=5432;Database=eduhub;Username=postgres;Password=<MAT_KHAU>"
```
2. Khởi chạy ứng dụng tại cổng `http://localhost:5000`:
```powershell
dotnet run --project src/EduHubApi.csproj
```
3. Kết quả gọi thử endpoint bằng `curl`:

![Kết quả kiểm thử Minimal API](docs/images/api-test.png)
