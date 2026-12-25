<<<<<<< HEAD
# VISUAL STYLE GUIDE — Banyan Days
=======
# VISUAL STYLE GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Baseline sản xuất MVP; hình ảnh trong Godot chưa được chạy kiểm chứng |
| Ngày cập nhật | 01/12/2026 |
| Tài liệu chuẩn | Art Vision Document, Game Vision, Story, World Building |
| Phạm vi | Hình khối, tỷ lệ, pixel density, phân lớp và mức độ hoàn thiện |

## 1. Định hướng hình ảnh

<<<<<<< HEAD
Banyan Days dùng **Stylized Pixel Art 2D** để thể hiện một cộng đồng Việt Nam đương đại. Cách điệu nằm ở hình khối, bảng màu giới hạn và chi tiết được giản lược; địa điểm, trang phục, vật dụng và hoạt động vẫn phải đọc được như đời sống hiện thực.
=======
Start Again dùng **Stylized Pixel Art 2D** để thể hiện một cộng đồng Việt Nam đương đại. Cách điệu nằm ở hình khối, bảng màu giới hạn và chi tiết được giản lược; địa điểm, trang phục, vật dụng và hoạt động vẫn phải đọc được như đời sống hiện thực.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Từ khóa: gần gũi, đời thường, ấm nhưng không lý tưởng hóa, rõ chức năng, có khoảng lặng. Bí ẩn đến từ thông tin, ánh nhìn và tình huống; không dùng ngôn ngữ hình ảnh siêu nhiên.

## 2. Camera A và quy tắc không gian

**Camera A — baseline art:** camera 2D cố định, góc nhìn 3/4 từ trên xuống, phối cảnh trực giao; không dùng phép chiếu isometric, phối cảnh hội tụ, xoay camera hoặc phóng to/thu nhỏ theo khoảng cách. Camera nhìn rõ mặt trên và mặt trước của quầy, lối đi và nhân vật.

| Quyết định | Baseline MVP |
| :--- | :--- |
| Canvas thiết kế | 480 × 270 pixel |
| Kích thước cửa sổ prototype | 960 × 540 pixel, phóng integer 2× |
| Grid cơ sở | Bội số 16 pixel; không ép mọi chi tiết vào tile 16 × 16 |
| Nhân vật | Khung tham chiếu 16 × 24 pixel; điểm chân là origin/sorting anchor |
| Tile môi trường | Tile 16 × 16 hoặc 16 × 32 khi cần phân lớp |
| Camera | Cố định theo scene MVP, không parallax gameplay |
| Sorting | Theo trục Y tại chân nhân vật/props; foreground occlusion chỉ dùng khi hỗ trợ không gian |

Các giá trị này là baseline để prototype và sản xuất thử. Chỉ thay đổi sau khi ghi lý do, kiểm tra scene đại diện và cập nhật đồng thời Tech Art Guide, Animation Guide, Location/Level Design và Registry.

## 3. Ngôn ngữ hình khối và pixel

- Dùng silhouette lớn, dễ nhận diện trước; chi tiết thứ cấp chỉ thêm sau khi kiểm tra ở kích thước 1×.
- Cạnh vuông hoặc bậc pixel có chủ ý. Không làm mịn viền bằng anti-aliasing.
- Gom màu theo mảng; tránh dither dày, nhiễu texture, viền đen đồng đều quanh mọi vật.
- Viền ngoài chỉ dùng khi cần tách silhouette. Ưu tiên viền nâu than/lam than thay cho đen tuyệt đối.
- Đổ bóng bằng một mảng màu có hướng nhất quán; bóng không thay thế silhouette.
- Không phối sprite pixel với ảnh raster độ phân giải cao đã làm mờ hoặc vector anti-aliased.
- Không dùng góc nghiêng/isometric cho riêng props. Cạnh kiến trúc phải thống nhất với Camera A.

## 4. Tỷ lệ và mức chi tiết

| Nhóm | Hướng dẫn |
| :--- | :--- |
| Nhân vật | Đọc được tóc, thân, quần, giày và hướng mặt ở khung 16 × 24; không yêu cầu nét mặt chi tiết trong world sprite |
| NPC gameplay | Dùng cùng hệ tỷ lệ với Minh; phân biệt qua tóc, quần áo và silhouette, không dựa riêng vào màu |
| Quầy/kiến trúc | Kích thước theo bội grid; mặt quầy và vùng tương tác không bị mái che |
| Props | Dùng 1–3 cụm màu chính; hình dáng thể hiện công dụng |
| Nền | Ít tương phản hơn nhân vật và vật thể tương tác; tránh pattern lặp quá dày |
| UI | Không dùng texture pixel giả lập nếu làm giảm độ rõ của chữ hoặc số |

## 5. Ánh sáng và chất liệu

Ưu tiên ánh sáng nền phẳng, bóng vẽ trực tiếp trong sprite/tile và tương phản vừa phải. Ánh sáng động trong Godot chỉ thêm khi prototype cho thấy lợi ích rõ ràng mà không làm nhòe pixel, giảm khả năng đọc hay tạo chi phí bảo trì lớn.

Vật liệu đời thường được diễn tả bằng cụm màu giản lược: tường sơn, mái che, gỗ/sắt quầy, nhựa, kính và cây xanh. Không dùng hiệu ứng phát sáng làm ngôn ngữ mặc định cho tương tác.

## 6. Tổ chức scene

- Nền, lối đi, kiến trúc, props, NPC và UI phải có độ tương phản theo thứ bậc.
- Chân nhân vật/props là mốc Y-sort; phần mái hoặc canopy có thể tách node để che nhân vật đúng lúc.
- Tín hiệu tương tác phải đứng ngoài silhouette quan trọng và không biến thành vật thể nền.
- Camera không được cắt mất mục tiêu gần, quầy đang dùng hoặc NPC bắt buộc trong nhịp MVP.
- Kiểm tra scene ở canvas gốc 480 × 270 và cửa sổ 960 × 540.

## 7. Không thuộc phong cách

- Fantasy, phép thuật, rune, quái vật, kiến trúc giả tưởng hoặc ánh sáng siêu nhiên.
- Photorealism, gradient mềm làm mất cạnh pixel, bloom/glow phủ toàn cảnh.
- Chân dung hoặc chi tiết văn hóa địa phương chưa có căn cứ canon.
- Tông màu/đạo cụ mặc định gắn quê nhà với nghèo khó, lạc hậu hoặc đồng nhất mọi cư dân.
- UI mô phỏng giấy cổ, fantasy parchment hoặc khung trang trí lấn át thông tin.

## 8. Kiểm tra trước duyệt

1. Thu nhỏ về canvas 480 × 270: nhân vật, quầy và điểm tương tác còn phân biệt được.
2. Xem trên nền sáng/tối và ở chế độ grayscale: trạng thái không phụ thuộc một màu.
3. Kiểm tra silhouette khi bỏ chi tiết và màu nhận diện.
4. Đưa asset vào scene Camera A, bật/tắt grid test và so sánh ở 1×/2×.
5. Đối chiếu Color Palette Guide và Asset Acceptance Checklist.

---

*Hết Visual Style Guide.*
