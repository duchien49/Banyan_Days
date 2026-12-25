<<<<<<< HEAD
# COLOR PALETTE GUIDE — Banyan Days
=======
# COLOR PALETTE GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Palette MVP đã khóa làm baseline; cần kiểm tra hiển thị trong Godot trước khi phát hành |
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | Màu nền, nhân vật, UI và trạng thái gameplay |

## 1. Nguyên tắc

- Bảng màu phải gợi môi trường đương đại, tự nhiên và thân thiện, không mã hóa một tỉnh/vùng văn hóa cụ thể.
- Màu nền ít bão hòa hơn màu nhận diện nhân vật và tín hiệu tương tác.
- Màu trạng thái luôn đi cùng biểu tượng, nhãn, hình dạng hoặc thay đổi vị trí.
- Không dùng đỏ/xanh lá làm cách duy nhất để biểu đạt lỗi/thành công.
- Màu chốt trong guide là màu tham chiếu sRGB; artist có thể dùng sắc độ trung gian khi pixel art cần chuyển khối.

## 2. Palette nền đã khóa

| Token | HEX | Vai trò |
| :--- | :--- | :--- |
| SA-INK | #263238 | Viền tối, chữ đậm, bóng sâu; dùng tiết chế |
| SA-SOFT-BLACK | #3A4140 | Viền mềm, vật thể tối |
| SA-PAPER | #F5F0E6 | Nền panel sáng, khoảng trống UI |
| SA-CLOUD | #E6DED0 | Nền phụ, bề mặt sáng |
| SA-GROUND | #9AA47F | Sân/đất xanh xám, mảng nền ngoài trời |
| SA-CONCRETE | #C9C1B3 | Nền đường/sàn trung tính |
| SA-WOOD | #9B7354 | Gỗ, quầy, chi tiết tự nhiên |
| SA-BRICK | #B85C45 | Điểm nhấn ấm, mái/biển hiệu nhỏ |
| SA-TEAL | #477C78 | Nhận diện Minh hoặc trạng thái được chọn |
| SA-LEAF | #647A50 | Cây, xanh môi trường |
| SA-SUN | #E4B85C | Ánh nắng, điểm chú ý trung tính |
| SA-SKY | #7799A1 | Kính/đồ vật xanh lạnh; không dùng làm nền lớn nếu lấn nhân vật |
| SA-COCOA | #77594A | Da/chi tiết ấm và viền thay thế |

Màu da không bị khóa vào một token duy nhất; dùng tông phù hợp nhân vật và bối cảnh, tránh biến màu da thành mã đạo đức hoặc địa vị.

## 3. Màu trạng thái UI

| Trạng thái | HEX | Tín hiệu không dùng màu đơn lẻ |
| :--- | :--- | :--- |
| Thành công | #3F765D | Dấu check, chữ “Hoàn tất”, tăng/đóng tiến độ |
| Cảnh báo | #A96C27 | Biểu tượng tam giác, mô tả điều kiện hoặc tác động |
| Lỗi/ngăn thao tác | #A94E45 | Biểu tượng lỗi, giải thích nguyên nhân, giữ nguyên dữ liệu |
| Thông tin/đang chọn | #3F6F7A | Viền focus, nhãn, trạng thái focus rõ |
| Vô hiệu hóa | #77756F | Giảm tương phản có kiểm soát, vẫn đọc được nội dung và lý do |

Màu trạng thái trên nền sáng cần đạt tương phản chữ tối thiểu theo tiêu chuẩn UI của dự án; trường hợp chưa đạt thì dùng chữ SA-INK hoặc panel SA-PAPER, không đổi màu token tùy tiện.

## 4. Tỷ lệ phối màu tham chiếu

- 60–70%: màu nền/đất/tường trung tính.
- 20–30%: màu vật liệu và cây xanh.
- Tối đa 10%: màu nhận diện, biển hiệu và tín hiệu gameplay.

Đây là tỷ lệ quan sát, không phải công thức cho từng sprite. Một điểm gameplay có thể dùng accent lớn hơn khi cần nhận diện.

## 5. Quy tắc khóa và thay đổi

Palette này được khóa làm **MVP v1.0**. Có thể tạo shade sáng/tối từ token đã khóa nhưng không thêm màu accent mới trước khi:

1. Ghi lý do và asset/scene bị ảnh hưởng.
2. Kiểm tra trên quầy, nhân vật, nền và UI trong cùng scene.
3. Rà độ tương phản, grayscale và tình huống mất phân biệt màu.
4. Cập nhật token, phiên bản và Registry trong cùng một thay đổi.

<<<<<<< HEAD
Nguyên mẫu đã chạy headless với Godot 4.5.1. Gamma, filter và màu sau scale vẫn cần kiểm tra trực quan trong cửa sổ. Palette hiện là khóa thiết kế.
=======
Chưa có runtime Godot để xác nhận gamma, filter và màu sau scale. Vì vậy khóa hiện tại là khóa thiết kế, không phải báo cáo kiểm chứng cuối engine.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

---

*Hết Color Palette Guide.*
