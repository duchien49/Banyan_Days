<<<<<<< HEAD
# QA TEST PLAN — Banyan Days
=======
# QA TEST PLAN — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Kế hoạch kiểm thử MVP; chưa chạy vì chưa có project/build production |
| Scope source | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [Feature Specification](../Game%20Vision%20%26%20Game%20Design/FEATURE%20SPECIFICATION.md) |
| Test assets | [Test Case / Test Checklist](TEST%20CASE%20TEST%20CHECKLIST.md), [Bug Tracking Sheet](BUG%20TRACKING%20SHEET.md) |

## 1. Mục tiêu

Kiểm chứng lát cắt MVP từ New Game/Continue qua chuẩn bị quầy, phục vụ ba đơn, tổng kết, beat Thu, objective tiếp theo và lưu/tải. Ưu tiên tính đúng của state, khả năng hoàn thành luồng và mức độ người chơi tự hiểu; không xem tài liệu test là bằng chứng đã chạy.

## 2. Phạm vi kiểm thử

### Trong phạm vi

- Main Menu, New Game, Continue và hành vi khi save thiếu/hỏng.
- Di chuyển, collision, target tương tác, prompt, modal input và focus.
- Vốn, tồn kho, hai công thức, ba order, transaction và shift summary.
- Objectives, dialogue Thu, consent/clue, replay/idempotency.
- Save/Load, backup, Settings tách khỏi run.
- UI feedback, readability theo Camera A, input desktop, offline build.
- Build smoke-check trên target được nhóm xác nhận.

### Ngoài phạm vi cho MVP

Backend, account/cloud, multiplayer, Admin portal, database server, nhiều nghề/venture, stress/health/skill systems, achievements, nhiều ending, minigame bấm giờ, telemetry service và kiểm thử store integration trước khi chọn nền tảng.

## 3. Cách kiểm thử

| Loại | Mục đích | Thời điểm |
| :--- | :--- | :--- |
| Static/review | Review acceptance criteria, data IDs, source/license và diff | Mỗi change/review |
| Functional | Chạy từng test case theo steps/expected result | Khi feature có build kiểm tra được |
| Integration/regression | Kiểm tra flow liên feature và dữ liệu sau mỗi thay đổi liên quan | Cuối M1–M5 và trước build chia sẻ |
| Persistence/failure | Save/load, backup, corrupt/missing file, New Game overwrite | Khi SaveService có thể chạy |
| Usability/playtest | Quan sát người chơi tự hiểu mục tiêu/luật; không hướng dẫn trừ khi cần dừng an toàn | Sau vertical slice |
| Compatibility/smoke | Mở build trên target sạch, kiểm tra input, scale, save, thoát/mở lại | Mỗi candidate build |

Không đặt số đo performance, FPS hoặc cấu hình phần cứng trước khi platform/build target được chốt và có scene đại diện.

## 4. Môi trường và dữ liệu test

- Project root hiện chưa hợp lệ; thư mục root tên project.godot đang chứa placeholder. Art prototype riêng cũng chưa có runtime result. Test execution đang BLOCKED.
- Sau khi project được tạo: ghi exact Godot version, export template, OS/build, architecture, viewport/window scale, commit hash và input device trong từng run.
- Mặc định thiết kế hiện tại là desktop keyboard/mouse, offline; Windows là môi trường thử nghiệm dự kiến, chưa phải platform phát hành đã xác nhận.
- Dùng run/save fixture riêng và dữ liệu tổng hợp; không dùng file save cá nhân làm test artifact.
- Mỗi lần chạy ghi build ID, test case ID, tester, ngày, kết quả, evidence path và bug ID nếu có.

## 5. Entry criteria

1. Root project hợp lệ, engine version được khóa và main scene chạy được.
2. Thay đổi được review; build/test revision xác định.
3. Test data và expected results thống nhất với Game System/Feature Specification.
4. Không có lỗi khởi chạy khiến test target không thể vào được.
5. Tester biết reset fixture an toàn và biết cách báo issue.

## 6. Exit criteria cho MVP candidate

- Tất cả test MUST HAVE có trạng thái PASS trên candidate build hoặc có waiver bằng văn bản của Project Owner với lý do/rủi ro.
- Không còn defect S0/S1 mở. S2/S3 còn lại phải có owner, workaround và quyết định accept/defer.
- Run mới → chuẩn bị → ba đơn → tổng kết → beat Thu → save/continue hoàn tất trên build thử nghiệm.
- Save lỗi không ghi đè bản tốt đã biết; economy/order/objective không bị apply hai lần.
- Smoke-check trên target được xác nhận, test evidence và build/revision được ghi lại.
- Playtest blocker được triage trước khi gọi build là MVP candidate; không cần đạt retention/KPI chưa có baseline.

## 7. Defect triage

| Severity | Định nghĩa | Mặc định xử lý |
| :--- | :--- | :--- |
| S0 Blocker | Không khởi chạy/tiếp tục luồng; mất/hỏng dữ liệu; rủi ro nghiêm trọng cho bản build | Dừng phát build, xử lý trước |
| S1 Critical | MUST HAVE không hoàn tất hoặc kết quả kinh tế/narrative sai đáng kể | Sửa trước candidate, trừ khi Project Owner ký waiver |
| S2 Major | Một luồng phụ/feedback hỏng nhưng có cách tiếp tục hợp lý | Triage trước playtest; owner và workaround bắt buộc |
| S3 Minor | Lỗi trình bày nhỏ, không cản trải nghiệm lõi | Có thể backlog sau khi ghi nhận |

Priority P0/P1/P2/P3 là thứ tự làm, không thay thế severity. Mức xử lý cuối cần được nhóm review khi có dữ liệu thực tế.

## 8. Báo cáo

Test run được ghi ở Test Case / Test Checklist; defect ở Bug Tracking Sheet; feedback người chơi ở Playtest Report. Một test PASS chỉ áp dụng cho build/revision, môi trường và steps đã ghi, không phải bảo đảm mọi platform.

---

*Hết QA Test Plan.*
