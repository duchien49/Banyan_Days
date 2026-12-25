<<<<<<< HEAD
# GODOT TRAINING & KNOWLEDGE PLAN — Banyan Days
=======
# GODOT TRAINING & KNOWLEDGE PLAN — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Kế hoạch học và thực hành theo MVP; chưa có project production để thực hành end-to-end |
| Ngày cập nhật | 01/12/2026 |
| Engine baseline | Godot 4.2 trở lên; nhóm phải chốt cùng một bản cụ thể trước khi tạo project production |
| Người học | Main Developer/Programmer; có thể dùng như checklist nhóm |

## 1. Mục tiêu học tập

Kết thúc kế hoạch, người học có thể mở một project Godot 2D, tổ chức scene/script, viết GDScript có kiểu dữ liệu, xử lý input và tương tác, tách UI khỏi luật gameplay, nạp nội dung tĩnh, quản lý dialogue/objective, lưu/tải run an toàn và xuất một build desktop thử nghiệm.

Mỗi chặng tạo ra một sản phẩm kiểm tra được. Chỉ chuyển sang chặng tiếp khi sản phẩm chạy trong project và người học có thể giải thích luồng dữ liệu của chính phần mình làm.

## 2. Cách học

- Học theo thứ tự dưới đây, nhưng nhịp có thể điều chỉnh theo thời gian của nhóm.
- Với mỗi chủ đề: đọc tài liệu chính thức → làm ví dụ nhỏ → áp dụng lại trong lát cắt MVP → ghi lỗi/câu hỏi vào log học tập.
- Dùng project sandbox riêng khi thử API; không đưa thử nghiệm chưa hiểu vào project game.
- Tạo checkpoint Git sau mỗi phần hoàn tất theo [Version Control Guide](VERSION%20CONTROL%20GUIDE.md).
- Không học để triển khai hệ thống ngoài MVP như ngân hàng, công ty/nhân sự, kỹ năng, stress, sức khỏe, achievement, cloud, multiplayer hoặc minigame.

## 3. Lộ trình học và thực hành

<<<<<<< HEAD
| Chặng | Chủ đề | Thực hành Banyan Days | Sản phẩm đạt |
=======
| Chặng | Chủ đề | Thực hành Start Again | Sản phẩm đạt |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| :--- | :--- | :--- | :--- |
| 0. Môi trường | Editor, project, filesystem, run/debug, Git | Mở prototype art hiện có; xác nhận phiên bản engine; làm project sandbox | Project mở được; log ghi phiên bản và lỗi |
| 1. Scene, Node, GDScript | Node tree, scene reusable, script, biến/hàm, kiểu dữ liệu, `@export`, `@onready` | Dựng Player scene, quầy và Hub scene bằng node đơn giản | Scene tách được; người học giải thích root/child và lifecycle |
| 2. Input và tương tác | InputMap, CharacterBody2D, collision, Area2D, signals | Di chuyển Minh và tương tác với quầy/NPC theo Input & Interaction Specification | Một target hợp lệ được chọn; ngoài vùng thì không tương tác |
| 3. State và domain logic | class/Resource cơ bản, command-result, validate → apply → signal | Mua tồn kho và xử lý một order xác định | Không trừ tiền/nguyên liệu một phần; cùng action không áp dụng lặp |
| 4. UI và signals | Control tree, focus, scene UI, signal kết nối | HUD, order panel, dialogue choice và shift summary | UI đọc state, gửi command; không tự sửa RunState |
| 5. Dữ liệu authored | Custom Resource, ID ổn định, catalog validation | Recipe, ingredient, order, objective và dialogue definitions | Dữ liệu tĩnh đổi được mà không sửa luật UI |
| 6. Narrative state | Điều kiện, lựa chọn, cờ typed, objective progress, idempotency | Beat Thu: xem sai lệch, xin phép, ghi consent/clue đúng lúc | Thoại mở lại không ghi cờ hoặc tiến độ lặp |
| 7. Save/Load | JSON/ConfigFile, `user://`, validate, backup, migration | Save sau kết ca; đóng/mở lại và Continue | Run hợp lệ khôi phục; file hỏng không bị ghi đè |
| 8. Build/Export | Export preset, template, debug/release, smoke-check | Xuất Windows desktop build của vertical slice | Người khác mở build và hoàn tất luồng MVP |

## 4. Cổng hoàn thành mỗi chặng

1. Có artefact chạy được hoặc dữ liệu mẫu đúng phạm vi.
2. Người học mô tả được: input nào đi vào, node/service nào sở hữu luật, state nào đổi và UI nhận kết quả ra sao.
3. Có một trường hợp lỗi/không đủ điều kiện được xử lý.
4. Có commit nhỏ sau khi xem lại diff; không commit cache, build hoặc save cục bộ.

## 5. Tài liệu học chính thức

- [Getting started: Nodes and Scenes](https://docs.godotengine.org/en/stable/getting_started/step_by_step/nodes_and_scenes.html)
- [GDScript](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/index.html) và [GDScript style guide](https://docs.godotengine.org/en/stable/tutorials/scripting/gdscript/gdscript_styleguide.html)
- [Signals](https://docs.godotengine.org/en/stable/getting_started/step_by_step/signals.html) và [Autoloads](https://docs.godotengine.org/en/stable/tutorials/scripting/singletons_autoload.html)
- [Resources](https://docs.godotengine.org/en/stable/tutorials/scripting/resources.html)
- [Input handling](https://docs.godotengine.org/en/stable/tutorials/inputs/index.html) and [InputMap](https://docs.godotengine.org/en/stable/classes/class_inputmap.html)
- [Saving games](https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html)
- [Exporting projects](https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html)

Tài liệu tiếng Anh trên có thể đổi theo phiên bản Godot; ưu tiên trang tương ứng với bản engine nhóm đã khóa.

## 6. Trạng thái và rào chắn hiện tại

- Tài liệu cũ GODOT KNOWLEDGE chứa ví dụ từ một concept rộng hơn MVP; nội dung API/cơ chế cũ không phải implementation spec.
- Workspace chưa có file project.godot ở root: hiện có một thư mục mang tên project.godot với temp.gd rỗng.
- Prototype art nằm riêng tại Art & Assets/Prototype/GodotArtStyle; có thể dùng làm bài đọc scene/draw/input, nhưng chưa được xác nhận là project sản xuất.
- Trước khi học các chặng 1–8 trên project game, cần có Godot editor 4.2+, thống nhất bản cụ thể và khởi tạo project root đúng chuẩn.

---

*Hết Godot Training & Knowledge Plan.*
