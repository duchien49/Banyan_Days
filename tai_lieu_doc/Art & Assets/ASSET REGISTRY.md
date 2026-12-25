<<<<<<< HEAD
# ASSET REGISTRY / MANIFEST — Banyan Days
=======
# ASSET REGISTRY / MANIFEST — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
<<<<<<< HEAD
| Trạng thái | Registry MVP đã khởi tạo; thư viện tham chiếu ở trạng thái Review |
=======
| Trạng thái | Registry MVP đã khởi tạo; production assets chưa có |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Ngày cập nhật | 01/12/2026 |
| Quy tắc tên | sa_[nhóm]_[id]_[biến thể]_[trạng thái].ext |
| Cập nhật cùng | Art Vision, Scope, Character/NPC, Location/Level, Tech Art |

## 1. Trạng thái hiện tại

<<<<<<< HEAD
Thư viện hiện nằm trong StartAgain_Assets. Bản gốc được lưu ở 00_Source_References, chân dung và biểu cảm ở 01_Character_Portraits và 02_Character_Expressions, tư thế ở 03_Character_Sprites. Danh sách xuất và nguồn được ghi trong manifest từng nhân vật. Các bảng animation là tham chiếu, chưa phải sprite sheet runtime có frame và pivot được xác nhận.

Nguyên mẫu Godot trong Prototype/GodotArtStyle vẽ bố cục bằng GDScript và đã chạy headless với Godot 4.5.1. Kết quả này không xác nhận chất lượng hình ảnh hoặc việc tích hợp thư viện sprite.

## 2. Registry MVP

| Asset ID | Tên/đầu ra | Nhóm | Ưu tiên | Vị trí hoặc đích | Trạng thái |
| :--- | :--- | :--- | :--- | :--- | :--- |
| ART-PROT-001 | Scene kiểm tra Camera A và pixel scale | Prototype | MUST | Prototype/GodotArtStyle | Review — import và chạy headless thành công |
| ART-STYLE-001 | Master pixel language sheet & Camera A sample | Style / Environment | MUST | Chưa có bộ runtime xác nhận | Planned |
| CHR-MINH-001 | Chân dung và biểu cảm Minh | Character | MUST | StartAgain_Assets/01_Character_Portraits/Minh | Review — có manifest và ảnh tham chiếu |
| CHR-THU-001 | Chân dung và tư thế Thu | Character | MUST | StartAgain_Assets/01_Character_Portraits/Thu | Review — chưa tích hợp runtime |
| CHR-CUST-001 | Khách quen và khách vãng lai | Character | MUST | StartAgain_Assets/01_Character_Portraits | Review — có manifest cho hai mẫu |
| ANM-MINH-001 | Idle/walk/interact của Minh | Animation | MUST | StartAgain_Assets/03_Character_Sprites/Minh | Review — có bảng tham chiếu, chưa có sheet runtime hoàn chỉnh |
| ANM-THU-001 | Idle/talk của Thu | Animation | MUST | StartAgain_Assets/03_Character_Sprites/Thu | Review — tư thế tham chiếu, chưa xác nhận frame |
| ENV-TILE-001 | Bộ tile nền/lối đi tối thiểu | Environment | MUST | Chưa có | Planned |
| ENV-STALL-001 | Quầy đồ uống | Environment | MUST | Chưa có | Planned |
| ENV-HOME-001 | Landmark điểm bắt đầu | Environment | MUST | Chưa có | Planned |
| ENV-COMMUNITY-001 | Góc gặp cộng đồng | Environment | MUST | Chưa có | Planned |
| ENV-PROP-001 | Props nguyên liệu/thùng nhận hàng | Environment | MUST | Chưa có bộ runtime xác nhận | Planned |
| ENV-CLUE-001 | Phiếu giao nhận tương tác | Environment/Narrative | MUST | Chưa có | Planned |
| UI-HUD-001 | HUD objective/trạng thái ca | UI | MUST | Chưa có | Planned |
| UI-ORDER-001 | Panel order/recipe | UI | MUST | Chưa có | Planned |
| UI-DIALOGUE-001 | Dialogue/choice panel | UI | MUST | Chưa có | Planned |
| UI-SUMMARY-001 | Shift summary | UI | MUST | Chưa có | Planned |
| UI-MENU-001 | Main/pause/save status | UI | MUST | Chưa có | Planned |
| UI-ICON-001 | Icon tương tác/trạng thái | UI | SHOULD | Chưa có | Planned |
| VFX-001 | VFX độc lập | VFX | Không sản xuất MVP | Chưa có bộ runtime xác nhận | Deferred |
| CHR-HANH-001 | Cô Hạnh | Character | SHOULD/ngoài MVP bắt buộc | StartAgain_Assets/01_Character_Portraits/Hanh | Review — tham chiếu |
| CHR-BINH-001 | Bình | Character | OUT OF SCOPE slice đầu | StartAgain_Assets/01_Character_Portraits/Binh | Review — tham chiếu |
| CHR-LAM-001 | Lâm | Character | OUT OF SCOPE slice đầu | StartAgain_Assets/01_Character_Portraits/Lam | Review — tham chiếu |

