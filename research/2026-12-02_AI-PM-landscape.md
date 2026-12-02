# Nghiên cứu: các dự án "AI Project Manager" mới nhất (tính đến 02/12/2026)

**Giả định phạm vi:** tìm công cụ/framework giúp AI "sống cùng" dự án dài hạn: giữ trí nhớ và roadmap, tự đề xuất bước tiếp theo, phản biện, điều phối agent làm song song. Ưu tiên thứ chạy được với Claude Code. Khung thời gian 2025 đến 12/2026.

## 1. Tóm tắt

- **Chưa có dự án nào đúng y ý tưởng "AI PM tâm huyết, đa lĩnh vực".** Gần như toàn bộ hệ sinh thái (BMAD, GSD, Spec Kit, OpenSpec, Task Master, CCPM, Agent OS) là **khung phát triển phần mềm theo spec**. Các khung này giả định bạn đã biết mình muốn gì, và đều chỉ áp dụng cho code [3][8][13].
- Mảng này phát triển rất mạnh trong 2026. BMAD khoảng 53k sao, lên v6.12 tháng 9/2026 [2]. GSD khoảng 59k sao, nhưng có tin repo gốc đã bị archive tháng 6/2026 [6][7]. Spec Kit được cho là trên 100k sao [3]. Mảng "trí nhớ bền vững cho agent" nở rộ: agentmem, projectmem, claude-mem... [1].
- **Lời chê lặp lại nhiều nhất là "nghi thức quá nặng".** BMAD bị gọi là "waterfall bằng markdown", "đốt token" [9]. Spec Kit có một benchmark mất hơn 3,5 giờ so với 23 phút làm kiểu thường [9]. GSD bị đánh giá "skip" vì chỉ dành cho code, còn với việc không phải code thì artifact là "trình diễn" [5].
- **Kết luận cho mình:** nên **tự xây một PM skill gọn**, "mượn" các pattern đã được kiểm chứng (liệt kê ở mục 4), thay vì cài nguyên một framework nặng.

## 2. Bảng so sánh

| Dự án | Bản chất | Độ phổ biến (2026) | Điểm mạnh nên học | Điểm yếu | Hợp với KKK? |
|---|---|---|---|---|---|
| **BMAD Method** | Đội AI đóng vai (Analyst, PM "John", Architect, SM, Dev, QA...), đi PRD → epic → story | ~53k sao, v6.12 (09/2026) [2] | Vai trò PM rõ ràng, có lệnh "correct-course" để chỉnh hướng giữa chừng [2] | Rất nặng, bị gọi là "cargo cult", sai giả định sớm thì bị khuếch đại qua các vai [8][9] | Học ý tưởng vai trò, không cài nguyên |
| **GSD (Get Shit Done)** | Lớp quản lý context: bộ file PROJECT/REQUIREMENTS/ROADMAP/STATE/PLAN/SUMMARY, chạy song song theo "đợt", mỗi worker một context mới | ~59k sao; repo gốc có thể đã archive 06/2026, chuyển sang fork cộng đồng [chưa chắc] [6][7] | **Chống "context rot"** bằng state ngoài file. Orchestrator chỉ điều phối, không tự làm việc nặng [5] | Chỉ cho code, setup tốn, "chốt quyết định trước khi điều tra" [5] | Học bộ file STATE và cơ chế orchestrator |
| **GitHub Spec Kit** | Viết spec → plan → tasks, không phụ thuộc agent nào | >100k sao [chưa chắc] [3] | Có file "constitution" (nguyên tắc dự án) [8] | Spec, task và code dễ lệch nhau; chậm với việc nhỏ [8][9] | Học ý tưởng constitution |
| **OpenSpec** | Spec nhẹ theo từng thay đổi (ADDED/MODIFIED/REMOVED) | Đang lên [4] | Mỗi thay đổi có đề xuất → delta → kết quả, xong thì lưu quyết định bền vào tài liệu chính [8] | Phải tự quản lý lệch spec [4] | Học cách "lưu trữ quyết định" |
| **Task Master** | Biến PRD thành đồ thị task có phụ thuộc, có lệnh `next` | v0.43.1 (03/2026), vẫn được bảo trì [10] | **Lệnh `next`**, chấm độ phức tạp từng task [3] | Agent tốn công cập nhật metadata hơn làm việc thật; license có Commons Clause [3][8] | Học lệnh "next" |
| **CCPM** | PM cho Claude Code: PRD → epic → GitHub Issues → nhiều agent song song trong worktree | ~4,7k–8,4k sao; đã chuyển sang dạng **Agent Skill** [11] | Dùng worktree để làm song song không đụng file nhau; nên giữ dưới khoảng 10 task cùng lúc [11] | Gắn chặt GitHub và code | Học cách giao việc song song |
| **Agent OS v3** | File mission/roadmap/tech-stack + "standards" | v3 ra 01/2026 [12] | Tầng "product" (mission, roadmap) tách khỏi spec từng tính năng | Bị rút gọn nhiều lệnh, tài liệu mâu thuẫn [12] | Học cấu trúc mission/roadmap |
| **Superpowers** (obra) | Skill tự kích hoạt: brainstorm → plan → subagent → review 2 lớp → verify | Phổ biến [8] | Tách người làm và người review (context mới) | Chạy cả quy trình cho việc sửa 3 dòng là "vô lý" [8] | Học bước review tách riêng |
| **Mảng memory** (agentmem, projectmem, claude-mem...) | Trí nhớ bền cho agent, tự ghi quyết định và nạp lại khi mở session | Nhiều repo mới 2026 [1] | projectmem: **cảnh báo agent trước khi lặp lại cách đã thất bại** [1] | Chỉ là trí nhớ, không phải PM [1] | Học: nhật ký "đã thử, đã fail" |
| **AI Chief of Staff** (willLin-creator, Kortix...) | AI "chánh văn phòng" chủ động: nhắc việc, review tuần, đẩy báo cáo | Repo nhỏ, 0 sao [14] | **Retro hằng tuần (tối đa 3 thay đổi)**; thái độ mặc định "thách thức ưu tiên của bạn"; lỗi lặp lại thì biến thành hook ép buộc [14] | Chưa được kiểm chứng, không chạy ngay được [14] | **Gần ý tưởng KKK nhất về tinh thần** |

