<<<<<<< HEAD
# FEATURE SPECIFICATION — Banyan Days
=======
# FEATURE SPECIFICATION — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Feature Specification — Banyan Days |
=======
| Tên tài liệu | Feature Specification — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline feature cho MVP; nội dung narrative đã đồng bộ với Story |
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | Đặc tả hành vi nhìn từ người chơi cho các feature trong MVP |
| MVP Scope | [MVP SCOPE DOCUMENT.md](MVP%20SCOPE%20DOCUMENT.md) |
| GDD | [GAME DESIGN DOCUMENT (GDD).md](GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Game System | [GAME SYSTEM.md](GAME%20SYSTEM.md) |
| Use Cases | [ĐẶC TẢ USE CASE.md](ĐẶC%20TẢ%20USE%20CASE.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Story Integration | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |

> **Ranh giới:** Feature Specification diễn giải feature thành phạm vi hành vi và tiêu chí nghiệm thu. Luật state, giao dịch, event và save/load chi tiết vẫn thuộc Game System; Use Case mô tả tương tác actor; GDD mô tả luồng trải nghiệm và nội dung. Tài liệu này chỉ đặc tả feature nằm trong MVP Scope.

---

## 1. Quy ước

### 1.1. Mức ưu tiên

- **MUST HAVE:** thiếu feature này thì không thể kiểm chứng hoặc hoàn thành lát cắt MVP.
- **SHOULD HAVE:** cải thiện độ rõ/khả năng sử dụng nhưng không chặn playtest core.
- **OUT OF SCOPE:** không được đưa vào build MVP nếu chưa có quyết định thay đổi phạm vi.

### 1.2. Điều kiện nghiệm thu

Các tiêu chí dưới đây mô tả hành vi có thể quan sát khi feature được triển khai. Chúng không phải kết quả kiểm thử đã chạy. Giá, lượng nguyên liệu, thời lượng và giá bán đọc từ data cấu hình và được cân chỉnh sau playtest.

### 1.3. Nguồn ưu tiên

Game Vision và Game Core là baseline định hướng; MVP Scope chọn phần sẽ làm; GDD mô tả trải nghiệm và nội dung; Feature Specification cụ thể hóa hành vi/tiêu chí. Game System và Use Case quy định luật vận hành và tương tác tương ứng. Khi phát hiện mâu thuẫn, ghi nhận và cập nhật tài liệu chịu trách nhiệm; không âm thầm mở rộng MVP.

## 2. Danh mục feature

| ID | Feature | Ưu tiên | MVP Scope | Use Case |
| :--- | :--- | :--- | :--- | :--- |
| FS-01 | Khởi động và Main Menu | MUST HAVE | M1 | UC01 |
| FS-02 | Run mới, tiếp tục và lưu tiến trình | MUST HAVE | M2, M10 | UC02, UC03, UC12, UC13 |
| FS-03 | Di chuyển và tương tác thế giới | MUST HAVE | M3 | UC05, UC06 |
| FS-04 | Mục tiêu và theo dõi tiến trình | MUST HAVE | M4, S2 (Journal) | UC07 |
| FS-05 | Chuẩn bị venture và tồn kho | MUST HAVE | M5 | UC08 |
| FS-06 | Phục vụ đơn hàng | MUST HAVE | M6 | UC09 |
| FS-07 | Kết ca và tổng kết | MUST HAVE | M7 | UC10 |
| FS-08 | Hội thoại, manh mối và lựa chọn | MUST HAVE | M8 | UC06, UC11 |
| FS-09 | Hướng dẫn và phản hồi gameplay | MUST HAVE | M9, M11; S3, S4 (polish/hướng dẫn xem lại) | UC05–UC11 |
| FS-10 | Cài đặt cơ bản | SHOULD HAVE | S1 | UC04 |

## 3. Đặc tả feature

### FS-01 — Khởi động và Main Menu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Đưa người chơi từ lúc mở game đến lựa chọn run phù hợp. |
| Actor | Người chơi |
| Phụ thuộc | Nội dung build bắt buộc và kiểm tra save metadata. |
| Màn hình | Splash/khởi tạo nếu dùng, Main Menu, thông báo lỗi. |

**Hành vi**

1. Khởi động game nạp cài đặt và kiểm tra nội dung cần thiết.
2. Main Menu luôn cung cấp New Game và Exit.
3. Continue chỉ khả dụng khi có RunSave hợp lệ hoặc backup tương thích.
4. Settings có thể xuất hiện nếu FS-10 đã được triển khai; không được hiển thị tùy chọn giả.
5. Nếu save lỗi, menu vẫn có thể mở khi tài nguyên gameplay hợp lệ; Continue bị khóa và lỗi được giải thích.

**Tiêu chí nghiệm thu**

- Người chơi biết lựa chọn nào khả dụng.
- Không có tài khoản/login/register trong luồng mở game.
- Save không hợp lệ không làm game tự crash hoặc bị ghi đè.

### FS-02 — Run mới, tiếp tục và lưu tiến trình

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Tạo, lưu và khôi phục một run cục bộ. |
| Actor | Người chơi; Game System cho autosave. |
| Phụ thuộc | FS-01; RunSave theo Game System. |
| Màn hình | New Game confirmation, loading, Pause/Save status. |

**Hành vi**

- New Game tạo run theo cấu hình kịch bản gồm location, thời gian, vốn, venture, objective và flags mặc định.
- Nếu đã có run, yêu cầu xác nhận trước khi thay thế; hủy xác nhận giữ nguyên save.
- Continue kiểm tra schema/state trước khi nạp. Migration chỉ chạy khi được định nghĩa rõ.
- Autosave sau hành động quan trọng, lựa chọn có state change và kết ca; không lưu giữa transaction.
- Settings được lưu riêng và không reset khi New Game.
- Khi lưu lỗi, giữ người chơi trong run, thông báo và cho phép thử lại; giữ bản save hợp lệ trước đó.

**Tiêu chí nghiệm thu**

- New Game tạo đúng một RunState hợp lệ và vào được gameplay.
- Continue khôi phục location, thời gian, vốn, tồn kho, objective và flags đã lưu.
- Xác nhận ghi đè là bắt buộc khi slot hiện hành có dữ liệu.
- Tạo lại cùng một autosave event không làm cộng trùng tiền, đơn hoặc tiến trình.

**Ngoài phạm vi:** nhiều slot, tài khoản, cloud save, profile toàn cục, New Game+.

### FS-03 — Di chuyển và tương tác thế giới

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Cho phép người chơi đi đến các điểm cần thiết và tương tác dễ nhận biết. |
| Actor | Người chơi |
| Phụ thuộc | Scene khu vực; cấu hình input prototype desktop. |
| Màn hình | Gameplay scene, interaction prompt, chuyển scene. |

**Hành vi**

- Nhân vật di chuyển bằng WASD hoặc phím mũi tên trong scene hiện tại.
- Lối đi/địa hình giữ nhân vật trong vùng chơi hợp lệ.
- Tương tác khả dụng có prompt và hỗ trợ bàn phím; click chỉ dùng khi UI đối tượng cung cấp.
- Chuyển location chỉ qua lối đã mở; cập nhật location sau khi scene đích tải xong.
- Di chuyển thông thường không trừ thời gian hay nguồn lực.

**Tiêu chí nghiệm thu**

- Người chơi phân biệt được đồ vật/NPC có thể tương tác với trang trí.
- Lối bị khóa cho biết điều kiện chưa đạt khi có thông tin.
- Lỗi tải scene không làm mất state hiện tại.
- Có thể đi giữa các điểm chức năng trong cụm MVP mà không lạc khỏi luồng mục tiêu.

### FS-04 — Mục tiêu và theo dõi tiến trình

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Giúp người chơi hiểu việc cần làm và nhận ra tiến triển. |
| Actor | Người chơi |
| Phụ thuộc | Objective definitions và gameplay events. |
| Màn hình | Objective HUD; Journal chi tiết là SHOULD HAVE. |

**Hành vi**

- HUD hiển thị mục tiêu ưu tiên hiện tại và điều kiện/hành động tiếp theo đủ rõ.
- Người chơi có thể mở danh sách ngắn mục tiêu active/available/completed.
- Chọn mục tiêu để pin không reset tiến trình mục tiêu khác.
- Objective cập nhật theo event hợp lệ; một event lặp không đếm trùng nếu mục tiêu cần một lần.
- Journal đầy đủ để xem lại manh mối đã biết là tùy chọn SHOULD HAVE; thiếu Journal không được làm mất mục tiêu trên HUD.

**Tiêu chí nghiệm thu**

- Người chơi có thể tự nêu mục tiêu đang theo dõi.
- Khi mục tiêu đổi trạng thái, UI báo kết quả.
- Mục tiêu hoàn thành không trao thưởng hoặc mở khóa hai lần.
- Nội dung khóa không tiết lộ điều kiện bí mật ngoài phần được thiết kế.

### FS-05 — Chuẩn bị venture và tồn kho

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Cho người chơi phân bổ vốn để chuẩn bị ca quầy đồ uống. |
| Actor | Người chơi |
| Phụ thuộc | FS-02; Economy, VentureState, Recipe/Ingredient/Order data. |
| Màn hình | Venture Preparation, xác nhận mua. |

**Hành vi**

- Hiển thị vốn hiện có, hai công thức ban đầu, nguyên liệu, giá, lượng mua và nhu cầu công thức dự kiến của ba đơn.
- Người chơi điều chỉnh số lượng trước khi xác nhận; hội thoại riêng của khách không bị tiết lộ.
- Chỉ mở ca nếu số dư đủ cho giao dịch và tồn kho đủ đáp ứng ít nhất một đơn dự kiến.
- Mua hàng trừ tiền và cộng tồn kho trong một transaction.
- Hủy hoặc giao dịch bị từ chối không đổi tiền/tồn kho.

**Tiêu chí nghiệm thu**

- Tổng giá được cập nhật khi thay đổi lượng mua.
- Người chơi không thể chi vượt số dư.
- Sau mua, số dư và tồn kho khớp với giá và lượng đã xác nhận.
- Thiếu vốn/hàng cho mọi đơn đều có thông báo và cách chỉnh lại.
- Không có vay tự động, tồn kho âm hoặc tiêu hao khi chỉ xem preview.

### FS-06 — Phục vụ đơn hàng

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Cho người chơi hiểu yêu cầu khách, chọn công thức và nhận kết quả có hệ quả. |
| Actor | Người chơi |
| Phụ thuộc | FS-05; Order/Recipe data; resolver trong Game System. |
| Màn hình | Order Panel, Recipe Selection, kết quả/gợi ý. |

**Hành vi**

- Một ca MVP có ba đơn authored, kết quả xác định, không dùng timer thời gian thực.
- Mỗi order hiển thị yêu cầu; người chơi chọn một công thức đã mở.
- Công thức phù hợp và đủ nguyên liệu: trừ đúng nguyên liệu, cộng doanh thu một lần, resolve đơn và hiện phản hồi.
- Công thức sai nhưng đủ nguyên liệu: trừ nguyên liệu đã dùng theo rule, không cộng doanh thu, đánh dấu kết quả và cho chơi tiếp.
- Thiếu nguyên liệu: từ chối trước khi tiêu hao thời gian/tài nguyên; người chơi có thể đóng ca sớm.
- Gợi ý recipe là tùy chọn, không phạt tiến trình hay phần thưởng.

**Tiêu chí nghiệm thu**

- Order đã resolve không được phục vụ hoặc tính tiền lần thứ hai.
- Doanh thu/chi phí/tồn kho khớp với recipe và order data.
- Hệ thống cho biết vì sao đơn thành công, sai hoặc không thể bắt đầu.
- Không có lựa chọn bấm nhanh chính xác theo frame.

### FS-07 — Kết ca và tổng kết

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Cho người chơi đóng ca và nhìn thấy kết quả từ lựa chọn của mình. |
| Actor | Người chơi |
| Phụ thuộc | FS-05, FS-06; transaction/order events. |
| Màn hình | Shift Summary. |

**Hành vi**

- Ca tự kết thúc khi cả ba order được xử lý hoặc người chơi chọn đóng sớm.
- Khi đóng sớm, order còn `open` chuyển thành `missed`; không tự tiêu hao thêm nguyên liệu.
- Summary đọc từ các transaction/order events đã ghi, không cộng lại doanh thu.
- Hiển thị đơn phục vụ/bỏ lỡ, doanh thu, chi phí, số dư, hàng còn và phản hồi/cơ hội mới.
- Đóng ca, mở lại summary hoặc load lại save không tạo giao dịch mới.

**Tiêu chí nghiệm thu**

- Tổng số liệu khớp với trạng thái trước khi đóng ca.
- Người chơi nhận biết hậu quả của phân bổ tồn kho và các đơn sai/bỏ lỡ.
- Summary luôn có đường tiếp tục tới gameplay/menu hợp lệ.

### FS-08 — Hội thoại, manh mối và lựa chọn

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Kết nối hoạt động và cộng đồng với một câu hỏi câu chuyện có cơ sở. |
| Actor | Người chơi |
| Phụ thuộc | Story/Content data đã được duyệt; FS-03, FS-04. |
| Màn hình | Dialogue/Choice; Journal chỉ khi FS-04 SHOULD được làm. |

**Hành vi**

- Nội dung hiển thị theo điều kiện state/story flags.
- Prototype có ít nhất một tương tác cộng đồng và một manh mối/câu hỏi hiện thực đã duyệt.
- Lựa chọn có hệ quả ghi đúng các flags được khai báo; lựa chọn biểu cảm không đổi state.
- Phát hiện manh mối không tự đồng nghĩa với hiểu hoặc công bố manh mối.
- Thoại và manh mối được đọc lại nếu journal feature được triển khai; chưa gặp thì không xuất hiện trong nhật ký.

**Tiêu chí nghiệm thu**

- Người chơi hiểu nội dung vừa biết và phản hồi ngay sau lựa chọn.
- Flag/choice không ghi lặp khi hội thoại mở lại.
- Nội dung không làm thay đổi canon ngoài Story Document.

**Điều kiện nội dung:** Thoại/manh mối chính thức phải theo canon trong [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md); beat và điều kiện objective xem [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md). Thay đổi canon cần được đối chiếu lại với Game Vision/Core.

### FS-09 — Hướng dẫn và phản hồi gameplay

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | MUST HAVE |
| Mục tiêu | Giúp người chơi tự học loop và hiểu kết quả/lỗi. |
| Actor | Người chơi |
| Phụ thuộc | UI và nội dung hành động của FS-03 đến FS-08. |
| Màn hình | HUD, prompt, order, transaction/shift feedback. |

**Hành vi**

- Mục tiêu đầu tiên chỉ dẫn người chơi tới điểm cần làm mà không cần người trong nhóm hướng dẫn.
- Lần đầu chuẩn bị và phục vụ đơn có hướng dẫn ngắn; hướng dẫn không che dữ liệu cần lựa chọn.
- Mọi hành động bị từ chối nêu lý do và cách khắc phục nếu hệ thống biết.
- Giá/tài nguyên/hệ quả đã biết được hiển thị trước xác nhận giao dịch.
- Thành công/lỗi quan trọng có chữ/icon hoặc animation đi kèm màu.
- Hướng dẫn xem lại là SHOULD HAVE nếu playtest cho thấy cần.
- Ambience, animation và polish phản hồi vượt mức cần để đọc trạng thái là SHOULD HAVE; tín hiệu gameplay cốt lõi vẫn MUST HAVE.

**Tiêu chí nghiệm thu**

- Người chơi có thể hoàn tất đơn đầu mà không hỏi người quan sát.
- Người chơi mô tả được điều đã thay đổi sau hành động.
- Không có feedback báo thành công trước khi state được cập nhật.

### FS-10 — Cài đặt cơ bản

| Thuộc tính | Nội dung |
| :--- | :--- |
| Ưu tiên | SHOULD HAVE |
| Mục tiêu | Cho người chơi thay đổi các thiết lập ứng dụng cơ bản được build hỗ trợ. |
| Actor | Người chơi |
| Phụ thuộc | Settings storage riêng khỏi RunSave. |
| Màn hình | Settings từ Main Menu hoặc Pause. |

**Phạm vi nếu triển khai**

- Âm lượng master/BGM/SFX và tùy chọn hiển thị nếu build có hỗ trợ.
- Thay đổi được xem trước/xác nhận; cancel hoàn tác thay đổi chưa lưu.
- Settings tồn tại sau New Game và không sửa state run.
- Không hiển thị toggle không có tác dụng.

**Tiêu chí nghiệm thu**

- Giá trị nằm trong giới hạn hợp lệ và được lưu riêng.
- Cấu hình lỗi quay về mặc định an toàn, không làm hỏng RunSave.

## 4. Yêu cầu xuyên suốt

| ID | Yêu cầu | Feature áp dụng |
| :--- | :--- | :--- |
| XFR-01 | Nội dung MVP hoạt động offline, không cần account/service ngoài. | FS-01–FS-10 |
| XFR-02 | Giao dịch state được áp dụng trọn vẹn hoặc không áp dụng. | FS-02, FS-05–FS-07 |
| XFR-03 | Kết quả authored xác định; một action/event không tạo reward/progress trùng. | FS-02, FS-04–FS-08 |
| XFR-04 | Người chơi luôn có thể tiếp tục sau sai sót trong đơn; không Game Over trong MVP. | FS-06, FS-07 |
| XFR-05 | Mất save, thiếu content hoặc lỗi scene có phản hồi rõ và không ghi đè bản hợp lệ. | FS-01–FS-03 |
| XFR-06 | Thông tin quan trọng không chỉ dựa vào màu sắc hoặc âm thanh. | FS-03–FS-10 |
| XFR-07 | Giá, nguyên liệu và duration đọc từ dữ liệu cân bằng, không hardcode vào UI. | FS-05–FS-07 |

## 5. Truy vết và thay đổi

M12 trong MVP Scope (build thử nghiệm) là cổng bàn giao sản phẩm, không phải feature trong game; nghiệm thu theo Mục 6 của MVP Scope Document.

| Feature | MVP Scope | GDD | Use Case | Game System |
| :--- | :--- | :--- | :--- | :--- |
| FS-01 | M1 | Luồng ứng dụng | UC01 | App Flow |
| FS-02 | M2, M10 | Lưu tiến trình | UC02, UC03, UC12, UC13 | RunSave/Save-Load |
| FS-03 | M3 | Điều khiển/thế giới | UC05, UC06 | World/Interaction |
| FS-04 | M4, S2 | Objective/Journal | UC07 | Objective/Narrative |
| FS-05 | M5 | Chuẩn bị quầy | UC08 | Venture/Economy |
| FS-06 | M6 | Phục vụ đơn | UC09 | Order/Recipe resolver |
| FS-07 | M7 | Shift Summary | UC10 | Transaction/Shift state |
| FS-08 | M8 | Câu chuyện/tương tác | UC06, UC11 | Dialogue/Story flags |
| FS-09 | M9, M11, S3, S4 | UX/feedback | UC05–UC11 | Feedback events |
| FS-10 | S1 | Settings | UC04 | Settings |

Thay đổi feature phải cập nhật đồng thời MVP Scope, GDD, Use Case và Game System nếu thay đổi hành vi, dữ liệu hoặc tiêu chí nghiệm thu. Feature mới không tự động được đưa vào MVP chỉ vì có trong tài liệu cũ.

---

<<<<<<< HEAD
*Hết Feature Specification — Banyan Days.*
=======
*Hết Feature Specification — Start Again.*
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
