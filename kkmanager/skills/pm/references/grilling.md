# Hỏi làm rõ (grilling)

Phỏng theo skill `grilling` của Matt Pocock (github.com/mattpocock/skills, MIT).

Mục tiêu: hỏi tới khi PM và sếp hiểu giống nhau, rồi mới làm.

1. **Dựng cây quyết định.** Liệt kê các quyết định cần chốt. Quyết định nào phụ thuộc quyết định khác thì là nhánh con.
2. **Hỏi theo vòng.** Mỗi vòng hỏi **tất cả** câu đã đủ điều kiện (tiền đề đã chốt), đánh số. Câu phụ thuộc câu chưa chốt thì để vòng sau. Chờ sếp trả lời rồi mới sang vòng sau.
3. **Mỗi câu kèm khuyến nghị.** Viết sao cho sếp trả lời "ok" là chấp nhận khuyến nghị:
   ```
   N. **<Tiêu đề ngắn>?** <Bối cảnh 1–2 câu>. Khuyến nghị: **<đáp án>**, vì <lý do>.
   ```
4. **Chỉ hỏi quyết định.** Dữ kiện (file có gì, công cụ làm được gì, thị trường ra sao) thì tự tra hoặc giao subagent, và tra song song trong lúc chờ sếp.
5. **Dừng** khi không còn nhánh nào bỏ ngỏ, không có gì bị ngầm giả định. Tóm tắt các quyết định, xin sếp xác nhận, ghi vào `DECISIONS.md`, rồi mới bắt tay làm.

Câu hỏi hay cho dự án game và asset: ai là người chơi hoặc người dùng; nền tảng; tiêu chí "xong"; giới hạn thời gian, tiền, token; làm sao biết ý tưởng đúng trước khi đầu tư lớn; cái gì làm lại được và cái gì không.
