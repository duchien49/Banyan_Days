<<<<<<< HEAD
# NARRATIVE DESIGN DOCUMENT — Banyan Days
=======
# NARRATIVE DESIGN DOCUMENT — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Narrative Design Document — Banyan Days |
=======
| Tên tài liệu | Narrative Design Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.0 |
| Trạng thái | Baseline narrative cho MVP và tuyến truyện chính |
| Ngày cập nhật | 01/12/2026 |
| Định hướng sản phẩm | [Game Vision](../Game%20Vision%20%26%20Game%20Design/GAME%20VISION%20DOCUMENT.md) |
| Trải nghiệm cốt lõi | [Game Core](../Game%20Vision%20%26%20Game%20Design/GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Story canon | [STORY.md](STORY.md) |
| Tích hợp gameplay | [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) |
| Character bible | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| NPC runtime data | [NPC DATABASE.md](NPC%20DATABASE.md) |
| World canon | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Phạm vi | Nguyên tắc kể chuyện, cấu trúc, nhịp, lựa chọn, cách tích hợp gameplay và phạm vi nội dung |

> **Phân định tài liệu:** Narrative Design Document quy định câu chuyện được kể như thế nào. STORY.md chứa sự kiện canon và tuyến truyện. Character Document định nghĩa động lực/cung nhân vật; NPC Database định nghĩa dữ liệu nhân vật dùng trong game; World Building Document giữ canon thế giới; Location/Level Design Document bố trí nơi câu chuyện diễn ra.

---

## 1. Mục đích và lời hứa narrative

<<<<<<< HEAD
Banyan Days kể về Minh, một người trở về quê sau khi mất quyền kiểm soát công ty logistics mình góp phần xây dựng. Anh dùng 30.000.000 VND vốn khởi đầu để mở một công việc nhỏ. Qua hoạt động kinh doanh và quan hệ với người địa phương, Minh nhận ra cách xếp thứ tự giao hàng của một mạng lưới phân phối đang khiến một số hộ nhỏ bị đẩy xuống sau. Anh phải kiểm tra bằng chứng, tôn trọng người cung cấp thông tin và đối diện với phần trách nhiệm của mình.
=======
Start Again kể về Minh, một người trở về quê sau khi mất quyền kiểm soát công ty logistics mình góp phần xây dựng. Anh dùng 30.000.000 VND vốn khởi đầu để mở một công việc nhỏ. Qua hoạt động kinh doanh và quan hệ với người địa phương, Minh nhận ra cách xếp thứ tự giao hàng của một mạng lưới phân phối đang khiến một số hộ nhỏ bị đẩy xuống sau. Anh phải kiểm tra bằng chứng, tôn trọng người cung cấp thông tin và đối diện với phần trách nhiệm của mình.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

**Lời hứa với người chơi:** Công việc mình xây dựng giúp mình hiểu cộng đồng; mỗi cuộc gặp hoặc manh mối làm rõ thêm điều đang xảy ra và mở ra một bước đi cụ thể.

**Câu hỏi trung tâm:** Một người có thể bắt đầu lại có trách nhiệm khi thành công trước đây của mình góp phần tạo ra vấn đề mà người khác đang chịu không?

## 2. Trụ cột kể chuyện

| Trụ cột | Quy tắc viết và triển khai |
| :--- | :--- |
| Công việc tạo điểm tựa | Mỗi beat MVP bắt đầu từ nhu cầu kinh doanh, cộng đồng hoặc mục tiêu cụ thể; thoại không thay thế loop chơi. |
| Bí ẩn có thể kiểm tra | Mỗi kết luận quan trọng có nguồn, giới hạn và bước kiểm chứng; người chơi không phải tin một lời kể duy nhất. |
| Cộng đồng có quyền quyết định | NPC có thể từ chối, đặt điều kiện và tham gia giải pháp; Minh không đại diện tất cả hộ. |
| Trách nhiệm không đồng nghĩa với phản diện | Minh thừa nhận phần lỗi của mình; Lâm có lý do thực tế để giữ cách vận hành hiện tại; cấu trúc lợi ích phức tạp hơn một kẻ ác bí mật. |
| Lựa chọn tạo thay đổi đọc được | Lựa chọn làm đổi nguồn thông tin, mức tin cậy, phạm vi thử nghiệm hoặc phản hồi; tránh lựa chọn giả tạo. |
| Hy vọng có giới hạn | Kết quả là một thử nghiệm địa phương có thể đánh giá, không phải lời giải tức thì cho bất bình đẳng toàn ngành. |

## 3. Canon, góc nhìn và ranh giới

- Thế giới là Việt Nam hiện đại, cụ thể là một cộng đồng quê có khu chợ và hoạt động kinh doanh nhỏ. Tên tỉnh, xã, mùa và phương ngữ chưa được chốt; không tự gán địa danh có thật.
- Minh là nhân vật được viết sẵn, ngôi kể và góc nhìn bám theo hiểu biết của anh. Người chơi không được biết thông tin mà Minh chưa gặp hoặc chưa xác minh.
- Canon chi tiết, nhân vật, các tiết lộ và kết thúc do [STORY.md](STORY.md) quyết định.
- Truyện không có yếu tố siêu nhiên, mạng lưới bí mật, hack hệ thống cũ, botnet, Trojan Horse hoặc âm mưu tài phiệt nhắm riêng vào quê Minh.
- 30.000.000 VND là vốn khởi đầu theo concept tích hợp; đây là giá trị cân bằng có thể chỉnh trong cấu hình. Mục tiêu 1.000.000 USD là ý tưởng tiến trình dài hạn, không phải điều kiện kết thúc tuyến chính hay MVP.
- Danh sách 12 nghề là backlog mở rộng. Tuyến truyện MVP dùng quầy đồ uống và không đòi hỏi lựa chọn nghề lúc tạo nhân vật.

## 4. Cấu trúc câu chuyện chính

Tuyến chính có một kết thúc canon. Những lựa chọn thay đổi đường đi và chất lượng phối hợp, không tạo 12 tuyến truyện theo nghề hoặc nhiều ending trong baseline.

| Giai đoạn | Mục tiêu của Minh | Câu hỏi người chơi | Điểm chuyển |
| :--- | :--- | :--- | :--- |
| Mở đầu — Mất quyền kiểm soát | Bắt đầu lại bằng nguồn lực còn lại | Vì sao Minh trở về, và anh có thể bắt đầu từ đâu? | Minh mở công việc nhỏ |
| Hồi I — Quầy nhỏ, vấn đề thật | Vận hành quầy và hiểu nhu cầu người quanh chợ | Một phiếu giao sai giờ là lỗi đơn lẻ hay dấu hiệu của một quy tắc? | Nhiều hộ có ghi nhận tương tự |
| Hồi II — Quy tắc phía sau tuyến đường | Đối chiếu chứng từ, hỏi người liên quan và xác định giới hạn bằng chứng | Ai thiết kế quy tắc, ai hưởng lợi, ai chịu hậu quả? | Minh nhận ra mô hình cũ và phần mình từng bỏ qua |
| Hồi III — Một tuyến khác | Thuyết phục các bên thử giải pháp giới hạn | Có thể sửa một phần vấn đề mà không đẩy rủi ro sang người khác không? | Cộng đồng thống nhất thử tuyến gom hàng minh bạch |
| Kết thúc — Giữ lời | Đánh giá thử nghiệm và tiếp tục xây công việc | Điều gì đã thay đổi, điều gì còn chưa biết? | Một tiến bộ nhỏ có thể quan sát được |

Chi tiết chương, sự kiện và các bước hé lộ được ghi trong [STORY.md](STORY.md). Narrative Design Document không sửa lại các sự kiện đó theo nhu cầu scene riêng lẻ.

## 5. Kiến trúc điều tra và tiết lộ

Trình tự thông tin phải đi từ điều người chơi quan sát được đến kết luận có giới hạn:

1. **Quan sát:** một chuyến nguyên liệu đến muộn trong khi phiếu ghi giao đúng giờ.
2. **Lặp lại:** chứng từ của các hộ khác cho thấy một số đơn nhỏ thường bị dời.
3. **Nguồn độc lập:** Thu cho phép đối chiếu hóa đơn; Bình chỉ xác nhận quy trình trong phạm vi công việc của mình.
4. **Cơ chế:** Lâm giải thích tiêu chí tối ưu tải/đúng giờ; người chơi so sánh lời giải thích với các ghi nhận.
5. **Trách nhiệm:** Minh nhớ rằng mình từng bỏ qua cảnh báo đối tác nhỏ bị đánh giá thấp.
6. **Kết luận đúng phạm vi:** quy tắc ưu tiên có thể tạo vòng lặp bất lợi; bằng chứng không chứng minh âm mưu hoặc mức thiệt hại toàn ngành.
7. **Hành động:** cộng đồng tự nguyện thử lịch gom hàng và theo dõi kết quả.

Mỗi manh mối cần trả lời: ai tạo/cung cấp, người chơi đã được phép dùng nó ra sao, điều gì được chứng minh, điều gì chưa thể kết luận và beat nào mở tiếp theo.

## 6. Lựa chọn và nhánh nội dung

Lựa chọn được chia theo chức năng:

| Loại | Ví dụ | Hệ quả hợp lệ |
| :--- | :--- | :--- |
| Cách tiếp cận | Hỏi Thu trước hay tiếp tục vận hành quầy | Thứ tự thông tin/hoạt động và nhịp tiến triển |
| Đồng thuận và riêng tư | Dùng chứng từ đã ẩn danh hay không chia sẻ | Ai tiếp tục tham gia, mức tin cậy và nội dung buổi họp |
| Phân bổ nguồn lực | Giữ vốn cho quầy hay dành một phần cho thử nghiệm | Quy mô, số hộ tham gia và kết quả địa phương |
| Thái độ | Buộc tội Lâm hay yêu cầu cùng rà soát số liệu | Giọng điệu, độ hợp tác và cơ hội làm rõ cơ chế |

Không lựa chọn nào cho phép lấy dữ liệu trái phép. Lựa chọn thiếu cẩn trọng có thể làm một nhân vật rút lui hoặc giảm phạm vi bằng chứng, nhưng không được xóa tiến trình bắt buộc vĩnh viễn. Các cờ cụ thể thuộc [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) và phải tuân theo Game System.

## 7. Nhịp kể và phương thức thể hiện

- **Mở đầu:** ngắn, đưa người chơi đến hành động mở quầy sớm; không mở bằng bài diễn giải dài về công ty.
- **Trong ca:** để khách, nguyên liệu, đơn hàng và kết quả tạo ngữ cảnh. Không dừng loop liên tục bằng cutscene.
- **Sau ca:** dùng một lần tổng kết và một tương tác cộng đồng để đặt câu hỏi kế tiếp.
- **Hồi giữa:** xen hoạt động kinh doanh với điều tra; mỗi chương thêm một lớp thông tin thay vì lặp cùng một cuộc tranh cãi.
- **Kết:** cho thấy cách làm thử, chi phí và phần chưa đạt; tránh phần kết “tuyên bố chiến thắng” không có bằng chứng.
- **Nhật ký (nếu triển khai):** ghi điều Minh đã biết theo cách diễn đạt có giới hạn; không tiết lộ manh mối chưa gặp.

Thoại dùng tiếng Việt tự nhiên, câu ngắn vừa đủ để đọc trong game. Phân biệt giọng nhân vật bằng mục tiêu, vốn từ và điều họ né tránh, không bằng cách viết quá nhiều tiếng lóng hoặc lặp catchphrase.

## 8. Phạm vi narrative theo phiên bản

| Giai đoạn | Nội dung bắt buộc |
| :--- | :--- |
| MVP | Intro trở về; mở quầy; hai công thức/ba đơn theo GDD; một sai lệch giao nhận; một cuộc trò chuyện có mục đích với Thu; manh mối đầu và objective tiếp theo. |
| Sau MVP | Xác minh mẫu hình qua nhiều hộ; mở tuyến Bình, cô Hạnh và Lâm; xây dựng lựa chọn ẩn danh/buổi đối thoại; thực hiện thử nghiệm cộng đồng. |
| Mở rộng sản phẩm | Xem xét nghề khác, địa điểm mới và tuyến phụ sau khi có quyết định scope; giữ một canon trung tâm hoặc ghi rõ nếu đề xuất thay đổi. |

MVP không cần đưa toàn bộ bí ẩn hoặc kết thúc đầy đủ vào build. MVP phải cho người chơi hiểu mình muốn tìm hiểu điều gì tiếp theo.

## 9. Quy trình duyệt nội dung

Trước khi đưa một đoạn thoại, objective, cảnh hoặc manh mối vào build, người viết/thiết kế kiểm tra:

1. Có khớp sự kiện và hiểu biết nhân vật trong Story/Character/World Building không?
2. Người chơi có biết vì sao hành động này liên quan đến mục tiêu hiện tại không?
3. Mỗi kết luận có nguồn, giới hạn và quyền sử dụng rõ không?
4. Điều kiện mở, event và cờ có ID duy nhất và đúng thời điểm không?
5. Nội dung có nằm trong MVP hoặc có quyết định mở rộng được ghi nhận không?
6. Lựa chọn có thay đổi điều người chơi nhận ra không?
7. Không gian và vị trí NPC có khả thi theo Location/Level Design không?

Nếu câu trả lời làm thay đổi canon, cập nhật [STORY.md](STORY.md) trước rồi mới cập nhật scene, NPC data hoặc feature spec. Không tạo canon mới trong thoại runtime.

## 10. Tài liệu áp dụng

| Chủ đề | Tài liệu có thẩm quyền |
| :--- | :--- |
| Hứa hẹn sản phẩm và giới hạn tone | [Game Vision](../Game%20Vision%20%26%20Game%20Design/GAME%20VISION%20DOCUMENT.md), [Game Core](../Game%20Vision%20%26%20Game%20Design/GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Sự kiện và kết thúc canon | [STORY.md](STORY.md) |
| Động lực và cung nhân vật | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| Dữ liệu/điều kiện NPC trong game | [NPC DATABASE.md](NPC%20DATABASE.md) |
| Luật xã hội, địa lý và công nghệ | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Bố trí level và lối đi | [LOCATION LEVEL DESIGN DOCUMENT.md](LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |
| Objective, event, cờ và beat tích hợp | [STORY INTEGRATION DOCUMENT.md](STORY%20INTEGRATION%20DOCUMENT.md) |
| Luật state, save/load và tương tác runtime | [Game System](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |

---

*Hết Narrative Design Document.*