## 3. Tính năng có sẵn trong Claude Code (2026) nên tận dụng

- **Subagent có trí nhớ riêng** (field `memory`, từ v2.1.33, 02/2026) [1].
- **Subagent chạy nền**, xong thì báo lại cho session cha [15].
- **Agent Teams:** các session nói chuyện trực tiếp với nhau. Vẫn ở dạng thử nghiệm, mặc định tắt [15].
- **Routines / scheduled tasks:** chạy theo lịch hoặc theo sự kiện. Dùng được cho "báo cáo sáng" hoặc "review tuần" [15].
- **Hook SessionStart:** tự nạp STATUS dự án mỗi khi mở chat.
- Máy KKK đã có **Paseo** (có schedules, heartbeats). Cần kiểm tra xem dùng được làm "nhịp tim" cho PM không [chưa kiểm tra].

## 4. Các pattern nên "mượn" cho PM skill của KKK

1. **State nằm ngoài chat, gọn và có giới hạn kích thước** (GSD, Memory Bank): VISION, ROADMAP, STATE/STATUS, DECISIONS, KNOWLEDGE, và nhật ký "đã thử và thất bại" (projectmem).
2. **Constitution ngắn** (Spec Kit): nguyên tắc và mục tiêu bất di bất dịch. Chỉ nạp khi lập kế hoạch hoặc review, không nạp mỗi lượt [8].
3. **Lệnh `next` dựa trên đồ thị phụ thuộc** (Task Master): chỉ chạy song song những việc độc lập [3][8].
4. **Orchestrator không tự làm việc nặng** (GSD): PM lập kế hoạch và giao việc, worker làm trong context mới [5].
5. **Review tách riêng, context mới, 2 lớp:** đúng yêu cầu chưa, rồi chất lượng ra sao (Superpowers) [8].
6. **Báo cáo hoàn thành phải có bằng chứng:** đã chạy gì, kết quả, diễn giải 1 dòng [8].
7. **Người duyệt ở điểm đòn bẩy cao** (duyệt kế hoạch, không duyệt từng bước) [8].
8. **Retro tuần, tối đa 3 thay đổi** và **thái độ phản biện mặc định** (AI Chief of Staff) [14].
9. **Lỗi lặp lại thì biến thành hook ép buộc**, không chỉ ghi chú [14].
10. **Lệnh ít mà chắc:** mỗi lệnh khai báo rõ đầu vào, đầu ra và điều kiện hoàn thành [8].
11. **Chế độ nhanh cho việc nhỏ** để tránh "nghi thức thừa" [5][8].

