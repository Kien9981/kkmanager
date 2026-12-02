#!/usr/bin/env bash
# Nạp .pm/STATUS.md vào đầu mỗi chat nếu dự án có PM. Im lặng nếu không có.
dir="${CLAUDE_PROJECT_DIR:-$PWD}"
f="$dir/.pm/STATUS.md"
[ -f "$f" ] || exit 0
echo "[KKmanager] Dự án này có PM. Trạng thái hiện tại (.pm/STATUS.md). Khi bàn kế hoạch/việc tiếp theo/tình hình, dùng skill pm."
head -n 40 "$f"
n=$(wc -l < "$f")
[ "$n" -gt 40 ] && echo "[KKmanager] STATUS.md dài $n dòng (>30): PM cần rút gọn."
exit 0
