<<<<<<< HEAD
# GAME DESIGN DOCUMENT (GDD) — Banyan Days
=======
# GAME DESIGN DOCUMENT (GDD) — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Game Design Document — Banyan Days |
=======
| Tên tài liệu | Game Design Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.2 |
| Trạng thái | Baseline thiết kế cho prototype; canon đã đồng bộ với Story Document |
| Ngày cập nhật | 01/12/2026 |
| Định hướng | [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) |
| Trải nghiệm cốt lõi | [GAME CORE AND CORE EXPERIENCE.md](GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) |
| Luật hệ thống | [GAME SYSTEM.md](GAME%20SYSTEM.md) |
| MVP Scope | [MVP SCOPE DOCUMENT.md](MVP%20SCOPE%20DOCUMENT.md) |
| Feature Specification | [FEATURE SPECIFICATION.md](FEATURE%20SPECIFICATION.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Story Integration | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| GDD “Quê Khởi Nghiệp” tích hợp | [GDD - Quê Khởi Nghiệp.md](../Narrative%20%26%20Worldbuilding/GDD%20-%20Qu%C3%AA%20Kh%E1%BB%9Fi%20Nghi%E1%BB%87p.md) |
| Narrative Design | [NARRATIVE DESIGN DOCUMENT.md](../Narrative%20%26%20Worldbuilding/NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Character Document | [CHARACTER DOCUMENT.md](../Narrative%20%26%20Worldbuilding/CHARACTER%20DOCUMENT.md) |
| NPC Database | [NPC DATABASE.md](../Narrative%20%26%20Worldbuilding/NPC%20DATABASE.md) |
| World Building | [WORLD BUILDING DOCUMENT.md](../Narrative%20%26%20Worldbuilding/WORLD%20BUILDING%20DOCUMENT.md) |
| Location/Level Design | [LOCATION LEVEL DESIGN DOCUMENT.md](../Narrative%20%26%20Worldbuilding/LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |
| Đối tượng sử dụng | Game Design, Narrative, Programming, Art, UI/UX, QA, Project Manager |

> **Cách dùng tài liệu:** Đây là baseline thiết kế game ở góc nhìn người chơi. Những con số chưa có dữ liệu playtest được để ở dạng dữ liệu cân bằng, không phải giá trị đã chốt. Ghi chú, placeholder và tính năng trong Use Case cũ được xem là đầu vào tham khảo; Vision/Core xác định định hướng, MVP Scope quyết định phần được làm, GDD/Feature Specification mô tả trải nghiệm và tiêu chí, còn Game System quy định luật vận hành.

---

## 1. Mục đích và ranh giới

GDD gom trải nghiệm, nội dung gameplay và hướng triển khai nội dung vào một đặc tả thống nhất. Tài liệu trả lời người chơi nhìn thấy gì, làm gì, hiểu gì và vì sao muốn tiếp tục.

| Tài liệu | Phạm vi |
| :--- | :--- |
| Game Vision | Lý do sản phẩm tồn tại, người chơi mục tiêu ở mức giả thuyết, trải nghiệm hứa hẹn và các nguyên tắc định hướng. |
| Game Core & Core Experience | Hành động lặp lại, vòng gameplay và các ưu tiên trải nghiệm. |
| Game System | Quy tắc trạng thái, điều kiện, kết quả, giao dịch, dữ liệu và lưu/đọc. |
| GDD | Luồng chơi, tính năng nhìn từ phía người chơi, cấu trúc nội dung, màn chơi, UI/UX, art/audio và phạm vi prototype. |
| Narrative Design | Nguyên tắc kể, cấu trúc, nhịp tiết lộ và phạm vi nội dung. |
| Story Document | Canon, sự kiện, vấn đề xã hội, manh mối và kết thúc. |
| Character/NPC | Cung nhân vật và hồ sơ/điều kiện NPC. |
| World/Location | Quy tắc thế giới và bố trí nơi diễn ra trải nghiệm. |
| Art Vision | Ngôn ngữ hình ảnh, chất liệu, màu sắc, animation và quy trình asset. |

GDD không khẳng định tính năng đã được lập trình. Mã nguồn hiện có mới là khung thư mục; các nội dung dưới đây mô tả baseline cần tạo prototype.

## 2. Tóm tắt trò chơi

| Hạng mục | Thiết kế baseline |
| :--- | :--- |
<<<<<<< HEAD
| Tên | Banyan Days |
=======
| Tên | Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Thể loại | Mô phỏng đời sống và khởi nghiệp có dẫn dắt bằng câu chuyện; yếu tố bí ẩn/kịch tính hiện thực. |
| Người chơi | Một người; offline trong prototype. |
| Góc nhìn sản phẩm | Game 2D phát triển bằng Godot. |
| Mỹ thuật | Stylized Pixel Art, cách điệu nhưng đọc được như một cộng đồng đời thường; không mặc định là Fantasy. |
| Vai trò | Điều khiển một nhân vật trở về quê và gây dựng một cuộc sống/công việc mới. |
| Hoạt động đại diện cho MVP | Chuẩn bị và vận hành một quầy đồ uống nhỏ, tương tác với khách và cộng đồng địa phương. |
| Động lực kể chuyện | Khám phá dần một vấn đề có cơ sở trong đời sống cộng đồng. Chủ đề, sự kiện và nhân vật cụ thể thuộc Story Document. |
| Mục tiêu của prototype | Kiểm chứng người chơi hiểu mục tiêu, hoàn thành hoạt động kinh doanh, thấy tiến triển, quan tâm đến một tương tác cộng đồng và biết mình muốn làm gì tiếp theo. |

**Mô tả ngắn:** Người chơi quay về quê, dùng nguồn lực hữu hạn để bắt đầu một công việc nhỏ, xây dựng quan hệ với người địa phương và dần lần ra những sự thật không dễ đối diện. Việc làm ăn tạo mục tiêu và kết quả; cộng đồng cùng câu chuyện khiến kết quả ấy có ý nghĩa.

## 3. Người chơi mục tiêu và trải nghiệm mong muốn

Game Vision ghi nhận khảo sát ban đầu khoảng 47 người, phần lớn ở độ tuổi 18–22 và chơi game vài lần mỗi tuần. Đây là giả thuyết ban đầu, không phải kết luận thị trường.

Người chơi mà prototype cần phục vụ trước:

- Thích thấy công sức tạo ra thay đổi cụ thể.
- Thích xây dựng/phát triển một công việc trong nhịp chơi dễ hiểu.
- Quan tâm đến nhân vật, cộng đồng và câu chuyện được hé lộ có chủ đích.
- Muốn có mục tiêu đủ rõ nhưng vẫn tự chọn được thứ tự hoặc cách tiếp cận.

Prototype cần kiểm chứng sự kết hợp giữa kinh doanh nhỏ và khám phá câu chuyện; không tối ưu cho nhịp độ chiến đấu, cạnh tranh trực tuyến hoặc quản lý tài chính chuyên sâu.

## 4. Lời hứa và nguyên tắc thiết kế

### 4.1. Lời hứa với người chơi

> “Tôi đang tự xây dựng một cuộc sống mới ở quê nhà. Việc mình làm giúp công việc tiến lên, làm cộng đồng thay đổi và cho mình thêm manh mối để hiểu chuyện gì đang diễn ra.”

### 4.2. Nguyên tắc thiết kế

1. **Công việc tạo mục tiêu:** hoạt động khởi nghiệp là trục gameplay chính, không chỉ là đề tài trong thoại.
2. **Cộng đồng có vai trò:** NPC và địa điểm mang nhu cầu, quan hệ, cơ hội hoặc hệ quả riêng.
3. **Bí ẩn có cơ sở:** tò mò đến từ người, hoàn cảnh, lợi ích và vấn đề xã hội; không dựa vào phép thuật/siêu nhiên mặc định.
4. **Hệ quả có thể đọc được:** phản hồi cho thấy hành động đã thay đổi gì; quyết định lớn tạo khác biệt tương xứng.
5. **Một lát cắt hoàn chỉnh:** mỗi tính năng trong MVP phải góp phần vào một vòng chơi khép kín.

## 5. Nhân vật và tiền đề câu chuyện

### 5.1. Vai trò của nhân vật chính

- Nhân vật chính là nhân vật được viết sẵn, do người chơi điều khiển; không có lựa chọn nghề hoặc tạo nhân vật ở màn hình đầu trong baseline.
- Điểm xuất phát là hành trình trở về quê và bắt đầu xây dựng lại cuộc sống thông qua một hoạt động khởi nghiệp.
- Người chơi cần sớm hiểu lý do nhân vật bắt đầu, mục tiêu trước mắt và rủi ro/cơ hội trong cộng đồng.
- Tên, tuổi, gia đình, biến cố trước khi trở về và cách kết thúc hành trình do Story Document xác định.

### 5.2. Khung kể chuyện cho prototype

1. **Động lực:** giới thiệu ngắn gọn vì sao nhân vật quay về và cần bắt đầu lại.
2. **Mục tiêu gần:** mở hoạt động kinh doanh nhỏ và giải quyết nhu cầu trước mắt.
3. **Kết nối cộng đồng:** một số ít nhân vật có vai trò trực tiếp trong công việc hoặc nơi chốn.
4. **Câu hỏi mới:** trong một tương tác đời thường xuất hiện thông tin chưa khớp hoặc một vấn đề cần tìm hiểu.
5. **Bước kế:** người chơi chọn tiếp tục ổn định công việc, tìm thêm thông tin hoặc sắp xếp thứ tự hai mục tiêu đó.

Prototype chỉ cần gieo một câu hỏi có cơ sở và cho người chơi thấy vì sao muốn tìm hiểu thêm. Không cần tiết lộ toàn bộ bí mật, sản xuất nhiều kết thúc hoặc xây một nhánh truyện dài.

### 5.3. Nguyên tắc viết lựa chọn

- Lựa chọn được phân loại là **có hệ quả**, **thứ tự/ưu tiên**, hoặc **biểu cảm**.
- GDD chỉ xem hai nhóm đầu là gameplay choice nếu chúng ảnh hưởng tới nguồn lực, quan hệ, cách tiếp cận, thông tin hoặc mục tiêu kế tiếp.
- Nội dung không nhấn mạnh lựa chọn như một quyết định lớn nếu các phương án không tạo khác biệt nào người chơi nhận ra.
- Chủ đề xã hội phải có ngữ cảnh, nguyên nhân, góc nhìn và hệ quả; tránh dùng bi kịch làm cú sốc đơn lẻ.

## 6. Cấu trúc trải nghiệm

### 6.1. Vòng chơi chính

**Chọn mục tiêu → tìm người/địa điểm liên quan → chọn hoạt động và cách làm → nhận kết quả → thấy thay đổi trong công việc/cộng đồng/câu chuyện → chọn mục tiêu tiếp theo.**

### 6.2. Luồng một phiên chơi

| Giai đoạn | Người chơi làm gì | Phản hồi của game |
| :--- | :--- | :--- |
| Nhận mục tiêu | Chọn việc muốn hoàn thành hoặc điều muốn tìm hiểu. | Nêu rõ mục tiêu và lý do hiện tại. |
| Chuẩn bị | Xem nguồn lực, chọn hàng/nguyên liệu hoặc thông tin cần thiết. | Hiển thị chi phí, số lượng còn lại và rủi ro đã biết. |
| Thực hiện | Vận hành công việc, gặp người hoặc khám phá địa điểm. | Cho biết hành động hợp lệ và trạng thái đang xử lý. |
| Nhận kết quả | Kết thúc hoạt động hoặc quyết định. | Hiển thị thành công/thất bại, thu/chi, vật tư, phản ứng và tiến trình. |
| Định hướng tiếp | Chọn mục tiêu tiếp theo hoặc mở nhật ký để xem lại. | Hiện các mục tiêu/cơ hội khả dụng mà không ép một tuyến duy nhất. |

### 6.3. Nhịp ngày

Prototype dùng ngày trong game để nhóm hoạt động và tạo cảm giác nhịp sống. Thời gian chỉ tiến khi người chơi xác nhận hoạt động có thời lượng; không có countdown theo thời gian thực, không trừ tài nguyên khi đứng yên hoặc mở menu. Khung giờ chính xác được đặt trong dữ liệu hoạt động.

## 7. Gameplay kinh doanh: quầy đồ uống nhỏ

Đây là hoạt động mẫu được chọn từ ý tưởng đã có trong danh sách nghề. Nó chứng minh được mua nguồn lực, phục vụ nhu cầu, nhận kết quả và quyết định việc tiếp theo với phạm vi asset/nội dung nhỏ. Các loại hình kinh doanh khác chỉ được bổ sung sau khi loop này hoạt động.

### 7.1. Chuẩn bị ca

- Người chơi bắt đầu với một khoản vốn giới hạn do kịch bản prototype cấu hình.
- Người chơi xem danh sách nguyên liệu và chọn cách phân bổ vốn giữa hai công thức đồ uống ban đầu.
- Mỗi công thức có giá vốn, thành phần và giá bán hiển thị trước khi mua.
- Trước khi mua, người chơi xem dự báo nhu cầu công thức của ba đơn ở mức đủ để lập kế hoạch; hội thoại riêng của khách chưa bị tiết lộ.
- Không đủ tiền thì lựa chọn mua bị từ chối rõ ràng; người chơi có thể đổi phân bổ.
- Không yêu cầu phải mua đủ mọi loại hàng; cần có đủ nguyên liệu để phục vụ ít nhất một đơn dự kiến thì mới mở ca.

### 7.2. Phục vụ khách

Prototype dùng một ca ngắn với **ba đơn hàng được viết sẵn** để kiểm tra hành động mà không có yếu tố may rủi.

Với mỗi đơn:

1. Người chơi đọc yêu cầu khách và xem công thức đã biết.
2. Người chơi chọn công thức để pha.
3. Hệ thống kiểm tra công thức, hàng tồn và điều kiện đơn.
4. Đơn phù hợp tiêu thụ đúng nguyên liệu, cộng giá bán và ghi nhận phản ứng tích cực.
5. Đơn không phù hợp tiêu thụ nguyên liệu đã dùng, không tạo doanh thu và hiển thị phản hồi sửa sai.
6. Người chơi nhận kết quả ngay; không có thanh chờ hoặc giới hạn thời gian bấm trong prototype.

Có thể mở một gợi ý ngắn hiển thị nguyên liệu/công thức. Gợi ý không làm giảm phần thưởng và không khiến người chơi mất tiến trình.

### 7.3. Kết quả ca

Sau đơn cuối, màn hình tổng kết trình bày:

- Số đơn phục vụ thành công.
- Doanh thu và chi phí nguyên liệu.
- Số dư trước/sau ca.
- Nguyên liệu còn lại.
- Phản hồi đáng nhớ của khách.
- Mục tiêu hoặc câu hỏi mới được mở nếu nội dung đã cấu hình.

Tổng kết không đánh giá người chơi bằng điểm số bí mật. Kết quả tốt/xấu phải giải thích được từ các lựa chọn và hàng tồn.

### 7.4. Quyết định tiếp theo

Sau tổng kết, người chơi được lựa chọn hoặc sắp xếp một mục tiêu tiếp theo, ví dụ chuẩn bị ca kế tiếp, cải thiện quầy theo một mốc được mở hoặc theo dõi thông tin mới. Các lựa chọn cụ thể và nội dung manh mối phải chờ Story/Content Design đồng bộ; không tự viết kết luận cho vấn đề xã hội.

### 7.5. Tiến triển kinh doanh

- Tiến triển ban đầu được thể hiện qua mốc nội dung và thay đổi quan sát được ở quầy/cơ hội, không qua cấp doanh nghiệp lớn.
- Một cải thiện chỉ được đưa vào khi tạo khả năng, lựa chọn hoặc phản hồi mới.
- Mốc mở khóa do nội dung cấu hình và được ghi một lần.
- Không có tuyển dụng, thuê văn phòng, thuế, cổ phiếu, thị trường biến động hoặc nợ trong MVP.

## 8. Khám phá và tương tác cộng đồng

- Người chơi có thể đi lại trong một khu vực nhỏ, tiếp cận nhân vật/địa điểm và chọn tương tác khi thấy tín hiệu khả dụng.
- Tương tác phải có mục đích đọc được: trao đổi, xem xét, mua/bán, nhận mục tiêu hoặc tiếp cận manh mối.
- Manh mối được đặt trong ngữ cảnh đời thường như lời kể, dấu hiệu tại địa điểm hoặc thông tin không nhất quán; loại bằng chứng cụ thể do Story quyết định.
- Hệ thống không biến mọi NPC thành quest giver hoặc thanh quan hệ.
- Người chơi có thể đọc lại mục tiêu/các thông tin quan trọng qua nhật ký ngắn; nhật ký tóm tắt thông tin người chơi đã biết, không tiết lộ manh mối chưa gặp.

### 8.1. Quy mô NPC prototype

Dùng số nhân vật ít nhất có thể để kiểm tra vai trò xã hội:

- Một nhân vật liên quan trực tiếp đến việc mở/vận hành công việc.
- Một hoặc vài khách hàng có phản hồi khác nhau về dịch vụ.
- Một nhân vật địa phương gắn với câu hỏi câu chuyện.

Đây là vai trò nội dung, không phải tên hoặc canon. Story Document quyết định nhân thân, lời thoại và quan hệ giữa họ.

## 9. Thế giới và cấu trúc màn chơi

### 9.1. Quy mô MVP

MVP/vertical slice sử dụng một khu phố hoặc cụm địa điểm nhỏ, kết nối trực tiếp với mục tiêu thử nghiệm. Các điểm chức năng đề xuất:

1. Không gian riêng của nhân vật để bắt đầu/kết thúc phiên và xem mục tiêu.
2. Điểm bán hàng/quầy đồ uống để chuẩn bị và vận hành.
3. Điểm cộng đồng hoặc một tuyến đường ngắn để gặp NPC và phát hiện dấu hiệu câu chuyện.

Không làm thế giới mở. Không sản xuất khu vực chỉ để kéo dài quãng đường di chuyển.

### 9.2. Quy tắc bố trí

- Mục tiêu gần, lối ra và đồ vật tương tác dễ nhận biết.
- Có thể nhìn thấy điểm đến hoặc nhận hướng dẫn ngắn nếu mục tiêu nằm ngoài màn hình.
- Không giấu tiến trình bắt buộc sau pixel hunt.
- Trang trí có thể gợi đời sống địa phương nhưng không lấn át lối đi, nhân vật hoặc vật thể gameplay.
- Khu vực mới cần thêm giá trị kể chuyện hoặc gameplay, không chỉ đổi bảng màu.

### 9.3. Camera và không gian

Game dùng scene 2D với Camera A làm baseline: camera cố định 3/4 từ trên xuống, trực giao, không isometric. Canvas tham chiếu 480 × 270, grid cơ sở 16 px, nhân vật tham chiếu 16 × 24 px và cửa sổ prototype 960 × 540 ở integer scale 2×. Quy tắc tương tác, UI và gameplay không phụ thuộc phối cảnh. Thông số đã được ghi trong Art Vision; kiểm tra runtime Godot vẫn là cổng trước sản xuất hàng loạt.

## 10. Điều khiển và tương tác

Để nhóm có thể bắt đầu prototype, dùng cấu hình input mặc định cho build desktop:

| Hành động | Mặc định prototype |
| :--- | :--- |
| Di chuyển | WASD hoặc phím mũi tên |
| Tương tác / xác nhận tại thế giới | E hoặc Enter; có thể nhấp mục tiêu nếu UI cho phép |
| Hủy / đóng panel | Esc hoặc nút quay lại |
| Chọn trong UI | Chuột; phím điều hướng khi focus UI được hỗ trợ |
| Tạm dừng | Esc khi không có hộp thoại/luồng bắt buộc đang mở |

Đây là giả định cho prototype desktop, không phải quyết định nền tảng phát hành. Điều khiển phải có thể đổi trong cấu hình sau này; game không yêu cầu thao tác chính xác theo frame.

## 11. Giao diện người chơi

### 11.1. Nguyên tắc

- Ưu tiên mục tiêu hiện tại, trạng thái tiền/tồn kho cần thiết và tín hiệu tương tác.
- Không đưa tất cả thông tin hệ thống lên HUD thường trực.
- Trạng thái thành công, lỗi và điều kiện thiếu phải có nhãn/icon/văn bản, không chỉ phân biệt bằng màu.
- Cửa sổ thoại/đơn hàng không che hoàn toàn nhân vật hoặc chi tiết cần quan sát.
- Hiển thị giá, thành phần, chi phí và hệ quả đã biết trước khi xác nhận giao dịch.

### 11.2. Màn hình tối thiểu

| Màn hình/panel | Thông tin chính |
| :--- | :--- |
| Main Menu | Chơi mới, tiếp tục nếu save hợp lệ, thoát; Settings cơ bản là SHOULD HAVE. |
| HUD gameplay | Mục tiêu hiện tại, tiền khả dụng, thời gian/ca nếu liên quan, tín hiệu tương tác. |
| Venture preparation | Công thức, giá nguyên liệu, tồn kho và xác nhận mua. |
| Order panel | Yêu cầu khách, lựa chọn công thức, nguyên liệu cần và gợi ý. |
| Dialogue / choice | Thoại, lựa chọn, điều kiện không khả dụng nếu cần. |
| Journal (SHOULD HAVE) | Mục tiêu đang mở và manh mối đã biết; objective hiện tại vẫn cần hiển thị trên HUD nếu chưa có Journal. |
| Shift summary | Tổng thu/chi, đơn hàng, tồn kho còn lại, tiến triển và bước tiếp. |
| Pause / Settings | Tiếp tục, lưu nếu được phép, về menu có xác nhận; panel Settings cơ bản là SHOULD HAVE. |

Các panel nâng cao như skill tree, achievement gallery, ngân hàng và hồ sơ toàn cầu không thuộc MVP.

## 12. Mỹ thuật và âm thanh

### 12.1. Mỹ thuật

- Dùng Stylized Pixel Art theo hướng Vision/Art Vision, với silhouette rõ và mật độ chi tiết có thể sản xuất nhất quán.
- Môi trường có vật liệu, biển hiệu, đồ dùng và hoạt động đời thường để tạo cảm giác cộng đồng sống.
- Tín hiệu gameplay tách biệt khỏi trang trí; quầy, đơn, vật phẩm có thể chọn và lối đi phải dễ đọc.
- Màu sắc có thể chuyển từ gần gũi/ấm áp sang bất an/kịch tính khi câu chuyện cần, nhưng nền tảng thế giới vẫn hiện thực.
- Không sử dụng motif phép thuật, quái vật, trang phục fantasy hoặc kiến trúc giả tưởng làm ngôn ngữ mặc định.
- Không chốt kích thước sprite, tile/grid hoặc filter cho đến khi camera và world scale được thử trong Godot.

### 12.2. Animation và VFX

Ưu tiên chuyển động giúp người chơi đọc trạng thái: đi/đứng, tương tác, chuẩn bị món, giao món, khách phản hồi, mở mục tiêu và hoàn tất ca. VFX phải ngắn, dễ đọc, không che UI hoặc làm lệch sắc thái hiện thực.

### 12.3. Âm thanh

- Ambience nhẹ theo địa điểm và thời điểm trong ngày.
- SFX rõ cho tương tác, xác nhận giao dịch, phục vụ thành công và thông báo lỗi.
- Nhạc nền hỗ trợ nhịp đời thường và chuyển sang sắc thái căng thẳng khi có nội dung, không duy trì nhạc căng liên tục.
- Tất cả âm thanh gameplay quan trọng cần tín hiệu thị giác đi kèm.

## 13. Độ khó, thất bại và hỗ trợ

- Người chơi học công thức và luồng kinh doanh qua đơn đầu tiên, hướng dẫn ngắn và phản hồi tại chỗ.
- Sai sót có hậu quả rõ, giới hạn trong chi phí/tồn kho của hành động và có cách chơi tiếp.
- Không có game over do tiền, stress, sức khỏe hoặc giới hạn thời gian trong MVP.
- Có thể xem gợi ý không phạt người chơi.
- Không yêu cầu ghi nhớ nhiều mã công thức hoặc chuỗi thao tác nhanh.
- Hướng dẫn có thể xem lại qua panel/nhật ký.

## 14. Lưu tiến trình và luồng ứng dụng

GDD tuân theo [GAME SYSTEM.md](GAME%20SYSTEM.md): một save slot local cho run hiện tại, Continue, xác nhận New Game trước khi ghi đè và Settings được lưu riêng. Autosave sau hoạt động quan trọng và khi kết ca. GDD không thêm tài khoản, cloud save, Global Profile hay dữ liệu thành tựu xuyên run.

Luồng ứng dụng baseline:

**Khởi động → Main Menu → Chơi mới/Tiếp tục → Gameplay → Pause/Settings khi cần → Lưu checkpoint → tiếp tục hoặc về menu.**

Hộp thoại, kết quả hoạt động và xác nhận giao dịch phải có cách đóng/quay lại rõ ràng; lỗi save không được giả lập thành lưu thành công.

## 15. Phạm vi MVP / vertical slice

### 15.1. Bao gồm

- Một nhân vật playable và phần mở đầu đủ giải thích mục tiêu trở về/bắt đầu lại (phần canon chờ Story đồng bộ).
- Một cụm địa điểm nhỏ gồm không gian riêng, quầy và điểm gặp cộng đồng.
- Một vòng mua/chọn tồn kho, phục vụ ba đơn hàng authored, tính kết quả và kết ca.
- Hai công thức ban đầu để tạo lựa chọn phân bổ nguồn lực.
- Một tương tác cộng đồng có mục đích ngoài trao tiền.
- Một manh mối hoặc câu hỏi hiện thực do Story/Content Design cung cấp.
- HUD/objective, dialogue/choice, shift summary và local save/load.
- Journal đọc lại và Settings cơ bản là SHOULD HAVE, không chặn kiểm chứng core loop.
- Phản hồi đầy đủ cho hành động thành công, bị từ chối và sai công thức.

### 15.2. Không bao gồm

- Nhiều loại hình doanh nghiệp hoặc một hệ thống công ty/nhân viên.
- Thế giới mở, lịch NPC phức tạp hoặc số lượng lớn khu vực.
- Chiến đấu, fantasy, crafting tree hoặc skill tree.
- Tài chính mô phỏng sâu, thị trường ngẫu nhiên, khoản vay, ngân hàng, thuế, lương.
- Hàng loạt nghề/minigame, achievements, gallery endings hoặc replay meta.
- Phân nhánh truyện lớn hoặc nhiều ending.
- Multiplayer, account, cloud save hoặc monetization.

### 15.3. Thứ tự sản xuất

1. Điều khiển nhân vật, tương tác và chuyển scene tối thiểu.
2. Mua nguyên liệu, tồn kho, đơn hàng và giao dịch đúng quy tắc.
3. Objective, dialogue, lựa chọn và một cờ câu chuyện.
4. Phản hồi UI, tổng kết ca, journal ngắn.
5. Save/load và luồng Main Menu.
6. Art/audio pass cho lát cắt, kiểm thử người chơi và điều chỉnh scope.

## 16. Tiêu chí đánh giá prototype

Prototype cần cho phép quan sát được:

- Người chơi hiểu vì sao nhân vật bắt đầu hành trình và mình đang làm gì.
- Người chơi tự mở ca, đọc đơn, chọn công thức và biết vì sao kết quả xảy ra.
- Người chơi nhận ra việc chọn tồn kho trước ca ảnh hưởng đến các đơn và tiền còn lại.
- Người chơi thấy ít nhất một thay đổi có ý nghĩa ngoài số dư, chẳng hạn phản hồi của người địa phương hoặc thông tin câu chuyện.
- Người chơi có thể mô tả điều mình muốn làm tiếp.
- Người chơi hoàn tất luồng từ Main Menu đến kết ca và có thể tiếp tục từ save.
- Người chơi không bị chặn bởi một sai sót có thể tránh được chỉ bằng hướng dẫn rõ hơn.

Không đặt KPI hoặc thời lượng phiên cứng khi chưa có baseline playtest. Ghi nhận hành vi và lời giải thích của người chơi rồi mới chốt ngưỡng thành công.

## 17. Ranh giới nội dung và quyết định chưa thuộc GDD này

| Nội dung | Chủ tài liệu | Cách xử lý |
| :--- | :--- | :--- |
| Tên, tuổi, gia đình, động lực cụ thể của protagonist | Story Document | Không tự sáng tác trong GDD; đồng bộ premise với Vision trước khi viết thoại/cảnh. |
| Vấn đề xã hội trung tâm, sự kiện, danh tính NPC, manh mối và kết thúc | Story Document / Narrative Design | GDD chỉ yêu cầu một manh mối cho prototype; nội dung phải được chốt ở tài liệu chuyện. |
| Góc camera, grid, kích thước sprite, palette và quy chuẩn asset cuối | Art Vision / prototype art | Thử trong scene đại diện trước khi sản xuất asset hàng loạt. |
| Giá, số lượng nguyên liệu, giá bán và thời lượng hoạt động | Game System / balancing data | Bắt đầu từ cấu hình dễ chỉnh; chốt theo playtest, không hardcode ở GDD. |
| Nền tảng phát hành và tỷ lệ khung hình cuối | Product/Production Plan | Desktop keyboard/mouse chỉ là mặc định prototype. |
| Hệ thống bổ sung như quan hệ số, skills, bank, achievements, multiple endings | Game System / feature proposal | Không triển khai nếu chưa chứng minh giá trị cho Core và nguồn lực. |

## 18. Các mâu thuẫn tài liệu đã ghi nhận

| Tài liệu | Mâu thuẫn | Quyết định trong GDD |
| :--- | :--- | :--- |
| [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) | Story đã đồng bộ với Vision/Core: Minh trở về quê, mở công việc nhỏ và phát hiện một quy tắc giao nhận gây bất lợi cho hộ nhỏ. | Dùng Story làm canon. MVP chỉ triển khai phần mở đầu, quầy đồ uống, một dấu hiệu bất thường, một tương tác cộng đồng và objective kế tiếp; xem [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md). |
| [GDD - Quê Khởi Nghiệp.md](../Narrative%20%26%20Worldbuilding/GDD%20-%20Qu%C3%AA%20Kh%E1%BB%9Fi%20Nghi%E1%BB%87p.md) | Nguồn concept có 12 nghề, mục tiêu 1 triệu USD, minigame và chỉ số sức khỏe/mệt mỏi. | Giữ nghề và mục tiêu tiền làm hướng dài hạn; chỉ quầy đồ uống thuộc MVP. Hệ thống ngoài baseline cần quyết định scope riêng. |
| [ART VISION DOCUMENT.md](../Art%20%26%20Assets/ART%20VISION%20DOCUMENT.md) | Art Vision cũ từng dùng ngôn ngữ Fantasy và chưa chốt camera. | Đã xử lý trong Art Vision v1.0: thế giới hiện thực hiện đại, Stylized Pixel Art và Camera A; prototype source có sẵn, chờ runtime test Godot. |
| [ĐẶC TẢ USE CASE.md](ĐẶC%20TẢ%20USE%20CASE.md) | Chứa nhiều tính năng và luật giả định, gồm đăng nhập, ngân hàng, công ty lớn, stress, skills, achievements, endings và minigames. | Use Case là nguồn ý tưởng; chỉ các luồng phục vụ MVP và Core được đưa vào baseline. |
| [DANH SÁCH NGHỀ.md](../DANH%20S%C3%81CH%20NGH%E1%BB%80.md) | Có các hướng nghề khác nhau và ghi chú minigame chưa hoàn thiện. | Quầy đồ uống là prototype đại diện; nghề khác được xét sau khi core loop được kiểm chứng. |

## 19. Tài liệu liên quan và bàn giao

- Game Vision xác định lời hứa sản phẩm và giới hạn hiện thực.
- Game Core xác định loop, ưu tiên và tiêu chí trải nghiệm.
- Game System quy định trạng thái, giao dịch, events, save/load và hành vi module.
- Story Document là canon đã đồng bộ; dùng Story Integration Document để kiểm tra beat, objective và cờ trước khi viết/triển khai thoại, manh mối hoặc scene.
- Art Vision v1.0 đã chốt hướng hình ảnh, Camera A và palette baseline. Chạy project prototype Godot trước khi xác nhận thông số kỹ thuật cuối.
- Production Board cần ước lượng scene, UI, nhân vật, background, recipe/order data, âm thanh và thời gian tích hợp cho vertical slice.

Tài liệu tiếp theo nên đặc tả chi tiết từng nhóm nội dung theo cùng thứ tự sản xuất, thay vì mở đồng thời toàn bộ các hệ thống dự kiến.

## 20. Thuật ngữ

| Thuật ngữ | Ý nghĩa |
| :--- | :--- |
| GDD | Tài liệu thiết kế game thống nhất trải nghiệm, nội dung và scope. |
| Game System | Quy tắc/luồng dữ liệu thực hiện các hành động trong GDD. |
| Vertical slice | Một lát cắt nhỏ nhưng hoàn chỉnh, thể hiện chất lượng và vòng chơi mục tiêu. |
| Ca hoạt động | Khoảng nội dung trong đó người chơi chuẩn bị và xử lý một chuỗi đơn/hoạt động. |
| Manh mối | Thông tin người chơi phát hiện; trạng thái phát hiện và diễn giải có thể khác nhau. |
| Authored order | Đơn hàng cố định do nội dung thiết kế để thử một tình huống cụ thể, không sinh ngẫu nhiên. |

---

*Hết tài liệu Game Design Document (GDD).*
