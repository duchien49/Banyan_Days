<<<<<<< HEAD
# NPC DATABASE — Banyan Days
=======
# NPC DATABASE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | NPC Database — Banyan Days |
=======
| Tên tài liệu | NPC Database — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.0 |
| Trạng thái | Dữ liệu NPC narrative baseline; danh sách MVP đã phân loại |
| Ngày cập nhật | 01/12/2026 |
| Character bible | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| Narrative Design | [NARRATIVE DESIGN DOCUMENT.md](NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Story Integration | [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) |
| Luật NPC/runtime | [Game System](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |
| Phạm vi | Cast có nội dung, archetype khách hàng MVP, vị trí/điều kiện và giới hạn thông tin |

> **Quy ước:** Mỗi `npc_id` là duy nhất và ổn định. MVP dùng số NPC nhỏ nhất đủ kiểm tra kinh doanh, phản hồi khách và một manh mối cộng đồng. Các tên/nhân vật thuộc tuyến toàn game không đồng nghĩa với yêu cầu dựng sprite, thoại hoặc lịch sinh hoạt trong prototype.

---

## 1. Tóm tắt NPC theo phạm vi

| `npc_id` | Tên hiển thị | Vai trò | Mức | Có trong MVP? |
| :--- | :--- | :--- | :--- | :--- |
| `npc_thu` | Thu | Nhà cung cấp; nhân vật cộng đồng; đưa manh mối đầu tiên | Cốt truyện chính | **MUST HAVE** |
| `npc_customer_regular` | Khách quen | Archetype khách mua lặp lại | Gameplay | **MUST HAVE**, có thể tái sử dụng sprite |
| `npc_customer_walk_in` | Khách vãng lai | Archetype khách/đơn hướng dẫn | Gameplay | **MUST HAVE**, có thể tái sử dụng sprite |
| `npc_hanh` | Cô Hạnh | Điều phối khu chợ/các hộ | Cốt truyện chính | **SHOULD HAVE/cameo**; không chặn MVP |
| `npc_binh` | Bình | Tài xế tuyến giao hàng | Cốt truyện chính | Không thuộc MVP đầu |
| `npc_lam` | Lâm | Cựu cộng sự, đại diện đơn vị vận hành | Cốt truyện chính | Không thuộc MVP đầu |

`pc_minh` là người chơi điều khiển, không phải NPC; hồ sơ nằm trong [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md).

## 2. Bản ghi nhân vật

### 2.1. `npc_thu` — Thu

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | NPC có tên, cốt truyện chính |
| Nơi xuất hiện | Giao/nhận nguyên liệu tại `loc_drink_stall`; hội thoại manh mối sau ca tại `loc_community_corner` |
| Điều kiện xuất hiện | Từ objective mở quầy; beat manh mối chỉ mở sau dấu hiệu phiếu giao lệch giờ |
| Vai trò gameplay | Giao hoặc xác nhận nguồn nguyên liệu; cho phản hồi thực tế về trễ hàng và khả năng dùng chứng từ |
| Vai trò narrative | Nối loop kinh doanh với manh mối logistics; đặt điều kiện về quyền sử dụng dữ liệu |
| Thông tin có thể biết | Chứng từ/giờ nhận của chính cô và những trải nghiệm mà cô trực tiếp chứng kiến |
| Không thể biết | Cách mô hình được lập trình, hợp đồng nội bộ, dữ liệu của khách khác hoặc động cơ của Lâm |
| Dialogue ID đề xuất | `dlg_thu_intro`, `dlg_thu_delivery_mismatch`, `dlg_thu_evidence_consent` |
| Story flags liên quan | `story.thu_evidence_consent`; trạng thái clue `clue.delivery_receipt_mismatch` |
| Ghi nhận tiến triển | Chỉ ghi consent khi người chơi chọn và node hội thoại được xác nhận; không ghi khi mở/thoát hội thoại |
| Kết quả không hợp lệ | Không có chứng từ/không có consent thì Minh chỉ được ghi nhận lời kể của Thu, không dùng chứng từ trong tổng hợp |
| MVP | Bắt buộc có một cuộc trò chuyện ngắn và một manh mối. Không cần cung cấp cả hồ sơ supplier hoặc lịch quest sâu |

**Sắc thái thoại:** trực tiếp, thực tế, đặt câu hỏi về chi phí và lời hứa. Thu không buộc tội ai khi chưa có đủ thông tin.

### 2.2. `npc_customer_regular` — Khách quen

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | Archetype gameplay không có tên riêng |
| Nơi xuất hiện | Quầy đồ uống |
| Điều kiện xuất hiện | Trong đơn authored được thiết kế cho ca MVP |
| Vai trò gameplay | Cho thấy lựa chọn công thức/tồn kho có phản hồi; có thể đặt một yêu cầu dễ hiểu |
| Vai trò narrative | Tạo cảm giác quầy phục vụ người thật; không cung cấp manh mối cốt truyện |
| Nội dung riêng | Một ưu tiên ổn định về món/giá, không có tiểu sử dài hoặc nhiệm vụ phụ |
| State | Không cần quan hệ số; kết quả đơn xử lý qua order/transaction events |
| MVP | Dùng cùng một sprite qua nhiều lần gặp nếu giúp giảm asset |

### 2.3. `npc_customer_walk_in` — Khách vãng lai

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | Archetype gameplay không có tên riêng |
| Nơi xuất hiện | Quầy đồ uống/đường chợ |
| Điều kiện xuất hiện | Trong một đơn authored có yêu cầu khác khách quen |
| Vai trò gameplay | Hỗ trợ onboarding và kiểm tra người chơi hiểu thông tin đơn |
| Vai trò narrative | Cung cấp phản hồi dịch vụ đơn giản; không gài manh mối giả |
| State | Chỉ lưu kết quả đơn nếu luật kinh doanh cần; không có flag truyện riêng |
| MVP | Có thể gộp hình ảnh với archetype khách quen nếu số lượng asset bị giới hạn |

### 2.4. `npc_hanh` — Cô Hạnh

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | NPC có tên, cốt truyện chính |
| Nơi xuất hiện | Khu sinh hoạt/chợ; location ID đề xuất `loc_community_corner` |
| Điều kiện xuất hiện | Sau khi Minh đã mở quầy hoặc bắt đầu hỏi về các hộ nhỏ |
| Vai trò gameplay | Giới thiệu cách khu chợ phối hợp; có thể mở buổi đối thoại ở các hồi sau |
| Vai trò narrative | Nhắc Minh rằng các hộ có nhu cầu/rủi ro khác nhau và không ai tự đại diện cho cả nhóm |
| Thông tin có thể biết | Những vấn đề các hộ đã tự nguyện nói với cô và các quy tắc phối hợp công khai |
| Không thể biết | Mã nguồn, dữ liệu nội bộ của công ty, hoặc trải nghiệm riêng của hộ chưa chia sẻ |
| Dialogue ID đề xuất | `dlg_hanh_market_welcome`, `dlg_hanh_consent_reminder`, `dlg_hanh_pilot_meeting` |
| State | Cờ/objective authored nếu thực sự cần; không dùng thanh thiện cảm chung |
| MVP | Một câu giới thiệu ngắn là SHOULD HAVE. Không tạo questline riêng trước khi MVP kiểm chứng |

### 2.5. `npc_binh` — Bình

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | NPC có tên, tuyến chính toàn game |
| Nơi xuất hiện | Điểm giao nhận/tuyến xe trong khu vực mở rộng |
| Điều kiện xuất hiện | Sau khi người chơi có nhiều ghi nhận độc lập và objective cho phép hỏi về quy trình |
| Vai trò gameplay | Giải thích quy trình vận hành ở mức anh trực tiếp thấy |
| Vai trò narrative | Xác nhận có giới hạn mẫu hình giao hàng; cho thấy rủi ro của người lao động |
| Thông tin có thể biết | Quy trình điều xe, các đơn anh phụ trách và các thay đổi ca anh trực tiếp trải qua |
| Không thể biết | Toàn bộ thuật toán/hợp đồng; không cung cấp lịch cá nhân hoặc dữ liệu khách khác |
| Dialogue ID đề xuất | `dlg_binh_route_process`, `dlg_binh_scope_boundary`, `dlg_binh_pilot_feedback` |
| Story flags liên quan | `story.binh_testimony_consent` |
| MVP | Không xuất hiện trực tiếp, không cần asset/thoại trong slice đầu |

### 2.6. `npc_lam` — Lâm

| Trường | Giá trị |
| :--- | :--- |
| Phân loại | NPC có tên, tuyến chính toàn game |
| Nơi xuất hiện | Cuộc trao đổi từ xa hoặc buổi làm việc khi đã có báo cáo đủ phạm vi |
| Điều kiện xuất hiện | Sau khi người chơi xác nhận được một mẫu hình bằng nhiều nguồn |
| Vai trò gameplay | Mở phần giải thích về tiêu chí vận hành và mục tiêu tối ưu |
| Vai trò narrative | Đại diện cho lập luận hiệu quả/chi phí; buộc Minh chứng minh phạm vi nhận định |
| Thông tin có thể biết | Cách đối tác điều chỉnh quy tắc và lý do ưu tiên đơn lớn |
| Không thể biết/chia sẻ | Hồ sơ khách hàng, mã nguồn, dữ liệu cá nhân hoặc điều khoản bảo mật chưa được phép tiết lộ |
| Dialogue ID đề xuất | `dlg_lam_policy_context`, `dlg_lam_review_request`, `dlg_lam_pilot_review` |
| MVP | Không xuất hiện trực tiếp; không tạo ấn tượng rằng đã kết luận có âm mưu |

## 3. Quy tắc state và hội thoại

- Dialogue condition đọc `objective_id`, `npc_id` và các story flags đã lưu; chỉ các lựa chọn hợp lệ mới phát `state_events`.
- Mỗi node/choice có ID ổn định, điều kiện hiển thị, phản hồi, điều kiện hoàn tất và lựa chọn quay lại/thoát rõ ràng.
- Consent gắn với nguồn và mục đích sử dụng. Consent với một hóa đơn không đồng nghĩa đồng ý công khai danh tính hoặc dùng các giấy tờ khác.
- Hội thoại có thể mở lại mà không ghi lặp objective, phần thưởng hoặc cờ.
- NPC không bắt buộc theo lịch giờ trong MVP; trạng thái khả dụng theo objective để tránh phụ thuộc mô phỏng lịch sâu.
- Các ID location/Dialogue ở trên là hợp đồng nội dung đề xuất, chưa khẳng định đã có trong code.

## 4. Quy tắc thoại, art và phạm vi

- Tiếng Việt tự nhiên, câu gọn, xưng hô nhất quán theo quan hệ và tuổi tương đối; chưa khóa phương ngữ.
- Khách hàng không phát biểu như người kể chuyện hoặc đưa manh mối vượt vai trò.
- Sprite/portrait dùng Art Vision; các mô tả trong Character Document là hướng nhận diện, không phải đặc tả pixel cuối.
- Không tạo model trò chuyện tự sinh, voice acting, lịch sống 24 giờ hoặc quest catalogue trong MVP.
- Ghi chú NPC cũ có app giao hàng/livestream/chỉnh sửa với tên mang tính đùa hoặc placeholder. Database dùng mô tả chung “ứng dụng giao nhận”, “ứng dụng chỉnh sửa”, “nền tảng phát trực tiếp” cho đến khi có tên thương hiệu hư cấu được duyệt.

## 5. Rà soát trước khi đưa NPC vào build

1. `npc_id` không trùng và khớp dialogue/objective references.
2. NPC chỉ biết nội dung thuộc vai trò/nguồn thông tin của mình.
3. Mỗi tương tác MVP có mục tiêu rõ, không biến mọi người thành quest giver.
4. Consent và state chỉ ghi sau xác nhận lựa chọn.
5. NPC ngoài MVP được đánh dấu rõ để không bị tính vào danh sách asset/thoại của slice đầu.

---

*Hết NPC Database.*
