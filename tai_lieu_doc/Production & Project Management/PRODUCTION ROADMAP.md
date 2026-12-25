# PRODUCTION ROADMAP — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 24/12/2026 |
| Trạng thái | Milestone được tái xác nhận theo dependency; chưa có ngày lịch |
| Cơ sở | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [Production Board](PRODUCTION%20BOARD.md) |

## 1. Cách lập lịch

Roadmap dùng milestone có cổng nghiệm thu thay cho ngày tháng. Hiện chưa có roster, số giờ/tuần, ngày bắt đầu, ước lượng implementation hoặc budget được xác nhận; vì vậy bất kỳ ngày cụ thể nào cũng sẽ tạo cảm giác cam kết giả. Sau khi PM-01 được chốt, nhóm ước lượng từng work package, áp dụng [Team Capacity Plan](TEAM%20CAPACITY%20PLAN.md) rồi mới gán tuần/ngày.

## 2. Milestone đã tái xác nhận

| ID | Milestone | Phạm vi / đầu ra | Điều kiện hoàn thành | Trạng thái hiện tại | Gate tiếp theo |
| :--- | :--- | :--- | :--- | :--- | :--- |
| M0 | Production baseline & unblock | Project root, engine và baseline MVP | Project mở và baseline ghi nhận | TECH DONE — Godot 4.5.1, nhánh develop; capacity/lịch còn mở | M1 |
| M1 | Technical foundation | Menu, RunState, hub, di chuyển/tương tác | Project chạy, movement và collision được kiểm tra | IMPLEMENTED — kiểm tra tự động đạt | M2 |
| M2 | Business core loop | Nhập hàng, 2 recipe, 3 order, tổng kết | Giao dịch và tổng kết đúng | IMPLEMENTED — kiểm tra tự động đạt; cần playtest cân bằng | M3 |
| M3 | Narrative & persistence slice | Thu, consent, clue, objective, save/backup | Luồng hoàn tất và khôi phục được | IMPLEMENTED — kiểm tra tự động đạt | M4 |
| M4 | Art/UI integration | Camera A, palette, sprite và UI | Kiểm tra readability, scale và checklist asset | REVIEW — đã render và kiểm tra ảnh; cần duyệt art và playtest | M5 |
| M5 | QA, playtest & MVP handoff | Test, triage, playtest, export candidate | MUST HAVE PASS hoặc waiver, không S0/S1 mở | PARTIAL — 63 kiểm tra và export cục bộ đạt; chờ playtest và máy sạch | Đánh giá MVP / quyết định scope tiếp |

M0 đã gỡ xung đột project root và khóa phiên bản thử nghiệm. Lịch cam kết, ngân sách và capacity vẫn cần chủ dự án xác nhận. M4 và M5 còn cổng duyệt art, playtest và kiểm tra máy độc lập. Xem báo cáo triển khai để biết bằng chứng.

Public store page, campaign marketing và vận hành sau launch không nằm trong M5. Các việc đó chỉ mở bằng quyết định riêng sau khi platform, build purpose, budget và owner được xác nhận; xem [Store Page Specification](../QA,%20Release%20%26%20Marketing/STORE%20PAGE%20SPECIFICATION.md), [Marketing Asset Plan](../QA,%20Release%20%26%20Marketing/MARKETING%20ASSET%20PLAN.md) và [Post-Launch Plan](../QA,%20Release%20%26%20Marketing/POST-LAUNCH%20PLAN.md).

## 3. Mốc lịch đề xuất sau khi xác nhận capacity

Khi nhóm điền giờ khả dụng, dùng các bước sau để chuyển milestone thành lịch:

1. Tách mỗi milestone thành task không quá 1–3 ngày làm việc dự kiến; task lớn hơn cần chia theo output kiểm tra được.
2. Ước lượng optimistic / most likely / pessimistic; với lần đầu làm Godot, dùng biên an toàn và cập nhật sau M1.
3. Tính effort theo vai trò và phụ thuộc, không cộng tổng giờ rồi giả định có thể làm song song.
4. Giữ phần dự phòng cho tích hợp và sửa lỗi; không dùng hết công suất khai báo để lập cam kết.
5. Chọn ngày MVP review chỉ sau khi M1 có số liệu thực tế.

## 4. Quy tắc đổi milestone

- Milestone chỉ đạt khi điều kiện exit đã kiểm chứng và artefact/revision được liên kết trong Board.
- Nếu nguồn lực thiếu, giảm COULD/SHOULD hoặc đổi thứ tự có kiểm soát; không bỏ âm thầm MUST HAVE.
- Nếu MUST HAVE bị đe dọa, mở Change Request nêu lựa chọn: giảm scope, thêm capacity đã xác nhận hoặc lùi lịch.
- Điều chỉnh nội dung Story/Narrative không được tự động mở rộng code milestone ngoài MVP.
- Ghi ngày baseline, ngày cập nhật và lý do mọi khi roadmap được rebaseline.

## 5. Điều kiện cần trước lịch cam kết

- PM-01: project lead, owner theo vai trò, capacity và ngày bắt đầu.
- PM-02/03: root Godot project hợp lệ và engine version khóa.
- PM-04: phạm vi MVP được owner review; xung đột có quyết định.
- PM-05: branch/review flow và repository baseline.
- Ước lượng M1 sau khi tạo project để hiệu chỉnh năng suất, rồi mới cam kết M2–M5.

---

*Hết Production Roadmap.*
