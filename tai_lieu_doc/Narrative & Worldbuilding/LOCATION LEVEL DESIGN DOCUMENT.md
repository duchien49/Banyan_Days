<<<<<<< HEAD
# LOCATION / LEVEL DESIGN DOCUMENT — Banyan Days
=======
# LOCATION / LEVEL DESIGN DOCUMENT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Location/Level Design Document — Banyan Days |
=======
| Tên tài liệu | Location/Level Design Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.0 |
| Trạng thái | Baseline không gian MVP; Camera A/grid/scale theo Art Vision v1.0, runtime validation còn chờ |
| Ngày cập nhật | 01/12/2026 |
| Story canon | [STORY.md](STORY.md) |
| World canon | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Narrative Design | [NARRATIVE DESIGN DOCUMENT.md](NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Game Design | [GDD prototype](../Game%20Vision%20%26%20Game%20Design/GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Game System | [Game System](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |
| Phạm vi | Cụm không gian, lối đi, điểm tương tác, nhịp di chuyển và nội dung mở khóa của MVP |

> **Nguyên tắc:** MVP là một hub nhỏ có ba điểm chức năng, không phải thế giới mở. Bản đồ mô tả quan hệ và thứ tự tiếp cận. Camera A đã được chọn làm baseline 2D; tọa độ và kích thước tile chi tiết chỉ khóa sau khi chạy prototype trong Godot.

---

## 1. Mục tiêu level MVP

Level cần giúp người chơi:

1. Nhìn thấy nơi bắt đầu và hiểu mình cần mở công việc gì.
2. Đi đến quầy với đường đi ngắn, dễ đọc.
3. Chuẩn bị và vận hành hoạt động kinh doanh mà không lẫn vùng tương tác.
4. Gặp Thu để nghe manh mối giao nhận sau khi đã có ngữ cảnh từ ca kinh doanh.
5. Biết đường quay lại/đi tiếp mà không cần pixel hunt hoặc lịch NPC phức tạp.

## 2. Cấu trúc không gian

### 2.1. Ba điểm chức năng

| `location_id` đề xuất | Điểm chức năng | Vai trò | Trạng thái |
| :--- | :--- | :--- | :--- |
| `loc_home_base` | Điểm bắt đầu/không gian riêng | Intro, objective ban đầu, điểm kết thúc phiên hoặc checkpoint nếu cần | MVP; có thể là điểm biểu tượng thay vì một căn nhà hoàn chỉnh |
| `loc_drink_stall` | Quầy đồ uống | Mua/chọn nguyên liệu, xem công thức, nhận/phục vụ đơn, xem trạng thái quầy | MVP bắt buộc |
| `loc_community_corner` | Điểm gặp cộng đồng gần khu chợ | Nói chuyện với Thu về phiếu giao; có thể dùng cho Hạnh ở nội dung sau | MVP bắt buộc ở dạng điểm tương tác nhỏ |

`loc_market_lane` là tên vùng nối/lối đi nếu runtime cần ID; không phải một địa điểm gameplay thứ tư. Không cần tạo khu phố rộng, nhà dân nội thất hoặc kho vận toàn vùng cho slice đầu.

### 2.2. Sơ đồ quan hệ

```mermaid
flowchart LR
    A[Điểm bắt đầu<br/>loc_home_base] -->|lối đi ngắn| B[Quầy đồ uống<br/>loc_drink_stall]
    B --> C[Góc gặp cộng đồng<br/>loc_community_corner]
    C -->|quay lại quầy / kết thúc phiên| B
```

Sơ đồ không quy định hướng đông/tây hoặc tỷ lệ khoảng cách. Camera A là góc nhìn chung; nhóm có thể đặt ba điểm liền một scene hoặc tách scene theo khả năng đọc và yêu cầu kỹ thuật.

## 3. Luồng người chơi trong level

| Thứ tự | Điểm | Hành động | Kết quả/điều kiện |
| :---: | :--- | :--- | :--- |
| 1 | Điểm bắt đầu | New Game đặt Minh tại điểm bắt đầu; giới thiệu vốn/laptop và mục tiêu gần | Mở `obj_story_open_stall` |
| 2 | Quầy | Người chơi xem công thức/chi phí, chọn phân bổ vốn và xác nhận mua nguyên liệu | Giao dịch và tồn kho cập nhật theo Game System |
| 3 | Quầy | Phục vụ ba đơn authored; phản hồi nêu rõ kết quả từng đơn | Phát `order_resolved`; tiến tới tổng kết ca |
| 4 | Quầy → góc cộng đồng | Sau ca, người chơi thấy mục tiêu ghi nhận một sai lệch giao hàng | Mở điều kiện hội thoại với Thu |
| 5 | Góc cộng đồng | Thu cho biết phiếu và giờ nhận không khớp; hỏi xin phép trước khi ghi/dùng chứng từ | Ghi clue/consent chỉ sau lựa chọn hợp lệ |
| 6 | Điểm tiếp theo | Objective cho biết việc cần làm tiếp theo; người chơi có thể trở về quầy hoặc kết phiên | Save/checkpoint theo Game System |

MVP không cần cảnh kết thúc tuyến truyện toàn game. Level khép lát cắt bằng câu hỏi có cơ sở và mục tiêu tiếp theo.

## 4. Mô tả từng khu vực

### `loc_home_base` — điểm bắt đầu

- **Chức năng:** tạo điểm bắt đầu rõ, dạy người chơi mục tiêu đầu và cho phép kết thúc/tiếp tục phiên.
- **Nội dung tối thiểu:** Minh, một tín hiệu tương tác/objective và đường ra khu chợ.
- **Không yêu cầu:** căn nhà nhiều phòng, hệ thống đồ đạc, laptop có desktop tương tác hoặc lịch sinh hoạt gia đình.
- **Cách thể hiện:** có thể là ngưỡng cửa/điểm spawn cạnh lối đi; không bắt buộc khóa thành một interior riêng nếu điều đó làm tăng tải scene.

### `loc_drink_stall` — quầy đồ uống

- **Chức năng:** trung tâm gameplay kinh doanh của MVP.
- **Vùng tương tác đề xuất:** khu chuẩn bị/nguyên liệu; quầy nhận và xử lý đơn; lối giao/nhận nguyên liệu.
- **Đọc trạng thái:** nguyên liệu, đơn và quầy phải dễ phân biệt; UI hiển thị giá/chi phí trước khi xác nhận.
- **Nhịp hoạt động:** để người chơi thực hiện mua/pha chế/phục vụ theo loop đã đặc tả; không khóa cứng khung 6:00–10:00 từ ghi chú cũ.
- **Tín hiệu story:** phiếu giao hoặc thông tin về thời điểm nhận xuất hiện sau khi người chơi có trải nghiệm ca; không đặt vật chứng khó thấy trong cảnh nền.

### `loc_community_corner` — góc gặp cộng đồng

- **Chức năng:** tạo khoảng lặng ngắn sau ca và là nơi người chơi gặp/đối thoại với Thu.
- **Nội dung MVP:** một điểm đứng, ngồi hoặc trao đổi; không cần nhà văn hóa/khu chợ lớn.
- **NPC:** Thu là bắt buộc cho manh mối MVP. Cô Hạnh có thể xuất hiện ở nội dung sau; không cần dựng lịch di chuyển.
- **Tín hiệu:** objective hoặc marker nhẹ cho biết có tương tác khả dụng; không dùng màu đơn lẻ hoặc pixel hunt.

## 5. Lối đi, khả năng đọc và camera

- Kết nối các điểm chức năng bằng một lối đi chính dễ nhìn; giao lộ không cần thiết cho slice.
- Mục tiêu kế tiếp phải hiện trên HUD/objective; nếu NPC nằm ngoài màn hình, dùng hướng dẫn ngắn hoặc dấu hiệu vị trí.
- Giữ lối đi đủ rộng cho nhân vật, NPC và tương tác; không để props che vùng bấm hoặc che mục tiêu.
- Tách vùng click/interaction khỏi vật trang trí gần nhau để tránh chọn nhầm.
- Bố cục theo Camera A: cố định 3/4 từ trên xuống, trực giao, không isometric; logic objective/location không phụ thuộc góc camera.
- Baseline art là canvas 480 × 270, grid cơ sở 16 px và nhân vật 16 × 24 px. Điều chỉnh sau runtime test phải cập nhật Art Vision/Tech Art và Registry.

## 6. NPC và điểm tương tác trong không gian

| NPC/đối tượng | Vị trí | Có thể tương tác khi | Phản hồi |
| :--- | :--- | :--- | :--- |
| Minh | Điểm bắt đầu/quầy/góc gặp | Theo objective hiện tại | Điều khiển người chơi; không tạo dialogue với chính mình |
| Khách quen/vãng lai | Mặt trước quầy | Đơn authored đang mở | Order panel nêu yêu cầu và trạng thái; không cung cấp manh mối |
| Thu | Lối nhận hàng hoặc góc cộng đồng | Ca đã tạo dấu hiệu bất thường và dialogue condition đạt | Hội thoại/choice hỏi quyền dùng chứng từ và dẫn tới objective kế |
| Cô Hạnh | Góc cộng đồng ở nội dung sau hoặc cameo | Nội dung đã mở | Giới thiệu nhu cầu phối hợp; không đại diện cho mọi hộ |
| Phiếu giao nhận | Quầy/điểm nhận hàng, ở vị trí dễ đọc | Người chơi có objective liên quan | Hiển thị thông tin authored; ghi clue theo lựa chọn/điều kiện, không tự kết luận gian lận |

Vị trí trên là đề xuất nội dung; NPC Database quy định `npc_id`, dialogue IDs và trạng thái. Game System sở hữu `location_id`, event và save state.

## 7. Cổng, trạng thái và save

- MVP dùng một hub; không cần cổng khóa/mở nhiều khu vực hoặc location progression.
- Chuyển tới điểm chức năng chỉ cập nhật `current_location_id` khi tương tác/scene chuyển hợp lệ.
- Objective/đối thoại quyết định nội dung khả dụng; không dùng giờ thực hoặc lịch NPC 24 giờ.
- Save được tạo sau các state transition quan trọng theo Game System; scene load không được cộng lại giao dịch, đơn hoặc clue.
- Nếu hội thoại bị thoát giữa chừng, người chơi có thể mở lại; consent/clue chỉ ghi sau khi lựa chọn được xác nhận.

## 8. Ngoài phạm vi level MVP

- Thành phố, khu công nghiệp, khu doanh nghiệp hoặc mạng lưới giao nhận rộng.
- Nội thất đầy đủ của nhà Minh, nhà từng NPC, văn phòng công ty logistics hoặc kho lớn.
- Khu vực mở khóa theo thành tích nghề, xe cá nhân hoặc nhiều cửa hàng.
- Lịch ngày sâu cho NPC, chu kỳ giao thông, mô phỏng thời tiết ảnh hưởng gameplay.
- Combat, rượt đuổi, stealth, hack terminal, tầng hầm bí mật hoặc cảnh siêu nhiên.
- Mười hai venue/level riêng theo từng nghề.

## 9. Rà soát thiết kế level trước khi bàn giao

- Người chơi mới có thể nhìn/đọc được đường từ điểm bắt đầu đến quầy.
- Từ quầy, người chơi nhận ra nơi đến để gặp Thu mà không đi dò từng vật thể.
- Ba điểm chức năng phục vụ trực tiếp loop MVP; không có khu trang trí làm dài quãng đường bắt buộc.
- Các panel/order/dialogue không che điểm tương tác tiếp theo.
- Câu chuyện chỉ tiến sau khi interaction/objective hợp lệ; thoát rồi vào lại không ghi cờ lặp.
- Kích thước và Camera A phải được kiểm tra bằng art prototype chạy trong Godot trước khi tạo hàng loạt props.

---

*Hết Location/Level Design Document.*
