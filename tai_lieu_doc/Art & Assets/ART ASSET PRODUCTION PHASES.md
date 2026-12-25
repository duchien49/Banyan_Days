<<<<<<< HEAD
# Banyan Days — ART ASSET PRODUCTION PHASES

## Mục đích

Chia toàn bộ tài nguyên hình ảnh của dự án **Banyan Days** thành **09 đợt sản xuất** có đầu ra, thư mục lưu trữ, ràng buộc kỹ thuật và cổng kiểm duyệt riêng. Các đường dẫn dưới đây thuộc kế hoạch ban đầu. Nguồn chuẩn từng nhân vật hiện nằm trong StartAgain_Assets/00_Source_References và được ghi trong source_reference_manifest.json.
=======
# START AGAIN — ART ASSET PRODUCTION PHASES

## Mục đích

Chia toàn bộ tài nguyên hình ảnh của dự án **Start Again** thành **09 đợt sản xuất** có đầu ra, thư mục lưu trữ, ràng buộc kỹ thuật và cổng kiểm duyệt riêng. Ba ảnh tham chiếu do người dùng cung cấp được dùng làm định hướng thị giác chính thức:
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

- `assets/environment/concept/sa_master_style_reference.jpg`: định hướng phong cách tổng thể & bối cảnh cộng đồng quê Việt Nam hiện đại.
- `assets/environment/concept/sa_concept_props_sprites_reference.jpg`: định hướng bố cục concept, props, cây cối và sprite 4 hướng.
- `assets/characters/player/concept/minh_master_design.png`: chuẩn thiết kế nhân vật chính Minh chính thức.

Nội dung chữ hoặc vật thể xuất hiện trong ảnh tham chiếu không tự động trở thành yêu cầu gameplay nếu chưa có trong Game System / MVP Scope.

---

## Quy tắc kiểm soát pixel xuyên suốt (theo Art Vision v1.0)

- **Pixel grid rõ ràng:** Canvas gameplay `480×270` (cửa sổ `960×540`, integer scale `2×`); grid môi trường bội số `16 px`; khung nhân vật `16×24 px`, foot anchor `(8, 23)`.
- **Hạn chế gradient và chi tiết giả pixel:** Dùng cụm màu (pixel cluster) 2–4 sắc độ có chủ đích; không anti-aliasing, không blur, không gradient mềm, không noise tự động.
- **Silhouette gọn:** Đọc được hình dáng nhân vật, props và quầy ở kích thước `1×` (`480×270`) và khi kiểm tra bóng đen trên nền trung tính.
- **Nhất quán kích thước pixel:** Mọi runtime asset phải giữ cùng mật độ pixel `1×`; chỉ phóng nearest-neighbor theo bội nguyên cho bản preview/review; alpha nhị phân (`0` hoặc `255`) để tránh halo.
- **Camera A:** 2D cố định, góc 3/4 từ trên xuống, phối cảnh trực giao, **không isometric**.
- **Tách concept và runtime:** Lưu ảnh gốc, prompt/brief và metadata JSON riêng; không gộp contact sheet thành runtime asset.

---

## Lộ trình 09 đợt sản xuất

| Đợt | Nội dung | Ưu tiên | Thư mục đích dự kiến | Trạng thái hiện tại |
|---|---|---|---|---|
<<<<<<< HEAD
| **01** | Master Art Style & Environment | **Cao** | Dự kiến bộ môi trường | **Planned** — Camera A hiện có nguyên mẫu vẽ bằng mã |
| **02** | Main Character Design | **Cao** | StartAgain_Assets/01_Character_Portraits/Minh | **Review** — Có chân dung và bảng tham chiếu Minh |
| **03** | Main Character Sprite & Animation | **Cao** | StartAgain_Assets/03_Character_Sprites/Minh | **Review** — Có bảng tư thế tham chiếu, chưa có sheet runtime được xác nhận |
=======
| **01** | Master Art Style & Environment | **Cao** | `assets/environment/style_test/` & `concept/` & `metadata/` | **Review** — Đã tạo Style Board, Camera A sample (`480×270` / `2×` / grid) |
| **02** | Main Character Design | **Cao** | `assets/characters/player/concept/`, `portraits/`, `metadata/` | **Review** — Đã có `minh_master_design.png`, turnaround `16×24`, portrait `48×48`, 8 expressions `32×32` |
| **03** | Main Character Sprite & Animation | **Cao** | `assets/characters/player/spritesheets/` & `metadata/` | **Review** — Đã hoàn thiện 6 sheet `16×24` 4 hướng pixel-exact; chờ test Godot runtime |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| **04** | NPC Character Library | **Cao** | `assets/characters/npc/` | **Planned** — Chờ khóa Đợt 01–03 |
| **05** | Buildings & Interior | **Trung bình** | `assets/environment/buildings/` | **Planned** — Chờ khóa Đợt 01 |
| **06** | Props & Interactive Objects | **Cao** | `assets/environment/props/` | **Planned** — Chờ khóa Đợt 01 |
| **07** | Nature & Environment Details | **Trung bình** | `assets/environment/nature/` | **Planned** — Chờ khóa Đợt 01 |
| **08** | Tileset & Background | **Cao** | `assets/environment/tilesets/` & `backgrounds/` | **Planned** — Chờ tổng hợp từ Đợt 01, 05, 06, 07 |
| **09** | UI & Visual Feedback | **Trung bình** | `assets/ui/` | **Planned** — Dựa trên UI Visual Guide |

