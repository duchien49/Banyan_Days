<<<<<<< HEAD
# TRAINING PLAN — Banyan Days
=======
# TRAINING PLAN — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Lịch thực hiện tương đối đề xuất; chưa khóa ngày/giờ do capacity chưa xác nhận |
| Curriculum kỹ thuật | [Godot Training & Knowledge Plan](../Technical%20%26%20Programming/GODOT%20TRAINING%20%26%20KNOWLEDGE%20PLAN.md) |
| Liên kết | [Team Capacity Plan](TEAM%20CAPACITY%20PLAN.md), [Production Roadmap](PRODUCTION%20ROADMAP.md) |

## 1. Mục tiêu

Biến việc học Godot và quy trình nhóm thành nhịp thực hành gắn với MVP. Mỗi buổi tạo một sản phẩm nhỏ kiểm tra được; không đưa bài thử chưa hiểu vào project production. Đây là lịch tương đối từ kickoff, chưa phải lời hứa ngày hoàn thành.

## 2. Nhịp học đề xuất

- Một buổi chung 90 phút mỗi tuần: 20 phút khái niệm, 50 phút thực hành, 20 phút review/lỗi.
- Tự thực hành khoảng 2 giờ/người/tuần trên sandbox; thành viên xác nhận mức phù hợp trong phiếu capacity.
- Người có kinh nghiệm luân phiên làm reviewer; mentor/owner cần được chỉ định, chưa ghi tên hiện tại.
- Nếu chưa có project production hợp lệ, thực hành kỹ thuật trong sandbox/prototype Art và không sửa thư mục root project.godot để né blocker.
- Theo dõi tham dự, artefact và phần cần ôn trong action log; không chấm điểm cá nhân.

Thời lượng 90 phút + 2 giờ là khuyến nghị ban đầu, không phải số giờ nhóm đã cam kết.

## 3. Lịch theo tuần tương đối

| Tuần tính từ kickoff | Chủ đề và người tham gia | Thực hành / đầu ra | Điều kiện hoàn thành |
| :--- | :--- | :--- | :--- |
| W0 | Onboarding dự án, MVP scope, Git workflow, folder/asset rules | Mỗi người clone/mở repo, đọc Board, biết ghi issue/decision; xác nhận capacity | Không có thao tác phá hủy; từng người biết nơi lưu và cách review thay đổi |
| W1 | Godot Editor, project, Node/Scene, GDScript typed, debug | Sandbox có scene nhỏ, player placeholder và script chạy được | Thành viên giải thích node tree, script và cách đọc lỗi parser |
| W2 | InputMap, CharacterBody2D, collision, Area2D, signal | Player di chuyển 4 hướng và nhận target tương tác | Input đúng context; tương tác ngoài vùng bị chặn |
| W3 | Control UI, focus, signals, Resource authored data | UI thử nghiệm gửi command; một recipe/order Resource có ID | UI không tự sửa gameplay state; missing ID có báo lỗi |
| W4 | Domain command, validation, RunState, economy/stock/order | Xử lý một order mẫu theo validate → apply → result | Lỗi không làm đổi state một phần; action lặp không cộng trùng |
| W5 | Objective/dialogue, flags/consent, JSON save/load | Beat giả lập có choice; lưu và load một run mẫu | Chỉ choice xác nhận mới ghi flag; dữ liệu lỗi không ghi đè bản tốt |
| W6 | Export, smoke-check và playtest | Build desktop thử nghiệm, checklist và log phản hồi | Build mở trên máy test; lỗi/blocker được ghi và gán owner |

Tuần có thể gộp/tách theo capacity và độ khó quan sát được. Lịch production không nên chờ toàn bộ training xong nếu owner đã đủ năng lực và có reviewer.

## 4. Tài liệu học và ghi nhận

- Nội dung chi tiết và liên kết tài liệu Godot nằm trong Godot Training & Knowledge Plan.
- Kết quả mỗi buổi: ngày, chủ đề, người tham gia, artefact, lỗi/câu hỏi, action owner.
- Nếu bài thực hành thất bại, ghi blocker và cập nhật curriculum; không đánh dấu hoàn tất chỉ vì đã dự buổi.
- Chủ đề có thay đổi API cần dùng tài liệu khớp phiên bản engine mà nhóm đã khóa.

## 5. Cần chốt tại kickoff

- Ngày bắt đầu, khung giờ học chung và người điều phối.
- Người review Godot và người thay thế nếu reviewer vắng.
- Số giờ thực hành mà từng thành viên thực sự có thể dành.
- Quyết định dùng sandbox hay project production cho từng tuần.

---

*Hết Training Plan.*
