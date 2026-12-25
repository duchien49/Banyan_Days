<<<<<<< HEAD
# CHARACTER DESIGN GUIDE — Banyan Days
=======
# CHARACTER DESIGN GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Hướng dẫn sản xuất nhân vật MVP; không thay Character Document |
| Ngày cập nhật | 08/12/2026 |
| Nguồn canon | Character Document, NPC Database, STORY.md, Visual Style Guide |
| Phạm vi | World sprite, silhouette, màu nhận diện, biểu cảm tối thiểu và bàn giao |

## 1. Phạm vi nhân vật

| ID | Tên/vai trò | Yêu cầu MVP |
| :--- | :--- | :--- |
| pc_minh | Nhân vật người chơi | Bắt buộc; sprite điều khiển được |
| npc_thu | Nhà cung cấp, manh mối đầu tiên | Bắt buộc; world sprite và dialogue portrait |
| npc_customer_regular | Archetype khách quen | Bắt buộc theo luồng đơn; tái sử dụng một mẫu sprite |
| npc_customer_walk_in | Archetype khách vãng lai | Bắt buộc theo luồng đơn; được phép dùng lại mẫu khách nếu khác biệt nằm ở dữ liệu đơn |
| npc_hanh | Điều phối khu chợ | Ngoài yêu cầu bắt buộc MVP; cameo chỉ khi scope yêu cầu |
| npc_binh, npc_lam | Tuyến truyện dài hạn | Không tạo asset trong MVP |

Minh là playable character, không phải NPC. Danh sách runtime và điều kiện xuất hiện do NPC Database quyết định.

## 2. Nguyên tắc tạo hình

- Nhận diện qua silhouette, tóc/trang phục và tư thế; không dựa riêng vào màu da.
- Trang phục phù hợp đời sống hiện đại Việt Nam nhưng chưa gắn tỉnh, nghề nghiệp hoặc dân tộc chưa được canon xác nhận.
- Quần áo phải đọc được ở canvas 16 × 24 pixel. Không dùng logo thương hiệu thật.
- Mọi khác biệt xã hội thể hiện qua lựa chọn, vai trò và hoàn cảnh; không dùng ngoại hình để báo hiệu tốt/xấu.
- Hạn chế chi tiết trang trí không phục vụ nhận diện hoặc diễn xuất.
- Tư thế chờ phải tự nhiên, không tạo cảm giác mọi NPC đang đứng tạo dáng cho người chơi.

## 3. Brief tạo hình đã duyệt ở mức art direction

### Minh — pc_minh

- Nam, cuối tuổi 20 theo dải thiết kế hiện có; tuổi cụ thể chưa khóa.
- Dáng gọn, hơi căng khi làm việc; hình khối gọn và đứng cân bằng, không phải dáng “anh hùng”.
- Trang phục MVP là đồ thường ngày hiện đại, linh hoạt cho quầy nhỏ. Chưa khóa áo/màu cụ thể ngoài dùng SA-TEAL như màu nhận diện tham chiếu.
- Tóc và phụ kiện cần đơn giản, không dùng laptop làm prop cầm thường trực vì laptop không phải cơ chế bắt buộc MVP.
- Tránh áo vest doanh nhân, huy hiệu công ty, vẻ giàu có hoặc tư thế thám tử.

### Thu — npc_thu

- Cuối tuổi 20 đến đầu tuổi 30 theo Character Document.
- Tạo hình thực tế, nhanh nhẹn do công việc; trang phục lao động/đời thường phù hợp việc giao nhận nông sản.
- Có thể dùng giỏ/thùng hàng làm props cảnh khi cần; không gắn prop vào mọi frame nếu che dáng.
- Không tạo hình “bí ẩn”, đối đầu hoặc buộc tội; sắc thái của cô là thẳng thắn và thực tế.
- Màu nhận diện có thể dùng SA-WOOD/SA-LEAF ở chi tiết nhỏ; không biến cô thành biểu tượng của một vùng miền.

### Khách hàng

- Dùng một hoặc hai silhouette phổ thông, không đặt tên/tiểu sử riêng.
- Archetype có thể dùng lại giữa các đơn; khác biệt ưu tiên qua order UI, không yêu cầu nhiều sprite.
- Không tạo khách thành yếu tố cản đường hoặc gợi manh mối cốt truyện.

