<<<<<<< HEAD
# ENVIRONMENT DESIGN GUIDE — Banyan Days
=======
# ENVIRONMENT DESIGN GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Baseline thiết kế môi trường MVP |
| Ngày cập nhật | 01/12/2026 |
| Nguồn canon | World Building Document, Location/Level Design, Visual Style Guide |
| Phạm vi | Cụm hub MVP, kiến trúc, nền, props, phân lớp và khả năng đọc |

## 1. Mục tiêu môi trường

Môi trường MVP là một cụm nhỏ trong cộng đồng quê Việt Nam đương đại, xoay quanh nơi bắt đầu, quầy đồ uống và điểm gặp cộng đồng. Mục tiêu là giúp người chơi định hướng và thực hiện loop; không phải mô tả toàn bộ quê Minh hoặc xây thế giới mở.

Tên địa danh cụ thể, tỉnh, kiến trúc đặc trưng và phong tục chưa được khóa. Dùng chi tiết phổ biến, có căn cứ đời sống hiện đại; tránh gán kiến trúc vùng miền chưa xác nhận.

## 2. Bộ khu vực MVP

| Location ID | Cần thể hiện | Không cần trong MVP |
| :--- | :--- | :--- |
| loc_home_base | Điểm spawn/khởi đầu rõ, một lối ra hoặc landmark | Nội thất nhà nhiều phòng, hệ thống đồ đạc |
| loc_drink_stall | Quầy, vùng chuẩn bị/phục vụ, chỗ nhận hàng, props nguyên liệu | Toàn bộ chợ, nhiều gian hàng tương tác, khách đông |
| loc_community_corner | Một khoảng gặp gỡ, ghế/băng hoặc chỗ đứng có thể đọc | Nhà văn hóa lớn, lịch NPC, crowd simulation |
| loc_market_lane | Đường nối ngắn, nhìn được hướng đi và điểm đến | Mạng lưới đường phức tạp hoặc phố rộng |

## 3. Camera, grid và composition

- Bố cục theo Camera A: 2D cố định 3/4 từ trên xuống, không isometric.
- Canvas 480 × 270; lối đi chính phải đọc được cùng với điểm mục tiêu gần.
- Grid cơ sở 16 px, có thể ghép module 16 × 32. Không đặt props theo pixel lẻ nếu làm vỡ cạnh pixel.
- Nhân vật 16 × 24 px. Quầy và canopy cần phân lớp để che đúng mặt sau nhưng không che counter/interact point.
- Giữ lối đi trống quanh vùng tương tác; vật trang trí không được che outline, target marker hoặc NPC.
- Mỗi scene nên có một landmark khác biệt; không cần thêm nhiều biển chỉ đường.

## 4. Thứ bậc thị giác

1. Gameplay foreground: Minh, NPC đang nói, quầy đang tương tác, vật chứng liên quan.
2. Navigation: lối đi, cửa/quầy, điểm gặp.
3. Context: mái che, ghế, cây, thùng hàng và nhà xung quanh.
4. Texture/decoration: chi tiết lặp nhỏ chỉ thêm sau khi ba lớp trên đã rõ.

Nền dùng màu trung tính ít tương phản; props gameplay có silhouette riêng. Vật chứng giao nhận phải xuất hiện sau khi objective cho phép và có tín hiệu UI/interaction, không giấu như pixel hunt.

## 5. Props ưu tiên

### MUST HAVE

- Quầy đồ uống gồm mặt trước, mặt làm việc và dấu hiệu giao dịch.
- Bàn/kệ chuẩn bị, nguyên liệu chính theo recipe MVP, một điểm nhận hàng.
- Lối đi/tile cơ bản, landmark điểm bắt đầu, landmark góc gặp cộng đồng.
- Ghế/băng hoặc props tối thiểu cho cuộc gặp Thu.

### SHOULD HAVE

- Một đến hai chậu cây/thùng hàng tái sử dụng.
- Biển hiệu chữ ngắn nếu giúp nhận diện quầy.
- Một đạo cụ giao nhận để liên kết manh mối, có vị trí rõ và có thể tương tác.

### OUT OF SCOPE

- Nội thất đầy đủ cho mọi nhà, nhiều quầy hoạt động, xe cộ di chuyển, thời tiết động, crowd và props trang trí hàng loạt.

## 6. Màu, chất liệu, lặp tile

- Tuân theo Color Palette Guide; không thêm accent tùy ý.
- Tường, nền và đường cần có ít nhất một khác biệt value để người chơi thấy ranh giới.
- Tile lặp phải có biến thể nhẹ về cụm pixel để tránh pattern lưới quá lộ; không dùng noise tự động.
- Đạo cụ đời thường dùng hình khối đơn giản; không lạm dụng texture bẩn để tạo cảm giác nghèo hoặc cũ kỹ.
- Chuyển đổi giữa nhà, đường và sân phải có mép tile/readability rõ ở 1×.

## 7. Checklist scene

- Nhìn ra đường đi từ điểm bắt đầu đến quầy và từ quầy đến Thu.
- Camera không cắt landmark hoặc mục tiêu đang hoạt động.
- Không có props chặn đường, điểm tương tác hoặc silhouette người.
- Sorting đúng tại các mép quầy/canopy.
- Scene chạy được ở 480 × 270 mà không phụ thuộc phóng to để đọc.
- Mọi chi tiết đặc trưng địa phương có nguồn xác nhận trong World Building trước khi thêm.

---

*Hết Environment Design Guide.*
