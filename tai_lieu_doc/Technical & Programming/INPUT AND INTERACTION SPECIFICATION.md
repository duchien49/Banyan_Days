<<<<<<< HEAD
# INPUT & INTERACTION SPECIFICATION — Banyan Days
=======
# INPUT & INTERACTION SPECIFICATION — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Mapping desktop MVP; cần kiểm tra cảm giác điều khiển khi có build |
| Ngày cập nhật | 01/12/2026 |
| Game Design | GDD mục điều khiển; Camera A theo Art Vision |

## 1. Thiết bị và phạm vi

MVP prototype ưu tiên Windows desktop, keyboard/mouse. Gamepad, touch, remapping đầy đủ và input rebinding UI chưa thuộc scope. Dùng InputMap actions, không hardcode phím trong từng scene.

## 2. Action map

| Action | Default binding | Context |
| :--- | :--- | :--- |
| move_up | W / Up | World |
| move_down | S / Down | World |
| move_left | A / Left | World |
| move_right | D / Right | World |
| interact | E / Enter | World, prompt khả dụng |
| cancel | Esc | Đóng panel/quay lại nếu luồng cho phép |
| pause | Esc | Gameplay khi không có modal |
| ui_accept | Enter / Space | Focused UI control |
| ui_cancel | Esc | UI/modal |
| ui_up / ui_down / ui_left / ui_right | Arrow keys / WASD fallback | Focused UI |

Nếu Esc có thể đóng modal hoặc mở pause, modal có quyền xử lý trước; không phát đồng thời hai hành động. Không dùng key polling riêng nếu InputMap action tương đương tồn tại.

## 3. Di chuyển

- Minh di chuyển 4 hướng; không có chéo riêng trong art MVP.
- Movement dùng CharacterBody2D với tốc độ cấu hình; collision chặn kiến trúc/props solid.
- Đi/đứng không làm thời gian game tiến; chỉ action có time_cost được định nghĩa mới tiến thời gian.
- Tốc độ, acceleration và collision footprint là giá trị tune trong scene sau runtime test, không hardcode trong UI.

## 4. Chọn đối tượng tương tác

1. Interactable đăng ký vùng Area2D và cung cấp interactable_id, prompt, can_interact(context), interaction priority.
2. Player InteractionSensor thu các target hợp lệ trong bán kính cấu hình; baseline mặc định là 24 world px và cần tune theo Camera A.
3. Nếu nhiều target: ưu tiên target đang nằm trước mặt nhân vật; sau đó target gần nhất; tie-break theo priority rồi ID ổn định.
4. HUD hiển thị prompt của đúng target.
5. E/Enter gửi command đến target; domain kiểm tra lại điều kiện khi nhận.
6. Target disabled hiển thị lý do ngắn nếu nội dung biết điều kiện thiếu.

Mouse click trên target world có thể gọi cùng command nếu hit target rõ ràng; không tạo một luật gameplay riêng cho click. UI mouse click xử lý theo Control focus/hit area.

## 5. Trạng thái input

| Context | Input được nhận |
| :--- | :--- |
| MainMenu | UI navigation, accept, cancel/quit confirm |
| World | move, interact, pause |
| Dialogue/Order/Prep modal | UI navigation, accept, cancel theo rule panel; tắt movement |
| ShiftSummary | UI navigation, continue/save/menu |
| Pause | UI navigation; world bị pause |

Khi panel modal mở, World input bị chặn; không để E đồng thời chọn dialogue và tương tác với prop phía sau.

## 6. Input safety và feedback

- Thao tác submit khóa nút đến khi command result về để tránh double-submit.
- Lệnh không hợp lệ không tiêu thời gian/tài nguyên nếu Game System quy định từ chối trước.
- Gameplay-critical state hiển thị bằng text/icon/state change, không chỉ âm thanh hoặc màu.
- Focus ring luôn nhìn thấy; choice consent không được chọn sẵn.
- Không có input theo frame hoặc QTE trong MVP.

## 7. Tiêu chí nghiệm thu khi có build

- WASD và arrows điều khiển cùng một movement action.
- Tương tác ngoài vùng/đang modal không kích hoạt.
- Hai target gần nhau chọn nhất quán; prompt khớp target được gọi.
- Input UI không làm nhân vật di chuyển phía sau panel.
- Di chuyển không làm đồng hồ game tiến.
- Input repeat không giải order, giao dịch hoặc choice hai lần.

---

*Hết Input & Interaction Specification.*
