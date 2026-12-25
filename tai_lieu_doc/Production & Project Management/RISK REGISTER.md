<<<<<<< HEAD
# RISK REGISTER — Banyan Days
=======
# RISK REGISTER — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Rủi ro ban đầu từ trạng thái repo/tài liệu; owner và đánh giá nhóm còn TBD |
| Liên kết | [Production Board](PRODUCTION%20BOARD.md), [Production Roadmap](PRODUCTION%20ROADMAP.md) |

## 1. Thang đánh giá

- **Khả năng:** Thấp / Vừa / Cao, đánh giá ban đầu từ bằng chứng hiện có, chưa phải thống kê lịch sử.
- **Ảnh hưởng:** Vừa / Cao / Nghiêm trọng theo tác động lên khả năng hoàn thành MVP, dữ liệu hoặc lịch.
- **Ưu tiên:** xử lý blocker/cao trước; owner phải được nhóm chỉ định.
- **Trạng thái:** Open đến khi có biện pháp và bằng chứng giảm rủi ro; không đóng chỉ vì đã tạo tài liệu.

## 2. Danh mục rủi ro

| ID | Rủi ro và bằng chứng | Khả năng / ảnh hưởng | Phản ứng và điều kiện giảm | Owner | Trigger / trạng thái |
| :--- | :--- | :--- | :--- | :--- | :--- |
| R-01 | Không thể khởi tạo project tại root vì project.godot hiện là thư mục chứa temp.gd rỗng, không phải file project. | Cao / Nghiêm trọng | Maintainer kiểm kê nội dung, quyết định giữ/chuyển placeholder, sau đó tạo project chuẩn và xác minh mở được. Không xóa tự động. | TBD | Trước mọi implementation / OPEN |
| R-02 | Chưa có roster, giờ khả dụng, ngày bắt đầu; lịch milestone có thể không thực tế. | Cao / Cao | Thu thập phiếu capacity, ước lượng M1 rồi mới gán ngày; giữ buffer và rebaseline theo actual. | Project Lead TBD | Trước lịch cam kết / OPEN |
| R-03 | Không có cash budget/authority/quotes; phát sinh thuê ngoài hoặc mua asset có thể vượt khả năng chi. | Cao / Cao | Lập cap, người duyệt và cost ledger; không cam kết chi trước phê duyệt. | Project Owner TBD | Trước mua/thuê / OPEN |
| R-04 | Concept cũ chứa 12 nghề và nhiều hệ thống ngoài MVP, có thể kéo scope khỏi lát cắt nhỏ. | Vừa / Cao | Dùng MVP Scope và Change Request; không chuyển backlog concept thành task tự động. | Product Lead TBD | Khi đề xuất feature mới / OPEN |
| R-05 | Prototype Art có source nhưng chưa được chạy trong Godot; Camera A, scale, input và readability chưa có runtime evidence. | Cao / Cao | Cài/khóa engine, chạy prototype, hoàn thành checklist và lưu evidence trước sản xuất asset hàng loạt. | Tech Art TBD | Trước M4/asset production / OPEN |
| R-06 | Đặc tả kỹ thuật chưa được chứng minh qua code; thời lượng tích hợp và lỗi GDScript chưa biết. | Cao / Cao | Làm M1 theo vertical slice nhỏ, ghi actual effort và lỗi; không hứa deadline dựa trên tài liệu. | Gameplay Programmer TBD | M1 / OPEN |
| R-07 | Repo có thay đổi di chuyển/tài liệu chưa commit trên main; mất hoặc khó review lịch sử là khả năng hiện hữu. | Vừa / Cao | Người quản repo review diff, tạo commit baseline có phạm vi rõ; không reset/clean/stage hàng loạt. | Repo Maintainer TBD | Trước code chung / OPEN |
| R-08 | Save data/version migration có thể làm mất tiến trình hoặc tạo trạng thái sai. | Vừa / Cao | Giữ schema version, backup, validation; kiểm thử corrupt/migration trên bản copy trước build playtest. | Programmer TBD | Trước M3 / OPEN |
| R-09 | Chưa có playtest baseline; người chơi có thể không hiểu chuẩn bị hàng, order hoặc manh mối. | Vừa / Cao | Quan sát người chơi không được nhóm hướng dẫn; ghi hành vi/câu hỏi, ưu tiên sửa blocker và onboarding. | QA/Design TBD | M5 / OPEN |
| R-10 | Một số tài liệu là baseline tác giả, chưa ghi nhận sign-off tập thể; mâu thuẫn có thể lộ khi code. | Vừa / Vừa | Review scope/ID/rule tại M0; ghi quyết định hoặc CR và truy vết nguồn. | Project Lead TBD | Trước đóng M0 / OPEN |
| R-11 | Chưa chọn OS/architecture test matrix và public store; compatibility/release page không thể khóa đầy đủ. | Vừa / Cao | Chốt prototype test target riêng; giữ store/public release deferred tới khi platform và owner được duyệt. | Project Owner + Tech Lead TBD | Trước candidate export; trước public release / OPEN |

## 3. Nhịp rà soát

- Review rủi ro tại kickoff và mỗi buổi production sync; cập nhật khi likelihood, impact, trigger hoặc owner đổi.
- Rủi ro High/Serious có hành động giảm và ngày/điều kiện theo dõi; nếu không có owner, báo Project Lead để gán.
- Đóng risk chỉ khi điều kiện giảm có bằng chứng; nếu xảy ra, chuyển thành issue/decision/action tương ứng.
- Rủi ro phát sinh từ thay đổi scope cần ghi link đến CR liên quan.

---

*Hết Risk Register.*
