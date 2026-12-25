<<<<<<< HEAD
# ANIMATION GUIDE — Banyan Days MVP
=======
# ANIMATION GUIDE — START AGAIN MVP
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Phạm vi animation MVP đã chốt; thông số cần kiểm tra trong Godot |
| Ngày cập nhật | 01/12/2026 |
| Phụ thuộc | Camera A, Character Design Guide, Game System |

## 1. Mục tiêu

Animation cho người chơi biết nhân vật đang di chuyển, tương tác, lắng nghe hay đã hoàn tất hành động. Ưu tiên timing rõ và ít frame, không tạo hoạt ảnh trang trí vượt scope.

## 2. Quy tắc chung

- Sprite tham chiếu 16 × 24 px; anchor ở giữa bàn chân.
- 4 hướng cơ bản: down, up, left, right; không tạo hướng chéo riêng trong MVP.
- Pixel không anti-alias; giữ canvas và palette nhất quán qua frame.
<<<<<<< HEAD
- Minh idle: 4 frame/hướng ở 4 fps; walk: 5 frame/hướng ở 6 fps; interact: 3 frame/hướng ở 6 fps. Đây là thông số thiết kế theo quyết định ngày 08/12/2026. Các bảng tư thế hiện có là tham chiếu, chưa xác nhận frame runtime.
- Animation gameplay không khóa input lâu; tương tác và phục vụ phải phản hồi nhanh.
- Chuyển state bằng animation tree/state logic ổn định, không dựa vào thời lượng clip để lưu gameplay.
- Khi sản xuất, dùng số frame, thứ tự hướng, tốc độ và loop đã chốt trong đặc tả. Nếu runtime review phát hiện vấn đề, ghi nhận để xin quyết định trước khi đổi sheet.
=======
- Minh idle: 4 frame/hướng ở 4 fps; walk: 5 frame/hướng ở 6 fps; interact: 3 frame/hướng ở 6 fps. Cả ba thông số đã khóa theo sheet hiện có và quyết định ngày 08/12/2026.
- Animation gameplay không khóa input lâu; tương tác và phục vụ phải phản hồi nhanh.
- Chuyển state bằng animation tree/state logic ổn định, không dựa vào thời lượng clip để lưu gameplay.
- Giữ nguyên số frame, thứ tự frame, tốc độ và loop theo sheet đã chốt. Nếu runtime review phát hiện vấn đề, ghi nhận để xin quyết định trước khi đổi sheet.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## 3. Animation bắt buộc

| Nhân vật/clip | Hướng | Mức tối thiểu | Ghi chú |
| :--- | :--- | :--- | :--- |
| Minh idle | 4 | 4 frame/hướng, 4 fps | Loop; chuyển trọng tâm nhẹ, không rung pixel |
| Minh walk | 4 | 5 frame/hướng, 6 fps | Loop; chu kỳ đều, chân không trượt ở tốc độ game |
| Minh interact | 4 | 3 frame/hướng, 6 fps | Không loop; dùng chung cho nhận hàng, mở quầy, xác nhận |
| Thu idle | Hướng dialogue chính | 1–2 frame | Không có lịch di chuyển sâu |
| Thu talk/listen | Hướng dialogue chính | 1–2 frame hoặc đổi pose đơn giản | Text vẫn là phương tiện thoại chính |
| Khách | 1 hướng phục vụ quầy | 1 idle + tối đa 1 phản hồi | Có thể dùng chung sprite giữa hai archetype |

Không cần run, jump, attack, hurt, death, emote catalogue, combat, crowd loop, lip-sync hoặc cinematic animation cho MVP.

## 4. State và ưu tiên

Idle → Walk → Interact. Khi dialogue mở, Minh dừng; Thu chuyển sang talk/listen nếu asset có. UI feedback xác nhận giao dịch/đơn/clue, không yêu cầu riêng mỗi event một animation nhân vật.

Nếu tương tác bị hủy hoặc không hợp lệ, nhân vật trở về idle; không phát state hoàn tất hoặc ghi story flag chỉ vì clip kết thúc.

## 5. Sprite sheet và tích hợp

- Đặt tên theo ID: sa_char_minh_idle_down_v01.png, sa_char_minh_walk_down_v01.png.
- Một sheet chứa một nhân vật và một state hoặc một cấu trúc atlas được ghi rõ.
- Ghi frame width/height, thứ tự hướng, fps, anchor và loop/non-loop trong Registry.
- Idle/walk loop; interact không loop mặc định.
- Kiểm tra chuyển hướng, sorting ở quầy, scale 1×/2× và độ khớp tốc độ di chuyển.

## 6. Tiêu chí duyệt

- Pose đọc được ở kích thước thực; chân không trượt rõ trong walk.
- Nhân vật không đổi chiều cao/anchor giữa frame.
- Animation không làm khó nhận diện tóc, trang phục hoặc trạng thái gameplay.
- Clip tương tác kết thúc được khi người chơi hủy hoặc UI đóng.
- Đạt Asset Acceptance Checklist trong scene Camera A.

---

*Hết Animation Guide.*
