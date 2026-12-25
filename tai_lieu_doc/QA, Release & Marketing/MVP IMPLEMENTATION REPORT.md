# Báo cáo triển khai MVP — Banyan Days

## Phạm vi và trạng thái

Ngày 24/12/2026, nhánh develop, nền Git 87ec433. Các thay đổi của phiên này đang ở working tree. Bản thử nghiệm triển khai lát cắt theo MVP Scope, từ menu đến manh mối đầu tiên của Thu. Chưa có bản phát hành công khai hoặc tuyến truyện đầy đủ.

Roadmap dùng cổng nghiệm thu và chưa có ngày cam kết. Chủ dự án điều phối, Codex hỗ trợ triển khai trong phiên. Giờ làm và ngân sách chưa được xác nhận. M4 cần duyệt mỹ thuật, M5 cần playtest độc lập và thử máy sạch.

## Kết quả

- M0 đã có project root hợp lệ và khóa Godot 4.5.1 cho bản thử. Thư mục giữ chỗ cũ được chuyển nguyên nội dung sang project_placeholder.
- M1 có menu, hub chợ, di chuyển bốn hướng, va chạm, tương tác và HUD.
- M2 có catalog Resource, nhập hàng, hai công thức, ba đơn có ID, xử lý sai/thiếu nguyên liệu, đóng ca và tổng kết. Giá và chi phí là số liệu thử nghiệm.
- M3 có hội thoại Thu, lựa chọn đồng thuận, manh mối và mục tiêu tiếp theo. Run lưu trong user://saves/slot_01.json, có bản sao .bak và tệp tạm. Cài đặt hiển thị lưu riêng trong user://settings.cfg.
- M4 có sprite pixel nguyên bản cho Minh và Thu, animation theo trạng thái, cảnh chợ procedural và UI theo palette. Các sprite và cảnh đang ở trạng thái Review.
- M5 đã xuất Windows x86_64 debug và release, chạy thử cục bộ và kiểm thử tự động. Playtest độc lập và kiểm tra trên máy Windows sạch còn mở.

## Bằng chứng kiểm thử

Godot 4.5.1 stable, Windows x86_64. Bản sao sạch chỉ chứa project và tài nguyên cần thiết đã import thành công. Bộ test chạy trên source và trên cả hai bản export đều đạt 63 kiểm tra, 0 lỗi.

Các nhóm được kiểm tra gồm catalog và sprite, menu và xác nhận New Game, chuyển động và va chạm, chặn di chuyển khi mở panel, tương tác theo khoảng cách, mua và từ chối mua, đơn đúng/sai/thiếu hàng và chống lặp ID, đóng ca, tổng kết, đồng thuận, lưu và tiếp tục, khôi phục backup, lỗi ghi và settings riêng. Bản xuất khởi động với headless không báo lỗi. Bộ test ngoài gói được truyền vào bằng tham số script khi kiểm tra bản xuất.

Đã render và xem ảnh menu, chợ và bảng nhập hàng bằng OpenGL Compatibility trên máy phát triển. Đây là kiểm tra ảnh trên một máy. Chưa có phiên chơi thử với người chơi độc lập hoặc đánh giá đầy đủ mọi tỷ lệ màn hình.

Lần export đầu thiếu script do preset chỉ chọn scene. Preset đã chuyển sang all_resources và loại test, công cụ, skills-lock khỏi gói. Bản sao sạch và hai bản export sau sửa đã qua kiểm tra.

## Bản build cục bộ

Bản đã kiểm tra nằm trong build/final-0.1.0/. Mở BanyanDays_0.1.0_windows_x86_64_release.exe cùng tệp .pck cùng tên trong cùng thư mục. Thư mục build được Git bỏ qua. Các bản xuất trước đó trong build chỉ là kết quả thử nghiệm.

Để tạo lại, dùng Godot 4.5.1 và export templates cùng phiên bản từ [bản phát hành chính thức](https://github.com/godotengine/godot-builds/releases/tag/4.5.1-stable). Preset Windows Desktop được lưu trong export_presets.cfg. Chạy import trước khi export trên bản sao sạch.

    godot --headless --editor --path . --import --quit
    godot --headless --path . --script res://tests/run_tests.gd
    godot --headless --path . --export-release "Windows Desktop" build/BanyanDays_0.1.0_windows_x86_64.exe

## Rà soát tài liệu và dữ liệu

Đã lập danh mục tệp ngoài .git, cache và build, phân tích Markdown, JSON và dấu xung đột còn sót. Đã phân tích cú pháp 17 sơ đồ drawio và 20 script PowerShell. Các thư viện ảnh gốc được giữ nguyên. Báo cáo rà soát trước ghi kết quả 7 manifest và 224 ảnh tham chiếu. Kiểm tra cấu trúc không thay thế duyệt thị giác từng ảnh.

## Tệp và thư mục thay đổi

- project.godot, export_presets.cfg và scenes/main/Main.tscn tạo project chạy từ root.
- project.godot/temp.gd được giữ ở project_placeholder/temp.gd cùng .gdignore.
- scripts/managers/ chứa main.gd, content.gd, run_state.gd, save_store.gd và settings_store.gd.
- scripts/player/market_world.gd chứa chợ, di chuyển, va chạm và hiển thị sprite.
- data/venture_catalog.gd và data/venture_catalog.tres chứa catalog.
- assets/characters/spritesheets/ chứa 5 PNG mới, metadata import và README. tools/generate_pixel_assets.gd là nguồn tạo sprite.
- tests/run_tests.gd và tests/capture_preview.gd cung cấp kiểm thử và chụp ảnh. Các tệp .gd.uid được Godot tạo cùng script.
- .gdignore được thêm vào Diagram/, StartAgain_Assets/, others/, tai_lieu_doc/ và project_placeholder/ để Godot không import thư viện tham chiếu.
- README.md, Production Board, Production Roadmap, Decision Log và Asset Registry được cập nhật. Báo cáo này ghi bằng chứng và giới hạn.
- Build and Export Guide, Save Load Specification, Scene and Node Structure, Software Architecture và Technical Design được đồng bộ trạng thái.
- Bug Tracking Sheet, Release Checklist và Test Case Test Checklist ghi nhận kết quả cục bộ. README được chuyển từ UTF-16 sang UTF-8 để Git hiển thị nội dung văn bản.

## Việc còn mở

1. Chơi thử từ menu đến Thu với người chơi độc lập. Ghi lại chỗ khó hiểu và điều chỉnh giá hoặc hướng dẫn theo kết quả.
2. Duyệt sprite, cảnh chợ, UI và độ đọc theo Asset Acceptance Checklist. Cảnh hiện là bản procedural, chưa có bộ tile sản xuất được duyệt.
3. Chạy bản Windows trên máy sạch khác, kiểm tra thao tác thật, màn hình và save/load. Chưa ký xác nhận toàn bộ 24 ca QA thủ công.
4. Chốt capacity và ngân sách trước khi đặt ngày hoặc mở rộng tuyến truyện. Các nghề khác, cửa hàng công khai và vận hành sau phát hành vẫn ngoài MVP.

Không commit hoặc push các thay đổi của phiên này. Có thể review working tree trên develop trước khi tạo commit.

Thông điệp commit đề xuất

    feat: implement Banyan Days drink stall MVP
