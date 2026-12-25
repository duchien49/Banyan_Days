<<<<<<< HEAD
# DIALOGUE & QUEST ARCHITECTURE — Banyan Days
=======
# DIALOGUE & QUEST ARCHITECTURE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Mô hình authored content và runtime MVP; chưa có DialogueRunner production |
| Ngày cập nhật | 01/12/2026 |
| Canon | STORY.md, CHARACTER DOCUMENT.md, NPC DATABASE.md, STORY INTEGRATION DOCUMENT.md |

## 1. Scope

MVP cần một beat mở quầy và một tương tác với Thu sau dấu hiệu giao nhận; chỉ hai objective đầu của Story Integration đi vào slice. Objective còn lại là data/backlog tuyến dài hạn, không yêu cầu triển khai engine tổng quát.

## 2. Kiểu definition authored

Lưu definition bằng Godot Resource .tres; nội dung/ID có thể review trong Git. Không chạy GDScript tùy ý từ dialogue data.

### DialogueDefinition

- dialogue_id, npc_id, entry_conditions, start_node_id.
- nodes: node_id, speaker_key, text_key, next_node_id hoặc choice_ids.
- choices: choice_id, text_key, visible_conditions, enabled_conditions, state_commands, next_node_id.
- once_key hoặc replay policy khi node/choice chỉ được áp dụng một lần.

### ObjectiveDefinition

- objective_id, prerequisite_ids, display_key, steps.
- step_id, supported_event_type, filter IDs, target count nếu cần.
- completion rule, next objective IDs và once key.
- Mọi state condition/command lấy từ allowlist đã định nghĩa; không dùng tên method/script trong data.

## 3. Runtime components

- DialogueRunner nhận NPC/dialogue ID, lấy definition, đánh giá entry conditions và điều khiển node hiện tại.
- ObjectiveDialogueService là nơi duy nhất ghi objective state, clue state và story flags.
- DialoguePanel chỉ hiển thị node/choice và gửi SelectChoice.
- ContentRegistry tra definition theo ID và báo lỗi tham chiếu thiếu.
- RunState lưu cờ/tiến trình cần khôi phục; không lưu text/nội dung đã author.

## 4. Điều kiện và state commands

Conditions MVP có thể kiểm tra: active/completed objective, bool/enum story flag, clue state, location ID và event/action ID. Conditions là biểu thức AND đơn giản; chỉ thêm OR/nhánh phức tạp khi nội dung MVP yêu cầu.

State commands được giới hạn trong: set story flag, set clue state, activate/complete objective, mark dialogue once, emit presentation event. Mỗi command validate miền giá trị trước khi áp dụng. Choice chỉ ghi sau khi service xác nhận hợp lệ; mở/đóng dialogue không ghi cờ.

Consent lưu theo nguồn và mục đích cụ thể. story.thu_evidence_consent trong MVP chỉ cấp phép dùng chứng từ được nêu trong beat; không mở rộng thành đồng ý công khai tên/dữ liệu khác.

## 5. Event integration

Objective service nhận các domain event đã có trong Game System như activity_resolved, order_resolved, objective_changed, story_flag_changed và location_changed. Event chỉ tiến objective nếu filter ID/điều kiện authored khớp. Mỗi event/action có ID để không đếm hai lần khi retry/load.

Dialogues không tự sinh canon hoặc suy luận bằng chứng. Content phải rõ ai biết điều gì; ranh giới thông tin nằm trong NPC Database/Story.

## 6. ID MVP

| ID | Phạm vi |
| :--- | :--- |
| obj_story_open_stall | MUST HAVE; run mới tới quầy, chuẩn bị và hoàn tất đơn đầu |
| obj_story_record_delivery_time | MUST HAVE; kết ca, ghi nhận sai lệch và nhận objective kế |
| dlg_thu_intro | Dialogue entry của Thu |
| dlg_thu_delivery_mismatch | Beat sai lệch phiếu/thời gian |
| dlg_thu_evidence_consent | Lựa chọn xin phép dùng chứng từ |
| clue.delivery_receipt_mismatch | unknown → discovered; understood chỉ khi nội dung authored cho phép |
| story.thu_evidence_consent | Bool, chỉ set sau choice xác nhận |

Các ID compare route pattern, Bình, Lâm, Hạnh và pilot thuộc tuyến dài hạn; chưa cần runtime feature/art trong MVP đầu.

## 7. Load, replay và hỏng content

- Load definition theo ID, không lưu resource path trong save.
- Dialogue có thể mở lại theo replay policy nhưng không phát state command đã dùng.
- Tham chiếu thiếu: ghi lỗi phát triển, đóng panel an toàn, không đặt cờ hoàn tất.
- Thoát giữa dialogue: giữ nguyên state trước choice chưa xác nhận.
- Thứ tự node/choice ổn định; ID node không tái sử dụng cho nghĩa khác sau khi đã phát hành save.

---

*Hết Dialogue & Quest Architecture.*
