# ASSET REGISTRY / MANIFEST — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Registry MVP đã khởi tạo; thư viện tham chiếu ở trạng thái Review |
| Ngày cập nhật | 01/12/2026 |
| Quy tắc tên | sa_[nhóm]_[id]_[biến thể]_[trạng thái].ext |
| Cập nhật cùng | Art Vision, Scope, Character/NPC, Location/Level, Tech Art |

## 1. Trạng thái hiện tại

Thư viện hiện nằm trong StartAgain_Assets. Bản gốc được lưu ở 00_Source_References, chân dung và biểu cảm ở 01_Character_Portraits và 02_Character_Expressions, tư thế ở 03_Character_Sprites. Danh sách xuất và nguồn được ghi trong manifest từng nhân vật. Các bảng animation là tham chiếu, chưa phải sprite sheet runtime có frame và pivot được xác nhận.

Nguyên mẫu Godot trong Prototype/GodotArtStyle vẽ bố cục bằng GDScript và đã chạy headless với Godot 4.5.1. Kết quả này không xác nhận chất lượng hình ảnh hoặc việc tích hợp thư viện sprite.

## Runtime MVP — cập nhật 24/12/2026

| ID | Đầu ra | Trạng thái |
|---|---|---|
| CHR-MINH-001 / ANM-MINH-001 | Sprite Minh idle, walk, interact tại assets/characters/spritesheets | Review — sprite nguyên bản cho bản thử nghiệm, đã import và chạy |
| CHR-THU-001 / ANM-THU-001 | Sprite Thu idle, talk tại assets/characters/spritesheets | Review — đã tích hợp, cần duyệt mỹ thuật |
| ENV-TILE-001 / ENV-STALL-001 / ENV-HOME-001 / ENV-COMMUNITY-001 | Cảnh chợ vẽ bằng GDScript trong market_world.gd | Review — cảnh thử nghiệm, chưa phải bộ tile production |
| UI-HUD-001 / UI-ORDER-001 / UI-DIALOGUE-001 / UI-SUMMARY-001 / UI-MENU-001 | Giao diện trong main.gd | Review — đã render, cần playtest |

Bảng bên dưới ghi baseline thư viện và kế hoạch ban đầu. Các sprite mới được tạo từ tools/generate_pixel_assets.gd, không thay thế hay ghi đè ảnh tham chiếu. Xem nguồn và cấu trúc frame tại assets/characters/spritesheets/README.md.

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