## 4. Kích thước, hướng và biểu cảm

- Canvas tham chiếu: 16 × 24 px; giữ tỷ lệ nhất quán giữa Minh và NPC.
- Điểm neo tại chân giữa sprite. Vùng chân là mốc Y-sort.
- Camera A dùng bốn hướng di chuyển nếu gameplay cho phép tự do đi bốn hướng: lên, xuống, trái, phải. Không tạo hướng chéo riêng trong MVP.
- World sprite không cần khẩu hình. Hội thoại dùng UI, tên người nói, portrait biểu cảm và văn bản.
- Biểu cảm cần thiết: trung tính/chờ; tương tác/đang nghe; phản hồi thành công hoặc khách thất vọng nếu trạng thái đơn có thể đọc tốt hơn bằng animation.

Đặc tả frame và ưu tiên nằm trong Animation Guide; bảng trạng thái và số lượng asset nằm trong Asset Registry.

## 5. Dialogue portrait

<<<<<<< HEAD
Dialogue portrait là asset ưu tiên cho các nhân vật có tên và lời thoại trực tiếp trong MVP, trước hết là Minh và Thu. Khách hàng không tên không cần portrait riêng. Ảnh tham khảo dialogue trong phiên chỉ xác định vai trò nổi bật của nhân vật và độ đọc biểu cảm; nó không thay đổi Pixel Art, palette hay UI style của Banyan Days.
=======
Dialogue portrait là asset ưu tiên cho các nhân vật có tên và lời thoại trực tiếp trong MVP, trước hết là Minh và Thu. Khách hàng không tên không cần portrait riêng. Ảnh tham khảo dialogue trong phiên chỉ xác định vai trò nổi bật của nhân vật và độ đọc biểu cảm; nó không thay đổi Pixel Art, palette hay UI style của Start Again.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

- Canvas thử nghiệm hiện tại: **112 × 160 px**, PNG RGBA nền trong suốt; đây là kích thước thiết kế để thử trong viewport 480 × 270, còn chờ runtime review.
- Khung hình bán thân 3/4, hướng mặt vào vùng hội thoại; cùng crop, tỉ lệ đầu-vai, hướng sáng và vị trí nhân vật giữa các trạng thái.
- Minh: khóa tóc nâu đậm rối tự nhiên, gương mặt thân thiện, áo sáng ngắn tay mở ngoài áo thun, túi ngực SA-TEAL và quai ba lô charcoal theo master reference.
- Mỗi biến thể chỉ đổi mắt, lông mày, miệng và sắc thái mặt. Không đổi tóc, đường nét nhận diện, trang phục, màu, ánh sáng hoặc crop.
- Dùng cụm pixel sắc cạnh và palette đã duyệt; không blur, anti-alias, gradient mềm, chữ, watermark hoặc nền dính vào file portrait.
- Portrait hiển thị tách khỏi text/choice UI. Có thể để dialogue panel che phần thân dưới, nhưng không che mắt/mặt; tên người nói và toàn bộ câu thoại vẫn là text UI có thể chọn/dịch.
- Minh có bộ trạng thái thoại thử nghiệm gồm neutral, listening, curious, focused, concerned, surprised, restrained_happy, quietly_determined, tired và controlled_frustrated. Chỉ gọi trạng thái khi nội dung thoại phù hợp; không mã hóa đạo đức hoặc kết luận cốt truyện bằng nét mặt.
- Portrait 48 × 48 hiện có vẫn dùng làm avatar nhỏ; không phóng to nó thay cho dialogue portrait.

## 6. Quy trình duyệt

1. Silhouette đen trên nền trung tính.
2. Bản màu phẳng theo palette.
3. Test ở 16 × 24, 1× và 2× trong Camera A.
4. Kiểm tra bốn hướng, sorting và frame animation.
5. Duyệt dialogue portrait ở native size trong bố cục thoại 480 × 270; xác nhận text/choice không chạm vùng mặt.
6. Duyệt cùng Character Document/NPC Database và checklist.

---

*Hết Character Design Guide.*
