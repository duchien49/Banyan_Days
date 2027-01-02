# Báo cáo xem xét Hybrid

## Phạm vi

Kiểm tra 7 chân dung, 54 biểu cảm official, 8 crop cũ và 6 bảng tham chiếu trong thư mục biểu cảm. CSV ghi kích thước, alpha, hash và nhóm. Bảng tham chiếu và crop cũ vẫn là tài liệu xem xét. Đã đối chiếu chân dung trên nền sáng và tối, cùng bảng biểu cảm ở kích thước nguồn.

Tạo bản REVIEW trong `05_PROCESSING_WORKSPACE` gồm 7 chân dung, 54 biểu cảm và 5 sheet sprite Minh/Thu. Một số vùng tóc còn sáng do nền caro đã dính vào ảnh nguồn. Bản xử lý loại các cụm màu trung tính ở vùng tóc, giữ kích thước và nét mặt gốc. Chân dung Minh không thay đổi pixel trong lượt xử lý này. Các crop cần người phụ trách duyệt viền và chi tiết trước khi xuất.

Sprite thử đổi áo Minh sang tông trắng ấm, áo Thu sang xanh ô liu và thêm dây đeo theo chân dung. Giữ ô 16 × 24, bốn hàng xuống/trái/phải/lên và số cột của từng sheet. Bản thử chưa thay sprite runtime. Bảng trước/sau nằm ở `07_CONTACT_SHEETS`.

## Kết quả

- PASS — SHA-256 của 7 bảng nguồn khớp manifest.
- PASS — Godot 4.5.1 import trong project tạm cho 7 chân dung, 54 biểu cảm và 5 sheet sprite. Kiểm tra kích thước, alpha, mipmap và lưới sprite.
- PASS — Scene hội thoại độc lập qua kiểm tra headless, hỗ trợ thay texture, tên, lời thoại và lựa chọn. TextureRect dùng linear, project giữ mặc định nearest.
- REVIEW — Tất cả ảnh mới chờ duyệt. Kiểm tra trực quan trong cửa sổ Godot ở viewport 480 × 270 vẫn cần thực hiện.
- UNAVAILABLE — Master minh họa độ phân giải 1024–2048 px và bộ nền pixel mới chưa có trong đợt này. Nhiều chân dung hiện tại là crop có nét pixel ở kích thước nhỏ. Cần nguồn minh họa phù hợp để đạt đầy đủ định hướng mới.

## Tích hợp

Scene `scenes/ui/HybridDialogue.tscn` chưa nối vào luồng chơi hiện tại. Gameplay và ảnh nguồn được giữ nguyên. Chưa có bản mới trong thư mục xuất sản xuất. Cần duyệt nhận diện, chọn master minh họa và kiểm tra ở cửa sổ trước khi tích hợp.