Các ID giữ nguyên để các tài liệu khác tiếp tục đối chiếu được. Trạng thái Review không có nghĩa asset đã được duyệt để đưa vào build.
=======
Đợt 01 (style board & Camera A sample) và Đợt 02–03 (asset nhân vật chính Minh) đã có bản pixel-exact ở trạng thái `Review` trong `assets/environment/style_test/` và `assets/characters/player/`. Các thư mục `assets/ui` và phần NPC/môi trường mở rộng (Đợt 04–09) vẫn đang ở trạng thái `Planned` (chỉ có `temp.txt`). Prototype Godot đi kèm tài liệu vẽ hình bằng GDScript; đây là công cụ kiểm tra bố cục, không được coi là art asset final.

## 2. Registry MVP

| Asset ID | Tên/đầu ra | Nhóm | Ưu tiên | Đích dự kiến | Trạng thái |
| :--- | :--- | :--- | :--- | :--- | :--- |
| ART-PROT-001 | Scene kiểm tra Camera A và pixel scale | Prototype | MUST | Art & Assets/Prototype/GodotArtStyle | Source prepared; runtime untested |
| ART-STYLE-001 | Master pixel language sheet & Camera A 480×270 sample (Đợt 01) | Style / Environment | MUST | assets/environment/style_test | Review (pending Godot runtime test) |
| CHR-MINH-001 | Minh concept turnaround, 48×48 portrait, 8 expressions (Đợt 02) | Character | MUST | assets/characters/player | Review (pending Godot runtime test) |
| CHR-THU-001 | Thu world sprite, idle/talking (Đợt 04) | Character | MUST | assets/characters/npc | Planned |
| CHR-CUST-001 | Archetype khách dùng lại (Đợt 04) | Character | MUST | assets/characters/npc | Planned |
| ANM-MINH-001 | Minh 16×24 idle/walk/interact (+ run/talk/hit-react mở rộng) (Đợt 03) | Animation | MUST | assets/characters/player/spritesheets | Review (pending Godot runtime test) |
| ANM-THU-001 | Thu idle/talk, không có lịch di chuyển (Đợt 04) | Animation | MUST | assets/characters/npc | Planned |
| ENV-TILE-001 | Bộ tile nền/lối đi tối thiểu (Đợt 08) | Environment | MUST | assets/environment | Planned |
| ENV-STALL-001 | Quầy đồ uống: mặt quầy/canopy/điểm tương tác (Đợt 05) | Environment | MUST | assets/environment | Planned |
| ENV-HOME-001 | Landmark điểm bắt đầu (Đợt 05) | Environment | MUST | assets/environment | Planned |
| ENV-COMMUNITY-001 | Góc gặp cộng đồng và ghế/băng (Đợt 06) | Environment | MUST | assets/environment | Planned |
| ENV-PROP-001 | Props nguyên liệu/thùng nhận hàng (Đợt 06) | Environment | MUST | assets/environment | Planned |
| ENV-CLUE-001 | Phiếu giao nhận tương tác (Đợt 06) | Environment/Narrative | MUST | assets/environment | Planned |
| UI-HUD-001 | HUD objective/trạng thái ca (Đợt 09) | UI | MUST | assets/ui | Planned |
| UI-ORDER-001 | Panel order/recipe (Đợt 09) | UI | MUST | assets/ui | Planned |
| UI-DIALOGUE-001 | Dialogue/choice panel (Đợt 09) | UI | MUST | assets/ui | Planned |
| UI-SUMMARY-001 | Shift summary (Đợt 09) | UI | MUST | assets/ui | Planned |
| UI-MENU-001 | Main/pause/save status (Đợt 09) | UI | MUST | assets/ui | Planned |
| UI-ICON-001 | Icon set tương tác/trạng thái (Đợt 09) | UI | SHOULD | assets/ui | Planned |
| VFX-001 | VFX độc lập | VFX | Không sản xuất MVP | — | Deferred; UI feedback đủ |
| CHR-HANH-001 | Cô Hạnh | Character | SHOULD/ngoài MVP bắt buộc | assets/characters | Backlog |
| CHR-BINH-001 | Bình | Character | OUT OF SCOPE slice đầu | assets/characters | Backlog |
| CHR-LAM-001 | Lâm | Character | OUT OF SCOPE slice đầu | assets/characters | Backlog |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## 3. Quy tắc trạng thái

- Planned: có yêu cầu, chưa bắt đầu.
- WIP: đang sản xuất, có owner và phiên bản nguồn.
- Review: đủ file, chờ art/in-game QA.
- Approved: đạt checklist, tích hợp được và có reviewer.
- Rework: có lỗi hoặc lệch brief; ghi lý do và phiên bản cần sửa.
- Deferred/Out of scope: không tính vào MVP và không được đưa vào build thay placeholder.

Mỗi lần cập nhật một dòng, điền thêm owner, source file, export file, dependency, reviewer, ngày và acceptance note. Không tự đổi ID khi đổi tên hiển thị.

## 4. Bằng chứng bàn giao

Asset Approved cần có nguồn chỉnh sửa, export, ảnh/screenshot trong scene, thông tin palette/frame/anchor cần thiết và checklist hoàn tất. Asset placeholder, ảnh ref hoặc hình prototype không có trạng thái Approved.

---

*Hết Asset Registry.*
