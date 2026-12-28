# Banyan Days

**Banyan Days** là game mô phỏng cuộc sống và kinh doanh, kể hành trình Minh trở về quê và bắt đầu lại.

*A Place to Begin Again.*

*Build a Life. Rebuild What Matters.*

## Trạng thái

Project Godot ở thư mục gốc đã có lát cắt MVP quầy đồ uống. Người chơi có thể di chuyển trong chợ, nhập nguyên liệu, xử lý ba đơn, xem tổng kết, xin phép Thu ghi nhận manh mối và lưu/tiếp tục.

Đây là bản thử nghiệm nội bộ. Cân bằng, mỹ thuật và trải nghiệm cần playtest với người chơi. Tuyến truyện và các nghề ngoài lát cắt chưa được triển khai.

## Chạy và kiểm thử

1. Mở **project.godot** ở thư mục gốc bằng Godot 4.5.1 và chạy project.
2. Dùng WASD hoặc phím mũi tên để di chuyển. Đến dấu vàng, nhấn E hoặc Enter để tương tác. Esc mở tạm dừng.
3. Tại quầy, nhập nguyên liệu theo dự báo, mở ca và phục vụ đơn. Sau tổng kết, đến góc chợ để gặp Thu.

Chạy bộ kiểm thử từ thư mục gốc bằng lệnh:

    godot --headless --path . --script res://tests/run_tests.gd

Với Windows, dùng đường dẫn đầy đủ đến bản console nếu lệnh godot chưa có trong PATH.

Để xuất Windows x86_64, cài export templates 4.5.1 rồi dùng preset Windows Desktop trong Godot. Build và dữ liệu kiểm thử cục bộ nằm trong build/, được Git bỏ qua.

## Cấu trúc

| Thư mục | Nội dung |
|---|---|
| scenes/ | Scene khởi động |
| scripts/ | Giao diện, thế giới, trạng thái và lưu/tải |
| data/ | Catalog nội dung và thông số cân bằng |
| assets/ | Sprite runtime và tài nguyên game |
| tests/ | Kiểm thử tự động và chụp bản xem trước |
| tools/ | Nguồn tạo sprite pixel MVP |
| Diagram/ | Sơ đồ thiết kế |
| others/ | Tài nguyên và bảng quản lý dự án |
| tai_lieu_doc/ | Tài liệu thiết kế, sản xuất và QA |
| StartAgain_Assets/ | Thư viện ảnh tham chiếu gốc |
| project_placeholder/ | Thư mục giữ chỗ cũ, được bảo toàn |
| saves/ | Placeholder; save runtime nằm trong user://saves/ |

## Cốt truyện

[Bản truyện dài hạn](tai_lieu_doc/Narrative%20%26%20Worldbuilding/CAMPAIGN%20STORY%20BIBLE.md), [danh mục quest](tai_lieu_doc/Narrative%20%26%20Worldbuilding/QUEST%20CATALOG%20-%20CAMPAIGN.md) và [kịch bản hội thoại](tai_lieu_doc/Narrative%20%26%20Worldbuilding/DIALOGUE%20SCRIPT%20-%20CAMPAIGN.md) mô tả hành trình của Minh sau lát cắt MVP. Các chương mở rộng đang ở dạng thiết kế.

## Tiến độ và giới hạn

[Báo cáo triển khai và kiểm thử](tai_lieu_doc/QA%2C%20Release%20%26%20Marketing/MVP%20IMPLEMENTATION%20REPORT.md) ghi kết quả kiểm tra, cách xuất build và các việc còn mở. [Production Board](tai_lieu_doc/Production%20%26%20Project%20Management/PRODUCTION%20BOARD.md) theo dõi các mốc.

Nguyên mẫu mỹ thuật cũ vẫn ở tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle/. Thư viện ảnh gốc được giữ nguyên. Tài liệu cũ trực tiếp trong tai_lieu_doc được giữ để đối chiếu với các bản hiện hành trong từng nhóm.
