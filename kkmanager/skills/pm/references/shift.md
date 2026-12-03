# Chia ca làm việc (tuỳ chọn theo dự án)

Ý tưởng: **ca sếp** dùng để bàn và chốt quyết định, **ca AI** chạy liền mạch không chờ sếp. Chỉ dùng khi `STATUS` ghi "Chế độ ca: bật".

## 1. Giao ca (`/pm-giao-ca`, có sếp)

1. **Nhận ca cũ:** đọc `.pm/SHIFT.md` và báo cáo ca gần nhất trong `.pm/reports/`. Xử lý hết mục "Chờ sếp" (grilling nếu cần). Duyệt hoặc trả lại các kết quả ở checkpoint.
2. **Lọc việc giao ca được.** Một việc phải đủ 3 điều kiện:
   - **Rõ:** đã grilling xong, có spec.
   - **Quay lại được:** làm trên nhánh git hoặc worktree riêng, hoặc chỉ tạo file mới. Không đăng, không xoá, không tiêu tiền, không đụng tài khoản.
   - **Kiểm được:** có tiêu chí xong và cách kiểm (script, QA skill, so với mẫu đã duyệt).

   Thiếu điều nào thì việc đó ở lại ca sếp.
3. **Chia lô theo mức ảnh hưởng.** PM tự quyết số việc gom, nói lý do 1 câu:
   - **Việc định hướng**: kết quả quyết định cách làm nhiều việc sau (asset hoặc mẫu đầu tiên của một bộ, style, pipeline, cấu trúc dữ liệu), hoặc phụ thuộc gu của sếp. **Không gom.** Làm bản nhỏ (1 mẫu) rồi đặt **checkpoint**: dừng nhánh đó chờ sếp duyệt, sau đó mới nhân rộng.
   - **Việc độc lập, ít ảnh hưởng, hoặc đã có mẫu được duyệt**: gom lô lớn, chạy cả ca.
   - **Nghi "tưởng hiểu nhau"**: làm thử 1 cái trước, đừng làm 20 cái.
   - Sai một việc mà phải làm lại nhiều việc khác → việc đó cần checkpoint.
4. **Viết `.pm/SHIFT.md`** theo mẫu `templates/SHIFT.md`: hàng đợi (spec, tiêu chí xong, cách kiểm, phụ thuộc, checkpoint), giới hạn ca (mặc định 5–8 việc), điều kiện dừng. Đọc lại tóm tắt cho sếp chốt.
5. **Bật ca AI:**
   - Có Paseo (`paseo` chạy được): `paseo run --no-wait --provider <provider sếp chọn> [--mode bypassPermissions] --title "Ca AI <ngày>" --cwd <thư mục dự án> "Dùng skill pm, chạy ca AI theo references/shift.md mục 2"`. Ghi agent ID vào `SHIFT.md`.
   - Không có Paseo: mở một session nền với cùng prompt, hoặc dùng Scheduled task chạy 1 lần.
   - **Quyền ca AI:** theo dòng "Quyền ca AI" trong `STATUS`. Ghi `bypass` → thêm `--mode bypassPermissions`, không hỏi lại. Chưa có → hỏi sếp một lần rồi ghi vào `STATUS`. Khi bypass, các điều cấm ở mục 2 chỉ còn là luật tự giác, nên ca AI luôn làm trên nhánh hoặc worktree riêng để dễ quay lại.

## 2. Ca AI (không có sếp)

- Đọc `SHIFT.md` → chạy hàng đợi theo phụ thuộc. Việc độc lập thì giao subagent hoặc worker song song, không cho hai worker sửa cùng file. Mỗi việc chạy trong context mới.
- **Gặp chỗ cần quyết** hoặc chạm checkpoint → **không chờ**. Ghi vào mục "Chờ sếp" (câu hỏi + khuyến nghị), gác việc đó và các việc phụ thuộc nó, chạy việc khác.
- **Fail 3 lần** cùng một việc → dừng việc đó, ghi `LESSONS`, chuyển việc khác.
- Xong việc → cập nhật trạng thái trong `SHIFT.md` kèm bằng chứng (file, kết quả kiểm tra). Commit trên nhánh riêng nếu có git.
- **Dừng ca** khi: hết hàng đợi chạy được, đủ giới hạn việc, gần chạm giới hạn quota hoặc usage, hoặc mọi việc còn lại đều đang chờ sếp.
- Trước khi dừng: viết báo cáo bàn giao (mục 3).
- Tuyệt đối không: đăng, gửi, xoá, mua, đổi cấu hình hệ thống, merge vào nhánh chính, sửa `VISION`.

## 3. Bàn giao (`/pm-nhan-ca` hoặc cuối ca AI)

Viết `.pm/reports/ca-YYYY-MM-DD.md` (≤40 dòng):

```
# Bàn giao ca <ngày>
**Một câu:** <xong x/y việc, có gì cần sếp xem ngay>
## Xong (kèm bằng chứng)
## Chờ sếp duyệt (checkpoint): <việc> → xem ở <file/nhánh>
## Chờ sếp quyết: 1. <câu hỏi> Khuyến nghị: <...>
## Gác / fail: <việc> → <lý do>
## Đề xuất ca tới
```

Cập nhật `STATUS` và `BACKLOG`. Sếp nhận ca bằng `/pm-giao-ca` vào phiên sau.