---

## Chi tiết từng đợt và cổng nghiệm thu

### Đợt 01 — Master Art Style & Environment (Ưu tiên: Cao)
- **Đầu ra chính:**
  - `assets/environment/concept/sa_master_style_reference.jpg` & `sa_concept_props_sprites_reference.jpg` (lưu nguyên bản tham chiếu).
  - `assets/environment/style_test/sa_style_pixel_language_sheet.png` (+ `_2x.png`): bảng khóa Color Palette v1.0, UI state colors, pixel clusters `16×16` (ngói, gỗ, lá, bê tông, đất, nước), đối chiếu Camera A vs Isometric cấm dùng, và chuẩn scale `16×16` vs `16×24`.
  - `assets/environment/style_test/sa_env_camera_a_sample.png` (+ `_2x.png`, `_grid.png`): mẫu scene Camera A `480×270` tích hợp `loc_home_base`, `loc_drink_stall`, `loc_market_lane`, `loc_community_corner`, Minh, Thu và Khách.
  - `assets/environment/metadata/phase_01_style_spec.json` & `phase_01_style_spec.prompt.md`.
- **Cổng hoàn thành:** Duyệt mật độ pixel, palette, Camera A trực giao và độ đọc `1×` / `2×` trước khi mở rộng Đợt 04–08.

### Đợt 02 — Main Character Design (Ưu tiên: Cao)
- **Đầu ra chính:**
  - `assets/characters/player/concept/minh_master_design.png` (bản gốc chuẩn chính thức do người dùng cung cấp, giữ nguyên vẹn).
  - `assets/characters/player/concept/minh_pixel_turnaround_16x24.png`: turnaround 4 hướng `1×`/`2×`, kiểm tra silhouette đen và bảng màu rời.
  - `assets/characters/player/portraits/minh_portrait.png` (`48×48` RGBA): chân dung hội thoại crisp 1:1.
  - `assets/characters/player/portraits/minh_expressions.png` (`128×64`, 8 ô `32×32`): neutral, happy, surprised, annoyed, focused, curious, tired, shocked.
- **Cổng hoàn thành:** Minh giữ cùng nhận diện tóc, áo sơ mi mở khuy/áo thun trong, quần tối, giày sáng, balo gọn qua mọi góc nhìn; silhouette đọc rõ ở `16×24`.

### Đợt 03 — Main Character Sprite & Animation (Ưu tiên: Cao)
- **Đầu ra chính (`16×24` mỗi frame, 4 hàng `up / down / left / right`, anchor `(8, 23)`):**
  - MVP bắt buộc: `minh_idle.png` (`64×96`, 4 frames, 4 fps, loop), `minh_walk.png` (`80×96`, 5 frames, 6 fps, loop), `minh_interact.png` (`48×96`, 3 frames, 6 fps, non-loop).
  - Mở rộng theo reference sheet (đánh dấu ngoài MVP baseline trong metadata): `minh_run.png` (`96×96`, 6 frames, 8 fps, loop), `minh_talk.png` (`48×96`, 3 frames, 4 fps, loop), `minh_hit_react.png` (`48×96`, 3 frames, 6 fps, non-loop).
  - Bản review non-runtime: `concept/minh_spritesheet_review_2x.png` + `metadata/minh_assets.json`.
<<<<<<< HEAD
- **Quyết định frame count (08/12/2026):** Thông số thiết kế cho sheet Minh: Idle `4 frame/hướng @ 4 fps`, Walk `5 frame/hướng @ 6 fps`, Interact `3 frame/hướng @ 6 fps`. Animation Guide và metadata được đồng bộ; asset vẫn chờ kiểm tra runtime Godot.
=======
- **Quyết định frame count (08/12/2026):** Đã chốt theo sheet Minh hiện có: Idle `4 frame/hướng @ 4 fps`, Walk `5 frame/hướng @ 6 fps`, Interact `3 frame/hướng @ 6 fps`. Animation Guide và metadata được đồng bộ; asset vẫn chờ kiểm tra runtime Godot.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
- **Cổng hoàn thành:** Không lệch chân/anchor, không halo alpha, chuyển hướng mượt, chạy test `Nearest` trên nền sáng/tối và trong Godot.

### Đợt 04 — NPC Character Library (Ưu tiên: Cao)
- **Đầu ra chính:**
  - `npc_thu` (MVP bắt buộc): turnaround `16×24`, `thu_idle.png`, `thu_talk.png`, và `thu_portrait.png` (nếu dialogue UI MVP dùng chân dung).
  - `npc_customer_regular` & `npc_customer_walk_in` (MVP bắt buộc): 1–2 mẫu sprite dùng lại, idle + phản hồi đơn hàng.
  - `npc_hanh` (SHOULD HAVE/cameo), `npc_binh` & `npc_lam` (backlog ngoài MVP đầu).
