<<<<<<< HEAD
# GAME SYSTEM DOCUMENT — Banyan Days
=======
# GAME SYSTEM DOCUMENT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Game System Document — Banyan Days |
=======
| Tên tài liệu | Game System Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline hệ thống cho prototype; nội dung narrative đã đồng bộ, chi tiết cân bằng cấu hình sau khi có playtest |
| Ngày cập nhật | 01/12/2026 |
| Định hướng sản phẩm | [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) |
| Trải nghiệm cốt lõi | [GAME CORE AND CORE EXPERIENCE.md](GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Phạm vi MVP | [MVP SCOPE DOCUMENT.md](MVP%20SCOPE%20DOCUMENT.md) |
| Feature Specification | [FEATURE SPECIFICATION.md](FEATURE%20SPECIFICATION.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Story Integration | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| NPC Database | [NPC DATABASE.md](../Narrative%20%26%20Worldbuilding/NPC%20DATABASE.md) |
| Phạm vi | Quy tắc vận hành, dữ liệu trạng thái, giao tiếp hệ thống, lưu/đọc và xử lý lỗi |
| Công nghệ | Godot 4.x; 2D; GDScript. Quyết định triển khai nằm trong nhóm [Technical & Programming](../Technical%20%26%20Programming/TECHNICAL%20DESIGN%20DOCUMENT.md). |

> **Trạng thái quyết định:** Các quy tắc được ghi là *baseline* định hình prototype. Các tên lớp, scene, file và signal trong tài liệu là hợp đồng logic gợi ý, không khẳng định dự án đã có code tương ứng. Thông số giá, số lượng nguyên liệu và thời lượng hành động cần được cân chỉnh qua prototype; không tự ý biến nội dung giả định trong Use Case thành tính năng đã duyệt.

---

## 1. Mục đích và ranh giới

Game System mô tả hệ thống phải phản ứng như thế nào khi người chơi thực hiện các hành động trong Game Core. Tài liệu tập trung vào dữ liệu, điều kiện hợp lệ, chuyển trạng thái, hệ quả, lưu trữ và giao tiếp giữa các module.

Game System **không** thay thế:

- Game Vision về định hướng và Design Pillars.
- Game Core về trải nghiệm, loop và thứ tự ưu tiên.
- GDD về luồng người chơi, nội dung, màn chơi, giao diện và cách giới thiệu luật.
- Story Document về canon, nhân vật, sự kiện và các manh mối cụ thể.
- Nhóm Technical & Programming về kiến trúc phần mềm, scene/script, cấu trúc dữ liệu, save/load và build.

Nếu có mâu thuẫn, Game Vision và Game Core là chuẩn cho baseline gameplay. Mâu thuẫn về canon, mỹ thuật hoặc yêu cầu sản xuất cần được ghi nhận và chuyển đến tài liệu phụ trách.

## 2. Baseline hệ thống

| Quyết định | Baseline |
| :--- | :--- |
| Chế độ chơi | Một người chơi, offline, trạng thái lưu trên thiết bị trong phiên bản prototype. |
| Vòng gameplay cần hỗ trợ | Chọn mục tiêu → thực hiện hoạt động → giải quyết kết quả → cập nhật tiến triển → mở mục tiêu/cơ hội tiếp theo. |
| Hoạt động kinh doanh đại diện | Một quầy đồ uống quy mô nhỏ làm lát cắt prototype, dựa trên ý tưởng trong danh sách nghề. Đây không phải giới hạn loại hình kinh doanh của toàn game. |
| Thời gian | Thời gian trong game tiến theo hành động có khai báo chi phí thời lượng; không chạy đồng hồ đếm ngược theo thời gian thực. |
| Kết quả | Có thể kiểm tra và tái lập trong cùng điều kiện; không dùng biến động thị trường ngẫu nhiên trong lát cắt đầu tiên. |
| Tài chính | Một số dư khả dụng cho prototype; mỗi khoản thu/chi được ghi nhận thành giao dịch. Không có tài khoản ngân hàng, nợ, thuế hoặc lương nhân viên trong baseline. |
| Quan hệ | Nội dung và cờ quan hệ được tác giả khai báo khi cần; không có điểm thiện cảm chung áp dụng cho mọi NPC. |
| Nhân vật | Không có thanh sức khỏe, năng lượng, stress, cây kỹ năng hoặc trạng thái burnout trong baseline. |
| Tiến triển | Dùng mục tiêu, mốc kinh doanh và cờ nội dung; chưa dùng cấp nhân vật, XP hoặc hệ thống thành tựu toàn cục. |
| Restart/meta progression | Không bắt buộc. New Game bắt đầu một run mới; không có dữ liệu meta phải giữ xuyên các run trong baseline. |

Thông số khởi đầu, giá bán, chi phí nguyên liệu, thời lượng mỗi hành động và số đơn hàng là dữ liệu cân bằng, được đặt trong cấu hình nội dung sau khi nhóm có bản prototype để thử.

## 3. Sơ đồ hệ thống logic

```mermaid
flowchart TD
    UI[UI / Input] --> CMD[Gameplay Command]
    CMD --> VAL[Validate Preconditions]
    VAL --> RES[Resolve Activity]
    RES --> STATE[Apply State Change]
    STATE --> EVT[Publish Domain Events]
    EVT --> OBJ[Objective / Story Progress]
    EVT --> HUD[UI Feedback]
    STATE --> SAVE[Save Checkpoint]
    DATA[Static Content Data] --> VAL
    DATA --> RES
```

### 3.1. Quy tắc quyền sở hữu trạng thái

- Mỗi phiên chơi có một nguồn dữ liệu trạng thái duy nhất (`RunState`).
- UI gửi lệnh yêu cầu hành động; UI không tự sửa tiền, kho hàng, mục tiêu hoặc cờ câu chuyện.
- Module sở hữu dữ liệu kiểm tra điều kiện và thực hiện thay đổi; các module khác nhận kết quả qua sự kiện hoặc phản hồi có kiểu rõ ràng.
- Một hành động hoặc giao dịch phải được áp dụng trọn vẹn hoặc không được áp dụng. Không được trừ tiền nhưng quên thêm hàng, hoặc trao thưởng nhiều lần do cùng một sự kiện.
- Dữ liệu tĩnh mô tả nội dung; dữ liệu save chỉ ghi trạng thái người chơi đã làm thay đổi.

### 3.2. Các thành phần logic

| Thành phần | Trách nhiệm | Dữ liệu sở hữu |
| :--- | :--- | :--- |
| App Flow | Khởi tạo game, mở menu, chuyển scene và nhận biết trạng thái save. | Trạng thái ứng dụng tạm thời. |
| Session / Run State | Là nguồn sự thật cho run hiện tại và điều phối khởi tạo/tiếp tục/chơi mới. | Toàn bộ tiến trình hiện tại. |
| World / Interaction | Vị trí, cổng chuyển khu vực và mục tiêu có thể tương tác. | Location hiện tại và các cờ mở khu vực. |
| Activity / Venture | Kiểm tra hoạt động, tiêu hao thời gian/nguồn lực, xử lý bán hàng và kết quả. | Trạng thái quầy, tồn kho kinh doanh, kết quả ca hoạt động. |
| Economy | Thực hiện thu/chi nhất quán và ghi giao dịch. | Số dư và lịch sử giao dịch của run. |
| Objective / Narrative | Theo dõi mục tiêu, điều kiện hội thoại, cờ lựa chọn và tiến trình câu chuyện. | Objective status và story flags. |
| Content Registry | Nạp định nghĩa tĩnh về hoạt động, công thức, đơn hàng, hội thoại, mục tiêu và địa điểm. | Không sở hữu tiến trình người chơi. |
| Save / Load | Tuần tự hóa, kiểm tra phiên bản, lưu checkpoint và khôi phục save. | Dữ liệu trên đĩa. |
| Settings | Lưu cài đặt ứng dụng tách biệt với run. | Âm lượng, chế độ hiển thị và các tùy chọn đã hỗ trợ. |
| UI / Feedback | Hiển thị trạng thái, kết quả, lỗi và mục tiêu hiện hành. | Không sở hữu state gameplay. |

Tên module có thể thay đổi khi triển khai, nhưng trách nhiệm và ranh giới dữ liệu cần được giữ.

## 4. Hợp đồng cho hành động gameplay

### 4.1. Định nghĩa hoạt động

Mỗi hoạt động gameplay được khai báo bằng một cấu hình tương đương các trường sau:

| Trường | Ý nghĩa |
| :--- | :--- |
| `activity_id` | ID ổn định, không trùng lặp. |
| `location_id` | Địa điểm cần có mặt, nếu hoạt động gắn với địa điểm. |
| `availability_conditions` | Cờ, mốc hoặc trạng thái cần đạt để hoạt động được chọn. |
| `time_cost` | Số phút game-time bị tiêu thụ khi hành động được giải quyết. |
| `money_cost` | Chi phí tiền trực tiếp, nếu có. |
| `item_costs` | Danh sách vật phẩm/nguồn cung bị tiêu thụ, nếu có. |
| `resolution_rule` | Quy tắc xác định kết quả. Baseline ưu tiên luật xác định. |
| `state_changes` | Các thay đổi được phép áp dụng khi có kết quả. |
| `progress_events` | Sự kiện gửi đến Objective/Narrative sau khi áp dụng. |
| `feedback_key` | Nội dung phản hồi tương ứng với kết quả. |

### 4.2. Chu trình xử lý lệnh

1. Nhận lệnh có `action_id` và payload hợp lệ.
2. Xác định hoạt động và kiểm tra vị trí, điều kiện mở, trạng thái phiên, tiền, thời gian và tồn kho.
3. Nếu điều kiện sai, trả `rejected` kèm lý do; không thay đổi dữ liệu.
4. Nếu hợp lệ, tính kết quả từ state hiện tại và content data.
5. Áp dụng chi phí và kết quả như một giao dịch duy nhất.
6. Phát domain event sau khi state đã cập nhật.
7. Cập nhật mục tiêu/cờ câu chuyện dựa trên event.
8. Trả kết quả cho UI và ghi checkpoint khi đến điểm lưu quy định.

Một lệnh có thể được gửi lại do UI hoặc save retry. Module phải dùng `action_id` hoặc cờ hoàn thành tương đương để tránh áp dụng trùng một giao dịch.

### 4.3. Mẫu kết quả hoạt động

| Trường | Mô tả |
| :--- | :--- |
| `status` | `resolved`, `rejected` hoặc `failed_recoverably`. |
| `reason` | Mã lý do nếu không được thực hiện hoặc xảy ra thất bại. |
| `time_delta` | Thời lượng đã trôi qua. |
| `money_delta` | Thay đổi số dư. |
| `item_deltas` | Thay đổi tồn kho. |
| `state_events` | Các sự kiện/flag được ghi nhận. |
| `feedback_key` | Thông báo cho người chơi. |

## 5. Thời gian và phiên chơi

### 5.1. Mô hình thời gian

- `RunState` lưu `day_index` và `minutes_since_day_start`.
- Thời gian không tiến khi người chơi đứng yên, mở menu hoặc đọc giao diện.
- Mỗi hoạt động có `time_cost`; thời gian chỉ bị trừ sau khi hệ thống xác nhận hoạt động có thể bắt đầu và giải quyết.
- Không cho phép hành động đẩy thời gian vượt qua giới hạn hoạt động mà không có phản hồi. Nếu ca đã kết thúc, trả lý do và không trừ chi phí.
- Khi qua ngày, hệ thống phát `day_ended` để tổng kết, sau đó đặt state về đầu ngày kế tiếp. Không chạy tự động hóa thuế, tiền thuê hay lương nếu các hệ thống đó chưa được đưa vào scope.
- Đồng hồ và giới hạn giờ được cấu hình theo hoạt động/nội dung; không quy đổi giây thực thành phút game-time.

### 5.2. Phiên và chuyển cảnh

- Tạm dừng, mở hồ sơ/cài đặt hoặc chuyển scene không tự làm thay đổi thời gian trong game.
- Khi kết thúc run, chuyển về menu sau khi đã lưu thành công hoặc hỏi xác nhận nếu còn thay đổi chưa lưu.
- Chơi mới cần xác nhận trước khi thay thế save hiện tại.
- Không xóa Global Profile vì baseline không có dữ liệu tiến trình toàn cục.

## 6. Hoạt động kinh doanh đại diện

### 6.1. Trạng thái quầy

`VentureState` tối thiểu lưu:

| Trường | Ý nghĩa |
| :--- | :--- |
| `venture_id` | ID loại hình kinh doanh. |
| `stage` | `not_started`, `preparing`, `operating`, `improved`. |
| `unlocked_recipe_ids` | Công thức có thể sử dụng. |
| `stock` | Số lượng nguyên liệu theo ID. |
| `current_shift_id` | Ca hiện tại, nếu một ca đang hoạt động. |
| `current_shift_orders` | Danh sách đơn trong ca và trạng thái `open`, `resolved` hoặc `missed`. |
| `completed_milestones` | Các mốc đã hoàn tất để không mở lặp. |
| `shift_summary` | Tổng đơn, doanh thu, chi phí và kết quả của ca hiện tại. |

Chuyển giai đoạn được kích hoạt bởi mốc nội dung được cấu hình, không tăng tự động chỉ vì người chơi tích lũy một số tiền lớn.

### 6.2. Mua và tồn kho nguyên liệu

- Nguyên liệu kinh doanh được lưu ở `VentureState.stock`, tách khỏi kho vật phẩm cá nhân.
- Trước khi xác nhận mua, UI hiển thị dự báo nhu cầu công thức của ca; nội dung thoại riêng của khách không bị tiết lộ.
- Chỉ mở ca khi tồn kho đủ đáp ứng ít nhất một đơn trong dự báo; nếu không, từ chối mở ca và cho phép chỉnh lại phân bổ.
- Một lựa chọn mua chỉ thành công khi đủ tiền và nội dung bán còn khả dụng.
- Khi mua thành công, trừ số dư và tăng tồn kho trong cùng giao dịch; lưu một entry trong `TransactionLog`.
- Nếu không đủ tiền, không thay đổi số dư/tồn kho; UI hiển thị khoản thiếu.
- Không có vay, số dư âm hoặc tự động mua bù trong baseline.

### 6.3. Đơn hàng và công thức

Một `OrderDefinition` có `order_id`, `acceptable_recipe_ids`, `sale_price` và `response_key`. Một `RecipeDefinition` có `recipe_id`, danh sách nguyên liệu/số lượng và phản hồi tương ứng. Mỗi đơn trong ca có trạng thái `open`, `resolved` hoặc `missed`; cùng một đơn không thể resolve hai lần.

Khi người chơi chọn công thức:

1. Kiểm tra công thức đã mở khóa, có trong danh sách đơn phù hợp và đủ nguyên liệu.
2. Nếu thiếu nguyên liệu hoặc đơn đã hết hiệu lực, từ chối trước khi tiêu hao gì.
3. Nếu công thức hợp lệ với đơn, trừ nguyên liệu, cộng doanh thu đã cấu hình, tăng số đơn hoàn tất và ghi phản hồi tích cực.
4. Nếu người chơi chủ động gửi công thức không phù hợp nhưng đủ nguyên liệu, trừ lượng nguyên liệu đã dùng, không cộng doanh thu và trả phản hồi về sai sót. Chỉ tác động quan hệ/câu chuyện nếu nội dung có rule riêng.
5. Hành động có kết quả `resolved` sẽ tiêu thụ `time_cost`, dù kết quả kinh doanh tích cực hay tiêu cực.
6. Kết quả sai không khóa ca, không tạo game over và không xóa tiến trình đã có.

Trong prototype đầu, kết quả là xác định; không có độ tươi hỏng theo thời gian, biểu đồ thị trường, thuê nhân viên hay biến động ngẫu nhiên.

### 6.4. Kết ca

Kết ca chuyển các đơn còn mở sang `missed` khi người chơi đóng sớm, rồi tính tổng từ các transaction và order events đã phát sinh; không tự tính lại số dư. Bản tổng kết hiển thị doanh thu, chi phí nguyên liệu, số đơn phục vụ/bỏ lỡ, nguyên liệu còn lại và một câu phản hồi rõ nghĩa. Mốc/đánh giá câu chuyện phụ thuộc content data, không suy ra từ một chỉ số bí mật.

## 7. Tài chính và giao dịch

### 7.1. Số dư

- `wallet_balance` là số nguyên không âm.
- Mọi thay đổi đi qua `Economy` dưới dạng `credit` hoặc `debit` có `reason_id`.
- Nếu `debit` lớn hơn số dư, từ chối toàn bộ lệnh; không ép số dư về 0 rồi tiếp tục.
- Không dùng số thực cho tiền và không cộng tiền trực tiếp từ UI, quest hoặc minigame.

### 7.2. Nhật ký giao dịch

Mỗi entry lưu `transaction_id`, `day_index`, `source_id`, `kind`, `amount` và `balance_after`. `amount` là trị tuyệt đối; `kind` cho biết `credit` hay `debit`.

Các loại nguồn baseline gồm: mua nguyên liệu, doanh thu bán hàng, chi phí hoạt động nội dung và phần thưởng đã được định nghĩa rõ. Không có phần thưởng thành tựu mặc định.

### 7.3. Invariants

- `wallet_balance >= 0`.
- Tổng số dư trước/sau khớp với entry giao dịch.
- Một `transaction_id` chỉ được áp dụng tối đa một lần.
- Tổng doanh thu ca bằng tổng giá của các đơn thành công; đơn sai không tạo doanh thu.
- Chi phí nguyên liệu của đơn bằng định nghĩa công thức đã sử dụng.

## 8. Thế giới, tương tác và di chuyển

- Khu vực là scene/location có `location_id` ổn định và danh sách kết nối/cổng ra vào được khai báo.
- Chuyển vị trí chỉ thành công nếu cổng hợp lệ và điều kiện nội dung đạt; hệ thống cập nhật `current_location_id` sau khi scene sẵn sàng.
- Di chuyển trong cùng khu vực không tự tiêu hao thời gian hoặc tiền trong baseline.
- Tương tác chỉ khả dụng khi object/NPC còn hiện diện, đúng phạm vi và không bị trạng thái hiện tại khóa.
- Mỗi tương tác trả một kết quả: mở thoại/UI, khởi động hoạt động hoặc báo điều kiện chưa đạt. Không thực hiện thay đổi state ngầm mà không phản hồi.
- Danh sách địa điểm được mở theo mục tiêu nội dung; không gắn mở khu vực với cấp nhân vật chưa tồn tại.

## 9. Mục tiêu, hội thoại và tiến trình câu chuyện

### 9.1. Objective state

Mỗi objective có `objective_id`, điều kiện mở, danh sách điều kiện hoàn thành, `status` (`locked`, `available`, `active`, `complete`) và các ID nội dung liên quan.

- Tiến độ được cập nhật bằng domain events, ví dụ hoạt động hoàn thành, mua hàng, tương tác NPC hoặc thu thập manh mối.
- Event lặp lại không được đếm nhiều lần nếu objective yêu cầu một lần.
- Objective hoàn thành một lần; thưởng nếu có cũng chỉ áp dụng một lần.
- Không tự thất bại nhiệm vụ theo thời gian trừ khi nội dung cụ thể mô tả điều đó và người chơi được báo trước.
- Hướng dẫn hiện tại không yêu cầu người chơi phải làm theo một tuyến nhiệm vụ duy nhất nếu có các mục tiêu khả dụng khác.

### 9.2. Hội thoại

`DialogueDefinition` gồm ID, node, điều kiện hiển thị, lựa chọn, phản hồi, cờ đọc và các `state_events` được phép ghi.

- Nội dung thoại là authored content; hệ thống không sinh canon.
- Điều kiện và hệ quả hội thoại được khai báo rõ; lựa chọn trang trí không sửa state.
- Reward và story flag chỉ ghi khi node/choice được xác nhận, không ghi khi chỉ mở hội thoại.
- Thoại lặp lại phải có trạng thái đọc hoặc điều kiện để tránh trao lại phần thưởng.

### 9.3. NPC và quan hệ

- NPC có `npc_id`, vị trí/khung thời gian hiện diện nếu cần, dialogue entry và các cờ nội dung liên quan.
- Không áp dụng điểm thiện cảm 0–100, trạng thái yêu đương/kẻ thù hoặc quà tặng theo ngày cho toàn bộ NPC.
- Nếu một tuyến cần quan hệ, dùng tier/flag được đặt tên theo nội dung, có điều kiện vào/ra và phản hồi rõ.
- Hành động của người chơi chỉ ảnh hưởng quan hệ khi có rule được khai báo trong content.

### 9.4. Manh mối và cờ câu chuyện

Một manh mối được lưu bằng ID ổn định và trạng thái như `unknown`, `discovered`, `understood` khi nội dung cần phân biệt các bước này. Không suy diễn tự động rằng phát hiện một manh mối đồng nghĩa với đã hiểu hoặc đã công bố nó.

Cờ câu chuyện là giá trị đơn giản có kiểu (`bool`, `int`, `string` hoặc enum) với tên miền rõ. Tránh lưu cả đoạn thoại hoặc bản sao dữ liệu tĩnh vào save.

## 10. Kho đồ và cửa hàng

- Baseline dùng tồn kho nguyên liệu kinh doanh, không yêu cầu túi đồ RPG tổng quát.
- Nếu một vật phẩm cá nhân được thêm sau này, định nghĩa cần có ID, loại, số lượng, stack limit, khả năng sử dụng, hiệu ứng và điều kiện sử dụng.
- Cửa hàng chỉ bán nguồn lực phục vụ mục tiêu rõ; mua/bán là giao dịch nguyên tử.
- Không tự đặt giá bán lại 50–70%, giới hạn stock theo ngày hoặc vật phẩm hồi stress nếu chưa có thiết kế/GDD được duyệt.
- Khi kho không đủ chỗ hoặc không đủ nguyên liệu, từ chối thao tác với thông báo cụ thể; không âm thầm xóa item.

## 11. Tiến triển và mở khóa

- Tiến triển baseline dùng `completed_milestones`, objective status, location unlocks và story flags.
- Mốc kinh doanh phải có ID, điều kiện hoàn thành, state changes và phản hồi; chỉ ghi nhận một lần.
- Mở khóa phải cho phép làm/biết/thấy điều mới hoặc thay đổi lựa chọn khả dụng.
- Không có XP/cấp nhân vật, điểm kỹ năng, cây kỹ năng, achievement, trophies, gallery endings hay New Game+ trong baseline.
- Có thể bổ sung các hệ thống trên sau khi một yêu cầu GDD chứng minh chúng cần thiết cho Core Experience.

## 12. Domain events và giao tiếp

Các event names sau là đề xuất hợp đồng giữa module; triển khai có thể dùng Godot signals hoặc cấu trúc tương đương. Payload phải có ID ổn định và dữ liệu cần thiết, không gửi tham chiếu UI.

| Event | Khi phát | Module tiêu thụ chính |
| :--- | :--- | :--- |
| `activity_resolved` | Hoạt động hoàn tất và state đã cập nhật. | Objective, Narrative, UI, Save. |
| `activity_rejected` | Hoạt động không hợp lệ; state không đổi. | UI. |
| `time_advanced` | Hoạt động hợp lệ đã tiêu thời gian. | World schedule, UI. |
| `day_ended` | Thời gian vượt qua ranh giới ngày theo rule. | Summary, Objective, Save. |
| `transaction_recorded` | Khoản thu/chi đã áp dụng. | HUD, summary, objective. |
| `stock_changed` | Tồn kho nguyên liệu thay đổi. | Venture UI, objective. |
| `order_resolved` | Đơn hàng có kết quả. | Shift summary, Narrative, objective. |
| `objective_changed` | Objective chuyển trạng thái/tiến độ. | Quest UI, Save. |
| `story_flag_changed` | Cờ nội dung được ghi hoặc đổi. | Dialogue conditions, objective, Save. |
| `location_changed` | Chuyển scene/location thành công. | World UI, Save. |
| `save_completed` / `save_failed` | Lưu thành công hoặc thất bại. | UI, App Flow. |

Quy tắc phát event:

1. Validate lệnh trước khi phát event kết quả.
2. Cập nhật state trước, rồi phát event.
3. Mọi consumer phải chịu được event không có listener.
4. Không phát cùng `event_id` hai lần khi retry.
5. UI nhận domain result để hiển thị; không phải module nào cũng cần lắng nghe một bus toàn cục.

## 13. Lưu, tải và cài đặt

### 13.1. Phân vùng dữ liệu

| Phân vùng | Nội dung baseline | Khi nào reset |
| :--- | :--- | :--- |
| `RunSave` | Schema version, run ID, ngày/giờ game, vị trí, số dư, giao dịch, VentureState, tồn kho, objective, location unlock, dialogue/story flags và cờ mốc. | Khi người chơi xác nhận New Game. |
| `Settings` | Các cài đặt ứng dụng đã hỗ trợ như âm lượng và chế độ hiển thị. | Chỉ khi người chơi khôi phục mặc định/gỡ cấu hình. |
| `GlobalProfile` | Không dùng trong baseline. | Chưa áp dụng. |

### 13.2. Quy tắc save/load

- Mỗi save có `schema_version`, `run_id`, `saved_at` và payload state.
- Khi load, kiểm tra định dạng, version, kiểu dữ liệu, ID hợp lệ, số dư và giới hạn tồn kho trước khi thay state trong bộ nhớ.
- Nếu version cũ có thể nâng cấp an toàn, chạy migration có version cụ thể. Nếu không, giữ file cũ làm backup và báo người chơi; không ghi đè save hỏng bằng state rỗng.
- Ghi file theo quy trình an toàn: ghi bản tạm, xác nhận ghi xong, sau đó thay file chính; giữ một backup gần nhất nếu nền tảng hỗ trợ.
- Autosave sau khi hoạt động quan trọng đã resolve, sau mốc câu chuyện/kinh doanh và khi kết ca. Không lưu state giữa chừng của một giao dịch.
- New Game phải hỏi xác nhận trước khi thay save. Settings không bị reset khi New Game.
- Không dùng server/profile account hoặc đồng bộ cloud trong baseline.

### 13.3. Cài đặt

- Tách settings khỏi `RunSave`.
- Chỉ hiển thị tùy chọn thực sự được hỗ trợ trên nền tảng build hiện tại.
- Giá trị phải được kiểm tra giới hạn khi load; dữ liệu lỗi quay về mặc định an toàn.
- Thay đổi áp dụng ngay khi người chơi xác nhận và được lưu độc lập.

## 14. Xử lý lỗi và tính toàn vẹn

| Trường hợp | Hành vi hệ thống |
| :--- | :--- |
| Lệnh không đủ điều kiện | Không đổi state; trả lý do ngắn và hành động cần thiết nếu biết. |
| Không đủ tiền/nguyên liệu | Không thực hiện một phần; giữ nguyên state; hiển thị phần thiếu. |
| Nội dung ID bị thiếu | Bỏ qua đối tượng hỏng, ghi log phát triển và giữ game ở trạng thái an toàn; không crash toàn phiên nếu có thể phục hồi. |
| Save không đọc được | Không ghi đè file lỗi; đề nghị thử backup hoặc tạo run mới sau xác nhận. |
| Lưu thất bại | Giữ state trong bộ nhớ, báo người chơi, cho phép thử lưu lại; không báo thành công giả. |
| Event trùng | Bỏ qua theo event/action ID; không cộng trùng tiền, item, progress hoặc reward. |
| Lựa chọn không hợp lệ | Từ chối trước khi tiêu hao thời gian/tài nguyên và báo lựa chọn hiện không dùng được. |

Mọi thất bại gameplay trong baseline cần có đường tiếp tục. Lỗi lưu trữ hoặc dữ liệu phải được báo tách biệt với thất bại trong gameplay.

## 15. Dữ liệu tĩnh và định danh

- Mọi định nghĩa nội dung dùng ID ổn định, không dùng tên hiển thị làm khóa.
- Dữ liệu tĩnh được tổ chức độc lập với state save để Narrative/Design có thể chỉnh mà không làm mất tiến trình.
- Mỗi definition cần kiểm tra ID trùng, tham chiếu thiếu, giá trị âm không hợp lệ, recipe thiếu nguyên liệu hoặc event không có người nhận cần thiết.
- Các con số cân bằng nằm trong cấu hình data-driven; không hardcode vào UI.
- Bản dịch/tên hiển thị nằm tách khỏi ID và logic.

Các loại định nghĩa tối thiểu cho prototype:

- `ActivityDefinition`
- `RecipeDefinition`
- `IngredientDefinition`
- `OrderDefinition`
- `ObjectiveDefinition`
- `DialogueDefinition`
- `LocationDefinition`
- `SettingsDefinition` hoặc cấu hình mặc định tương đương

Dữ liệu authored tĩnh dùng Resource của Godot; state phiên chơi được tuần tự hóa thành JSON theo [Data Structure / Database Design](../Technical%20%26%20Programming/DATA%20STRUCTURE%20AND%20DATABASE%20DESIGN.md) và [Save / Load Specification](../Technical%20%26%20Programming/SAVE%20LOAD%20SPECIFICATION.md). Cài đặt ứng dụng lưu tách khỏi run. Đây là baseline thiết kế, chưa phải implementation hiện có.

## 16. Tiêu chí nghiệm thu hệ thống prototype

Hệ thống đạt baseline khi:

1. New Game khởi tạo state hợp lệ; Continue khôi phục state đã lưu.
2. Một hoạt động không hợp lệ không thay đổi tiền, thời gian, tồn kho hay objective.
3. Một order thành công trừ đúng nguyên liệu, cộng đúng doanh thu và cập nhật tổng kết.
4. Một order sai phản hồi rõ, không tạo doanh thu, không khóa run và không tiêu hao ngoài rule đã định nghĩa.
5. Một transaction hoặc event được xử lý lại không tạo thay đổi trùng.
6. Hoàn thành objective chỉ trao tiến triển một lần.
7. Lưu thất bại không làm mất bản save cuối đã biết là hợp lệ và không báo “đã lưu” sai.
8. Nội dung không tồn tại hoặc cờ không hợp lệ không khiến state tài chính/tồn kho trở nên bất hợp lệ.
9. Các thay đổi state quan trọng được người chơi nhìn thấy qua phản hồi UI.

## 17. Phạm vi không triển khai trong baseline

Các hệ thống sau được hoãn để giữ prototype tập trung:

- Tài khoản, đăng nhập, server, cloud save và Global Profile.
- Nhiều nhân vật playable hoặc quản lý nhiều run cùng lúc.
- Sức khỏe, năng lượng, stress, bệnh viện, burnout hoặc game over sinh tồn.
- Lương cố định, ngân hàng, nợ, thuế, lạm phát, market trend, nhân viên, công ty nhiều phòng ban.
- Cây kỹ năng, XP, achievement, trophy, gallery ending và phần thưởng xuyên run.
- Quan hệ lãng mạn, quà tặng hằng ngày hoặc điểm thiện cảm cho tất cả NPC.
- Hệ thống inventory RPG tổng quát, hàng trăm item, stock reset mỗi ngày.
- Minigame kỹ năng bấm giờ, trừ khi một prototype chứng minh nó tạo giá trị hơn hoạt động xác định hiện tại.
- Combat, phép thuật, hệ thống giả tưởng, âm mưu công nghệ hoặc gameplay lén lút.

## 18. Điểm cần đồng bộ với tài liệu nguồn

| Nguồn | Nội dung chưa đồng bộ | Quy tắc xử lý |
| :--- | :--- | :--- |
| [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) và [GAME CORE AND CORE EXPERIENCE.md](GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) | Đây là chuẩn định hướng hiện tại: thế giới hiện thực, khởi nghiệp ở quê, cộng đồng và khám phá bí ẩn có cơ sở. | Giữ làm baseline cho mọi hệ thống. |
| [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) | Canon hiện tại đã đồng bộ với Vision/Core; tuyến truyện dùng hoạt động kinh doanh, bằng chứng có đồng thuận, objectives và story flags. | Dùng [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) làm tham chiếu nội dung cho objective/flag. Chỉ các beat MVP mới cần triển khai trong prototype; không bổ sung hack, dữ liệu ngoài quyền hoặc hệ thống sức khỏe/skill từ concept cũ. |
| [ĐẶC TẢ USE CASE.md](ĐẶC%20TẢ%20USE%20CASE.md) | Nêu nhiều feature và luật cụ thể chưa có trong Core, gồm ngân hàng, công ty, stress, skill tree, nhiều ending, achievement và minigame. | Use Case là nguồn đề xuất/đầu vào. Mỗi UC phải qua kiểm tra Core trước khi trở thành yêu cầu. |
| [DANH SÁCH NGHỀ.md](../DANH%20S%C3%81CH%20NGH%E1%BB%80.md) | Có một ý tưởng quầy đồ uống và các minigame khác; chi tiết vẫn ở dạng ghi chú. | Chỉ dùng quầy đồ uống làm hoạt động đại diện có phạm vi nhỏ. Các nghề/minigame còn lại không tự động nằm trong MVP. |
| Mã nguồn hiện có | Thư mục scripts/scenes/data mới chứa placeholder, chưa có các module mô tả ở đây. | Đây là đặc tả baseline, không phải mô tả trạng thái code đã triển khai. |

---

*Hết tài liệu Game System Document.*
