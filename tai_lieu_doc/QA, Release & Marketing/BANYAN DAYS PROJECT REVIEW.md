# Báo cáo rà soát Banyan Days

## Kết quả

Đã rà soát cấu trúc dự án, tài liệu Markdown, đường dẫn thư viện ảnh, manifest và script xử lý ảnh. Chỉ sửa những điểm có bằng chứng cụ thể. Giữ nguyên ảnh nguồn, ID, đường dẫn tài nguyên và gameplay đã mô tả.

- Sửa ba liên kết Markdown tới vị trí hiện có.
- Sửa tham chiếu bảng màu của Bình và Hạnh theo file thực tế. Giữ tên file cũ trong thư mục từng nhân vật để không di chuyển dữ liệu.
- Sửa đường dẫn nguồn Minh trong script trích xuất tư thế và quay vòng. Các script cũ cần bảng nguồn không còn trong checkout sẽ báo rõ trước khi tạo thư mục.
- Các script PowerShell tìm root từ vị trí script. Script kiểm tra dùng bản lưu trong repo khi bản gốc trên máy người dùng không còn.
- Đồng bộ tên dự án trong manifest và script tạo manifest đang dùng. Giữ nguyên manifest lịch sử.
- Cập nhật Asset Registry, hướng dẫn mỹ thuật, trạng thái animation và README theo thư viện hiện có. Bảng tư thế là tham chiếu, chưa phải sprite sheet runtime đã duyệt.

## Kiểm tra

- 291 liên kết Markdown nội bộ được kiểm tra, không còn đường dẫn thiếu.
- 7 manifest, 224 ảnh đầu ra được kiểm tra đường dẫn và kích thước. Hash nguồn lưu trong manifest khớp bản lưu.
- 20 script PowerShell được phân tích cú pháp, không có lỗi.
- Chạy cả 7 script kiểm tra ảnh trên bản sao tạm. Các kiểm tra tự động cho 224 mục đều đạt. Thử thêm trường hợp không có ảnh gốc bên ngoài và xác nhận script dùng bản lưu.
- Godot 4.5.1 import và chạy headless nguyên mẫu trên bản sao thành công.

## Giới hạn

Root project.godot vẫn là thư mục placeholder. Nguyên mẫu chạy được nằm tại tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle. Chưa có project production, gameplay hoặc save/load để kiểm tra end-to-end và export.

Kiểm tra tự động xác nhận cấu trúc và dữ liệu ảnh, chưa xác nhận chất lượng thị giác, pivot, animation runtime hoặc màu khi hiển thị. Cần kiểm tra trong cửa sổ Godot trước khi duyệt asset.

## File thay đổi

- `README.md`
- `StartAgain_Assets/00_Source_References/source_reference_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Binh/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Customer_Regular/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Hanh/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Lam/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Minh/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Thu/asset_manifest.json`
- `StartAgain_Assets/01_Character_Portraits/Walk_In_Customer/asset_manifest.json`
- `StartAgain_Assets/07_Processed_Assets/binh_official_source_working/extract_binh_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/binh_official_source_working/verify_binh_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/customer_regular_official_source_working/extract_customer_regular_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/customer_regular_official_source_working/verify_customer_regular_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/extract_hanh_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/hanh_official_source_working/verify_hanh_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/lam_official_source_working/extract_lam_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/lam_official_source_working/verify_lam_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_master_design_working/export_minh_source_crops.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_master_design_working/mask_attempts_nonproduction/failed_alpha_mask_test.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/export_minh_reference_panels.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/extract_minh_additional_poses.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/extract_minh_official_portraits.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/extract_minh_turnaround.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/scan_project_images.ps1`
- `StartAgain_Assets/07_Processed_Assets/minh_official_source_working/verify_minh_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/thu_official_source_working/extract_thu_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/thu_official_source_working/verify_thu_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/extract_walk_in_customer_official_assets.ps1`
- `StartAgain_Assets/07_Processed_Assets/walk_in_customer_official_source_working/verify_walk_in_customer_official_assets.ps1`
- `StartAgain_Assets/09_Reports/asset_extraction_qc_report.md`
- `StartAgain_Assets/09_Reports/official_minh_image_analysis_before_extraction.md`
- `tai_lieu_doc/Art & Assets/ANIMATION GUIDE.md`
- `tai_lieu_doc/Art & Assets/ART ASSET PRODUCTION PHASES.md`
- `tai_lieu_doc/Art & Assets/ART STYLE PROTOTYPE REPORT.md`
- `tai_lieu_doc/Art & Assets/ART VISION DOCUMENT.md`
- `tai_lieu_doc/Art & Assets/ASSET ACCEPTANCE CHECKLIST.md`
- `tai_lieu_doc/Art & Assets/ASSET REGISTRY.md`
- `tai_lieu_doc/Art & Assets/COLOR PALETTE GUIDE.md`
- `tai_lieu_doc/Art & Assets/TECH ART GUIDE.md`
- `tai_lieu_doc/Production & Project Management/PRODUCTION BOARD.md`
- `tai_lieu_doc/QA, Release & Marketing/BANYAN DAYS PROJECT REVIEW.md`
