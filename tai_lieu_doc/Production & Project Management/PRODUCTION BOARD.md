<<<<<<< HEAD
# PRODUCTION BOARD — Banyan Days
=======
# PRODUCTION BOARD — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin bảng

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái dự án | Tiền sản xuất; tài liệu MVP đã có, implementation game chưa bắt đầu |
| Nguồn scope | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [Feature Specification](../Game%20Vision%20%26%20Game%20Design/FEATURE%20SPECIFICATION.md) |
| Lịch | Chưa có ngày cam kết; dùng thứ tự milestone đến khi capacity được xác nhận |
| Nhân sự/ngân sách | Chưa có roster, giờ khả dụng hoặc ngân sách được ghi nhận |

> **Cách đọc:** DONE ở các nhóm tài liệu nghĩa là đã có bản nội dung trong workspace, không đồng nghĩa đã được toàn nhóm review/ký duyệt. TBD nghĩa là chưa có dữ liệu xác nhận, không phải 0 người hay 0 giờ.

## 1. Tình hình quan sát được

- Các tài liệu nền của Game Vision & Game Design, Narrative & Worldbuilding, Art & Assets và Technical & Programming đã được sắp theo nhóm.
- Production Board/Roadmap/Capacity/Risk/Decision/Meeting/Training/Budget/Change Control được thiết lập; QA, Release & Marketing có plan/checklist/template nhưng chưa có kết quả test.
- Chưa có mã gameplay production, scene production hoặc data Resource trong thư mục assets/data/scenes/scripts; các thư mục đó hiện có placeholder rỗng.
- Root có thư mục tên project.godot chứa temp.gd rỗng, chưa có file cấu hình project.godot hợp lệ. Cần xử lý xung đột tên trước khi tạo project production; không tự xóa/ghi đè thư mục này.
<<<<<<< HEAD
- Nguyên mẫu art tại Art & Assets/Prototype/GodotArtStyle đã import và chạy headless bằng Godot 4.5.1. Sprite tham chiếu chưa được tích hợp vào scene.
- Kiểm tra trạng thái và nhánh Git tại thời điểm làm việc. .gitignore và .gitattributes đã có trong repo.
=======
- Prototype art có project.godot, Main.tscn và Main.gd riêng trong Art & Assets/Prototype/GodotArtStyle; báo cáo ghi rõ chưa chạy runtime test.
- Repo đang ở main với thay đổi di chuyển/tạo tài liệu chưa commit. .gitignore và .gitattributes đã có; chưa có commit baseline cho các thay đổi này.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
- Tài liệu concept cũ nêu 12 nghề và nhiều hệ thống; scope MVP hiện hành chỉ yêu cầu một venture quầy đồ uống, hai công thức, ba đơn, một beat Thu, save/load và build desktop thử nghiệm.

## 2. Board công việc

