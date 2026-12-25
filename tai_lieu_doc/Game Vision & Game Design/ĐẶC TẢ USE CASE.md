<<<<<<< HEAD
# USE CASE SPECIFICATION — Banyan Days
=======
# USE CASE SPECIFICATION — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Use Case Specification — Banyan Days (Đặc tả Use Case) |
=======
| Tên tài liệu | Use Case Specification — Start Again (Đặc tả Use Case) |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline Use Case cho prototype/MVP |
| Ngày cập nhật | 01/12/2026 |
| Định hướng sản phẩm | [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) |
| Gameplay | [GAME CORE AND CORE EXPERIENCE.md](GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Luật hệ thống | [GAME SYSTEM.md](GAME%20SYSTEM.md) |
| Thiết kế nội dung | [GAME DESIGN DOCUMENT (GDD).md](GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Phạm vi MVP | [MVP SCOPE DOCUMENT.md](MVP%20SCOPE%20DOCUMENT.md) |
| Chi tiết feature | [FEATURE SPECIFICATION.md](FEATURE%20SPECIFICATION.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Tích hợp Story | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| Phạm vi | Tương tác giữa người chơi và game trong vòng chơi prototype; các tình huống hệ thống tự xử lý có liên quan trực tiếp |

> **Nguyên tắc nguồn:** Game Vision, Game Core, Game System và GDD xác định baseline hiện tại. Use Case cũ, bảng nghề, danh sách NPC và các marker như `[CẦN THỐNG NHẤT]` là dữ liệu/ghi chú đầu vào; chúng không tự trở thành yêu cầu đã duyệt. Use Case này mô tả mục tiêu người chơi và phản hồi của game, không đặc tả cấu trúc scene/script.

---

## 1. Mục đích và ranh giới

Tài liệu xác định các mục tiêu người chơi cần thực hiện với game, điều kiện bắt đầu, luồng thành công, luồng thay thế, lỗi có thể gặp và quy tắc không được vi phạm.

| Tài liệu | Câu hỏi được trả lời |
| :--- | :--- |
| Use Case Specification | Actor muốn đạt mục tiêu gì và game phản hồi như thế nào? |
| Game System | Dữ liệu và luật hệ thống xử lý hành động đó ra sao? |
| GDD | Người chơi nhìn thấy, hiểu và thao tác với luồng đó như thế nào? |
| Story Document | Nhân vật, sự kiện và nội dung cụ thể trong thoại/manh mối là gì? |

### 1.1. Phạm vi trong phiên bản này

- Khởi động game, bắt đầu run mới, tiếp tục run và cài đặt.
- Khám phá cụm địa điểm nhỏ, xem/chọn mục tiêu và tương tác với NPC/đồ vật.
- Chuẩn bị một ca kinh doanh, mua tồn kho, phục vụ đơn, xem kết quả.
- Khám phá một manh mối qua tương tác cộng đồng và ghi nhận lựa chọn có nội dung.
- Lưu tự động, lưu run và thoát về menu.

### 1.2. Không thuộc phạm vi

- Đăng ký/đăng nhập tài khoản, backend, máy chủ hoặc quản lý hồ sơ người chơi trực tuyến.
- Admin portal, công cụ CMS hoặc actor Admin trong game.
- Nhiều loại hình kinh doanh, nhân viên, ngân hàng, vay/nợ, thuế, skill tree, HP/stress, achievements, ending gallery hoặc New Game+.
- Combat, multiplayer, crafting phức tạp hoặc minigame bấm giờ.

## 2. Actor và quy ước

| Actor | Vai trò |
| :--- | :--- |
| Người chơi (Player) | Actor chính; điều khiển nhân vật, chọn mục tiêu, thực hiện hoạt động và đưa ra quyết định. |
| Game System | Actor khởi phát UC13 khi đạt điều kiện autosave. Trong các UC khác, hệ thống là đối tượng được người chơi tương tác chứ không phải actor bên ngoài. |

NPC, file save, UI, scene và module nội bộ không phải actor độc lập. Chúng là đối tượng hoặc thành phần cộng tác trong luồng Use Case.

### 2.1. Quy ước kết quả

- **Hậu điều kiện thành công:** state được cập nhật đúng một lần và người chơi nhận phản hồi.
- **Hậu điều kiện thất bại:** không áp dụng thay đổi một phần; nếu dữ liệu đã hợp lệ trước đó, giữ nguyên trạng thái đó.
- **Từ chối hành động:** hệ thống giải thích điều kiện chưa đạt; không tiêu thời gian/tiền/nguyên liệu.
- Thông số cân bằng như giá, vốn đầu ca và thời lượng được đọc từ nội dung cấu hình; Use Case không tự đặt con số.

## 3. Danh mục Use Case và ưu tiên

| Mã | Tên Use Case | Actor chính | Ưu tiên | Phạm vi |
| :--- | :--- | :--- | :--- | :--- |
| UC01 | Khởi động game | Người chơi | MUST HAVE | Prototype |
| UC02 | Bắt đầu run mới | Người chơi | MUST HAVE | Prototype |
| UC03 | Tiếp tục run đã lưu | Người chơi | MUST HAVE | Prototype |
| UC04 | Thay đổi cài đặt | Người chơi | SHOULD HAVE | Prototype |
| UC05 | Di chuyển và khám phá địa điểm | Người chơi | MUST HAVE | Prototype |
| UC06 | Tương tác với NPC/đồ vật | Người chơi | MUST HAVE | Prototype |
| UC07 | Xem và chọn mục tiêu | Người chơi | MUST HAVE | Prototype |
| UC08 | Chuẩn bị và mở ca kinh doanh | Người chơi | MUST HAVE | Prototype |
| UC09 | Phục vụ đơn hàng | Người chơi | MUST HAVE | Prototype |
| UC10 | Kết ca và xem tổng kết | Người chơi | MUST HAVE | Prototype |
| UC11 | Khám phá manh mối và chọn phản hồi | Người chơi | MUST HAVE | Prototype |
| UC12 | Lưu run và trở về menu | Người chơi | MUST HAVE | Prototype |
| UC13 | Tự động lưu checkpoint | Game System | MUST HAVE | Prototype |

## 4. Quan hệ giữa các Use Case

| Use Case | Quan hệ | Ghi chú |
| :--- | :--- | :--- |
| UC02 Bắt đầu run mới | Không include UC01; được chọn từ menu sau UC01. | Khởi tạo state mới; giữ Settings. |
| UC03 Tiếp tục run | Bao gồm kiểm tra schema và khôi phục RunSave. | Nếu lỗi, không ghi đè save. |
| UC06 Tương tác | Luồng cơ sở cho các tương tác trong thế giới. | UC09 là hoạt động kinh doanh được mở từ tương tác khách/quầy. |
| UC11 Khám phá manh mối | Mở rộng UC06 khi tương tác có lựa chọn/cờ câu chuyện. | Không phải mọi cuộc trò chuyện đều tạo story flag. |
| UC12 Lưu và trở về menu | Gọi dịch vụ lưu run theo Game System. | Nếu lưu thất bại, người chơi ở lại run. |
| UC13 Tự động lưu checkpoint | Được hệ thống kích hoạt sau các sự kiện đã cấu hình. | Không yêu cầu thao tác trực tiếp của người chơi. |

Không dùng quan hệ `include` chỉ để mô tả một hàm kỹ thuật nội bộ. Chỉ dùng `extend` khi một luồng bổ sung tùy chọn mở rộng hành vi cơ sở.

---

## 5. Đặc tả Use Case

### UC01 — Khởi động game

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Đưa người chơi đến menu chính với trạng thái New Game/Continue chính xác. |
| Actor | Người chơi |
| Trigger | Người chơi mở game. |
| Tiền điều kiện | Game đã được cài đặt; không có phiên gameplay đang chạy. |
| Hậu điều kiện thành công | Menu chính hiển thị; lựa chọn Continue chỉ bật khi có save hợp lệ. |
| Quan hệ | Không. |

**Luồng chính**

1. Người chơi khởi động game.
2. Hệ thống nạp cấu hình ứng dụng và các nội dung bắt buộc.
3. Hệ thống kiểm tra sự hiện diện và tính hợp lệ của RunSave.
4. Hệ thống hiển thị menu chính cùng các lựa chọn khả dụng.

**Luồng thay thế**

- **A1 — Không có save:** Continue bị ẩn hoặc vô hiệu hóa; New Game khả dụng.
- **A2 — Save có thể khôi phục từ backup:** hệ thống thông báo có bản backup và cho người chơi chọn tiếp tục khôi phục.

**Ngoại lệ**

- **E1 — Thiếu nội dung bắt buộc:** hiển thị lỗi dễ hiểu và không mở gameplay.
- **E2 — Save lỗi, không có backup hợp lệ:** giữ nguyên file lỗi, vô hiệu hóa Continue và cho phép bắt đầu run mới sau xác nhận.

**Quy tắc nghiệp vụ**

- Không có login, đăng ký, kết nối server hoặc kiểm tra tài khoản.
- Lỗi save không ngăn menu chính mở nếu các tài nguyên gameplay bắt buộc vẫn hợp lệ.

**Giao diện liên quan:** Splash/khởi tạo (nếu dùng), Main Menu, thông báo lỗi/khôi phục save.

### UC02 — Bắt đầu run mới

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Tạo một run mới và đưa người chơi vào phần mở đầu. |
| Actor | Người chơi |
| Trigger | Người chơi chọn New Game từ menu chính. |
| Tiền điều kiện | Game đã khởi động; dữ liệu khởi tạo run khả dụng. |
| Hậu điều kiện thành công | RunSave mới có state hợp lệ; người chơi được đưa đến điểm bắt đầu. |
| Quan hệ | Khởi tạo RunState; không tạo tài khoản/nhân vật tùy chỉnh. |

**Luồng chính**

1. Người chơi chọn New Game.
2. Nếu đã có run, hệ thống yêu cầu xác nhận ghi đè.
3. Người chơi xác nhận bắt đầu mới.
4. Hệ thống tạo RunState theo cấu hình kịch bản: vị trí, số dư, venture, objective và story flags mặc định.
5. Hệ thống lưu checkpoint khởi tạo.
6. Game trình bày phần mở đầu và mục tiêu đầu tiên.

**Luồng thay thế**

- **A1 — Người chơi hủy xác nhận:** quay lại menu; save hiện tại không đổi.
- **A2 — Không có save cũ:** bỏ qua bước xác nhận và tạo run.

**Ngoại lệ**

- **E1 — Không tạo hoặc lưu được state ban đầu:** báo lỗi, giữ nguyên save cũ nếu có và không vào run nửa chừng.

**Quy tắc nghiệp vụ**

- New Game chỉ thay RunSave; Settings không bị xóa.
- Prototype có một slot run hiện hành; không có lựa chọn nhiều nhân vật.
- Không yêu cầu tạo tên/ngoại hình/nghề cho nhân vật ở luồng bắt đầu.

**Giao diện liên quan:** Main Menu, hộp thoại xác nhận New Game, phần mở đầu.

### UC03 — Tiếp tục run đã lưu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Khôi phục run hợp lệ gần nhất. |
| Actor | Người chơi |
| Trigger | Người chơi chọn Continue. |
| Tiền điều kiện | Có RunSave hợp lệ hoặc backup hợp lệ. |
| Hậu điều kiện thành công | State được khôi phục và người chơi tiếp tục tại trạng thái đã lưu. |
| Quan hệ | Bao gồm kiểm tra schema, migration nếu có và khôi phục scene/state. |

**Luồng chính**

1. Người chơi chọn Continue.
2. Hệ thống đọc save và kiểm tra schema/version, ID, số dư, tồn kho và các tham chiếu cần thiết.
3. Nếu cần và có migration an toàn, hệ thống cập nhật bản dữ liệu trong bộ nhớ.
4. Hệ thống nạp vị trí, thời gian, venture, objective và cờ câu chuyện.
5. Hệ thống hiển thị gameplay cùng phản hồi cần thiết để người chơi tiếp tục.

**Luồng thay thế**

- **A1 — Có backup tương thích:** người chơi chọn khôi phục backup; file lỗi gốc được giữ lại.
- **A2 — Version mới hơn/không tương thích:** hệ thống từ chối load và báo rõ nguyên nhân.

**Ngoại lệ**

- **E1 — Dữ liệu lỗi hoặc tham chiếu quan trọng thiếu:** không nạp state nửa chừng; quay lại menu và giữ nguyên save.

**Quy tắc nghiệp vụ**

- Không tự reset state hỏng về giá trị mặc định rồi ghi đè save.
- Continue không thay đổi tiến trình ngoài migration đã được kiểm tra.

**Giao diện liên quan:** Main Menu, thông báo load/khôi phục.

### UC04 — Thay đổi cài đặt

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Điều chỉnh các tùy chọn được build hỗ trợ. |
| Actor | Người chơi |
| Trigger | Người chơi mở Settings từ menu hoặc pause. |
| Tiền điều kiện | Game đã khởi động. |
| Hậu điều kiện thành công | Tùy chọn hợp lệ được áp dụng và lưu ngoài RunSave. |
| Quan hệ | Không. |

**Luồng chính**

1. Người chơi mở Settings.
2. Hệ thống hiển thị các tùy chọn hiện được hỗ trợ.
3. Người chơi điều chỉnh và xem trước thay đổi nếu phù hợp.
4. Người chơi xác nhận; hệ thống áp dụng và lưu cấu hình.
5. Người chơi đóng Settings để quay lại màn hình trước.

**Luồng thay thế:** Người chơi chọn Cancel/Reset; thay đổi chưa xác nhận được hoàn tác hoặc cài đặt về mặc định sau xác nhận.

**Ngoại lệ:** Nếu không lưu được, thông báo lỗi; state gameplay và cài đặt đã lưu trước đó được giữ nguyên.

**Quy tắc nghiệp vụ:** Chỉ hiển thị tùy chọn có hỗ trợ thực tế; New Game không reset Settings.

**Giao diện liên quan:** Settings, Pause Menu.

### UC05 — Di chuyển và khám phá địa điểm

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Di chuyển nhân vật trong khu vực và đến các địa điểm khả dụng. |
| Actor | Người chơi |
| Trigger | Người chơi nhập hướng di chuyển hoặc chọn lối chuyển khu vực. |
| Tiền điều kiện | Run đang hoạt động. |
| Hậu điều kiện thành công | Nhân vật/vị trí được cập nhật; thời gian/tiền không đổi do di chuyển thường. |
| Quan hệ | Không. |

**Luồng chính**

1. Người chơi di chuyển nhân vật trong scene hiện tại.
2. Game giữ nhân vật trong vùng đi lại hợp lệ và thể hiện va chạm/địa hình.
3. Người chơi đi tới một lối chuyển khu vực đã mở.
4. Hệ thống chuyển scene và cập nhật `current_location_id`.
5. Hệ thống hiển thị mục tiêu/tín hiệu tương tác liên quan tới địa điểm mới.

**Luồng thay thế**

- **A1 — Lối đi chưa mở:** game báo điều kiện cần đạt hoặc giữ người chơi trong khu vực hiện tại.
- **A2 — Người chơi chỉ khám phá trong cùng scene:** không tiêu hao thời gian hay nguồn lực.

**Ngoại lệ:** Scene đích không tải được thì giữ scene/state hợp lệ trước đó và báo lỗi.

**Quy tắc nghiệp vụ:** Không dùng di chuyển để trừ năng lượng hoặc tự phát sinh tổn thất trong baseline.

**Giao diện liên quan:** Gameplay HUD, chỉ báo tương tác, chuyển scene.

### UC06 — Tương tác với NPC hoặc đồ vật

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Thực hiện một tương tác khả dụng trong thế giới. |
| Actor | Người chơi |
| Trigger | Người chơi chọn đối tượng có tín hiệu tương tác. |
| Tiền điều kiện | Run đang hoạt động; đối tượng hiện diện, trong phạm vi và không bị khóa. |
| Hậu điều kiện thành công | Hội thoại/panel/hoạt động phù hợp được mở; state chỉ đổi theo rule nội dung. |
| Quan hệ | UC09 hoặc UC11 có thể mở rộng khi đối tượng là khách hàng/quyết định câu chuyện. |

**Luồng chính**

1. Người chơi tiến gần NPC/đồ vật.
2. Game hiển thị tín hiệu đối tượng có thể tương tác.
3. Người chơi xác nhận tương tác.
4. Hệ thống kiểm tra điều kiện và mở nội dung/hoạt động tương ứng.
5. Khi người chơi hoàn tất hoặc đóng tương tác, game trả về trạng thái gameplay.

**Luồng thay thế**

- **A1 — Điều kiện chưa đạt:** hiển thị lý do nếu biết; không ghi cờ hoặc tiêu hao nguồn lực.
- **A2 — Tương tác chỉ để quan sát:** hiển thị mô tả; không thay đổi state.

**Ngoại lệ:** Nội dung hội thoại/định nghĩa bị thiếu thì ghi log phát triển, đóng an toàn và không làm hỏng run.

**Quy tắc nghiệp vụ:** Không cộng điểm quan hệ hoặc phần thưởng mặc định chỉ vì nói chuyện.

**Giao diện liên quan:** Interaction prompt, dialogue, panel hoạt động.

### UC07 — Xem và chọn mục tiêu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Biết mục tiêu khả dụng và đặt một mục tiêu làm ưu tiên theo dõi. |
| Actor | Người chơi |
| Trigger | Người chơi mở Objective/Journal hoặc nhận mục tiêu mới. |
| Tiền điều kiện | Run đang hoạt động. |
| Hậu điều kiện thành công | Objective được xem; mục tiêu pin hiện trên HUD nếu người chơi chọn. |
| Quan hệ | Nhận cập nhật từ event của hoạt động và câu chuyện. |

**Luồng chính**

1. Người chơi mở danh sách mục tiêu.
2. Hệ thống hiển thị mục tiêu active/available cùng điều kiện đã biết.
3. Người chơi chọn một mục tiêu để theo dõi.
4. HUD cập nhật mục tiêu ưu tiên.
5. Tiến độ được cập nhật khi hệ thống nhận event hợp lệ.

**Luồng thay thế**

- **A1 — Chưa có mục tiêu:** hiển thị trạng thái trống và hành động khám phá/tương tác phù hợp.
- **A2 — Mục tiêu hoàn thành:** chuyển vào mục đã xong và thể hiện kết quả; không nhận thưởng lặp.

**Ngoại lệ:** Objective reference lỗi thì ẩn mục tiêu hỏng, giữ state còn lại và ghi log phát triển.

**Quy tắc nghiệp vụ:** Theo dõi một mục tiêu không hủy hay reset tiến trình objective khác.

**Giao diện liên quan:** HUD objective, Journal.

### UC08 — Chuẩn bị và mở ca kinh doanh

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Chọn tồn kho nguyên liệu và bắt đầu ca quầy đồ uống. |
| Actor | Người chơi |
| Trigger | Người chơi tương tác với quầy/điểm chuẩn bị. |
| Tiền điều kiện | Venture đã mở; không có ca khác đang diễn ra; nội dung đơn hàng khả dụng. |
| Hậu điều kiện thành công | Giao dịch mua hàng được ghi một lần; tồn kho được cập nhật; ca mới bắt đầu. |
| Quan hệ | Tạo `VentureState.current_shift_id`; UC09 xử lý từng đơn. |

**Luồng chính**

1. Người chơi mở màn hình chuẩn bị ca.
2. Hệ thống hiển thị vốn, hai công thức ban đầu, nguyên liệu, giá, số lượng có thể mua và nhu cầu công thức dự kiến của ba đơn.
3. Người chơi chọn số lượng từng loại trong giới hạn vốn.
4. Hệ thống hiển thị tổng chi phí và tồn kho sau mua.
5. Người chơi xác nhận.
6. Hệ thống kiểm tra số dư, dữ liệu hàng và điều kiện đủ hàng cho ít nhất một đơn.
7. Hệ thống trừ tiền/cộng tồn kho như một giao dịch nguyên tử.
8. Người chơi mở ca và xem danh sách đơn đã định nghĩa.

**Luồng thay thế**

- **A1 — Người chơi chỉnh phân bổ:** quay lại bước 3; chưa thay đổi state.
- **A2 — Người chơi hủy:** đóng màn hình; không mua hàng và không mở ca.
- **A3 — Không đủ vốn hoặc hàng:** hiển thị phần thiếu; không áp dụng giao dịch.

**Ngoại lệ:** Dữ liệu nguyên liệu hoặc đơn không tải được thì không mở ca; giữ nguyên số dư và tồn kho.

**Quy tắc nghiệp vụ**

- Không có số dư âm, vay tự động hoặc mua hàng một phần.
- Tồn kho quầy tách khỏi kho cá nhân.
- Giá và số lượng là data-driven, không đặt con số cố định trong Use Case.

**Giao diện liên quan:** Venture Preparation, xác nhận mua, Order List.

### UC09 — Phục vụ đơn hàng

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Chọn công thức đáp ứng đơn hàng và nhận kết quả kinh doanh/phản hồi. |
| Actor | Người chơi |
| Trigger | Người chơi chọn một đơn đang mở trong ca. |
| Tiền điều kiện | Ca đang mở; đơn chưa được giải quyết; công thức/nội dung hợp lệ. |
| Hậu điều kiện thành công | Đơn có trạng thái kết quả; tồn kho, tiền, thời gian và mục tiêu cập nhật theo rule. |
| Quan hệ | Hoạt động chuyên biệt bắt đầu từ tương tác UC06. UC13 có thể lưu checkpoint sau khi resolve. |

**Luồng chính**

1. Người chơi mở đơn và đọc yêu cầu khách.
2. Hệ thống hiển thị công thức đã mở và thông tin nguyên liệu.
3. Người chơi chọn công thức và xác nhận pha.
4. Hệ thống kiểm tra công thức, đơn và tồn kho.
5. Nếu phù hợp, hệ thống trừ nguyên liệu, cộng doanh thu, ghi phản hồi tích cực và tiêu thụ thời gian hoạt động.
6. Hệ thống cập nhật trạng thái đơn/tổng kết ca/objective.
7. UI hiển thị kết quả và cho phép chọn đơn tiếp theo.

**Luồng thay thế**

- **A1 — Công thức không phù hợp:** tiêu thụ nguyên liệu đã dùng theo định nghĩa, không tạo doanh thu, ghi phản hồi sửa sai; ca vẫn tiếp tục.
- **A2 — Không đủ nguyên liệu:** từ chối trước khi tiêu hao state; cho phép đóng panel hoặc kết ca sớm.
- **A3 — Người chơi yêu cầu gợi ý:** hiển thị gợi ý công thức; không phạt và không thay đổi state.

**Ngoại lệ**

- **E1 — Lỗi khi áp dụng giao dịch:** không áp dụng một phần; trả lỗi và giữ đơn có thể thử lại nếu state còn hợp lệ.
- **E2 — Đơn đã resolve do thao tác trùng:** trả state hiện tại, không cộng doanh thu/tiêu nguyên liệu lần nữa.

**Quy tắc nghiệp vụ**

- Kết quả đơn là xác định từ order/recipe data trong prototype.
- Đơn sai không tạo game over, không khóa run và không tạo doanh thu.
- Feedback chỉ tác động quan hệ/story flag khi nội dung khai báo rule rõ.

**Giao diện liên quan:** Order Panel, Recipe Selection, gợi ý, kết quả đơn.

### UC10 — Kết ca và xem tổng kết

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Đóng ca và hiểu kết quả kinh doanh/các phản hồi trong ca. |
| Actor | Người chơi |
| Trigger | Người chơi chọn Close Shift hoặc đã xử lý hết đơn. |
| Tiền điều kiện | Có ca đang mở. |
| Hậu điều kiện thành công | Ca được đóng một lần; summary có thể xem lại trong run. |
| Quan hệ | Có thể mở objective mới; không phụ thuộc thành tựu hoặc profile toàn cục. |

**Luồng chính**

1. Người chơi đóng ca hoặc hệ thống thông báo đã hết đơn.
2. Hệ thống chốt các đơn đã phục vụ/bỏ qua, giao dịch và tồn kho còn lại.
3. Hệ thống tính summary từ event/transaction đã ghi, không tính lại doanh thu vào số dư.
4. Hệ thống ghi cờ/mốc nội dung đủ điều kiện và lưu checkpoint.
5. UI hiển thị doanh thu, chi phí, đơn, tồn kho, phản hồi và mục tiêu tiếp theo.
6. Người chơi xác nhận tiếp tục.

**Luồng thay thế:** Người chơi đóng sớm; các đơn chưa làm được ghi là chưa phục vụ, không phát sinh chi phí ngoài rule đã biết.

**Ngoại lệ:** Nếu dữ liệu summary lỗi, hiển thị tối thiểu transaction đã ghi và không cộng lại tiền.

**Quy tắc nghiệp vụ:** Đóng ca là thao tác idempotent; mở lại summary không tạo giao dịch mới.

**Giao diện liên quan:** Shift Summary.

### UC11 — Khám phá manh mối và chọn phản hồi

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Tiếp nhận thông tin mới, lựa chọn cách phản hồi và tiếp tục tìm hiểu khi nội dung cho phép. |
| Actor | Người chơi |
| Trigger | Một NPC/địa điểm cung cấp nội dung đủ điều kiện hiển thị. |
| Tiền điều kiện | Run đang hoạt động; điều kiện nội dung đạt. |
| Hậu điều kiện thành công | Manh mối/choice flag được ghi đúng một lần; người chơi hiểu phản hồi trực tiếp. |
| Quan hệ | Mở rộng UC06 cho hội thoại có lựa chọn/cờ câu chuyện. |

**Luồng chính**

1. Người chơi tương tác với NPC/địa điểm liên quan.
2. Hệ thống hiển thị thông tin đã mở theo story flags hiện tại.
3. Người chơi chọn phản hồi nếu nội dung có lựa chọn.
4. Hệ thống kiểm tra điều kiện lựa chọn và ghi cờ được khai báo.
5. Hệ thống đánh dấu manh mối đã phát hiện; trạng thái “đã hiểu” chỉ ghi nếu nội dung có bước diễn giải riêng.
6. Hệ thống cập nhật objective và phản hồi cho người chơi.

**Luồng thay thế**

- **A1 — Lựa chọn chỉ mang tính biểu cảm:** hiển thị phản hồi thoại, không đổi story state.
- **A2 — Chưa đủ điều kiện biết thông tin:** hiển thị nội dung hiện có; không ghi nhận manh mối chưa phát hiện.
- **A3 — Người chơi đóng thoại:** giữ tiến trình đã xác nhận trước đó; không tự chọn phương án.

**Ngoại lệ:** Nếu một choice ID không còn hợp lệ, không ghi cờ và cung cấp phương án quay lại an toàn.

**Quy tắc nghiệp vụ**

- Nội dung do Story/Narrative Design xác nhận; Use Case không tạo canon.
- Không mọi hội thoại đều làm tăng điểm quan hệ.
- Không tự động tiết lộ kết luận khi người chơi chỉ mới phát hiện một manh mối.

**Giao diện liên quan:** Dialogue, Choice Panel, Journal.

### UC12 — Lưu run và trở về menu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Bảo toàn tiến trình hiện tại và rời gameplay an toàn. |
| Actor | Người chơi |
| Trigger | Người chơi chọn Save & Return to Menu hoặc Exit to Menu. |
| Tiền điều kiện | Run đang hoạt động; không ở giữa giao dịch chưa resolve. |
| Hậu điều kiện thành công | Run được lưu; menu chính hiển thị. |
| Quan hệ | Dùng cùng quy tắc lưu của UC13 nhưng trigger do người chơi yêu cầu. |

**Luồng chính**

1. Người chơi mở Pause Menu và chọn lưu/rời về menu.
2. Hệ thống hoàn tất hành động đang resolve hoặc từ chối thao tác khi có giao dịch giữa chừng.
3. Hệ thống ghi RunSave an toàn.
4. Khi lưu thành công, hệ thống chuyển về menu chính.

**Luồng thay thế**

- **A1 — Người chơi chọn tiếp tục:** đóng menu và quay lại run.
- **A2 — Người chơi rời menu khi chưa lưu:** hỏi xác nhận; người chơi có thể hủy và quay lại.

**Ngoại lệ**

- **E1 — Không lưu được:** thông báo lỗi, giữ người chơi trong run và cho phép thử lại.
- **E2 — Không có thay đổi state:** có thể trở về menu mà không ghi save mới.

**Quy tắc nghiệp vụ:** Không báo đã lưu trước khi file được ghi thành công; Settings lưu độc lập với RunSave.

**Giao diện liên quan:** Pause Menu, xác nhận rời, trạng thái save.

### UC13 — Tự động lưu checkpoint

| Thuộc tính | Nội dung |
| :--- | :--- |
| Mục tiêu | Giảm nguy cơ mất tiến trình sau một state transition quan trọng. |
| Actor | Game System (system-triggered). |
| Trigger | Hoạt động resolve, milestone/choice quan trọng hoặc kết ca theo cấu hình. |
| Tiền điều kiện | RunSave hiện tại hợp lệ; không có giao dịch dở dang. |
| Hậu điều kiện thành công | Checkpoint mới được ghi; file hợp lệ trước đó có thể khôi phục nếu cần. |
| Quan hệ | Được kích hoạt sau UC09, UC10, UC11 hoặc state transition quan trọng. |

**Luồng chính**

1. Hệ thống nhận sự kiện checkpoint sau khi state đã cập nhật.
2. Hệ thống tạo snapshot có schema version và run ID.
3. Hệ thống ghi bản tạm, xác nhận ghi thành công rồi thay checkpoint chính.
4. Hệ thống phát kết quả save; UI có thể hiển thị trạng thái lưu ngắn gọn nếu cần.

**Luồng thay thế**

- **A1 — Không có thay đổi cần lưu:** bỏ qua ghi file.
- **A2 — Có checkpoint mới hơn trong hàng đợi:** chỉ lưu snapshot state mới nhất khi không làm mất event quan trọng.

**Ngoại lệ**

- **E1 — Ghi file thất bại:** giữ checkpoint hợp lệ trước đó, ghi log và thông báo người chơi phù hợp; không báo thành công.
- **E2 — Event save lặp:** dùng checkpoint/action ID để tránh ghi/cộng state trùng.

**Quy tắc nghiệp vụ:** Autosave không lưu giữa chừng một transaction; không xóa backup trước khi checkpoint mới hợp lệ.

**Giao diện liên quan:** Chỉ báo save nếu cần; không chặn thao tác thường xuyên.

## 6. Yêu cầu phi chức năng liên quan

| Mã | Yêu cầu |
| :--- | :--- |
| NFR01 | Prototype hoạt động offline; không yêu cầu tài khoản hoặc dịch vụ ngoài. |
| NFR02 | Không cập nhật một phần giao dịch tiền/tồn kho/state. |
| NFR03 | Hành động bị từ chối có lý do và hướng sửa khi có thể. |
| NFR04 | Nội dung authored của prototype cho kết quả tái lập trong cùng điều kiện. |
| NFR05 | Save lỗi không được tự ghi đè bằng state rỗng hoặc báo thành công sai. |
| NFR06 | Thông tin trạng thái quan trọng không chỉ dựa vào màu sắc. |
| NFR07 | Lỗi nội dung không nghiêm trọng không được làm crash toàn run nếu có thể phục hồi an toàn. |

## 7. Dữ liệu và tài liệu liên quan

- Luật state, giao dịch, hoạt động, event, save/load: [GAME SYSTEM.md](GAME%20SYSTEM.md).
- Luồng người chơi, màn hình và phạm vi ca mẫu: [GAME DESIGN DOCUMENT (GDD).md](GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md).
- Premise/canon/manh mối cụ thể: [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md); vị trí trong MVP xem [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md).
- Art/feedback hình ảnh: Art Vision v1.0 và các guide trong nhóm Art & Assets.

## 8. Use Case không nằm trong baseline và hướng xem xét lại

| Nhóm cũ/đề xuất | Trạng thái | Lý do |
| :--- | :--- | :--- |
| Đăng nhập/đăng ký/tạo tài khoản | Loại khỏi baseline | Game prototype offline, single-player, không có backend. |
| Chọn nhiều nhân vật/nghề | Hoãn | GDD dùng một protagonist authored và một hoạt động kinh doanh đại diện. |
| HP, năng lượng, stress, burnout | Loại khỏi baseline | Không cần cho Core loop hiện tại; có thể tạo hình phạt vượt phạm vi. |
| Career progression tổng quát | Hoãn | Quầy đồ uống là một venture mẫu; loại nghề khác chưa được chốt. |
| Điểm quan hệ phổ quát/quà tặng hằng ngày | Loại khỏi baseline | Tương tác và quan hệ được viết theo nhu cầu nội dung cụ thể. |
| Quest catalogue lớn | Hoãn | MVP dùng một số objective authored để kiểm chứng vòng chơi. |
| Inventory RPG, shop tổng quát | Hoãn | Chỉ có tồn kho nguyên liệu kinh doanh cần thiết. |
| Bank, nợ, công ty, nhân viên, lương, thuế | Loại khỏi baseline | Không có yêu cầu trong Game Core/GDD prototype. |
| Skill tree, minigames, achievements, trophies | Loại khỏi baseline | Không phục vụ vòng chơi đã chọn hoặc chưa có căn cứ. |
| Ending gallery, Global Profile, New Game+ | Loại khỏi baseline | Không có meta progression hoặc replay loop được duyệt. |
| Admin login, CMS, player management, analytics | Không cần cho baseline | Nội dung được quản lý trong dữ liệu dự án; chưa có dịch vụ quản trị. |

Một nhóm tính năng có thể được đề xuất lại nếu có mục tiêu trải nghiệm cụ thể, cách kiểm chứng, chi phí sản xuất và sự nhất quán với Game Vision/Core.

---

<<<<<<< HEAD
*Hết Use Case Specification — Banyan Days.*
=======
*Hết Use Case Specification — Start Again.*
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
