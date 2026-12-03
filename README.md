# KKmanager: AI Project Manager cho Claude Code

Một "PM" sống cùng dự án dài hạn (thiết kế cho game và asset 3D, dùng được cho dự án khác). Bạn là sếp, PM:
- giữ trạng thái dự án trong thư mục `.pm/` (tầm nhìn, roadmap, backlog, quyết định, bài học);
- tự nạp tình hình vào đầu mỗi chat, đề xuất việc tiếp theo và việc nào chạy song song;
- việc rẻ thì làm luôn, việc đắt hoặc mơ hồ thì hỏi làm rõ theo vòng (mỗi câu kèm khuyến nghị);
- phản biện khi yêu cầu lệch mục tiêu; báo cáo định kỳ;
- (tuỳ chọn) **chia ca**: ca sếp bàn và chốt, ca AI chạy liền mạch (ưu tiên qua Paseo). Việc định hướng thì làm 1 mẫu, chờ duyệt rồi mới nhân rộng.

Chi phí: ~260 token cố định mỗi chat + `STATUS.md` (≤30 dòng) ở dự án có `.pm/`.

## Cài đặt

Yêu cầu: Claude Code (CLI, desktop app, hoặc IDE extension).

**Cách 1, từ GitHub (khuyên dùng, cập nhật dễ):**

```bash
claude plugin marketplace add Kien9981/kkmanager
claude plugin install kkmanager@kk-local
```

**Cách 2, từ file zip:** giải nén vào một thư mục cố định (plugin đọc file từ đây, đừng xoá), mở terminal trong thư mục đó rồi chạy `claude plugin marketplace add "$PWD"` và lệnh install như trên.

Xong thì mở chat mới, gõ `/pm-kickoff <ý tưởng dự án>` trong thư mục dự án của bạn.

**Dùng nhiều tài khoản Claude / Paseo** (mỗi provider có `CLAUDE_CONFIG_DIR` riêng): cài thêm cho từng thư mục cấu hình:

```bash
CLAUDE_CONFIG_DIR=~/.claude-khac claude plugin marketplace add Kien9981/kkmanager
CLAUDE_CONFIG_DIR=~/.claude-khac claude plugin install kkmanager@kk-local
```

## Cách dùng

| Lệnh | Làm gì |
|---|---|
| `/pm-kickoff <ý tưởng>` | Nghiên cứu lĩnh vực, hỏi làm rõ, tạo `.pm/`, hỏi nhịp báo cáo và đặt lịch |
| `/pm-next` | Chọn việc tiếp theo, chỉ ra việc chạy song song được |
| `/pm-report` | Viết báo cáo vào `.pm/reports/` |
| `/pm-giao-ca` | Ca sếp: nhận ca cũ, chốt quyết định, giao hàng đợi cho ca AI chạy liền mạch |
| `/pm-nhan-ca` | Xem bàn giao của ca AI: xong gì, cần duyệt gì, chờ quyết gì |

Hoặc cứ nói tự nhiên: "tiếp theo làm gì?", "tình hình dự án sao rồi?".

## Cập nhật / gỡ

```bash
claude plugin marketplace update kk-local
claude plugin update kkmanager@kk-local
claude plugin uninstall kkmanager@kk-local
```

## Tuỳ biến

Sửa luật trong `kkmanager/skills/pm/SKILL.md`, quy trình trong `kkmanager/skills/pm/references/`, mẫu `.pm/` trong `references/templates/`. Thiết kế gốc: `DESIGN.md`. Nghiên cứu các framework tương tự: `research/`.

License: MIT.
