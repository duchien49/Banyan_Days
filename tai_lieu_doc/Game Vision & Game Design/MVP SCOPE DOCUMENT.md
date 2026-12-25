<<<<<<< HEAD
# MVP SCOPE DOCUMENT — Banyan Days
=======
# MVP SCOPE DOCUMENT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | MVP Scope Document — Banyan Days |
=======
| Tên tài liệu | MVP Scope Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline phạm vi prototype/MVP |
| Ngày cập nhật | 01/12/2026 |
| Tài liệu định hướng | [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) |
| Game Core | [GAME CORE AND CORE EXPERIENCE.md](GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Thiết kế tổng thể | [GAME DESIGN DOCUMENT (GDD).md](GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Đặc tả hành vi | [ĐẶC TẢ USE CASE.md](ĐẶC%20TẢ%20USE%20CASE.md) |
| Chi tiết feature | [FEATURE SPECIFICATION.md](FEATURE%20SPECIFICATION.md) |
| Luật hệ thống | [GAME SYSTEM.md](GAME%20SYSTEM.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Tích hợp Story | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| NPC MVP | [NPC DATABASE.md](../Narrative%20%26%20Worldbuilding/NPC%20DATABASE.md) |
| Level MVP | [LOCATION LEVEL DESIGN DOCUMENT.md](../Narrative%20%26%20Worldbuilding/LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |

> **Cách hiểu phạm vi:** MVP là bản nhỏ nhất đủ hoàn chỉnh để kiểm chứng các giả thuyết gameplay quan trọng. Đây không phải cam kết về quy mô sản phẩm cuối, ngày phát hành, số lượng nhân sự hay thời lượng chơi. Ước lượng nguồn lực và lịch thực hiện thuộc Production Board/Roadmap.

---

## 1. Mục tiêu MVP

Tạo một bản game có thể chơi từ menu đến hết một ca kinh doanh, trong đó người chơi:

1. Hiểu nhân vật đang bắt đầu xây dựng điều gì.
2. Chuẩn bị nguồn hàng trong giới hạn vốn.
3. Thực hiện hoạt động khởi nghiệp và nhận phản hồi rõ.
4. Nhận ra kết quả của quyết định về tồn kho/công thức.
5. Quan tâm đến một tương tác cộng đồng và một câu hỏi có cơ sở trong thế giới hiện thực.
6. Biết mình có thể làm gì tiếp theo.

MVP kiểm chứng sự kết hợp giữa khởi nghiệp quy mô nhỏ, đời sống cộng đồng và khám phá câu chuyện. Các con số giá/chi phí chỉ dùng để tạo lựa chọn có ý nghĩa và phải được điều chỉnh bằng playtest.

## 2. Giả thuyết cần kiểm chứng

| ID | Giả thuyết | Cách quan sát |
| :--- | :--- | :--- |
| H1 | Người chơi hiểu mục tiêu gần và lý do nhân vật bắt đầu hành trình. | Người chơi tự diễn đạt mục tiêu sau phần mở đầu. |
| H2 | Chuẩn bị nguồn hàng và phục vụ khách tạo thành vòng chơi dễ hiểu, có lựa chọn. | Người chơi tự chọn hàng, xử lý đơn và giải thích kết quả. |
| H3 | Phản hồi kinh doanh làm người chơi cảm nhận tiến triển. | Người chơi chỉ ra điều đã thay đổi sau ca. |
| H4 | Tương tác cộng đồng/manh mối tạo lý do muốn tiếp tục. | Người chơi nêu được nhân vật/thông tin họ muốn tìm hiểu tiếp. |
| H5 | Một lát cắt nhỏ có thể tích hợp trong nguồn lực hiện có. | Nhóm hoàn thiện build từ menu đến kết thúc thử nghiệm và ghi nhận việc bị chặn. |

Các giả thuyết này không có ngưỡng số liệu đặt trước. Nhóm xác lập baseline từ những phiên chơi thử đầu tiên.

## 3. Điểm bắt đầu, điểm kết thúc và luồng MVP

**Điểm bắt đầu:** người chơi mở game và chọn New Game hoặc Continue từ Main Menu.

**Điểm kết thúc của lát cắt:** người chơi xem tổng kết ca, tiếp nhận một manh mối/tình huống cộng đồng đã được Story xác nhận và thấy mục tiêu tiếp theo. Người chơi có thể lưu, tiếp tục hoặc trở về menu.

```mermaid
flowchart LR
    A[Main Menu] --> B[Phần mở đầu và mục tiêu]
    B --> C[Đến quầy / chuẩn bị hàng]
    C --> D[Chọn phân bổ vốn cho hai công thức]
    D --> E[Phục vụ ba đơn viết sẵn]
    E --> F[Xem tổng kết ca]
    F --> G[Tương tác cộng đồng / manh mối]
    G --> H[Nhận mục tiêu tiếp theo]
    H --> I[Lưu hoặc tiếp tục]
```

Phần mở đầu và manh mối MVP dùng canon đã chốt trong [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) và beat được ánh xạ trong [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md). Toàn bộ tuyến truyện không nằm trong phạm vi prototype; nội dung tạm trong build vẫn phải được ghi nhãn và không thay canon.

## 4. Phạm vi tính năng theo MoSCoW

### 4.1. MUST HAVE — cần có để kiểm chứng

| ID | Thành phần | Kết quả cần có |
| :--- | :--- | :--- |
| M1 | Khởi động và menu chính | Người chơi thấy New Game/Continue; Continue chỉ dùng khi save hợp lệ. |
| M2 | Run mới và tiếp tục | Run khởi tạo được, lưu được và có thể khôi phục; New Game xác nhận trước khi thay save hiện tại. |
| M3 | Di chuyển/tương tác | Nhân vật di chuyển trong một cụm khu vực nhỏ; đối tượng tương tác dễ nhận biết. |
| M4 | Objective | Có mục tiêu gần, tiến độ hiển thị và mục tiêu tiếp theo sau ca. |
| M5 | Chuẩn bị venture | Có vốn cấu hình, hai công thức ban đầu, dự báo nhu cầu đơn, lựa chọn tồn kho và giao dịch không tạo số dư âm. |
| M6 | Vận hành ca | Có ba đơn authored, giải quyết công thức theo luật xác định, quản lý tồn kho và phản hồi ngay. |
| M7 | Tổng kết ca | Hiển thị đơn hoàn thành/bỏ lỡ, doanh thu, chi phí, số dư và hàng còn lại; không cộng trùng giao dịch. |
| M8 | Cộng đồng/câu chuyện | Thu trao đổi một manh mối giao nhận đầu tiên; người chơi chọn ghi nhận và xin phép trước khi dùng chứng từ, rồi nhận objective tiếp theo. |
| M9 | Feedback và onboarding | Hướng dẫn đủ để người chơi tự hoàn tất đơn đầu; lỗi/thiếu điều kiện được giải thích. |
| M10 | Local save/checkpoint | Save an toàn sau state transition quan trọng; lỗi save không ghi đè bản hợp lệ. |
| M11 | UI gameplay cơ bản | HUD, order/recipe panel, dialogue/choice, shift summary và thông báo trạng thái cần thiết. |
| M12 | Build thử nghiệm | Có thể khởi chạy và chơi hết luồng MVP trên cấu hình prototype đã chọn. |

### 4.2. SHOULD HAVE — cải thiện nhưng không chặn kiểm chứng

| ID | Thành phần | Điều kiện đưa vào |
| :--- | :--- | :--- |
| S1 | Cài đặt âm thanh/hiển thị cơ bản | Chỉ các tùy chọn được build hỗ trợ; dữ liệu tách khỏi RunSave. |
| S2 | Journal đọc lại objective/manh mối đã biết | Tóm tắt thông tin đã phát hiện; không tiết lộ nội dung chưa gặp. |
| S3 | Tín hiệu âm thanh/mỹ thuật hoàn chỉnh hơn | Ưu tiên tín hiệu phục vụ đọc trạng thái và sắc thái địa điểm. |
| S4 | Hướng dẫn có thể xem lại | Chỉ thêm nếu playtest cho thấy người chơi quên luật sau phần hướng dẫn đầu. |

### 4.3. COULD HAVE — chỉ làm khi còn năng lực sau MUST

- Một biến thể phản hồi khách hàng hoặc biến thể hình ảnh cho quầy.
- Một lựa chọn ưu tiên sau tổng kết (restock trước hoặc theo dõi manh mối trước), miễn là khác biệt được thể hiện trong run.
- Tùy chọn accessibility bổ sung nếu không kéo chậm luồng thử nghiệm cốt lõi.

### 4.4. OUT OF SCOPE — không nằm trong MVP

- Đăng nhập/đăng ký, tài khoản, máy chủ, cloud save, multiplayer hoặc analytics service.
- Admin portal, CMS hoặc quản lý dữ liệu người chơi từ xa.
- Nhiều nghề/venture; nhân viên, công ty lớn, ngân hàng, nợ, thuế, lương và market simulation.
- HP, energy, stress, burnout, bệnh viện, skill tree, XP hoặc cấp nhân vật.
- Inventory RPG tổng quát, shop nhiều mặt hàng hoặc hàng trăm item.
- Minigame bấm giờ, combat, crafting phức tạp hoặc nội dung Fantasy/siêu nhiên.
- Nhiều khu vực lớn, lịch sinh hoạt sâu cho nhiều NPC, quest catalogue lớn.
- Thành tựu, trophies, nhiều ending, gallery, New Game+ hoặc meta progression.
- Phân nhánh truyện lớn; các kết thúc và nội dung ngoài lát cắt đầu.

## 5. Nội dung và tài sản MVP

### 5.1. Không gian

Dùng một cụm nhỏ với ba điểm chức năng: không gian riêng/điểm bắt đầu, quầy kinh doanh và điểm gặp cộng đồng hoặc tuyến đi bộ ngắn. Camera A, canvas 480 × 270 và grid cơ sở 16 px là baseline Art v1.0. Không sản xuất hàng loạt asset trước khi scene prototype được chạy và kiểm tra trong Godot.

### 5.2. Nhân vật và nội dung

- Một protagonist authored; không có character creator.
- Một số ít nhân vật chỉ khi họ trực tiếp hỗ trợ hoạt động kinh doanh hoặc manh mối.
- Hai công thức ban đầu và ba đơn hàng authored, với dự báo đủ để người chơi lập kế hoạch tồn kho.
- Một đoạn mở đầu ngắn, một tương tác cộng đồng/manh mối và một mục tiêu tiếp theo.
- Tên nhân vật, động lực và vấn đề xã hội phải theo [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md), hiện đã đồng bộ với Game Vision. Chưa đặt tên địa danh cụ thể; không tự thêm địa danh vào MVP nếu chưa được duyệt trong tài liệu narrative.

### 5.3. UI, âm thanh và input

- Main Menu, HUD tối thiểu, chuẩn bị ca, đơn hàng, dialogue/choice, summary, pause và save status.
- Input mặc định keyboard/mouse cho build desktop thử nghiệm; đây không phải cam kết nền tảng phát hành.
- Stylized Pixel Art theo Art Vision nhưng bối cảnh phải được đọc như thế giới hiện thực.
- Âm thanh tập trung vào ambience và feedback; gameplay-critical sound có tín hiệu thị giác đi kèm.

## 6. Điều kiện nghiệm thu MVP

MVP sẵn sàng cho playtest ngoài nhóm khi:

1. Build khởi chạy được và người chơi tự vào được New Game hoặc Continue.
2. Người chơi hiểu mục tiêu trước mắt mà không cần thành viên nhóm giải thích.
3. Người chơi tự mua/phân bổ hàng, xử lý ba đơn và xem được kết quả.
4. Giao dịch, tồn kho, thời gian và objective nhất quán; lỗi đơn không khóa run.
5. Có thể lưu, thoát và tiếp tục mà không mất checkpoint hợp lệ.
6. Người chơi tiếp nhận được tương tác/manh mối đã duyệt và nhận ra bước tiếp theo.
7. Nhóm có cách quan sát hành vi, ghi lời người chơi và liệt kê lỗi cản trở.
8. Không có lỗi chặn khiến luồng từ menu đến kết thúc ca không thể hoàn tất.

Điều kiện nghiệm thu không yêu cầu một KPI số lượng người chơi/retention khi chưa có baseline. Kết quả playtest quyết định sửa luật, UI, nội dung hoặc giảm scope.

## 7. Phụ thuộc, rủi ro và cổng quyết định

| Phụ thuộc/rủi ro | Ảnh hưởng | Hành động cần làm |
| :--- | :--- | :--- |
| Story hiện mô tả premise khác Game Vision | Không thể khóa protagonist, biến cố hoặc manh mối canon. | Biên tập Story hoặc chính thức sửa Vision trước khi sản xuất thoại/cảnh. |
| Prototype art chưa chạy trong Godot | Camera A, palette và scale đã có baseline nhưng chưa xác nhận runtime. | Mở Prototype/GodotArtStyle, ghi phiên bản engine, kiểm tra readability/scale và cập nhật Art Style Prototype Report trước sản xuất hàng loạt. |
| Chưa có code gameplay | Chưa có dữ liệu về thời gian tích hợp và lỗi thực tế. | Làm vertical slice theo thứ tự tính năng ở GDD; ước lượng sau prototype. |
| Chưa cân bằng giá/nguyên liệu | Có thể làm lựa chọn không có ý nghĩa hoặc người chơi không thể mở ca. | Bắt đầu bằng dữ liệu dễ chỉnh, quan sát playtest và điều chỉnh. |
| Phạm vi tài liệu Use Case cũ quá rộng | Tạo áp lực làm các hệ thống ngoài core. | Dùng danh sách out-of-scope; mọi feature mới cần review thay đổi. |

### Cổng trước khi khóa nội dung sản xuất

- Premise, động lực nhân vật và manh mối MVP khớp Game Vision.
- Camera A và art direction được kiểm tra trong scene đại diện chạy bằng Godot.
- Các MUST HAVE có chủ sở hữu, ước lượng và tiêu chí hoàn tất trong Production Board.
- Nhóm thống nhất build mục tiêu cho prototype desktop và cách thu nhận playtest.

## 8. Thay đổi phạm vi

Mọi đề xuất thêm feature vào MVP cần ghi rõ:

1. Giả thuyết trải nghiệm nào được kiểm chứng.
2. Feature nào trong MVP bị ảnh hưởng hoặc phải lùi.
3. Chi phí nội dung, code, art, UI, tích hợp và QA.
4. Tiêu chí nghiệm thu và cách playtest.
5. Tác động đến Story, Game Vision, Game Core, Game System và GDD.

Không thêm feature chỉ vì nó xuất hiện trong Use Case cũ hoặc thường thấy ở thể loại game khác.

## 9. Truy vết tài liệu

| Nhu cầu | Tài liệu chi tiết |
| :--- | :--- |
| Mục tiêu sản phẩm/trải nghiệm | Game Vision |
| Core loop và ưu tiên | Game Core & Core Experience |
| Luồng và nội dung hướng người chơi | GDD |
| Quy tắc hệ thống và state | Game System |
| Actor, trigger, luồng thay thế/lỗi | Use Case Specification |
| Tên nhân vật, canon, manh mối | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md); beat MVP xem [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| Art asset, camera, palette, pipeline | Art Vision sau khi được đồng bộ |
| Owner, estimate, timeline, dependency | Production Board/Roadmap |
| Test execution, defect, playtest evidence, release gate | [QA Test Plan](../QA,%20Release%20%26%20Marketing/QA%20TEST%20PLAN.md), [Test Case / Test Checklist](../QA,%20Release%20%26%20Marketing/TEST%20CASE%20TEST%20CHECKLIST.md), [Bug Tracking Sheet](../QA,%20Release%20%26%20Marketing/BUG%20TRACKING%20SHEET.md) |

---

<<<<<<< HEAD
*Hết MVP Scope Document — Banyan Days.*
=======
*Hết MVP Scope Document — Start Again.*
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