- **Cổng hoàn thành:** Đồng tỷ lệ `16×24` với Minh; phân biệt bằng silhouette/trang phục theo Character Design Guide & NPC Database; không tạo NPC ngoài scope MVP mặc định.

### Đợt 05 — Buildings & Interior (Ưu tiên: Trung bình)
- **Đầu ra chính:**
  - `ENV-STALL-001` (`loc_drink_stall`): mặt quầy làm việc, mái che sọc tách layer (canopy Y-sort), bảng menu, quầy phục vụ.
  - `ENV-HOME-001` (`loc_home_base`): mặt tiền/ngưỡng cửa điểm bắt đầu theo bội grid `16 px`.
  - Nội thất: chỉ làm các phần tối thiểu nếu scene MVP yêu cầu (không dựng toàn bộ nhà nhiều phòng ngoài scope).
- **Cổng hoàn thành:** Thống nhất Camera A (thấy mặt trên mái/quầy và mặt trước), tách canopy/mái để nhân vật đi phía sau đúng Y-sort.

### Đợt 06 — Props & Interactive Objects (Ưu tiên: Cao)
- **Đầu ra chính:**
  - `ENV-PROP-001`: thùng nhận nguyên liệu, ly/bình pha chế, bảng quầy, bàn/ghế điểm hẹn cộng đồng.
  - `ENV-CLUE-001`: phiếu giao nhận tương tác (phân biệt rõ với prop trang trí, không giấu kiểu pixel hunt).
  - Các props đời thường tham chiếu ảnh 1 & 2 (ghế nhựa/gỗ, chậu cây, sọt hàng, xe đẩy/xe đạp trang trí đúng bối cảnh quê hiện đại).
- **Cổng hoàn thành:** Mỗi prop có silhouette gọn, 1–3 cụm màu chính, rõ trạng thái bình thường vs khả dụng tương tác.

### Đợt 07 — Nature & Environment Details (Ưu tiên: Trung bình)
- **Đầu ra chính:**
  - Cây bóng mát (tách tán cây canopy + gốc cây cho Y-sort), cây chuối/cây ăn quả hiện đại Việt Nam, bụi hoa, cỏ ven tường, đá/gốc nhỏ.
- **Cổng hoàn thành:** Độ tương phản thấp hơn nhân vật/vật thể tương tác; không tạo cảm giác fantasy; không che khuất vùng click/tương tác.

### Đợt 08 — Tileset & Background (Ưu tiên: Cao)
- **Đầu ra chính:**
  - `ENV-TILE-001`: TileSet `16×16` mặt đất/cỏ (3+ biến thể tránh lặp lưới), đường lát gạch/bê tông, bó vỉa hè, tường rào thấp, mép góc/chuyển tiếp (autotile/terrain).
  - Background hậu cảnh xa (bầu trời, rặng cây xa, ruộng/mái nhà mờ ít tương phản) cho canvas `480×270`.
- **Cổng hoàn thành:** Ghép được toàn bộ hub MVP (`loc_home_base` → `loc_drink_stall` → `loc_community_corner`) không lỗi seam, không nhầm nền với vật thể đi xuyên/va chạm.

### Đợt 09 — UI & Visual Feedback (Ưu tiên: Trung bình)
- **Đầu ra chính:**
  - `UI-HUD-001` (objective/trạng thái ca), `UI-ORDER-001` (panel công thức/đơn), `UI-DIALOGUE-001` (hộp thoại/lựa chọn), `UI-SUMMARY-001` (tổng kết ca), `UI-MENU-001` (menu/pause/save), `UI-ICON-001` (icon tương tác/trạng thái).
- **Cổng hoàn thành:** Tuân thủ `UI VISUAL GUIDE.md` (`SA-PAPER`/`SA-INK`/`SA-TEAL`), chữ tiếng Việt đủ dấu rõ ở `480×270`, không dùng màu đơn lẻ làm tín hiệu trạng thái duy nhất.

---

## Phụ thuộc và thứ tự duyệt

1. **Đợt 01** khóa ngôn ngữ pixel, palette và Camera A trước khi sản xuất **Đợt 04–08**.
2. **Đợt 02** là chuẩn nhân vật cho **Đợt 03**; **Đợt 04** dùng lại cùng quy tắc `16×24` và mật độ pixel.
3. **Đợt 05, 06, 07** cung cấp module kiến trúc, props và thiên nhiên để lắp ghép thành **Đợt 08** (`Tileset & Background`).
4. **Đợt 09** bám sát luồng UI trong `UI VISUAL GUIDE.md` và `GAME SYSTEM.md`, kiểm tra trực tiếp trên nền scene của Đợt 01/08.
5. **Cổng tích hợp Godot:** Mọi asset chỉ chuyển từ `Review` sang `Approved` trong `ASSET REGISTRY.md` sau khi mở chạy thực tế bằng Godot 4.2+ (`Nearest`, integer scale `2×`, Y-sort, contrast check).
