# Quy trình mỹ thuật

1. Lưu bảng nguồn ở `StartAgain_Assets/00_Source_References`. Giữ nguyên file và SHA-256.
2. Đọc catalog nhân vật và manifest của bộ nguồn. Kiểm tra nhận diện, biểu cảm thực sự tồn tại và loại asset.
3. Tách bản xem xét trong `05_PROCESSING_WORKSPACE`. Không tạo thêm biểu cảm hoặc phóng đại chi tiết.
4. Chạy `tools/audit_hybrid_art.ps1`, `tools/refine_portrait_edges.ps1`, `tools/review_expression_edges.ps1` và `tools/review_pixel_sprite_palette.ps1` từ root bằng PowerShell. Bản tinh chỉnh viền cần kiểm tra thủ công trên nền sáng và tối. Bản sprite xem xét màu áo và dây đeo theo chân dung nguồn.
5. Duyệt viền, tỷ lệ và độ rõ trong Godot. Ghi kết quả ở `09_QA_REPORTS`. Chỉ đưa tài nguyên đã được duyệt vào `06_EXPORT_GODOT`.
6. Chạy `tools/build_hybrid_catalog.ps1` để cập nhật danh mục từ manifest nguồn.

Các thư mục 00–04 tham chiếu thư viện hiện có qua README. Không di chuyển ảnh gốc. Kết quả xử lý và contact sheet là bản xem xét.

Chạy `tools/test_hybrid_import.ps1 -Godot <đường dẫn Godot console>` để kiểm tra import trong project tạm với cấu hình viewport của dự án.

Chạy `tools/validate_hybrid_pipeline.ps1` để kiểm tra hash, ID, kích thước và lưới. Tham số `-ForExport` yêu cầu trạng thái PASS và trường `approved_by` cho cả asset và khóa nhận diện. Bản REVIEW hiện tại sẽ bị từ chối khi kiểm tra xuất.
