# KKmanager

AI Project Manager sống cùng dự án dài hạn. Thiết kế: `../DESIGN.md`.

- Skill `pm`: vai trò + luật; tài liệu phụ trong `skills/pm/references/` chỉ đọc khi cần.
- Lệnh: `/pm-kickoff <ý tưởng>`, `/pm-next`, `/pm-report`, `/pm-giao-ca`, `/pm-nhan-ca` (chia ca, xem `skills/pm/references/shift.md`).
- Hook SessionStart: nạp `.pm/STATUS.md` (nếu có) vào đầu mỗi chat.

Cài local:
    claude plugin marketplace add <đường dẫn tới skill_KKmanager>
    claude plugin install kkmanager@kk-local
Sửa xong thì `claude plugin update kkmanager@kk-local` rồi mở chat mới.
