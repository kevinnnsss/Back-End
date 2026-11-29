using Npgsql;

var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

var connectionString = builder.Configuration.GetConnectionString("Default")
    ?? throw new InvalidOperationException("Chưa cấu hình ConnectionStrings:Default");

// 1. Endpoint bắt buộc: GET danh sách đăng ký của một khoá học
app.MapGet("/api/v1/courses/{courseId:int}/registrations", async (int courseId) =>
{
    await using var conn = new NpgsqlConnection(connectionString);
    await conn.OpenAsync();

    // Kiểm tra khoá học có tồn tại không
    await using (var checkCmd = new NpgsqlCommand("SELECT 1 FROM courses WHERE id = @courseId", conn))
    {
        checkCmd.Parameters.AddWithValue("courseId", courseId);
        if (await checkCmd.ExecuteScalarAsync() is null)
            return Results.NotFound(new { message = $"Không tìm thấy khoá học id = {courseId}" });
    }

    var danhSach = new List<RegistrationResponse>();
    const string sql = """
        SELECT id, member_id, course_id, status
        FROM registrations
        WHERE course_id = @courseId
        ORDER BY id;
        """;

    await using var cmd = new NpgsqlCommand(sql, conn);
    cmd.Parameters.AddWithValue("courseId", courseId);

    await using var reader = await cmd.ExecuteReaderAsync();
    while (await reader.ReadAsync())
    {
        danhSach.Add(new RegistrationResponse(
            reader.GetInt32(0),
            reader.GetInt32(1),
            reader.GetInt32(2),
            reader.GetString(3)));
    }

    return Results.Ok(danhSach);
});

// 2. Endpoint ghi: POST tạo phiếu đăng ký mới cho khoá học
app.MapPost("/api/v1/courses/{courseId:int}/registrations", async (int courseId, CreateRegistrationRequest req) =>
{
    if (req.MemberId <= 0)
        return Results.BadRequest(new { message = "memberId không hợp lệ." });

    try
    {
        await using var conn = new NpgsqlConnection(connectionString);
        await conn.OpenAsync();

        const string sql = """
            INSERT INTO registrations (member_id, course_id)
            VALUES (@memberId, @courseId)
            RETURNING id, status;
            """;

        await using var cmd = new NpgsqlCommand(sql, conn);
        cmd.Parameters.AddWithValue("memberId", req.MemberId);
        cmd.Parameters.AddWithValue("courseId", courseId);

        await using var reader = await cmd.ExecuteReaderAsync();
        await reader.ReadAsync();

        var created = new RegistrationResponse(
            reader.GetInt32(0),
            req.MemberId,
            courseId,
            reader.GetString(1));

        return Results.Created($"/api/v1/registrations/{created.Id}", created);
    }
    catch (PostgresException ex) when (ex.SqlState == "23505")
    {
        return Results.Problem(
            type: "https://eduhub.vn/probs/duplicate-registration",
            title: "Duplicate Registration",
            statusCode: StatusCodes.Status409Conflict,
            detail: $"Thành viên có id = {req.MemberId} đã đăng ký khoá học có id = {courseId} trước đó.",
            instance: $"/api/v1/courses/{courseId}/registrations");
    }
    catch (PostgresException ex) when (ex.SqlState == "23503")
    {
        return Results.Problem(
            title: "Resource Not Found",
            statusCode: StatusCodes.Status404NotFound,
            detail: "Khoá học hoặc thành viên không tồn tại.");
    }
});

app.Run();

public record CreateRegistrationRequest(int MemberId);
public record RegistrationResponse(int Id, int MemberId, int CourseId, string Status);