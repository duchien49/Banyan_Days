# SOFTWARE ARCHITECTURE DOCUMENT — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Lát cắt MVP đã triển khai; các service được giữ gọn theo phạm vi hiện tại |
| Ngày cập nhật | 01/12/2026 |
| Nguồn gameplay | GAME SYSTEM.md |
| Nguồn scope | MVP SCOPE DOCUMENT.md |

## 1. Nguyên tắc kiến trúc

1. Một nguồn sự thật duy nhất cho RunState.
2. UI và scene trình bày không thực hiện luật kinh tế/narrative.
3. Definition authored tách khỏi state người chơi.
4. Domain command validate trước khi thay đổi; thất bại không làm đổi một phần state.
5. Giao tiếp qua method result và signal có payload nhỏ, có ID ổn định.
6. Chỉ dùng Autoload cho dịch vụ thật sự cần sống qua scene; không biến Autoload thành nơi chứa toàn bộ game.
7. Tổ chức theo trách nhiệm MVP; không dựng module cho hệ thống ngoài scope.

## 2. Sơ đồ runtime

Trong bản thử hiện tại, main.gd giữ RunState và điều phối giao diện. run_state.gd xử lý giao dịch, đơn và lựa chọn; save_store.gd và settings_store.gd xử lý lưu trữ. Catalog là data/venture_catalog.tres.

    AppRoot
    ├── AppFlow
    ├── RunSession
    │   ├── RunState (model; không phải Node bắt buộc)
    │   ├── ContentRegistry
    │   ├── EconomyService
    │   ├── VentureService
    │   └── ObjectiveDialogueService
    ├── ScreenHost
    └── UIRoot (CanvasLayer)

Autoload duy nhất được phép trong baseline là SaveService, chỉ phụ trách disk I/O và Settings. AppRoot là main scene và giữ RunSession qua các scene gameplay để không phải serialize/đọc lại mỗi lần đổi panel. Không dùng EventBus toàn cục mặc định; signal phát từ module sở hữu state và UI kết nối theo vòng đời scene.

## 3. Các lớp và ranh giới

| Lớp | Thành phần | Trách nhiệm | Không được làm |
| :--- | :--- | :--- | :--- |
| Presentation | Scenes, Controls, HUD, dialogue/order UI | Nhận input, hiển thị snapshot/result | Sửa RunState hoặc tự tính giao dịch |
| Application | AppFlow, RunSession, command routing | Tạo run, chuyển scene, gọi domain services | Chứa toàn bộ rule trong một script |
| Domain | Economy, Venture, Objective/Dialogue rules | Validate, resolve và cập nhật run state | Đọc node UI hoặc file trực tiếp |
| Content | Resource definitions và ContentRegistry | Cung cấp nội dung tĩnh theo ID | Lưu lựa chọn/progress của người chơi |
| Infrastructure | SaveService, ConfigFile, logging | Serialize/validate file, backup, settings | Tự đặt kết quả gameplay |

## 4. Luồng command

Ví dụ mua nguyên liệu: UI gửi PurchaseStock với ingredient_id, quantity và action_id → Venture/Economy xác nhận giá, nguồn bán, tồn kho và số dư → áp dụng debit + stock increase cùng một transaction → phát transaction_recorded và stock_changed → HUD/summary cập nhật → checkpoint save theo rule.

Ví dụ đối thoại Thu: Dialogue UI gửi choice ID → ObjectiveDialogueService kiểm tra node, điều kiện và consent target → ghi story.thu_evidence_consent chỉ sau lựa chọn hợp lệ → cập nhật clue/objective → phát story event → UI nhận result. Mở/thoát panel không ghi state.

## 5. Quyền sở hữu state

- RunSession sở hữu instance RunState.
- EconomyService sở hữu cách thay đổi wallet và TransactionLog.
- VentureService sở hữu stock, order states và shift summary.
- ObjectiveDialogueService sở hữu objective/clue/story flags.
- AppFlow sở hữu screen transitions và trạng thái ứng dụng New/Continue.
- SaveService sở hữu đường dẫn, đọc/ghi, version check và backup; nhận snapshot thay vì tự đi tìm node trong scene tree.
- UI không sở hữu gameplay state; chỉ giữ state hiển thị tạm như focus/index/filter.

## 6. Signals và lỗi

Phát signal sau khi state cập nhật. Ưu tiên signal trực tiếp từ service/session: transaction_recorded, stock_changed, order_resolved, objective_changed, story_flag_changed, location_changed, save_completed/save_failed. Payload mang IDs/giá trị cần thiết, không mang node UI hoặc Resource mutable.

Command trả một kết quả có ok, reason_id và payload hiển thị được. Lỗi có thể khôi phục hiển thị cho người chơi; lỗi nội dung/ID được ghi log phát triển. Action ID giúp chống double-submit; lệnh lặp không tạo giao dịch hay thưởng lặp.

## 7. Khởi tạo và chuyển scene

AppRoot là main scene. AppFlow mở MainMenu; New Game tạo RunState mặc định và khởi tạo content validation; Continue yêu cầu SaveService tải/validate thành công. WorldHub được thay dưới ScreenHost; RunSession còn sống. Pause/dialogue/order là panel hoặc subscene thuộc UIRoot, không reset world state.

## 8. Quyết định chưa triển khai

- Không thêm global EventBus nếu typed signals đủ.
- Không thêm dependency injection framework, service locator tổng quát, plugin, backend hoặc database server.
- Không dùng scene tree làm database.
- Không save node path hoặc serialize toàn bộ scene; save IDs và domain state.
- Không dùng ResourceLoader để nạp resource tùy ý từ file save người chơi.

## 9. Liên hệ tài liệu

[Scene & Node Structure](SCENE%20AND%20NODE%20STRUCTURE.md) quy định cây scene; [Data Structure / Database Design](DATA%20STRUCTURE%20AND%20DATABASE%20DESIGN.md) quy định model; [UI System Architecture](UI%20SYSTEM%20ARCHITECTURE.md), [Dialogue & Quest Architecture](DIALOGUE%20AND%20QUEST%20ARCHITECTURE.md) và [Save / Load Specification](SAVE%20LOAD%20SPECIFICATION.md) quy định các miền chi tiết.

---

*Hết Software Architecture Document.*
