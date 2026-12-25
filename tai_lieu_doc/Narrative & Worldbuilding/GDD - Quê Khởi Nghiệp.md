# GDD — QUÊ KHỞI NGHIỆP

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | GDD — Quê Khởi Nghiệp, bản tích hợp Banyan Days Story |
=======
| Tên tài liệu | GDD — Quê Khởi Nghiệp, bản tích hợp Start Again Story |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline narrative/gameplay đã đồng bộ; nội dung mở rộng nghề vẫn là đề xuất dài hạn |
| Ngày cập nhật | 01/12/2026 |
| Tài liệu nguồn | File Word “dự án trò chơi khởi nghiệp.docx” do người dùng cung cấp |
| Game Vision | [GAME VISION DOCUMENT.md](../Game%20Vision%20%26%20Game%20Design/GAME%20VISION%20DOCUMENT.md) |
| Game Core | [GAME CORE AND CORE EXPERIENCE.md](../Game%20Vision%20%26%20Game%20Design/GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| GDD prototype | [GAME DESIGN DOCUMENT (GDD).md](../Game%20Vision%20%26%20Game%20Design/GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Game System | [GAME SYSTEM.md](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |
| Story canon | [STORY.md](STORY.md) |
| Ánh xạ Story vào gameplay | [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) |
| Narrative Design | [NARRATIVE DESIGN DOCUMENT.md](NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Character bible | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| NPC Database | [NPC DATABASE.md](NPC%20DATABASE.md) |
| World Building | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Location/Level Design | [LOCATION LEVEL DESIGN DOCUMENT.md](LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |
<<<<<<< HEAD
| Phạm vi | Kết nối premise, kinh doanh, nội dung nghề và tiến trình câu chuyện trong Banyan Days |
=======
| Phạm vi | Kết nối premise, kinh doanh, nội dung nghề và tiến trình câu chuyện trong Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

> **Thứ tự ưu tiên:** Game Vision và Game Core quyết định hướng sản phẩm; MVP Scope quyết định phần làm trước; GDD prototype và Game System mô tả luồng cùng luật gameplay. STORY.md là nguồn canon. Tài liệu này tích hợp concept “Quê Khởi Nghiệp” với các quyết định đó. Ý tưởng nguồn nào rộng hơn MVP được giữ làm backlog, không mặc định trở thành tính năng đã duyệt.

---

## 1. Tóm tắt thiết kế

<<<<<<< HEAD
Banyan Days là game mô phỏng đời sống và khởi nghiệp 2D có câu chuyện dẫn dắt. Minh trở về quê sau khi mất quyền kiểm soát công ty logistics mình góp phần xây dựng. Anh có 30.000.000 VND vốn khởi đầu và một chiếc laptop, rồi bắt đầu một công việc nhỏ, kết nối với các hộ kinh doanh địa phương và tìm hiểu vì sao những chuyến giao hàng nhỏ thường bị trễ.
=======
Start Again là game mô phỏng đời sống và khởi nghiệp 2D có câu chuyện dẫn dắt. Minh trở về quê sau khi mất quyền kiểm soát công ty logistics mình góp phần xây dựng. Anh có 30.000.000 VND vốn khởi đầu và một chiếc laptop, rồi bắt đầu một công việc nhỏ, kết nối với các hộ kinh doanh địa phương và tìm hiểu vì sao những chuyến giao hàng nhỏ thường bị trễ.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Trong lát cắt MVP, Minh vận hành một quầy đồ uống. Công việc cung cấp mục tiêu, lựa chọn về vốn/tồn kho và cơ hội gặp người trong cộng đồng. Câu chuyện mở ra từ sai lệch giữa phiếu giao và thời điểm hàng thực sự đến; nó không biến quầy thành một màn điều tra tách rời gameplay.

### 1.1. Lời hứa với người chơi

Người chơi từng bước dựng lại một cuộc sống ở quê bằng công việc cụ thể, thấy cộng đồng phản hồi với những gì mình làm và tự quyết định nên tiếp tục kinh doanh hay tìm hiểu thêm về một vấn đề đang ảnh hưởng đến các hộ nhỏ.

### 1.2. Mục tiêu MVP

Kiểm chứng một vòng hoàn chỉnh: bắt đầu run → phân bổ vốn → chuẩn bị quầy → phục vụ ba đơn được viết sẵn → xem kết quả → trò chuyện với một nhân vật cộng đồng → nhận một manh mối và mục tiêu kế tiếp.

Chi tiết build, số lượng đơn, công thức, save/load và tiêu chí nghiệm thu thuộc [MVP SCOPE DOCUMENT.md](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [FEATURE SPECIFICATION.md](../Game%20Vision%20%26%20Game%20Design/FEATURE%20SPECIFICATION.md) và [GAME SYSTEM.md](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md).

## 2. Tiền đề và canon

### 2.1. Nhân vật chính

Minh là nhân vật được viết sẵn và do người chơi điều khiển. Anh từng làm kho vận/giao hàng, sau đó cùng cộng sự xây dựng công cụ điều phối logistics. Khi công ty mở rộng, Minh xem nhẹ cảnh báo rằng cách chấm điểm giao hàng có thể đẩy các đối tác nhỏ xuống sau. Anh rời công ty trong một thương vụ chuyển giao quyền kiểm soát và trở về quê với nguồn lực hữu hạn.

Minh không trở về để phục thù hay lấy lại công ty. Mục tiêu trước mắt là dựng một công việc có thể tự vận hành; hành trình dài hơn buộc anh đối diện với trách nhiệm trong các quyết định cũ và học cách phối hợp với cộng đồng.

### 2.2. Nguồn lực mở đầu

- **Vốn:** 30.000.000 VND theo concept “Quê Khởi Nghiệp”. Đây là giá trị khởi tạo của run, được lưu như dữ liệu cấu hình để nhóm có thể cân bằng qua playtest.
- **Laptop:** tài sản cá nhân và chi tiết nền của nhân vật. Laptop không tự tạo thêm hệ thống quản lý máy tính trong MVP.
- **Kinh doanh mở đầu:** quầy đồ uống nhỏ, dùng làm nghề đại diện cho MVP. Hai công thức, ba đơn authored và hoạt động mua nguyên liệu theo GDD prototype là phạm vi thử nghiệm; thông số cụ thể do Game System/balancing data quản lý.

### 2.3. Vấn đề trung tâm

Một mạng lưới phân phối khu vực dùng tiêu chí quy mô đơn hàng và lịch sử đúng giờ để xếp ưu tiên. Quy tắc này giúp xe chạy đủ tải và giảm chi phí tổng thể, nhưng có thể tạo vòng lặp bất lợi cho hộ nhỏ: đơn bị dời khiến lịch sử của họ xấu đi, rồi các đơn sau tiếp tục bị xếp thấp.

Mẫu hình được xác minh bằng hóa đơn, thời điểm nhận hàng, lời kể có sự đồng thuận và thông tin tổng hợp do người liên quan cho phép chia sẻ. Truyện không kết luận có âm mưu hay hành vi sửa dữ liệu có chủ ý nếu bằng chứng không chứng minh điều đó. Minh cũng nhận phần trách nhiệm của mình trong thiết kế trước đây.

### 2.4. Kết thúc canon

Các hộ kinh doanh thống nhất thử một phương án gom hàng nhỏ, công khai lịch và có đầu mối ghi nhận khiếu nại. Thử nghiệm không giải quyết mọi bất bình đẳng, không làm Minh giàu trở lại và không thay thế tiến trình kinh doanh dài hạn.

## 3. Vòng gameplay và vai trò của câu chuyện

**Chọn mục tiêu → chuẩn bị nguồn lực → thực hiện hoạt động kinh doanh → xem kết quả → tương tác với người/địa điểm liên quan → nhận thông tin hoặc lựa chọn mới → chọn bước tiếp theo.**

| Hoạt động | Vai trò gameplay | Vai trò narrative |
| :--- | :--- | :--- |
| Chuẩn bị quầy và chọn lượng nguyên liệu | Cho người chơi dùng vốn có giới hạn và dự báo nhu cầu | Cho thấy Minh đang xây dựng một công việc thật, không chỉ điều tra quá khứ |
| Phục vụ đơn | Tạo hành động có luật và phản hồi rõ | Giới thiệu nhu cầu của khách, nguồn hàng và áp lực giao nhận |
| Xem tổng kết ca | Cho biết doanh thu, chi phí, đơn hoàn thành/bỏ lỡ và tồn kho | Đưa ra một điểm bất thường nhỏ để người chơi quyết định có theo dõi không |
| Trò chuyện với NPC | Mở thông tin/lựa chọn có điều kiện | Bổ sung góc nhìn, giới hạn thông tin và mức độ đồng thuận |
| Đối chiếu chứng từ | Hoạt động objective/narrative authored | Nâng mức hiểu manh mối mà không cho phép xâm nhập hệ thống |
| Thử nghiệm giao nhận cộng đồng | Mục tiêu dài hạn ngoài lát cắt MVP | Thể hiện giải pháp có giới hạn, được cộng đồng cùng quản lý |

Câu chuyện không dùng một đoạn thoại dài để thay cho hoạt động. Mỗi tiết lộ chính cần đến từ tương tác, vật chứng hoặc phản hồi hệ thống mà người chơi có thể hiểu được.

## 4. Cấu trúc câu chuyện tích hợp

Canon chi tiết nằm trong [STORY.md](STORY.md). Tóm tắt các mốc chính:

| Giai đoạn | Mốc câu chuyện | Mục đích trong gameplay |
| :--- | :--- | :--- |
| Mở đầu | Minh mất quyền kiểm soát công ty cũ, trở về với vốn và laptop | Đặt mục tiêu gần và lý do bắt đầu lại |
| Hồi I | Mở quầy, gặp Thu/cô Hạnh, thấy phiếu giao lệch với thời điểm nhận | Gắn bí ẩn với hoạt động và cộng đồng |
| Hồi II | Đối chiếu các đơn, hỏi Bình, nhận ra logic cũ, nhớ lại phần trách nhiệm của Minh | Tăng hiểu biết dựa trên bằng chứng, không tạo “trùm cuối” |
| Hồi III | Tổng hợp dữ liệu đã được đồng ý chia sẻ, họp với các hộ và Lâm | Chuyển điều tra thành một lựa chọn phối hợp |
| Kết thúc | Bắt đầu thử nghiệm tuyến gom hàng minh bạch | Khép cung truyện chính bằng thay đổi nhỏ, có thể quan sát |

### 4.1. Nhân vật có vai trò gameplay

| Nhân vật | Vai trò trong tuyến | Quy tắc trình bày |
| :--- | :--- | :--- |
| Minh | Nhân vật chính; từng thiết kế mô hình điều phối | Có năng lực nhưng phải lắng nghe và chịu trách nhiệm |
| Thu | Nhà cung cấp nông sản địa phương | Tự quyết định chia sẻ chứng từ và tham gia thử nghiệm |
| Bình | Tài xế biết quy trình tuyến | Chỉ chia sẻ thông tin trong phạm vi được phép; không bị biến thành nguồn rò rỉ dữ liệu |
| Cô Hạnh | Điều phối khu chợ/các hộ | Đặt câu hỏi về chi phí, trách nhiệm và quyền khiếu nại |
| Lâm | Cựu cộng sự, đại diện đơn vị vận hành | Bảo vệ lý do hiệu quả nhưng không bị viết thành phản diện bí mật |

## 5. Nghề và tiến trình kinh doanh

File concept nguồn liệt kê 12 nghề/ngách. Để giữ đúng phạm vi prototype và canon, các nghề được chia thành ba mức:

| Mức | Nội dung | Trạng thái |
| :--- | :--- | :--- |
| MVP | Quầy đồ uống/đồ ăn online ở quy mô nhỏ, dùng công thức authored và đơn hàng authored | Hoạt động kinh doanh đại diện; được thiết kế trong GDD prototype hiện hành |
| Sau MVP, cần quyết định sản xuất | Các nghề khác trong danh sách 12 nghề; có thể là lựa chọn hoặc hoạt động mở rộng cho cùng nhân vật | Backlog ý tưởng, chưa cam kết số lượng nghề, questline hay minigame |
| Không thuộc baseline hiện tại | 12 hệ thống nghề cùng lúc, mỗi nghề có toàn bộ chuỗi quest, minigame và nhánh truyện riêng | Không đưa vào prototype nếu chưa có kế hoạch phạm vi và kiểm chứng Core |

### 5.1. Danh sách 12 ý tưởng nghề được giữ lại

| # | Ý tưởng trong concept | Điểm nối tiềm năng với thế giới/story | Phạm vi hiện tại |
| :---: | :--- | :--- | :--- |
| 1 | Trà sữa/đồ ăn online | Nhu cầu nguyên liệu, đơn hàng và lịch giao | Quầy đồ uống là lát cắt MVP |
| 2 | Cửa hàng tạp hóa mini | Tồn kho và nguồn cung cho hộ nhỏ | Ý tưởng mở rộng |
| 3 | Chụp ảnh freelance | Gặp hộ kinh doanh qua công việc dịch vụ | Ý tưởng mở rộng |
| 4 | Freelancer lập trình web/mobile | Có thể hỗ trợ công cụ công khai lịch tuyến nếu story yêu cầu | Ý tưởng mở rộng; không xâm nhập hệ thống |
| 5 | Content creator/reviewer | Truyền thông có trách nhiệm khi chủ thể đồng ý | Ý tưởng mở rộng; không công khai dữ liệu thô |
| 6 | Sửa máy/cài đặt phần mềm | Đời sống kinh doanh và phụ tùng/vật tư địa phương | Ý tưởng mở rộng |
| 7 | Dropshipping/thương mại điện tử | Phụ thuộc giao nhận và hoàn tất đơn | Ý tưởng mở rộng |
| 8 | Studio/quay phim | Ghi lại hoạt động cộng đồng khi có đồng thuận | Ý tưởng mở rộng |
| 9 | Đầu tư tài chính cá nhân | Quản lý vốn và rủi ro của Minh | Ý tưởng mở rộng; không để đầu tư giải quyết bí ẩn |
| 10 | Tổ chức sự kiện/wedding planner | Có thể hỗ trợ tổ chức buổi đối thoại cộng đồng | Ý tưởng mở rộng |
| 11 | Xe đồ ăn sáng | Phụ thuộc nguyên liệu dễ hỏng và thời điểm giao | Ý tưởng mở rộng, gần với loop quầy đồ uống |
| 12 | Dạy thêm/học kèm | Kết nối trường học, gia đình và đời sống thị trấn | Ý tưởng mở rộng; không bắt buộc liên quan trực tiếp đến manh mối logistics |

Danh sách này không đồng nghĩa với 12 nhánh cốt truyện. Dù có thêm nghề, tuyến canon vẫn xoay quanh cùng một Minh, cùng cộng đồng và cùng kết thúc chính; hoạt động nghề có thể đổi cách người chơi kiếm sống hoặc gặp NPC.

## 6. Kinh tế, thời gian và các hệ thống từ concept

| Ý tưởng nguồn | Cách tích hợp vào baseline |
| :--- | :--- |
| Vốn khởi đầu 30.000.000 VND | Dùng làm cấu hình run ban đầu theo concept; giá, vốn đầu tư và lợi nhuận phải cân chỉnh qua prototype/playtest |
| Mục tiêu 1.000.000 USD / 26 tỷ VND | Giữ như tham vọng tiến trình dài hạn để đánh giá sau MVP; không phải điều kiện thắng tuyến truyện. Tài liệu không cố định phép quy đổi theo tỷ giá 2025 |
| Quản lý thời gian | Thời gian trong game chỉ tiến khi hành động có khai báo chi phí thời lượng; MVP không dùng đồng hồ thời gian thực để gây áp lực |
| Dòng tiền và chi phí | Các giao dịch được ghi nhận theo Game System; không để UI, quest hoặc minigame tự cộng/trừ tiền |
| Uy tín/quan hệ | Dùng cờ và bậc nội dung cụ thể khi cần; không tạo thanh uy tín/thiện cảm toàn cục nếu chưa được thiết kế |
| Sức khỏe, mệt mỏi, burnout | Không có trong baseline Game System/MVP |
| Cây kỹ năng/level up/mini-game nghề | Ý tưởng mở rộng; không là điều kiện cần để hoàn thành MVP |
| Mở khóa làng → thị trấn → thành phố → khu công nghiệp/doanh nghiệp | Là hướng mở rộng thế giới; MVP chỉ cần một cụm làng/chợ nhỏ có địa điểm và NPC phục vụ loop |

## 7. Câu chuyện và các hệ thống runtime

- Mục tiêu truyện dùng `objective_id`, điều kiện mở/hoàn thành và trạng thái theo Game System.
- Manh mối có ID ổn định và phân biệt được “đã phát hiện” với “đã hiểu/đã chia sẻ” nếu beat yêu cầu.
- Cờ câu chuyện chỉ ghi sau event hoặc lựa chọn hợp lệ; không lưu nguyên văn hội thoại vào save.
- Hóa đơn và lịch giao dùng làm dữ liệu narrative authored. Không cần mô phỏng mạng lưới logistics ngoài màn hình.
- Tất cả bằng chứng được cung cấp/đối chiếu có sự đồng thuận; không có hack, Trojan Horse, lén thu thập lịch trình hay truy cập cơ sở dữ liệu công ty cũ.
- Kết quả lựa chọn thay đổi độ tin cậy, phạm vi thử nghiệm, lời thoại hoặc mục tiêu kế; lựa chọn không xóa các sự kiện canon đã xảy ra.
- Save/Load phải khôi phục objective và story flags cùng run state theo schema Game System.

Các ID cụ thể, bảng objective và kiểm tra nội dung nằm trong [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md). Tên ID ở đó là hợp đồng nội dung đề xuất để Narrative/Design và Programming rà soát trước khi triển khai.

## 8. Phạm vi và tiêu chí hoàn thành

### 8.1. Trong MVP

- Nhân vật Minh và phần mở đầu ngắn về việc trở về.
- Một quầy đồ uống với hai công thức, ba đơn authored, vốn/tồn kho và tổng kết ca theo GDD/MVP hiện hành.
- Một dấu hiệu sai lệch giao hàng, một tương tác có mục đích với NPC và một mục tiêu tiếp theo.
- Một lựa chọn hội thoại hoặc cách tiếp cận có phản hồi dễ nhận biết.
- Lưu/đọc được tiến trình cần thiết; objective và story flags không bị ghi trùng.

### 8.2. Ngoài MVP

- Toàn bộ 12 nghề, mỗi nghề có chuỗi nhiệm vụ/mở rộng kinh doanh riêng.
- Mục tiêu triệu phú USD như điều kiện kết thúc.
- Sức khỏe, stress, burnout, cây kỹ năng, cấp nhân vật và minigame bấm giờ.
- Nhiều thành phố/khu công nghiệp, công ty lớn hoặc mô phỏng logistics toàn vùng.
- Nhiều ending, New Game+ hoặc meta progression.

### 8.3. Điều kiện tích hợp đạt

1. Người chơi hiểu vì sao Minh trở về và công việc đầu tiên của anh là gì.
2. Hoạt động kinh doanh dẫn tự nhiên tới một vấn đề ở địa phương.
3. Manh mối có nguồn và giới hạn rõ; không bắt người chơi tin một kết luận thiếu chứng cứ.
4. Minh có trách nhiệm cá nhân trong câu chuyện mà không gánh một mình mọi nguyên nhân.
5. Câu chuyện có thể tiếp tục khi nghề được mở rộng mà không buộc phải tạo 12 canon riêng.
6. MVP kết thúc bằng mục tiêu kế hữu hình, không yêu cầu đạt mục tiêu 26 tỷ VND.

## 9. Tài liệu liên quan và quyền sở hữu quyết định

| Câu hỏi | Tài liệu quyết định |
| :--- | :--- |
| Game hứa hẹn điều gì và ưu tiên nào được giữ? | Game Vision, Game Core |
| Tuyến truyện, động lực, NPC, manh mối và kết thúc là gì? | [STORY.md](STORY.md) |
| Story xuất hiện ở đâu trong hoạt động, objective và MVP? | [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) |
| Nguyên tắc viết và nhịp tiết lộ là gì? | [NARRATIVE DESIGN DOCUMENT.md](NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Cung phát triển và giọng nhân vật là gì? | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| NPC nào xuất hiện, biết gì và có state nào? | [NPC DATABASE.md](NPC%20DATABASE.md) |
| Canon xã hội, địa lý và công nghệ là gì? | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Level MVP gồm những điểm nào? | [LOCATION LEVEL DESIGN DOCUMENT.md](LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |
| Vòng chơi MVP và nội dung người chơi thấy là gì? | [GAME DESIGN DOCUMENT (GDD).md](../Game%20Vision%20%26%20Game%20Design/GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md), MVP Scope |
| Tiền, thời gian, events, flags và save/load vận hành ra sao? | [GAME SYSTEM.md](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |
| Nghề, kỹ năng hoặc minigame nào được bổ sung sau? | Quyết định scope riêng sau khi kiểm chứng MVP |

---

<<<<<<< HEAD
*Hết GDD — Quê Khởi Nghiệp, bản tích hợp Banyan Days Story.*
=======
*Hết GDD — Quê Khởi Nghiệp, bản tích hợp Start Again Story.*
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
