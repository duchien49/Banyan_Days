# PRODUCTION BOARD — Banyan Days

## Ưu tiên mới ngày 02/01/2027

Mục tiêu bản ứng viên phát hành khoảng 19/01/2027 theo [kế hoạch hoàn thiện](../../RELEASE%20PLAN%202027.md). Bản 0.2.0 bổ sung pha chế theo định lượng, 11 công việc tự do dạng tình huống, thành tựu, chân dung và điều khiển cảm ứng/tay cầm. Kiểm thử tự động đạt 251 và 109 kiểm tra. Windows đã xuất và khởi động headless. Kiểm thử thiết bị, duyệt hình ảnh và ký gói mobile còn mở.

## Ưu tiên mới ngày 02/01/2027

Mục tiêu bản ứng viên phát hành khoảng 19/01/2027 theo [kế hoạch hoàn thiện](../../RELEASE%20PLAN%202027.md). Bản 0.2.0 bổ sung pha chế theo định lượng, 11 công việc tự do dạng tình huống, thành tựu, chân dung và điều khiển cảm ứng/tay cầm. Kiểm thử tự động đạt 251 và 109 kiểm tra. Windows đã xuất và khởi động headless. Kiểm thử thiết bị, duyệt hình ảnh và ký gói mobile còn mở.

| Thuộc tính | Nội dung |
|---|---|
| Phiên bản | 1.1 |
| Cập nhật | 24/12/2026 |
| Trạng thái | Tuyến truyện và cảnh phụ đã triển khai, kiểm thử tự động đạt; chờ playtest và duyệt mỹ thuật |
| Scope | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md) |
| Bằng chứng | [MVP Implementation Report](../QA%2C%20Release%20%26%20Marketing/MVP%20IMPLEMENTATION%20REPORT.md) |
| Nhánh làm việc | develop |
| Nguồn lực | Chủ dự án và Codex hỗ trợ triển khai trong phiên. Chưa xác nhận giờ làm, ngân sách hoặc ngày phát hành. |

## 1. Tình hình

Project Godot 4.5.1 mở được từ root. Bản thử nghiệm có quầy đồ uống, tuyến chính đến hậu truyện và bảng việc cho 10 cảnh phụ. Tiến trình lựa chọn được lưu cục bộ. Các giá trị cân bằng là thông số thử nghiệm. Thư viện ảnh nguồn được giữ nguyên.

Bản sao sạch đã import, chạy 63 kiểm tra và xuất Windows x86_64 debug/release. Hai bản xuất khởi động và chạy lại 63 kiểm tra trên máy phát triển. Chưa có playtest độc lập hoặc xác nhận máy Windows sạch.

## 2. Công việc

| ID | Kết quả | Trạng thái | Việc tiếp theo |
|---|---|---|---|
| PM-01 | Người dùng điều phối, Codex hỗ trợ triển khai | PARTIAL | Xác nhận giờ khả dụng và ngân sách khi lập lịch |
| PM-02 | Project root hợp lệ; placeholder giữ tại project_placeholder | DONE | Giữ nguyên nội dung placeholder |
| PM-03 | Khóa Godot 4.5.1 cho bản thử nghiệm | DONE | Dùng template cùng phiên bản |
| PM-04 | Triển khai theo MVP Scope hiện hành | APPLIED | Chủ dự án xem xét kết quả playtest |
| PM-05 | Làm việc trên develop, giữ lịch sử hiện có | DONE | Review và quyết định commit/push riêng |
| ENG-01 | Menu, host và RunState | DONE | Kiểm tra trải nghiệm thực tế |
| ENG-02 | Di chuyển, va chạm và tương tác | DONE — tự động | Kiểm tra cảm giác điều khiển |
| GAME-01 | Nhập hàng, vốn, tồn kho, công thức | DONE — tự động | Cân bằng sau playtest |
| GAME-02 | Ba đơn, phản hồi và tổng kết | DONE — tự động | Quan sát lựa chọn của người chơi |
| GAME-03 | Kinh doanh sau hậu truyện qua nhiều ngày, tồn kho và biên nhận | DONE — tự động | Playtest cân bằng và độ lặp của đơn |
| NAR-01 | Thu, xin phép, manh mối và mục tiêu tiếp | DONE — tự động | Review thoại trong playtest |
| NAR-02 | [Kịch bản campaign](../Narrative%20%26%20Worldbuilding/CAMPAIGN%20STORY%20BIBLE.md), [quest](../Narrative%20%26%20Worldbuilding/QUEST%20CATALOG%20-%20CAMPAIGN.md) và [thoại](../Narrative%20%26%20Worldbuilding/DIALOGUE%20SCRIPT%20-%20CAMPAIGN.md) | IMPLEMENTED — tuyến chính và 10 cảnh phụ có lựa chọn | Playtest lời thoại và nhịp chuyển cảnh |
| ENG-03 | Save, backup, Continue và settings riêng | DONE — tự động | Kiểm tra thêm trên máy khác |
| ART-01 | Camera A, palette, sprite và UI runtime | REVIEW | Duyệt art, khả năng đọc và nguồn asset |
| QA-00 | Bộ test và checklist | DONE | Giữ bằng chứng theo bản build |
| QA-01 | Kiểm thử tự động và kiểm tra ảnh render | PARTIAL | Playtest, triage và kiểm tra thủ công |
| REL-01 | Windows x86_64 cho bản thử nghiệm | APPLIED | Platform phát hành vẫn chưa chốt |
| REL-02 | Export debug/release và smoke-check cục bộ | PARTIAL | Smoke trên máy sạch độc lập |
| MKT-01 | Store page và chiến dịch công khai | DEFERRED | Chờ quyết định phát hành và ngân sách |
| OPS-01 | Vận hành sau phát hành | DEFERRED | Chờ kế hoạch phát hành |
| PM-06 | VFX riêng | DEFERRED | Chỉ mở nếu playtest cho thấy cần |

## 3. Mốc tiếp theo

Ưu tiên playtest từ menu đến hậu truyện và qua vài ngày kinh doanh. Ghi nhận cách người chơi hiểu dự báo, chọn hàng, đọc phản hồi và theo dõi tiền. Sau đó sửa lỗi hoặc cân bằng dựa trên bằng chứng và chạy lại bộ test. Chưa đặt ngày cam kết khi chưa có capacity thực tế.

Tuyến truyện và vòng kinh doanh quầy đã có bản thử. Các nghề khác còn cần xác định phạm vi và phụ thuộc trước khi mở rộng.
