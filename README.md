# Banyan Days

**Banyan Days** là game mô phỏng cuộc sống và kinh doanh, kể hành trình Minh trở về quê và bắt đầu lại.

*A Place to Begin Again.*

*Build a Life. Rebuild What Matters.*

## Trạng thái

Project Godot ở thư mục gốc có quầy đồ uống và tuyến truyện chính từ ngày Minh trở về đến buổi xem lại tuyến giao thử. Người chơi có thể đối chiếu nguồn theo phạm vi được cho phép, chọn cách trình bày, tham gia buổi đối thoại và xem hậu truyện. Bảng việc ở lối vào chợ mở dần 10 nhiệm vụ phụ.

Đây là bản phát triển 0.3.0. Tuyến chính và cảnh phụ có hội thoại lựa chọn cùng chân dung. Sau hậu truyện, người chơi tiếp tục kinh doanh qua ngày và nhận 11 công việc tự do. Mỗi việc gồm hai bài thực hành có thao tác như xếp quy trình, ghép đơn hàng, chọn tư liệu và cân chỉnh số liệu. Bài tập lập trình và sửa máy có tình huống debug cảnh báo, thiếu bộ nhớ và màn hình đen. Tiền công và tiến độ được lưu. Nhạc nền và tiếng nhấn nút được tạo từ âm thanh gốc trong game, có cài đặt âm lượng. Có tùy chỉnh cỡ chữ và giảm chuyển động. Cân bằng, mỹ thuật và trải nghiệm cần playtest với người chơi.

## Chạy và kiểm thử

1. Mở **project.godot** ở thư mục gốc bằng Godot 4.5.1 và chạy project.
2. Dùng WASD hoặc phím mũi tên để di chuyển. Đến dấu vàng, nhấn E hoặc Enter để tương tác. Esc mở tạm dừng.
3. Tại quầy, nhập nguyên liệu theo dự báo, mở ca và phục vụ đơn. Sau tổng kết, đến góc chợ để gặp Thu. Theo mục tiêu trên HUD để tiếp tục tuyến chính. Bảng việc ở lối vào chợ và sổ nhiệm vụ mở các việc phụ đã đủ điều kiện.
4. Khi khép lại hậu truyện, chọn tiếp tục kinh doanh qua ngày. Tại quầy, kết ca rồi chọn qua ngày tiếp theo. Tiền và nguyên liệu còn lại được giữ. Sổ giao dịch gần đây nằm trong menu tạm dừng.
5. Sau khi bắt đầu kinh doanh qua ngày, mở Tạm dừng → Công việc tự do để nhận một việc mỗi ngày trước khi mở ca. Thành tựu nằm trong menu tạm dừng. Tay cầm dùng cần trái hoặc D-pad, nút A để tương tác và Start để tạm dừng. Bản mobile có joystick, nút Dùng và nút II.
6. Khi phục vụ, chọn công thức và dùng nút cộng/trừ để đong nguyên liệu theo định lượng. Công thức hoàn chỉnh khác yêu cầu của khách sẽ dùng nguyên liệu và được ghi nhận là sai đơn.

Chạy bộ kiểm thử từ thư mục gốc bằng lệnh:

    godot --headless --path . --script res://tests/run_tests.gd

Các kiểm tra nghề, bài thực hành, âm thanh và mỹ thuật chợ chạy riêng:

    godot --headless --path . --script res://tests/test_careers.gd
    godot --headless --path . --script res://tests/test_workbench.gd
    godot --headless --path . --script res://tests/test_audio.gd
    godot --headless --path . --script res://tests/test_world_art.gd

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

[Bản truyện dài hạn](tai_lieu_doc/Narrative%20%26%20Worldbuilding/CAMPAIGN%20STORY%20BIBLE.md), [danh mục quest](tai_lieu_doc/Narrative%20%26%20Worldbuilding/QUEST%20CATALOG%20-%20CAMPAIGN.md) và [kịch bản hội thoại](tai_lieu_doc/Narrative%20%26%20Worldbuilding/DIALOGUE%20SCRIPT%20-%20CAMPAIGN.md) mô tả hành trình của Minh sau lát cắt MVP. Tuyến chính và các cảnh nhiệm vụ phụ đã có bản tương tác trong Godot. Các chương mở rộng ngoài tuyến này vẫn ở dạng thiết kế.

## Tiến độ và giới hạn

[Báo cáo triển khai và kiểm thử](tai_lieu_doc/QA%2C%20Release%20%26%20Marketing/MVP%20IMPLEMENTATION%20REPORT.md) ghi kết quả kiểm tra, cách xuất build và các việc còn mở. [Production Board](tai_lieu_doc/Production%20%26%20Project%20Management/PRODUCTION%20BOARD.md) theo dõi các mốc.

[Kế hoạch hoàn thiện đến 19/01/2027](RELEASE%20PLAN%202027.md) ghi phạm vi, bằng chứng và các cổng phát hành còn cần xác minh.

Nguyên mẫu mỹ thuật cũ vẫn ở tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle/. Thư viện ảnh gốc được giữ nguyên. Tài liệu cũ trực tiếp trong tai_lieu_doc được giữ để đối chiếu với các bản hiện hành trong từng nhóm.
