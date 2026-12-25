# Sprite runtime MVP

Các sheet này là pixel art nguyên bản cho bản thử nghiệm, được tạo từ [nguồn GDScript](../../../tools/generate_pixel_assets.gd). Chúng không thay thế thư viện tham chiếu trong StartAgain_Assets. Trạng thái hiện tại là Review.

| Sheet | Frame ngang | Hàng hướng | Kích thước |
|---|---|---|---|
| sa_chr_minh_idle_mvp.png | 2 | Xuống, trái, phải, lên | 32 × 96 |
| sa_chr_minh_walk_mvp.png | 4 | Xuống, trái, phải, lên | 64 × 96 |
| sa_chr_minh_interact_mvp.png | 2 | Xuống, trái, phải, lên | 32 × 96 |
| sa_chr_thu_idle_mvp.png | 2 | Xuống, trái, phải, lên | 32 × 96 |
| sa_chr_thu_talk_mvp.png | 2 | Xuống, trái, phải, lên | 32 × 96 |

Mỗi frame 16 × 24, nền trong suốt, điểm chân (8, 23). Scene dùng hướng xuống cho Thu. Godot hiển thị với lọc nearest và scale nguyên.

Nguồn tạo chỉ ghi sheet còn thiếu khi chạy với tham số -- --write. Sheet hiện có được giữ nguyên. Khi sửa art, lưu phiên bản mới và kiểm tra trong scene trước khi thay thế.