| ID | Công việc / kết quả | Ưu tiên | Trạng thái | Phụ thuộc / điều kiện vào | Owner | Ước lượng / đích |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| PM-01 | Xác nhận project lead, owner theo vai trò, capacity và lịch bắt đầu | P0 | OPEN — cần nhóm xác nhận | Kickoff | TBD | TBD |
| PM-02 | Chốt xử lý thư mục root project.godot và tạo project production hợp lệ | P0 | BLOCKED — chưa có quyết định xử lý tên thư mục | PM-01; maintainer repo | TBD | TBD |
| PM-03 | Khóa phiên bản Godot 4.x cụ thể và xác nhận editor/export template | P0 | NOT STARTED | PM-02 | TBD | TBD |
| PM-04 | Review/đóng dấu baseline tài liệu MVP; ghi bất đồng thành Decision/Change Request | P0 | READY FOR REVIEW | PM-01; nhóm tài liệu 1–4 đã có | TBD | TBD |
| PM-05 | Tạo branch/commit baseline và thống nhất review flow | P0 | OPEN — repo có thay đổi chưa commit | PM-01; review diff | TBD | TBD |
| ENG-01 | App shell, main menu, RunSession và scene chuyển màn | P1 | NOT STARTED | PM-02, PM-03, PM-05 | TBD | TBD |
| ENG-02 | Hub, player movement, collision và interaction prompt | P1 | NOT STARTED | ENG-01; Scene & Node Structure | TBD | TBD |
| GAME-01 | Venture prep, hai recipe, stock và giao dịch | P1 | NOT STARTED | ENG-01; ENG-02; authored data | TBD | TBD |
| GAME-02 | Ba order, resolver xác định và shift summary | P1 | NOT STARTED | GAME-01 | TBD | TBD |
| NAR-01 | Objective, beat Thu, consent/clue và objective kế tiếp | P1 | NOT STARTED | GAME-02; narrative definitions | TBD | TBD |
| ENG-03 | Save/Load, Continue, backup và dữ liệu Settings | P1 | NOT STARTED | RunState ổn định; NAR-01/GAME-02 | TBD | TBD |
| ART-01 | Tích hợp asset MVP theo Camera A, palette và acceptance checklist | P1 | NOT STARTED | PM-03; art runtime prototype check | TBD | TBD |
| QA-00 | QA Test Plan, 24 case/checklist, bug tracker và release gates | P1 | DONE — tài liệu tạo xong; execution chưa bắt đầu | MVP Scope; project/build chưa sẵn sàng | TBD | — |
| QA-01 | Chạy luồng New Game → ca → Thu → save/load; triage bug và playtest | P1 | NOT STARTED — mọi case NOT RUN | ENG-01…03, GAME-01…02, NAR-01, ART-01 | TBD | TBD |
| REL-01 | Xác nhận target OS/architecture và khóa build matrix cho prototype | P0 | OPEN — platform phát hành chưa chọn | PM-02/03; Project Owner | TBD | TBD |
| REL-02 | Export desktop candidate, smoke-check và build record | P1 | NOT STARTED | QA-01; REL-01; exact engine version | TBD | TBD |
| MKT-01 | Chốt store page/public marketing sau platform và release decision | P3 | DEFERRED — chưa có public launch/platform | REL-01; candidate; budget/owner duyệt | TBD | Không lên lịch |
| OPS-01 | Chốt support/patch/post-launch nếu có public release | P3 | DEFERRED — không có cam kết post-launch | Project Owner phê duyệt launch | TBD | Không lên lịch |
| PM-06 | Đánh giá VFX riêng | P3 | DEFERRED — không cần cho MVP hiện tại | Chỉ mở qua Change Request nếu feedback chứng minh cần | TBD | Không lên lịch |

## 3. Trạng thái tài liệu theo nhóm

| Nhóm | Trạng thái thực tế | Ghi chú tiếp theo |
| :--- | :--- | :--- |
| 1. Game Vision & Game Design | DONE — baseline tài liệu | Kiểm tra mâu thuẫn khi có thay đổi; Admin Use Case đã loại khỏi MVP. |
| 2. Narrative & Worldbuilding | DONE — baseline tài liệu | Chỉ triển khai beat MVP; tuyến dài hạn chưa phải backlog code. |
| 3. Art & Assets | DONE — hướng dẫn/registry/checklist; prototype runtime pending | Chưa coi asset production là hoàn tất trước khi có kiểm tra trong engine. VFX hoãn. |
| 4. Technical & Programming | DONE — đặc tả và Git hygiene | Chưa có production project/code; cần giải PM-02. |
| 5. Production & Project Management | DONE — khung board/roadmap/capacity/risk/decision/action/training/budget/scope control đã tạo | Cần nhóm điền owner, capacity, ngày bắt đầu, budget và phê duyệt; chưa có lịch cam kết. |
| 6. QA, Release & Marketing | DONE — kế hoạch/case/checklist/template đã tạo; thực thi chưa bắt đầu | Chờ build để chạy test/playtest; platform/store/public marketing/post-launch còn deferred hoặc TBD. |

## 4. Quy tắc cập nhật board

- Mỗi dòng có một owner chịu trách nhiệm và một kết quả kiểm tra được; không ghi người chưa xác nhận.
- Cập nhật trạng thái sau mỗi buổi sync hoặc khi có blocker/dependency mới.
- Chỉ đặt ngày sau khi có effort, capacity và thứ tự phụ thuộc; không điền ngày dự đoán như cam kết.
- Blocker phải có việc gỡ, người cần quyết định và điều kiện mở lại.
- Tăng scope qua [Change Request / Scope Control](CHANGE%20REQUEST%20SCOPE%20CONTROL.md), không thêm trực tiếp vào board.
- Ghi quyết định tại [Decision Log](DECISION%20LOG.md) và action có chủ tại [Meeting Notes / Action Items](MEETING%20NOTES%20ACTION%20ITEMS.md).
- QA execution chỉ chuyển sang IN PROGRESS khi build/revision và môi trường test được ghi; template không được tính là kết quả PASS.

---

*Hết Production Board — snapshot ngày 02/12/2026.*
