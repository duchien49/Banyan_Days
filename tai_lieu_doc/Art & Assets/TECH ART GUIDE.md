<<<<<<< HEAD
# TECH ART GUIDE — Banyan Days
=======
# TECH ART GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
<<<<<<< HEAD
| Trạng thái | Baseline kỹ thuật; nguyên mẫu đã qua kiểm tra headless |
=======
| Trạng thái | Baseline kỹ thuật đề xuất; chưa xác nhận trên Godot project thực tế |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | Kích thước, import, filtering, sorting, cấu trúc và kiểm tra |

## 1. Trạng thái xác nhận

<<<<<<< HEAD
Thư mục project.godot ở root chỉ chứa placeholder. Nguyên mẫu riêng tại Prototype/GodotArtStyle có project.godot, Main.tscn và Main.gd. Bản sao nguyên mẫu đã import và chạy headless bằng Godot 4.5.1. Cần kiểm tra hình ảnh trong cửa sổ và sprite thực tế khi tích hợp trước khi duyệt asset runtime.
=======
Workspace hiện chưa có file project.godot chạy được ở thư mục gốc; thư mục mang tên project.godot chỉ chứa temp.gd rỗng. Không tìm thấy Godot executable trong PATH hoặc các vị trí cài đặt phổ biến đã kiểm tra. Vì vậy hướng dẫn này chốt **baseline sản xuất thử**, không tuyên bố thông số đã được engine xác nhận.

Prototype riêng ở thư mục Prototype/GodotArtStyle có file project.godot, Main.tscn và Main.gd để mở trong Godot 4.2 trở lên. Mốc 4.2+ cần cho integer stretch scale; runtime test cần thực hiện khi engine có sẵn.

>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
## 2. Baseline art/runtime

| Hạng mục | Baseline |
| :--- | :--- |
| Camera | Camera A, 2D fixed 3/4 overhead, orthographic, không isometric |
| Canvas | 480 × 270 |
| Cửa sổ prototype | 960 × 540, scale integer 2× |
| Grid art | Bội 16 px; tile tham chiếu 16 × 16 |
| Minh/NPC | Canvas tham chiếu 16 × 24 px; origin tại chân |
| Texture filtering | Nearest (CanvasItem.TEXTURE_FILTER_NEAREST); tắt anti-aliasing làm mềm pixel |
| Sorting | Y-sort theo chân; canopy/overhang tách node khi cần |
| Lighting | Base colors/shadow vẽ trực tiếp; chưa bật dynamic 2D lighting |
| Alpha | Chỉ dùng khi cần; kiểm tra viền halo trên nền sáng/tối |

Các giá trị trên tương thích với mục tiêu pixel art nhưng vẫn phải xác nhận theo phiên bản Godot và target build của dự án.

## 3. Import và file

- Raster xuất: PNG RGBA cho sprite có alpha; PNG RGB cho background không alpha khi phù hợp.
- Giữ file nguồn chỉnh sửa ngoài runtime asset nếu công cụ sản xuất tạo file nguồn lớn.
- Tránh JPEG cho sprite, UI và pixel art.
- Mọi file có alpha phải được xem trên cả nền SA-PAPER và SA-INK để phát hiện halo.
- Không resize asset bằng phép nội suy bilinear/bicubic. Chỉ nearest-neighbor theo bội số nguyên.
- Không dùng SVG trong pipeline runtime nếu nhóm chưa xác nhận import và rendering cùng phiên bản Godot.
- Tên file dùng chữ thường ASCII, nhóm loại và ID: sa_char_minh_idle_down.png, sa_env_stall_front.png, sa_ui_order_panel.png.

## 4. Scene, node và sorting

- Dùng Node2D/Sprite2D cho world art và Control cho UI.
- Giữ UI trong CanvasLayer để không bị world camera zoom/sort tác động.
- Chia mái/canopy và phần chân/quầy thành node riêng khi nhân vật cần đi sau/trước vật thể.
- Y-sort bật tại đúng container; không trộn thứ tự Z thủ công và Y-sort nếu chưa có quy tắc.
- Vùng tương tác tách khỏi sprite trang trí; input shape không lớn hơn silhouette nếu dễ chọn nhầm.
- Camera A cố định trong MVP; không tạo camera smoothing/zoom cho đến khi cần design chứng minh.

## 5. Cấu trúc đề xuất

    Prototype/GodotArtStyle/
      project.godot
      Main.tscn
      Main.gd
    art_source/
      characters/
      environment/
      ui/
    runtime/
      characters/
      environment/
      ui/

Không chuyển prototype vào project production nếu chưa xác nhận phiên bản engine, import defaults, naming, input và cấu trúc scene chính.

## 6. Kiểm tra tích hợp

- Chạy project bằng phiên bản Godot nhóm chọn; ghi số phiên bản trong log.
- Mở scene, xem lỗi parser/import, chạy ở 480 × 270 và 960 × 540.
- Kiểm tra nearest filter, integer scale, camera framing, pixel snapping và Y-sort.
- Test overlay grid G và overlay tối L của prototype; xác nhận silhouette/contrast.
- Kiểm tra tại kích thước cửa sổ khác; nếu scale không nguyên, bảo đảm project ưu tiên letterbox hơn làm mờ pixel.
- Kiểm tra build trên cấu hình mục tiêu trước khi chấp thuận thông số cuối.

---

*Hết Tech Art Guide.*
