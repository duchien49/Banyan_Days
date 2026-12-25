<<<<<<< HEAD
# TECHNICAL DESIGN DOCUMENT — Banyan Days
=======
# TECHNICAL DESIGN DOCUMENT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Baseline kỹ thuật cho MVP; chưa được xác nhận bằng project production chạy thật |
| Ngày cập nhật | 01/12/2026 |
| Engine | Godot 4.2 trở lên; chọn một bản cụ thể trước khi tạo project |
| Ngôn ngữ | GDScript có kiểu tĩnh |
| Target hiện tại | Prototype desktop offline; Windows là môi trường thử nghiệm, chưa phải cam kết phát hành |

## 1. Mục tiêu và ranh giới

Tài liệu này chốt các quyết định kỹ thuật cần để chuyển Game System/GDD thành implementation MVP. Nó không khẳng định mã nguồn hay build đã tồn tại. Phạm vi code là menu → run mới/continue → hub nhỏ → chuẩn bị quầy → ba order authored → tổng kết → hội thoại/manh mối Thu → save/load.

Không triển khai backend, tài khoản, multiplayer, database server, cloud save, ngân hàng, nợ, payroll, kỹ năng, HP/energy/stress, achievement hoặc minigame trong baseline.

## 2. Quyết định nền tảng

| Hạng mục | Quyết định |
| :--- | :--- |
| Engine | Godot 4.x; tối thiểu 4.2 cho integer stretch scaling dùng trong art baseline |
| Ngôn ngữ | GDScript; bật cảnh báo và kiểm tra kiểu dữ liệu |
| Render | 2D renderer Compatibility cho prototype; không dùng 3D |
| Canvas | 480 × 270, cửa sổ test 960 × 540, nearest filter, integer scale 2× |
| Camera | Camera A: cố định, 3/4 từ trên xuống, trực giao, không isometric |
| Điều khiển | Keyboard/mouse prototype theo [Input & Interaction Specification](INPUT%20AND%20INTERACTION%20SPECIFICATION.md) |
| Content | Godot Resource .tres cho định nghĩa authored; ID không phụ thuộc tên hiển thị |
| Runtime state | Mô hình RunState có kiểu; domain service thay đổi state qua lệnh hợp lệ |
| Save | JSON trong user://; Settings tách riêng bằng ConfigFile |
| Persistence cloud/database | Không có trong MVP |

Thông số art/engine cần runtime review; nếu điều chỉnh camera hoặc scale, cập nhật đồng thời Art Vision và các tài liệu liên quan.

## 3. Project layout đích

    res://
      project.godot
      assets/
        audio/
        characters/
        environment/
        ui/
      data/
        activities/
        dialogue/
        locations/
        objectives/
        orders/
        recipes/
      scenes/
        app/
        characters/
        ui/
        world/
      scripts/
        app/
        domain/
        infrastructure/
        interaction/
        ui/
      docs/

Đây là cấu trúc đích, không phải mô tả file hiện có. Hiện project.godot ở root là một thư mục chứa temp.gd rỗng; cần giải quyết xung đột tên trước khi khởi tạo project Godot thật. Không xóa hoặc ghi đè thư mục đó bằng thao tác tự động.

## 4. Runtime services và trách nhiệm

- AppRoot giữ vòng đời ứng dụng; AppFlow chuyển màn hình và khởi tạo/tiếp tục run.
- RunSession là nguồn duy nhất của state run hiện hành.
- Domain services nhận command, validate preconditions, áp dụng thay đổi nguyên tử và trả kết quả.
- ContentRegistry nạp definition tĩnh; không giữ tiến trình người chơi.
- SaveService chỉ tuần tự hóa/khôi phục state và lưu Settings; không quyết định gameplay.
- UI chỉ đọc snapshot/state và gọi command. Không sửa tiền, tồn kho, objective hoặc story flags trực tiếp.
- Dùng signal có chủ sở hữu rõ. Chỉ tạo EventBus toàn cục nếu có phụ thuộc scene-to-scene thực tế.

## 5. Dữ liệu và lưu trữ

- Static content dùng Resource, kiểm tra ID trùng và tham chiếu thiếu trước build.
- Runtime state gồm game time, location, economy/transactions, venture/stock/orders, objective, clue và story flags cần cho MVP.
- JSON chỉ lưu kiểu dữ liệu cơ bản. Vector2, Resource hoặc Node được chuyển thành ID/số có kiểu trước khi serialize.
- Save có schema version, run ID, thời điểm lưu và content version.
- Settings tách khỏi run save.

Chi tiết field: [Data Structure / Database Design](DATA%20STRUCTURE%20AND%20DATABASE%20DESIGN.md); trình tự an toàn: [Save / Load Specification](SAVE%20LOAD%20SPECIFICATION.md).

## 6. Thứ tự xử lý gameplay

1. UI/Input tạo command có ID và payload.
2. Domain service tra definition và kiểm tra điều kiện.
3. Lệnh không hợp lệ trả reason ID; không đổi state.
4. Lệnh hợp lệ cập nhật tất cả field liên quan trong một bước logic.
5. Phát typed signal/domain event sau khi state đổi.
6. Objective/Narrative cập nhật cờ một lần.
7. UI nhận result/event và hiển thị phản hồi.
8. SaveService ghi checkpoint tại boundary đã quy định; không lưu giao dịch giữa chừng.

## 7. Lỗi, log và tương thích

- Lỗi nội dung có ID thiếu phải được báo trong log phát triển; không crash toàn run nếu có thể phục hồi.
- Lỗi save/load không được báo thành công giả, xóa file cũ hoặc reset run âm thầm.
- Số tiền là integer không âm; không dùng float cho giao dịch.
- ID tĩnh dùng snake_case ổn định; display text có thể thay đổi.
- Dùng project setting và API có trong bản Godot đã khóa; không dựa vào API từ Godot 3.

## 8. Các điểm phải xác nhận trước production

| Điểm | Baseline | Cổng xác nhận |
| :--- | :--- | :--- |
| Bản Godot cụ thể | 4.2+ | Nhóm chọn cùng editor/runtime/export templates |
| Project root | Chưa hợp lệ | Có file project.godot và mở được editor |
| Schema content Resource | .tres | Thử author, validate, load trong scene |
| Save replacement/backup | JSON + temp/backup | Thử lỗi ghi/đọc trên target |
| Build target | Desktop prototype | Chốt preset và chạy trên máy khác |
| Version control | .gitignore/.gitattributes áp dụng | Rà staged diff trước commit; không stage trong lượt này |

---

*Hết Technical Design Document.*
