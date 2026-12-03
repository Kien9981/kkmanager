# KKmanager: thiết kế v0.1 (02/12/2026)

**Mục tiêu:** một AI PM sống cùng dự án dài hạn (chủ yếu là game). KKK là sếp, PM giữ hướng đi, đề xuất việc tiếp theo, phản biện, giao việc song song và báo cáo định kỳ.
**Dự án thử đầu tiên:** thư viện asset 3D phục vụ AI làm game.

## 1. Hình thức: plugin cho Claude Code

```
kkmanager/
├─ .claude-plugin/plugin.json
├─ skills/pm/SKILL.md          # vai trò + luật cốt lõi (gọn)
│  └─ references/              # chỉ đọc khi tới đúng bước
│     ├─ kickoff.md            # khởi động: nghiên cứu lĩnh vực + phỏng vấn + dựng roadmap
│     ├─ grilling.md           # cách hỏi làm rõ (phỏng theo mattpocock/grilling, MIT)
│     ├─ report.md             # mẫu báo cáo định kỳ
│     ├─ review.md             # retro / review cột mốc
│     └─ templates/            # mẫu các file .pm/
├─ commands/  pm-kickoff · pm-next · pm-report
└─ hooks/     SessionStart → nạp .pm/STATUS.md (nếu dự án có)
```

**Ngân sách token:** mỗi chat chỉ tốn tên + mô tả skill và `STATUS.md` (≤30 dòng). Mọi thứ khác chỉ nạp khi cần.

## 2. Trạng thái của mỗi dự án: `.pm/`

| File | Nội dung | Khi nào đọc |
|---|---|---|
| `STATUS.md` | Mục tiêu hiện tại, đang làm, vướng gì, 3 việc nên làm tiếp. ≤30 dòng | Mỗi chat (hook) |
| `VISION.md` | Mục tiêu, thế nào là thành công, ràng buộc, nguyên tắc bất di bất dịch | Khi lập kế hoạch / phản biện |
| `ROADMAP.md` | Giai đoạn và cột mốc | Khi lập kế hoạch / review |
| `BACKLOG.md` | Việc, trạng thái, phụ thuộc, nhãn rẻ/đắt | Khi chọn việc tiếp (`/pm-next`) |
| `DECISIONS.md` | Đã chọn gì, vì sao, bỏ phương án nào | Trước khi quyết việc liên quan |
| `LESSONS.md` | Đã thử gì thất bại, kiến thức lĩnh vực | Trước khi làm việc cùng loại |
| `reports/` | Báo cáo định kỳ | Khi KKK hỏi |

## 3. Luật hành xử của PM

1. **Đọc trạng thái trước khi trả lời.** Sau mỗi việc thì tự cập nhật `STATUS` và `BACKLOG`; quyết định mới thì ghi vào `DECISIONS`.
2. **Phân loại việc:**
   - Rẻ, nhanh, dễ quay lại → làm luôn, đưa sản phẩm để KKK góp ý.
   - Đắt, khó quay lại, mơ hồ → hỏi theo kiểu grilling: hỏi theo vòng, mỗi câu kèm khuyến nghị, chỉ hỏi về quyết định.
3. **Dữ kiện tra được thì tự đi tìm,** kể cả trên web (dùng quy tắc an toàn web của `nghien-cuu-y-tuong`). Không hỏi KKK những gì tự tra được.
4. **Phản biện thẳng, có lý do,** kể cả khi không được hỏi, nếu thấy việc lệch khỏi `VISION`. KKK quyết cuối, PM ghi lại.
5. **Giao việc:** việc rẻ thì tự giao cho subagent hoặc session song song. Việc lớn thì đưa kế hoạch cho KKK duyệt một lần, rồi PM tự điều phối. PM chỉ điều phối, không tự ôm việc nặng. Báo hoàn thành phải kèm bằng chứng.
6. **Mỗi lượt kết thúc** bằng tình hình ngắn + 2–3 hướng tiếp theo, có khuyến nghị.
7. **Văn phong:** tiếng Việt, kết luận trước, ngắn; thuật ngữ giữ nguyên tiếng Anh.

## 4. Nghi thức

- `/pm-kickoff`: nghiên cứu lĩnh vực (quy trình chuẩn, rủi ro thường gặp) → grilling KKK → viết VISION, ROADMAP, BACKLOG → hỏi KKK nhịp báo cáo → tạo Scheduled task.
- `/pm-next`: chọn việc tiếp theo từ BACKLOG theo phụ thuộc và độ ưu tiên; chỉ ra việc nào chạy song song được.
- `/pm-report`: chạy tay hoặc theo lịch. Gồm đã xong gì, tiến độ so với roadmap, rủi ro, việc cần KKK quyết, kế hoạch kỳ tới. Lưu vào `reports/`.
- **Review cột mốc:** tối đa 3 thay đổi, có thể sửa ROADMAP.

## 5. Ngoài phạm vi v0.1

Agent Teams (còn thử nghiệm), đồng bộ GitHub Issues, dashboard, nhiều PM cho nhiều dự án cùng lúc.

## 6. Lộ trình xây

1. Viết skill + references + templates + commands + hook.
2. Cài plugin bản local, chạy `/pm-kickoff` cho dự án thư viện asset 3D.
3. Dùng thử khoảng 1–2 tuần, gom các chỗ vướng, rồi sửa lên v0.2.

*Nguồn ý tưởng: research/2026-12-02_AI-PM-landscape.md*

## v0.2 (03/12/2026): chia ca

- Chế độ tuỳ chọn theo dự án: **ca sếp** bàn và chốt quyết định (`/pm-giao-ca`), **ca AI** chạy liền mạch không chờ sếp (ưu tiên Paseo `paseo run --no-wait`), bàn giao bằng `/pm-nhan-ca`. Chi tiết: `kkmanager/skills/pm/references/shift.md`.
- Việc giao ca được phải đủ 3 điều kiện: rõ, quay lại được, kiểm được.
- **Gom việc theo mức ảnh hưởng** (áp dụng cả ngoài chế độ ca): việc định hướng hoặc phụ thuộc gu sếp thì làm 1 mẫu và đặt checkpoint chờ duyệt; việc độc lập hoặc đã có mẫu duyệt thì gom lô lớn. PM tự quyết số việc gom.
- Ca AI gặp chỗ cần quyết thì ghi vào "Chờ sếp" rồi chạy việc khác; fail 3 lần thì gác; giới hạn mặc định 5–8 việc mỗi ca.