**Phần không ai làm (cơ hội riêng của KKK):**
- **Giai đoạn "dự án mù"**: PM tự nghiên cứu lĩnh vực mới (quy trình chuẩn ngành, rủi ro thường gặp) trước khi lập roadmap.
- **Đa lĩnh vực**: game, 3D, Blender, kinh doanh, không chỉ code.

## 5. Giới hạn

- Search khoảng 13 truy vấn. Đọc sâu 3 trang: vanja.io, ai-playbooks, ai-chief-of-staff. Bài Medium so sánh GSD/Spec Kit/OpenSpec/Task Master không tải được.
- Số sao và phiên bản lấy từ trang bên thứ ba, có độ lệch, đánh dấu [chưa chắc] khi mâu thuẫn. Tin GSD bị archive chỉ có 1 nguồn.
- Không tìm được thread Reddit trực tiếp. Phần "cộng đồng chê gì" lấy từ blog tổng hợp.
- Không tải, cài, đăng nhập hay gửi gì. Không gặp trang có lệnh ẩn đáng ngờ.

## 6. Nguồn

1. Tổng hợp memory cho agent: https://github.com/virling/agentmem · https://github.com/riponcm/projectmem · https://github.com/thedotmack/claude-mem · https://github.com/rohitg00/agentmemory/blob/main/ROADMAP.md · https://github.com/FlorianBruniaux/claude-code-ultimate-guide/blob/main/guide/core/memory-systems.md
2. BMAD: https://github.com/bmad-code-org/BMAD-METHOD/releases · https://rywalker.com/research/bmad-method · https://www.mintlify.com/bmad-code-org/BMAD-METHOD/community/changelog
3. Task Master và Spec Kit: https://github.com/frederictriquet/AI-Knowledge/blob/master/wiki/tools/task-master.md · https://entalpa.com/en/guides/best-spec-driven-development-tools
4. So sánh SDD: https://securityboulevard.com/2026/06/7-spec-driven-development-tools-spec-kit-kiro-openspec-tessl-more/ · https://github.com/RSMuthu/SDD-comparison
5. Review GSD (22/04/2026): https://ai-playbooks.pages.dev/reviews/get-shit-done-gsd
6. GSD độ phổ biến: https://www.augmentcode.com/learn/gsd-58k-stars-claude-code
7. GSD bị archive [chưa chắc]: https://horadecodar.com.br/?p=44064
8. "Nine Agent Frameworks and What I Borrow from Them": https://vanja.io/265000-stars/
9. Phê bình nghi thức: https://reinvently.co.uk/blog/ai-dev-workflow-frameworks-gsd-bmad-openspec-speckit/ · https://kondasamy.com/blog/2026/gsd-vs-speckit-bmad-compound-engineering/ · https://dev.to/vtnorton/i-tried-to-fork-gsd-or-its-for-vibe-coders-not-real-devs-kkl
10. Task Master changelog: https://app.unpkg.com/task-master-ai@0.43.1/files/CHANGELOG.md
11. CCPM: https://raw.githubusercontent.com/automazeio/ccpm/main/README.md · https://zenn.dev/yahsan2/articles/claude-code-pm-parallel-development
12. Agent OS v3: https://github.com/buildermethods/agent-os/discussions/310 · https://codemyspec.com/blog/agent-os-review
13. Orchestrator/state pattern: https://www.mindstudio.ai/blog/ai-agent-command-center-manage-goals-not-terminals
14. AI Chief of Staff: https://github.com/willLin-creator/ai-chief-of-staff · https://github.com/Kortix-seo/chief-of-staff-starter
15. Claude Code 2026 multi-agent: https://www.cloudzero.com/blog/claude-code-agents/ · https://gsantana.dev/en-us/blog/claude-background-agents/
