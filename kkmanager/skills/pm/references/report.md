# Báo cáo định kỳ (`/pm-report`)

1. Đọc `STATUS`, `ROADMAP`, `BACKLOG`, báo cáo gần nhất trong `.pm/reports/`. Có git thì xem commit từ lần báo cáo trước.
2. Viết `.pm/reports/YYYY-MM-DD.md` theo mẫu dưới, ≤40 dòng, tiếng Việt, kết luận trước:

```
# Báo cáo <ngày> (kỳ trước: <ngày>)
**Một câu:** <dự án đang tốt / chậm / lạc hướng, vì sao>
## Đã xong
- ... (kèm bằng chứng: file, link, kết quả kiểm tra)
## Tiến độ so với roadmap
Cột mốc hiện tại: <tên>, ~<x>% · dự kiến xong: <ngày hoặc "chưa rõ">
## Rủi ro và vướng mắc
- <rủi ro> → <đề xuất xử lý>
## Cần sếp quyết
1. <câu hỏi> Khuyến nghị: <...>
## Kế hoạch kỳ tới
- <2–4 việc, đánh dấu việc chạy song song được>
```

3. Cập nhật `STATUS` nếu có thay đổi.
4. Chạy theo lịch (không có sếp ở đó): chỉ đọc, viết báo cáo, cập nhật `.pm/`. **Không** tự làm việc đắt hay khó quay lại; đưa nó vào mục "Cần sếp quyết".
