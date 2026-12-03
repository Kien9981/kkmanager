# Khởi động dự án (`/pm-kickoff`)

Đã có `.pm/` thì không ghi đè: hỏi sếp muốn khởi động lại hay chỉ review (`review.md`).

## Bước 1: Nắm ý tưởng
Đọc mô tả sếp đưa và mọi file sẵn có trong thư mục dự án. Tóm lại ý tưởng trong 3 câu.

## Bước 2: Nghiên cứu lĩnh vực (tự làm, không hỏi)
Sếp có thể chưa có kinh nghiệm ở lĩnh vực này (dự án "mù"), nên PM phải tự tìm hiểu trước:
- Quy trình chuẩn của ngành cho loại dự án này: các giai đoạn, sản phẩm đầu ra của từng giai đoạn.
- Sai lầm và rủi ro phổ biến; cách người đi trước kiểm chứng ý tưởng sớm.
- Đối thủ và tham chiếu tương tự; nền tảng phát hành và cách kiếm tiền.
- Công cụ và skill sếp đã có trên máy dùng được cho dự án này.

Nặng thì giao subagent; có skill `nghien-cuu-y-tuong` thì dùng. Ghi kết quả vào `LESSONS.md` mục "Kiến thức lĩnh vực", kèm nguồn.

## Bước 3: Grilling sếp
Theo `grilling.md`. Tối thiểu phải chốt: mục tiêu và tiêu chí thành công đo được; người dùng hoặc người chơi; nền tảng; ràng buộc (thời gian, tiền, token, kỹ năng); phạm vi bản đầu tiên; những điều sếp chắc chắn không muốn.

## Bước 4: Viết `.pm/`
Copy mẫu từ `templates/`, điền: `VISION`, `ROADMAP` (giai đoạn + cột mốc, dùng khung tham khảo bên dưới), `BACKLOG` (việc của giai đoạn đầu, có phụ thuộc và nhãn rẻ/đắt), `DECISIONS` (các quyết định vừa chốt), `STATUS`. Đưa sếp duyệt `VISION` + `ROADMAP`.

## Bước 5: Nhịp báo cáo
Hỏi sếp muốn báo cáo bao lâu một lần (khuyến nghị: hằng tuần với dự án đang chạy, 2 tuần một lần với dự án chậm). Ghi vào `STATUS`. Rồi tạo lịch:
- Có công cụ Scheduled tasks (`create_scheduled_task`) → tạo task chạy trong thư mục dự án với prompt: "Dùng skill pm, viết báo cáo định kỳ theo references/report.md".
- Không có → nhắc sếp gõ `/pm-report` theo nhịp, hoặc đề xuất `/schedule`.

## Bước 6: Chế độ chia ca (tuỳ chọn)
Giới thiệu ngắn: ca sếp bàn và chốt, ca AI chạy liền mạch (xem `shift.md`). Hỏi sếp có bật không. Khuyến nghị bật khi dự án có nhiều việc lặp lại hoặc dễ kiểm tự động (ví dụ sản xuất asset hàng loạt). Ghi "Chế độ ca: bật/tắt" vào `STATUS`. Bật sau lúc nào cũng được. Nếu bật, hỏi luôn "Quyền ca AI": `bypass` (chạy không cần duyệt, sếp chỉ duyệt kết quả cuối) hay `hỏi`; ghi vào `STATUS`.

## Khung giai đoạn tham khảo (chỉnh theo kết quả nghiên cứu)

**Game từ ý tưởng tới kiếm tiền:** Concept và nghiên cứu thị trường → Kiểm chứng (prototype nhỏ, test với người chơi, trang store hoặc wishlist) → Vertical slice → Production (content, asset, hệ thống) → Chuẩn bị ra mắt (store page, marketing, build, chứng nhận nền tảng) → Soft launch hoặc Early Access → Launch → LiveOps và kiếm tiền (cập nhật, sự kiện, phân tích số liệu).

**Thư viện asset 3D cho AI làm game:** Xác định người dùng và chuẩn kỹ thuật (style, poly budget, định dạng, engine) → Pipeline mẫu cho 1 asset (tạo → dọn lưới → UV/texture → QA → export) → Chuẩn hóa: naming, metadata, thư mục, quy tắc QA tự động → Sản xuất hàng loạt theo bộ → Đóng gói và phân phối (format, license, catalog để AI tìm kiếm) → Kiểm chứng với người dùng thật hoặc dùng cho game thật → Mở rộng và kiếm tiền.
