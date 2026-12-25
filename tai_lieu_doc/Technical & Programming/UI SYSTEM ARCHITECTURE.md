<<<<<<< HEAD
# UI SYSTEM ARCHITECTURE — Banyan Days
=======
# UI SYSTEM ARCHITECTURE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Kiến trúc UI MVP; chưa có scene/control production |
| Ngày cập nhật | 01/12/2026 |
| Art reference | Art & Assets/UI VISUAL GUIDE.md |
| Input reference | INPUT AND INTERACTION SPECIFICATION.md |

## 1. Mục tiêu và nguyên tắc

UI trình bày thông tin và gửi lệnh. Domain services/RunSession sở hữu gameplay state và kết quả. UI không tự sửa tiền, tồn kho, order, objective, clue hoặc consent.

- Dùng Control scenes cho menu/panel; CanvasLayer đặt HUD/panel phía trên World camera.
- UI scale theo canvas 480 × 270 và Art Vision; chữ phải đọc được ở 1×/2×.
- Mọi command nhận success/failure result với reason ID.
- Mouse và keyboard focus hỗ trợ các luồng chính; màu không phải tín hiệu duy nhất.
- Khi scene/panel rời tree, ngắt subscription để tránh signal lặp.

## 2. Cấu trúc presentation

    UIRoot (CanvasLayer)
    └── ScreenStack (Control)
        ├── PersistentHUD (Control; chỉ trong gameplay)
        ├── ModalHost (Control)
        │   ├── VenturePrepPanel
        │   ├── OrderPanel
        │   ├── DialoguePanel
        │   ├── ShiftSummaryPanel
        │   ├── PausePanel
        │   └── ConfirmDialog
        └── ToastHost (Control)

ModalHost giữ tối đa một modal có input focus. HUD có thể ở dưới modal nhưng không nhận input khi modal mở.

## 3. Màn hình MVP

| UI scene | Dữ liệu hiển thị | Command gửi |
| :--- | :--- | :--- |
| MainMenu | Continue khả dụng hay không; thông báo lỗi save | NewGame, Continue, Settings, Quit |
| HUD | Objective gần, wallet, interaction prompt, save status | Không sửa state; gửi mở panel/interact |
| VenturePrep | Công thức, chi phí, tồn kho/dự báo | PurchaseStock, StartShift |
| OrderPanel | Order yêu cầu, recipe hợp lệ, lượng nguyên liệu | ResolveOrder, ClosePanel |
| DialoguePanel | Speaker, authored text, choices, điều kiện | SelectChoice, Advance, Close |
| ShiftSummary | Order outcomes, doanh thu/chi phí, balance, stock còn lại | Continue, Save, ReturnToMenu |
| Pause/Settings | Resume, âm lượng/chế độ hiển thị nếu hỗ trợ | SaveSettings, Resume, ReturnToMenu |

## 4. Luồng dữ liệu

1. Khi mở panel, UI nhận read-only snapshot từ service/session.
2. UI dựng controls và focus order từ snapshot.
3. Người chơi xác nhận; UI gửi command có ID.
4. Service trả result; UI khóa nút trong lúc request xử lý để chống double-submit.
5. Khi thành công, UI nhận signal/state snapshot mới và cập nhật.
6. Khi thất bại, UI giữ input state hợp lệ, hiển thị reason/thiếu điều kiện và không tự đoán state mới.

Các con số/giá trị preview chỉ là hiển thị; service kiểm tra lại khi nhận command.

## 5. Điều hướng, focus và lỗi

- Main Menu focus mặc định vào New Game; Continue chỉ focus được khi save hợp lệ.
- Mở modal thì focus vào tiêu đề/control đầu phù hợp; đóng modal trả focus về control đã mở nó.
- Cancel/Esc đóng panel có thể đóng; dialogue bắt buộc phải có lựa chọn đóng/quay lại hợp lệ theo nội dung.
- Confirm destructive action hiển thị mô tả rõ điều sẽ bị thay.
- Toast lỗi không tự đóng trước khi người chơi đọc được; thông tin trạng thái quan trọng còn hiển thị trong panel.
- Không dùng timeout hoặc màu riêng để thông báo lỗi giao dịch/save.

## 6. Hợp đồng dữ liệu UI

UI nhận presentation data: label keys/text, amounts, status enums, IDs, enabled/disabled reason và progress. UI không nhận mutable RunState reference nếu có thể dùng snapshot. Signal payload không chứa Node/Control.

Dialogue content và narrative conditions thuộc [Dialogue & Quest Architecture](DIALOGUE%20AND%20QUEST%20ARCHITECTURE.md); phong cách hình ảnh thuộc UI Visual Guide, không định nghĩa lại tại đây.

## 7. Tiêu chí nghiệm thu

- Mỗi panel có empty/loading/valid/invalid state khi phù hợp.
- Tất cả hành động quan trọng làm được bằng mouse và keyboard.
- Command thất bại không để UI hiển thị số dư/tồn kho cũ như thể mới lưu.
- Mở/đóng panel nhiều lần không nhân đôi callback.
- HUD/dialogue không che điểm tương tác thiết yếu theo Camera A.

---

*Hết UI System Architecture.*
