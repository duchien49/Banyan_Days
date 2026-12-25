<<<<<<< HEAD
# DATA STRUCTURE / DATABASE DESIGN — Banyan Days
=======
# DATA STRUCTURE / DATABASE DESIGN — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Schema MVP đề xuất; chưa có Resource/data files production |
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | Content definitions, RunState, giao dịch, narrative state và kiểm tra dữ liệu |

## 1. Quyết định lưu dữ liệu

MVP chạy offline một người chơi và không cần relational database hay database server.

- Nội dung authored tĩnh: custom Godot Resource, lưu thành .tres theo từng definition hoặc nhóm nhỏ.
- Tiến trình người chơi: mô hình RunState trong bộ nhớ; serialize thành JSON tại user://.
- Settings: ConfigFile riêng, không nằm trong run save.
- Không serialize Node tree, Resource mutable hoặc object tùy ý vào save.
- Dùng ID ổn định làm khóa; display name/text có thể đổi hoặc dịch độc lập.

## 2. Dữ liệu tĩnh

| Definition | Trường tối thiểu | Ví dụ ID / quy tắc |
| :--- | :--- | :--- |
| IngredientDefinition | ingredient_id, display_key, unit_cost, icon_id | ingredient_*; giá là integer không âm |
| RecipeDefinition | recipe_id, ingredient_costs, time_cost, response_key | recipe_*; cost map theo ingredient_id |
| OrderDefinition | order_id, acceptable_recipe_ids, sale_price, response_key | order_*; mỗi order resolve tối đa một lần |
| ActivityDefinition | activity_id, time_cost, preconditions, result_rule_id | Chỉ dùng cho hành động có time cost trong Game System |
| ObjectiveDefinition | objective_id, prerequisites, completion_conditions, display_key | status runtime: locked/available/active/complete |
| DialogueDefinition | dialogue_id, entry_conditions, nodes, choice IDs, permitted state events | Nội dung authored; không chạy script tùy ý từ save |
| LocationDefinition | location_id, scene_id, display_key, exit/interaction IDs | MVP: loc_home_base, loc_drink_stall, loc_community_corner |

Resource chứa cấu hình thiết kế; không chứa lựa chọn hoặc tiến trình cá nhân. Content Registry nạp theo ID và phát hiện ID trùng/tham chiếu thiếu khi khởi tạo development build.

## 3. Runtime state

### RunState

RunState gồm các phân vùng sau; chỉ trường đã ảnh hưởng gameplay hoặc nội dung được lưu:

| Phân vùng | Field baseline |
| :--- | :--- |
| metadata | schema_version, run_id, saved_at, content_version |
| game_time | day_index, minutes_since_day_start |
| world | current_location_id, unlocked_location_ids |
| economy | wallet_balance, transaction_log |
| venture | venture_id, stage, unlocked_recipe_ids, stock, current_shift_id, current_shift_orders, completed_milestones, shift_summary |
| objectives | objective states keyed by objective_id |
| narrative | clue states, typed story flags, dialogue once/read markers needed by MVP |

### VentureState

- stock: ingredient_id → non-negative integer quantity.
- current_shift_orders: ordered list of order_id + status; status is open/resolved/missed.
- completed_milestones: stable IDs preventing duplicate progression.
- shift_summary: calculated presentation snapshot; totals must reconcile with transactions and resolved orders.
- Không tạo personal inventory nếu MVP chỉ cần tồn kho kinh doanh.

### ObjectiveState

Mỗi key trỏ tới objective_id; value giữ status, progress token/step IDs và applied event IDs nếu objective cần idempotency. Dữ liệu tĩnh prerequisite/goal không được chép vào save.

### NarrativeState

Clue state dùng enum/string rõ nghĩa như unknown/discovered/understood. Story flag dùng bool, int hoặc enum với miền giá trị xác định. MVP lưu tối thiểu clue.delivery_receipt_mismatch và story.thu_evidence_consent khi các beat tương ứng đã được xác nhận.

## 4. TransactionLog

Mỗi giao dịch là record bất biến:

| Field | Ý nghĩa |
| :--- | :--- |
| transaction_id | ID duy nhất trong run |
| action_id | ID lệnh gốc để chống áp dụng lặp |
| direction | credit hoặc debit |
| amount | Integer dương; hướng xác định bởi direction |
| balance_after | Số dư sau giao dịch |
| reason_id | ID nội dung/nguồn giao dịch |
| game_day, game_minute | Thời điểm trong game |

Số dư hiện tại là wallet_balance. Tổng kết ca tổng hợp từ giao dịch/order events, không cộng lại tiền vào wallet khi load hoặc mở summary.

## 5. Tham chiếu và toàn vẹn

- Mọi ID referenced phải tồn tại trong Content Registry hoặc thuộc namespace runtime đã định nghĩa.
- Khóa map/dictionary bằng ID, không dùng tên hiển thị làm khóa.
- Số tiền và quantity không âm; time_cost nằm trong miền đã cấu hình.
- Recipe tham chiếu nguyên liệu hợp lệ; Order chỉ tham chiếu recipe tồn tại.
- Objective/dialogue references kiểm tra ID và condition source.
- Dữ liệu lỗi ở definition bị báo khi chạy development; không tự tạo nội dung mặc định âm thầm.

## 6. Kiểu lưu theo định dạng

- .tres: Recipe, Ingredient, Order, Activity, Objective, Dialogue, Location definitions.
- JSON: plain dictionaries/arrays, strings, bools, integers, finite floats chỉ khi thật sự cần.
- ConfigFile: cài đặt người dùng.
- Không dùng CSV/SQLite cho MVP; chuyển sang định dạng khác chỉ khi quy trình authoring hoặc nhu cầu truy vấn chứng minh được lợi ích.

## 7. Ví dụ cấu trúc JSON khái niệm

    {
      "schema_version": 1,
      "run_id": "run_local_001",
      "saved_at": "ISO-8601 timestamp",
      "content_version": "mvp-baseline",
      "game_time": {
        "day_index": 1,
        "minutes_since_day_start": 0
      },
      "world": {
        "current_location_id": "loc_home_base",
        "unlocked_location_ids": ["loc_home_base", "loc_drink_stall"]
      },
      "economy": {
        "wallet_balance": 0,
        "transaction_log": []
      },
      "venture": {
        "venture_id": "venture_drink_stall",
        "stage": "not_started",
        "stock": {},
        "current_shift_orders": []
      },
      "objectives": {},
      "narrative": {
        "clue_states": {},
        "story_flags": {}
      }
    }

Đây là sơ đồ schema, không phải file save mặc định đã triển khai. Giá trị mở đầu thật lấy từ GDD/Game System balance data.

---

*Hết Data Structure / Database Design.*
