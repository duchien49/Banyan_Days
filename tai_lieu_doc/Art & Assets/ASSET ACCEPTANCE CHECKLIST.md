<<<<<<< HEAD
# ASSET ACCEPTANCE CHECKLIST — Banyan Days
=======
# ASSET ACCEPTANCE CHECKLIST — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Đang áp dụng cho mọi asset art bắt đầu từ MVP |
| Ngày cập nhật | 01/12/2026 |
| Kết quả rà soát hiện tại | Các temp.txt rỗng trong assets không đạt và không được tích hợp như asset |

## 1. Phiếu nghiệm thu

- Asset ID:
- Tên / phiên bản:
- Loại:
- Owner:
- Source file:
- Export file:
- Scene/Build:
- Reviewer:
- Ngày review:
- Kết quả: PASS / PASS WITH NOTES / REWORK / REJECT

## 2. Cổng bắt buộc

### Brief và canon

- [ ] Có Asset ID và yêu cầu sử dụng cụ thể.
- [ ] Đúng Game Vision, World Building, Character/NPC hoặc UI flow tương ứng.
- [ ] Không thêm địa danh, logo, trang phục đặc trưng hoặc thông tin canon chưa duyệt.
- [ ] Đúng ưu tiên MVP; nội dung ngoài MVP không bị đưa vào build mặc định.

### Hình ảnh

- [ ] Đúng Stylized Pixel Art và Camera A.
- [ ] Silhouette, hướng, kích thước và anchor rõ ở 480 × 270.
- [ ] Dùng palette đã khóa hoặc có change note được duyệt.
- [ ] Độ tương phản đủ; hình ảnh vẫn đọc trong grayscale khi cần.
- [ ] Không có pixel lẻ, viền anti-aliased, halo alpha hoặc artifact nén.
- [ ] Không có chi tiết gây hiểu nhầm tương tác/vai trò.

### Kỹ thuật và tích hợp

- [ ] Tên, định dạng, màu và kích thước đúng Tech Art Guide.
- [ ] Texture filter nearest và scale nguyên không làm mờ pixel.
- [ ] Pivot/origin, animation frames, sorting và vùng tương tác đúng.
- [ ] Hiển thị đúng ở scene Camera A, cùng UI/props thực tế.
- [ ] Không có lỗi import, texture missing hoặc dependency ngoài dự kiến.

### Bàn giao

- [ ] Có source chỉnh sửa và export phiên bản rõ.
- [ ] Được ghi trong Asset Registry.
- [ ] Có ảnh chụp kiểm tra in-game hoặc ghi rõ engine test chưa thể thực hiện.
- [ ] Mọi lỗi/ngoại lệ có owner và hành động tiếp theo.

## 3. Kết quả áp dụng lần đầu

| Đối tượng | Kết quả | Lý do |
| :--- | :--- | :--- |
| assets/characters/temp.txt | REJECT placeholder | 0 byte, không phải hình ảnh/asset |
| assets/environment/temp.txt | REJECT placeholder | 0 byte, không phải hình ảnh/asset |
| assets/ui/temp.txt | REJECT placeholder | 0 byte, không phải hình ảnh/asset |
<<<<<<< HEAD
| Prototype Main.gd/Main.tscn | Không phải production art | Hình minh họa procedural, đã chạy headless với Godot 4.5.1; chưa phải art runtime |
=======
| Prototype Main.gd/Main.tscn | Không phải production art | Hình minh họa procedural, runtime chưa được mở bằng Godot |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Các file temp.txt có thể được giữ làm dấu thư mục nhưng phải loại khỏi danh sách asset và không được gán trạng thái Approved.

## 4. Quy tắc kết quả

- PASS: mọi cổng bắt buộc đạt; có thể chuyển Registry sang Approved.
- PASS WITH NOTES: chỉ lỗi nhỏ không ảnh hưởng readability/runtime; ghi rõ hạn xử lý.
- REWORK: thiếu tiêu chí sửa được; giữ nguyên trạng thái chưa duyệt.
- REJECT: sai brief/canon, lỗi kỹ thuật nghiêm trọng hoặc không dùng được.

Không chấp nhận bằng đánh giá file riêng lẻ; mọi asset quan trọng phải kiểm tra trong ngữ cảnh gameplay.

---

*Hết Asset Acceptance Checklist.*
