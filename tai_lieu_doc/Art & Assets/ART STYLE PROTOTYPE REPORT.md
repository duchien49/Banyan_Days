<<<<<<< HEAD
# ART STYLE PROTOTYPE REPORT — Banyan Days
=======
# ART STYLE PROTOTYPE REPORT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Prototype Godot đã chuẩn bị; chưa chạy được vì chưa tìm thấy engine |
| Ngày cập nhật | 01/12/2026 |
| Project | [Godot project file](Prototype/GodotArtStyle/project.godot) |
| Scene/script | [Main.tscn](Prototype/GodotArtStyle/Main.tscn) · [Main.gd](Prototype/GodotArtStyle/Main.gd) |
| Quyết định cần kiểm tra | Camera A, 480 × 270, pixel scale 2×, palette MVP, readability |

## 1. Mục đích

Tạo scene nhỏ có nhân vật, quầy đồ uống, điểm cộng đồng, đường đi và UI cơ bản để kiểm tra ngôn ngữ Stylized Pixel Art trong bối cảnh hiện đại trước khi sản xuất hàng loạt.

## 2. Cấu hình prototype

- Camera A: camera 2D cố định, 3/4 từ trên xuống, trực giao, không isometric.
- Canvas 480 × 270; cửa sổ 960 × 540; scale integer 2×.
- Grid test 16 px, bật/tắt bằng phím G.
- Lớp tối kiểm tra tương phản, bật/tắt bằng phím L.
- Nền vẽ procedural bằng cụm hình pixel trong Main.gd; không dùng hình tham khảo làm art canon.
- Project nhắm Godot 4.2 trở lên, renderer Compatibility và integer stretch scaling.

## 3. Checklist khi chạy bằng Godot 4.2+

Mở project.godot bằng Godot 4.2 trở lên và chọn Run Project. Trong scene, nhấn G để bật/tắt lưới và L để bật/tắt lớp tối kiểm tra tương phản.

- [ ] Project mở và scene Main.tscn không có lỗi parser/import.
- [ ] Camera cố định, đủ thấy điểm bắt đầu, quầy, Thu và lối đi.
- [ ] Cạnh pixel sắc ở 480 × 270 và 960 × 540.
- [ ] Grid G khớp module 16 px.
- [ ] Overlay L vẫn giữ silhouette Minh, Thu, counter và vùng tương tác.
- [ ] UI đọc được, không che điểm gameplay.
- [ ] Thử đổi kích thước cửa sổ và kiểm tra letterbox/integer scaling.
- [ ] Ghi phiên bản Godot, cấu hình máy và ảnh chụp vào kết quả test.

## 4. Kết quả hiện tại

**Chưa thực hiện runtime test.** Workspace không có file project Godot chạy được ở thư mục gốc; thư mục có tên project.godot chỉ chứa temp.gd rỗng. Không thấy Godot executable qua PATH, where.exe hoặc các thư mục cài đặt phổ biến được kiểm tra. Không cài engine hoặc tải nhị phân ngoài workspace trong lượt này.

Prototype source đã được tạo riêng để mở trực tiếp trong Godot 4 khi engine có sẵn. Do chưa chạy engine, các thông số được chốt là baseline sản xuất thử, chưa phải kết quả benchmark hay xác nhận import.

## 5. Quyết định art sau desk review

- Giữ bối cảnh hiện đại, cộng đồng quê Việt Nam chưa khóa địa danh.
- Dùng Stylized Pixel Art; loại bỏ cách hiểu Fantasy từ Art Vision cũ.
- Chốt Camera A làm camera baseline.
- Khóa Color Palette MVP v1.0 ở mức thiết kế.
- Chưa sản xuất VFX riêng; UI feedback đủ cho MVP.
- Chưa đưa prototype procedural vào Registry như asset sản xuất.

---

*Hết Art Style Prototype Report.*
<<<<<<< HEAD

## Kiểm tra bổ sung

Trạng thái ở đầu báo cáo ghi nhận lần lập tài liệu ban đầu. Trong lần rà soát Banyan Days, bản sao nguyên mẫu đã import và chạy headless thành công với Godot 4.5.1. Kiểm tra này chưa xác nhận chất lượng hình ảnh trong cửa sổ hoặc khả năng export.
=======
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
