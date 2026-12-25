<<<<<<< HEAD
# GAME CORE & CORE EXPERIENCE — Banyan Days
=======
# GAME CORE & CORE EXPERIENCE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
<<<<<<< HEAD
| Tên tài liệu | Game Core & Core Experience — Banyan Days |
=======
| Tên tài liệu | Game Core & Core Experience — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline thiết kế; đã đồng bộ narrative với Story và dùng làm căn cứ cho GDD/Game System |
| Ngày cập nhật | 01/12/2026 |
| Tài liệu định hướng | [GAME VISION DOCUMENT.md](GAME%20VISION%20DOCUMENT.md) |
| Story canon | [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) |
| Tích hợp Story | [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) |
| Phạm vi | Trải nghiệm cốt lõi, hành động chính, gameplay loop, tiến triển, nhịp cảm xúc và ranh giới phạm vi |
| Đối tượng sử dụng | Game Design, Narrative, Programming, Art, UI/UX, QA, Project Manager |

> **Quy ước đọc:** Các quyết định trong tài liệu này là baseline cho thiết kế gameplay. Các ý như `[CẦN THỐNG NHẤT]`, `[SẼ CÓ THÊM BỔ SUNG]` trong bản nháp cũ là ghi chú công việc, không phải yêu cầu của người dùng hay quyết định đã duyệt. Thông số, công thức, nội dung canon và cách triển khai kỹ thuật chỉ trở thành yêu cầu khi được chốt trong tài liệu phụ trách tương ứng.

---

## 1. Mục đích và ranh giới

Game Core trả lời ba câu hỏi:

<<<<<<< HEAD
1. Người chơi thường xuyên làm gì trong Banyan Days?
=======
1. Người chơi thường xuyên làm gì trong Start Again?
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
2. Vì sao họ muốn tiếp tục làm những việc đó?
3. Hành động và quyết định của họ tạo ra thay đổi gì?

Tài liệu này chuyển định hướng trong Game Vision thành một trải nghiệm gameplay có thể thiết kế và kiểm chứng. Tài liệu không thay thế Story Document, Game System, đặc tả Use Case, Art Vision hoặc Production Board.

| Tài liệu | Trách nhiệm |
| :--- | :--- |
<<<<<<< HEAD
| Game Vision | Vì sao Banyan Days tồn tại; sản phẩm muốn tạo cảm nhận gì và tuân theo nguyên tắc nào. |
=======
| Game Vision | Vì sao Start Again tồn tại; sản phẩm muốn tạo cảm nhận gì và tuân theo nguyên tắc nào. |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Game Core & Core Experience | Người chơi làm gì thường xuyên, gameplay kết nối ra sao và cảm nhận nào cần hình thành. |
| Story Document | Canon, nhân vật, động lực, sự kiện và nội dung cụ thể của câu chuyện. |
| Game System / GDD | Luật chơi, dữ liệu, công thức, điều kiện, giao diện và cách các hệ thống phối hợp. |
| Art Vision | Cách thế giới, nhân vật, UI và hiệu ứng được thể hiện bằng hình ảnh. |
| Production Board / Roadmap | Phạm vi bàn giao, thứ tự, người phụ trách và thời gian thực hiện. |

Khi tài liệu nguồn mâu thuẫn, baseline của Game Vision được ưu tiên cho định hướng sản phẩm. Mâu thuẫn về canon cần được xử lý với Story Document; tài liệu này không tự sửa canon.

## 2. Định nghĩa Game Core

### 2.1. Core experience statement

<<<<<<< HEAD
**Banyan Days cho người chơi trở về quê và từng bước gây dựng một cuộc sống mới thông qua con đường khởi nghiệp. Người chơi lựa chọn việc cần làm, thực hiện các hoạt động có mục đích, nhận thấy công sức tạo ra thay đổi trong công việc và cộng đồng, rồi dần khám phá những sự thật hiện thực nằm sau các sự kiện đời thường. Mỗi kết quả giúp họ quyết định bước tiếp theo.**
=======
**Start Again cho người chơi trở về quê và từng bước gây dựng một cuộc sống mới thông qua con đường khởi nghiệp. Người chơi lựa chọn việc cần làm, thực hiện các hoạt động có mục đích, nhận thấy công sức tạo ra thay đổi trong công việc và cộng đồng, rồi dần khám phá những sự thật hiện thực nằm sau các sự kiện đời thường. Mỗi kết quả giúp họ quyết định bước tiếp theo.**
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

### 2.2. Lời hứa cốt lõi với người chơi

> **“Tôi đang tự xây dựng một cuộc sống mới ở quê nhà. Việc tôi làm giúp công việc tiến lên, khiến cộng đồng thay đổi và cho tôi thêm manh mối để hiểu chuyện gì đang thực sự xảy ra.”**

Đây là lời hứa về cảm nhận, không phải cam kết về thế giới mở, số lượng nghề, số lượng kết thúc, quy mô doanh nghiệp hay mức độ tự do không giới hạn.

### 2.3. Vai trò của ba trục trải nghiệm

| Trục | Vai trò trong Game Core | Câu hỏi người chơi cần tự trả lời được |
| :--- | :--- | :--- |
| Dựng lại cuộc sống / khởi nghiệp | Trục hành động và tiến triển chính; tạo mục tiêu cụ thể cho các phiên chơi. | “Tôi đang xây dựng điều gì và việc tiếp theo giúp nó tiến lên ra sao?” |
| Cộng đồng địa phương | Cung cấp con người, nhu cầu, cơ hội, quan hệ và hệ quả cho các hoạt động. | “Ai bị ảnh hưởng, ai có thể giúp, và nơi này đang thay đổi thế nào?” |
| Khám phá câu chuyện | Tạo câu hỏi và động lực tìm hiểu những vấn đề ẩn sau đời sống bình thường. | “Điều gì đã xảy ra, vì sao, và thông tin mới làm thay đổi cách tôi nhìn sự việc ra sao?” |

Ba trục cần bổ trợ lẫn nhau. Kinh doanh không nên thành một bảng số tách khỏi con người; câu chuyện không nên thành chuỗi cảnh không liên quan đến hành động; tương tác cộng đồng không nên chỉ là cách nhận thưởng.

## 3. Thứ tự ưu tiên trải nghiệm

1. **Gây dựng và duy trì một khởi đầu mới:** người chơi có mục tiêu gần, chủ động chọn hoạt động và thấy kết quả của nỗ lực.
2. **Tiến triển có ý nghĩa:** công việc, khả năng hành động hoặc trạng thái câu chuyện thay đổi; không chỉ có con số tăng.
3. **Cộng đồng có đời sống:** NPC, địa điểm và mối quan hệ tạo cơ hội, trở ngại hoặc hệ quả có nguyên nhân.
4. **Khám phá bí ẩn bắt nguồn từ hiện thực:** manh mối khiến người chơi tò mò, nhưng các hé lộ có cơ sở trong thế giới game.
5. **Hoàn thiện một lát cắt chơi được:** chiều sâu của một vòng chơi liền mạch quan trọng hơn số lượng hệ thống.

Nếu một tính năng làm tăng độ phức tạp nhưng không giúp người chơi gây dựng cuộc sống, hiểu cộng đồng, khám phá câu chuyện hoặc nhận ra tiến triển, tính năng đó không thuộc ưu tiên của Game Core.

## 4. Hành động chính của người chơi

Trong vòng chơi thường xuyên, người chơi:

1. **Chọn mục tiêu gần:** xác định điều mình muốn hoàn thành hoặc tìm hiểu tiếp theo.
2. **Tìm người, địa điểm hoặc nhu cầu liên quan:** đến đúng nơi, nói chuyện, quan sát hoặc xem thông tin cần thiết.
3. **Chọn hoạt động và cách tiếp cận:** cân nhắc nguồn lực, thông tin, quan hệ và hệ quả có thể xảy ra.
4. **Thực hiện hành động:** tiến hành một hoạt động khởi nghiệp/đời sống, tương tác cộng đồng hoặc bước điều tra phù hợp với mục tiêu.
5. **Nhận kết quả và phản hồi:** hiểu điều gì đã thay đổi, điều gì chưa đạt và vì sao.
6. **Cập nhật hành trình:** công việc, nguồn lực, quan hệ, thông tin hoặc cơ hội tiếp theo thay đổi khi phù hợp.
7. **Chọn mục tiêu mới hoặc điều chỉnh kế hoạch:** dựa trên kết quả vừa nhận được.

Không phải mọi hành động đều cần một lựa chọn lớn. Di chuyển, mua bán hoặc tương tác đơn giản có thể là thao tác nền. Chỉ những quyết định có hệ quả dễ nhận biết mới được xem là lựa chọn cốt lõi.

## 5. Gameplay loops

### 5.1. Core loop — một mục tiêu gameplay

```mermaid
flowchart LR
    A[Chọn mục tiêu gần] --> B[Tìm nhu cầu, địa điểm hoặc người liên quan]
    B --> C[Chọn hoạt động và cách tiếp cận]
    C --> D[Thực hiện hành động]
    D --> E[Nhận kết quả và phản hồi]
    E --> F[Thấy tiến triển hoặc hệ quả]
    F --> G[Mục tiêu, thông tin hoặc cơ hội mới]
    G --> A
```

| Bước | Vai trò thiết kế | Điều người chơi cần hiểu |
| :--- | :--- | :--- |
| Chọn mục tiêu | Tạo chủ đích; mục tiêu có thể đến từ công việc, nhu cầu cộng đồng hoặc câu chuyện. | Vì sao mục tiêu này đáng làm lúc này? |
| Tìm ngữ cảnh | Gắn hoạt động với địa điểm, con người hoặc nhu cầu cụ thể. | Tôi cần đến đâu, hỏi ai hoặc biết điều gì? |
| Chọn và thực hiện | Tạo quyền chủ động trong phạm vi luật chơi rõ ràng. | Tôi đang chọn cách nào và phải đánh đổi điều gì? |
| Nhận kết quả | Làm rõ thành công, thất bại, chi phí và thay đổi trạng thái. | Hành động của tôi đã tạo ra điều gì? |
| Tiến triển / hệ quả | Nối hoạt động hiện tại với công việc, cộng đồng hoặc câu chuyện. | Tôi có thêm khả năng, thông tin hay trách nhiệm nào? |
| Mục tiêu tiếp theo | Giữ động lực tự nhiên để tiếp tục. | Tôi muốn làm gì tiếp theo? |

**Điều kiện chất lượng:** người chơi phải có thể nối được hành động với kết quả. Không để một hoạt động lặp lại nhiều lần chỉ nhằm tích lũy tiền, điểm hoặc vật phẩm nếu nó không tạo lựa chọn, khả năng hay thay đổi đáng kể.

### 5.2. Vòng chơi khởi nghiệp và đời sống

**Nhận ra một nhu cầu hoặc cơ hội → chọn cách đáp ứng trong giới hạn hiện có → thực hiện công việc → nhận kết quả và phản hồi → quyết định dùng công sức/nguồn lực để duy trì, cải thiện hoặc đổi hướng → mở ra mục tiêu tiếp theo.**

Đây là khung trải nghiệm, chưa khóa loại hình kinh doanh, sản phẩm/dịch vụ, đơn vị tiền, lịch làm việc, công thức lợi nhuận hay quy mô công ty. Những chi tiết đó thuộc Game System/GDD và cần được lựa chọn sao cho phù hợp năng lực sản xuất.

### 5.3. Vòng khám phá cộng đồng và câu chuyện

**Nhận thấy một điều bất thường hoặc câu hỏi chưa có lời giải → tìm thông tin qua quan sát, trò chuyện hoặc hoạt động phù hợp → so sánh điều biết được và cân nhắc cách phản ứng → hé lộ một phần sự thật hoặc tạo hệ quả → quan hệ, cơ hội hay mục tiêu tiếp theo thay đổi.**

Bí ẩn cần có manh mối và nguyên nhân có thể hiểu được khi nhìn lại. Cơ chế này không mặc định đòi hỏi điều tra chuyên sâu, chiến đấu, yếu tố siêu nhiên hoặc cấu trúc nhiều nhánh lớn.

### 5.4. Vòng tiến triển dài hạn

**Trở về và bắt đầu lại → tạo nền tảng sinh kế → tham gia sâu hơn vào cộng đồng → gặp những vấn đề và sự thật khó đối diện → đưa ra quyết định có hệ quả → xây dựng một trạng thái sống/công việc mới.**

Vòng dài hạn hướng tới một hành trình có mở đầu, biến đổi và điểm kết phù hợp với Story Document. Game Core không hứa hẹn số lượng kết thúc hay yêu cầu người chơi bắt đầu lại nhiều lượt.

### 5.5. Liên kết giữa các vòng

Một hành động có thể nối nhiều vòng nếu điều đó hợp lý: một hoạt động giúp công việc tiến triển, đưa người chơi gặp NPC, đồng thời hé lộ thông tin. Không bắt buộc mọi hoạt động phải làm cả ba việc. Cần tránh hai cực: hệ thống tách rời khiến người chơi phải đổi trò chơi liên tục, hoặc nhồi quá nhiều phần thưởng và hệ quả vào một hành động nhỏ.

## 6. Lựa chọn và quyền chủ động

### 6.1. Lựa chọn có ý nghĩa

Một lựa chọn được xem là có ý nghĩa khi phương án người chơi chọn tạo ra khác biệt có thể nhận biết trong ít nhất một khía cạnh:

- Chi phí, thời gian, nguồn lực hoặc rủi ro.
- Cơ hội kinh doanh hoặc cách đạt mục tiêu.
- Quan hệ, niềm tin hoặc phản ứng của một nhân vật/cộng đồng.
- Thông tin được biết, thời điểm biết hoặc cách người chơi hiểu sự việc.
- Trạng thái công việc, nội dung có thể tiếp cận hoặc mục tiêu tiếp theo.

Không phải mọi lựa chọn đều cần ảnh hưởng toàn bộ cốt truyện. Quy mô hệ quả cần tương xứng với cách trò chơi trình bày mức độ quan trọng.

### 6.2. Lựa chọn hội thoại

- Lựa chọn hội thoại chỉ mang tính biểu cảm có thể dùng để tạo sắc thái nhân vật, nhưng không tính là lựa chọn gameplay cốt lõi.
- Nếu trò chơi nhấn mạnh một quyết định, người chơi cần nhận ra hệ quả của nó trong thời gian hợp lý.
- Không tạo nhiều nhánh chỉ để tạo cảm giác tự do nếu các nhánh nhanh chóng quay lại cùng một kết quả mà không có phản hồi.
- Khi hậu quả bị trì hoãn, trò chơi cần có tín hiệu đủ để người chơi hiểu quyết định đã được ghi nhận.

### 6.3. Phạm vi quyền chủ động

<<<<<<< HEAD
Người chơi được quyết định thứ tự và cách tiếp cận một số mục tiêu, cách phân bổ nguồn lực và phản ứng trước các tình huống. Game vẫn kiểm soát luật chơi, điều kiện khả thi và nội dung được viết. Banyan Days không hứa hẹn mô phỏng cuộc sống hoàn toàn tự do hay thế giới mở không giới hạn.
=======
Người chơi được quyết định thứ tự và cách tiếp cận một số mục tiêu, cách phân bổ nguồn lực và phản ứng trước các tình huống. Game vẫn kiểm soát luật chơi, điều kiện khả thi và nội dung được viết. Start Again không hứa hẹn mô phỏng cuộc sống hoàn toàn tự do hay thế giới mở không giới hạn.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## 7. Tiến triển, phần thưởng và phản hồi

### 7.1. Nguyên tắc tiến triển

Mỗi hệ thống tiến triển cần trả lời câu hỏi:

> **“Sau khi tiến bộ, người chơi làm được, hiểu được hoặc thay đổi được điều gì mà trước đó chưa làm được?”**

Nếu tiến triển chỉ tăng một chỉ số nhưng không thay đổi khả năng, lựa chọn, nội dung hoặc trạng thái mà người chơi cảm nhận được, cần xem xét đơn giản hóa.

### 7.2. Các lớp tiến triển

| Lớp | Thời điểm cảm nhận | Ví dụ về kết quả cần thể hiện |
| :--- | :--- | :--- |
| Phản hồi tức thời | Ngay sau hành động | Người chơi hiểu hành động thành công, thất bại, đã tốn gì và trạng thái nào đổi. |
| Tiến triển trong một phiên | Sau một mục tiêu hoặc chuỗi hoạt động ngắn | Một công việc được hoàn tất, thông tin được xác nhận, quan hệ/cơ hội được mở hoặc kế hoạch được điều chỉnh. |
| Tiến triển dài hạn | Qua nhiều mục tiêu/phiên chơi | Hoạt động khởi nghiệp trưởng thành, vai trò trong cộng đồng đổi, hoặc người chơi hiểu sâu hơn một vấn đề. |

Các lớp này mô tả cách cảm nhận tiến triển, không yêu cầu một hệ thống điểm/EXP cụ thể.

### 7.3. Vai trò của tài nguyên và phần thưởng

Tiền, vật phẩm, kỹ năng, danh tiếng, quan hệ và quyền tiếp cận nội dung chỉ nên được dùng khi chúng tạo ra quyết định hoặc thay đổi hữu ích cho trải nghiệm. Không xem tất cả các loại phần thưởng trong tài liệu Use Case là đã được xác nhận.

Thứ tự ưu tiên khi thiết kế phần thưởng:

1. Kết quả của hành động được hiểu rõ.
2. Người chơi cảm nhận được mình tiến gần mục tiêu.
3. Một khả năng, cơ hội, thông tin hoặc hệ quả mới xuất hiện khi phù hợp.
4. Tài nguyên định lượng hỗ trợ mục tiêu trên, thay vì thay thế chúng.

### 7.4. Nguyên tắc phản hồi

Sau một hành động đáng kể, người chơi cần biết:

- Mình vừa làm gì và kết quả ra sao.
- Nguồn lực hoặc trạng thái nào thay đổi.
- Thay đổi đó liên quan đến mục tiêu nào.
- Có lựa chọn hay mục tiêu tiếp theo nào đáng chú ý.

Phản hồi có thể đến từ UI, hoạt ảnh, hội thoại, trạng thái địa điểm hoặc sự kiện trong thế giới. Hình thức cụ thể thuộc thiết kế UI/UX và Art.

## 8. Thử thách, thất bại và khả năng hồi phục

Thử thách phù hợp với Core Experience gồm giới hạn nguồn lực, thông tin chưa đầy đủ, mục tiêu cạnh tranh hoặc lựa chọn có hệ quả. Người chơi cần hiểu nguyên nhân của một kết quả không mong muốn và có cách thích nghi.

Baseline thiết kế:

- Không mặc định thất bại đồng nghĩa với Game Over hoặc buộc chơi lại toàn bộ hành trình.
- Không phạt người chơi bằng việc mất nhiều thời gian mà không mở thêm hiểu biết, lựa chọn hoặc cách khắc phục.
- Nếu một hoạt động có thể thất bại, cần giải thích rủi ro trước hoặc cho người chơi phản hồi đủ rõ để học từ kết quả.
- Có thể tạo trở ngại, chi phí hoặc chậm tiến triển; mức độ và cách khôi phục phải được chốt trong từng hệ thống.
- Không đưa chỉ số sức khỏe, căng thẳng hay ngất xỉu thành luật gameplay chỉ vì chúng xuất hiện trong bản nháp Game System.

## 9. Nhịp cảm xúc

| Chặng | Cảm nhận hướng tới | Vai trò gameplay |
| :--- | :--- | :--- |
| Bắt đầu hành trình | Gần gũi, có lý do và có hy vọng | Giúp người chơi hiểu bối cảnh trở về và mục tiêu đầu tiên. |
| Tự tay gây dựng | Tập trung, chủ động, thấy công sức có giá trị | Cho người chơi hoàn thành hoạt động và thấy thay đổi cụ thể. |
| Hòa nhập cộng đồng | Ấm áp, tò mò và có kết nối | Tạo lý do quan tâm đến người và nơi chốn ngoài phần thưởng. |
| Gặp điều bất thường | Tò mò, bất an vừa đủ | Gieo câu hỏi và hướng người chơi đến manh mối có cơ sở. |
| Đối diện hệ quả | Căng thẳng, suy ngẫm | Cho thấy lựa chọn ảnh hưởng con người và cuộc sống ra sao. |
| Tiếp tục xây dựng | Hy vọng thực tế, có mục tiêu mới | Kết nối sự thật vừa khám phá với hành động tiếp theo. |

Không duy trì căng thẳng hoặc bi kịch liên tục. Nhịp đời thường, hy vọng và nỗ lực là phần cần thiết để các tình tiết kịch tính có trọng lượng.

## 10. Phạm vi baseline và nội dung chưa khóa

### 10.1. Cần có để trải nghiệm cốt lõi hoạt động

- Một mục tiêu cụ thể liên quan đến việc bắt đầu xây dựng cuộc sống/công việc.
- Một hoạt động người chơi có thể chủ động thực hiện và nhận kết quả dễ hiểu.
- Một quyết định có khác biệt thực tế, phù hợp quy mô lát cắt.
- Ít nhất một tương tác với cộng đồng có vai trò ngoài việc trao thưởng.
- Một câu hỏi hoặc manh mối hiện thực tạo động lực tìm hiểu tiếp.
- Một thay đổi nhìn thấy được trong công việc, quan hệ, thông tin hoặc cơ hội.
- Một mục tiêu tiếp theo để người chơi biết mình có thể làm gì sau đó.

Đây là tiêu chí trải nghiệm, không phải cam kết về số lượng NPC, địa điểm hay nhiệm vụ.

### 10.2. Có thể hỗ trợ sau khi core đã rõ

- Hệ thống nghề/kỹ năng sâu.
- Quản lý kho, vật phẩm và cửa hàng ở quy mô lớn.
- Kinh tế mô phỏng chi tiết, công ty nhiều nhân sự hoặc chuỗi sản xuất.
- Thành tựu, danh hiệu, bộ sưu tập và phần thưởng meta.
- Nhiều hoạt động phụ hoặc minigame.
- Quan hệ số hóa với mọi NPC.
- Nhiều nhánh truyện hoặc nội dung hậu truyện.

Mỗi nội dung chỉ nên được giữ khi giúp kiểm chứng trải nghiệm hoặc làm core loop tốt hơn trong nguồn lực thực tế.

### 10.3. Ngoài baseline hiện tại

- Chiến đấu, phép thuật, thế giới Fantasy hoặc cơ chế siêu nhiên như một phần mặc định của gameplay.
- Mô phỏng kinh doanh phức tạp chỉ để tăng số lượng biến số.
- Thế giới mở lớn, lịch trình chuyên sâu cho số lượng NPC lớn hoặc hàng loạt nghề nghiệp không liên quan.
- Cốt truyện phân nhánh sâu, nhiều kết thúc hoặc các con số như “12+ Endings” khi chưa có quyết định sản xuất.
- Restart bắt buộc, reset định kỳ, New Game+ hoặc meta progression xuyên lượt chơi.
- Cơ chế “nghề đen”/né phát hiện, mạng lưới gián điệp công nghệ hoặc các nội dung chưa được xác nhận trong Game Vision.

## 11. Quyết định thiết kế được chốt trong baseline

1. **Khởi nghiệp là trục gameplay chính.** Các hoạt động khác cần kết nối với việc xây dựng cuộc sống, cộng đồng hoặc khám phá câu chuyện.
2. **Cộng đồng và bí ẩn là thành phần gắn với hành động.** Chúng bổ sung cơ hội, nhân vật, thông tin và hệ quả cho vòng chơi, không phải trò chơi riêng biệt.
<<<<<<< HEAD
3. **Hành trình bắt đầu lại là chủ đề của Banyan Days.** Tài liệu này không yêu cầu cơ chế chơi lại/reset nhiều lần. Không bổ sung vòng lặp meta trước khi có bằng chứng rằng nó làm trải nghiệm tốt hơn.
=======
3. **“Start Again” hiện là ý nghĩa của hành trình bắt đầu lại.** Tài liệu này không yêu cầu cơ chế chơi lại/reset nhiều lần. Không bổ sung vòng lặp meta trước khi có bằng chứng rằng nó làm trải nghiệm tốt hơn.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
4. **Quyết định quan trọng phải tạo hệ quả phù hợp và dễ nhận biết.** Không cần mọi lựa chọn đều phân nhánh cốt truyện.
5. **Tính năng được ưu tiên theo trải nghiệm hoàn chỉnh và khả năng sản xuất.** Lát cắt chơi được có giá trị hơn danh sách hệ thống chưa kết nối.
6. **Thế giới giữ nền tảng hiện thực.** Kịch tính và bí ẩn bắt nguồn từ con người, hoàn cảnh, lợi ích hoặc vấn đề xã hội.

## 12. Mẫu kiểm tra một tính năng mới

Trước khi đưa một tính năng vào GDD hoặc Game System, cần ghi được câu trả lời cho các câu sau:

| Câu hỏi | Tiêu chí đạt |
| :--- | :--- |
| Tính năng phục vụ trục nào? | Nêu rõ liên hệ với khởi nghiệp, đời sống cộng đồng, khám phá câu chuyện hoặc tiến triển có ý nghĩa. |
| Người chơi làm gì? | Mô tả hành động cụ thể và điểm lựa chọn của người chơi. |
| Hành động phản hồi ra sao? | Nêu rõ kết quả, chi phí, thay đổi trạng thái và cách người chơi nhận biết. |
| Điều gì mở ra tiếp theo? | Tính năng tạo khả năng, mục tiêu, thông tin hoặc hệ quả tiếp theo. |
| Có thể hoàn thành trong phạm vi không? | Có ước lượng nội dung, giao diện, tài nguyên, tích hợp và kiểm thử phù hợp năng lực nhóm. |
| Làm sao biết nó có hiệu quả? | Có câu hỏi quan sát hoặc tiêu chí nghiệm thu gắn với trải nghiệm. |

Nếu không trả lời được những câu hỏi chính, cần giảm phạm vi, làm prototype nhỏ hoặc hoãn tính năng.

## 13. Tiêu chí nghiệm thu prototype Game Core

Một prototype thể hiện được Game Core khi người chơi ngoài nhóm có thể:

1. Nêu được nhân vật đang cố xây dựng điều gì và mục tiêu gần là gì.
2. Tự chọn và hoàn thành ít nhất một hoạt động cốt lõi mà không cần người trong nhóm điều khiển hộ.
3. Mô tả được kết quả hành động và thay đổi mà nó tạo ra.
4. Nhận ra ít nhất một lựa chọn ảnh hưởng đến cách tiếp cận, hệ quả hoặc thông tin nhận được.
5. Hiểu vì sao một NPC, địa điểm hoặc dấu hiệu có liên quan đến hành trình.
6. Tự nêu được một việc muốn làm hoặc một câu hỏi muốn tìm hiểu tiếp.
7. Hoàn thành luồng thử nghiệm từ điểm bắt đầu đến điểm kết thúc dự kiến mà không gặp lỗi chặn.

Không đặt ngưỡng định lượng tùy ý trong tài liệu này. Ngưỡng thành công được thống nhất sau khi có baseline từ phiên thử nghiệm.

## 14. Các điểm cần đồng bộ giữa tài liệu

| Tài liệu/điểm hiện có | Mâu thuẫn hoặc rủi ro | Cách xử lý theo baseline |
| :--- | :--- | :--- |
| [STORY.md](../Narrative%20%26%20Worldbuilding/STORY.md) đã thay bản nháp cũ bằng canon Minh trở về quê, khởi nghiệp và cùng cộng đồng kiểm tra một vấn đề giao nhận có cơ sở. | Các nghề và mục tiêu tài chính trong GDD “Quê Khởi Nghiệp” rộng hơn MVP hiện tại. | Dùng STORY.md làm canon; dùng [STORY INTEGRATION DOCUMENT.md](../Narrative%20%26%20Worldbuilding/STORY%20INTEGRATION%20DOCUMENT.md) để ánh xạ beat vào objective/flags. Quầy đồ uống là lát cắt MVP; các nghề khác vẫn là hướng mở rộng. |
| [ART VISION DOCUMENT.md](../Art%20%26%20Assets/ART%20VISION%20DOCUMENT.md) từng có cụm định hướng “thế giới kỳ ảo”. | Câu chữ cũ có thể làm hình ảnh bị hiểu là Fantasy, trái với nền tảng hiện thực. | Đã đồng bộ tại Art Vision v1.0: bối cảnh hiện đại, Stylized Pixel Art, Camera A cố định 3/4 từ trên xuống; runtime test Godot còn chờ. |
| [GAME SYSTEM.md](GAME%20SYSTEM.md) và [ĐẶC TẢ USE CASE.md](ĐẶC%20TẢ%20USE%20CASE.md) nêu nhiều cơ chế, chỉ số, thành tựu, kết thúc và phần thưởng cụ thể. | Một số cơ chế chưa có quyết định gameplay cấp Core hoặc có thể vượt phạm vi. | Xem chúng là đề xuất hệ thống; chỉ đưa vào sau khi đối chiếu với loop, tính cần thiết, khả năng sản xuất và tiêu chí nghiệm thu trong tài liệu này. |
| Bản nháp Game Core trước đây ưu tiên Choice/Progression/Exploration và xem Restart/Alternative Experience là trụ cột. | Chưa nêu rõ hoạt động khởi nghiệp là vòng lặp chính; cơ chế restart chưa có quy tắc hoặc phạm vi. | Baseline này đặt khởi nghiệp làm trục chính. Restart không bắt buộc; “bắt đầu lại” trước hết là premise và hành trình của nhân vật. |

Các mâu thuẫn trong bảng được ghi nhận để xử lý ở tài liệu phụ trách. Bảng này không tự sửa nội dung Story, Art Vision, Game System hoặc Use Case.

## 15. Bàn giao cho Game System / GDD

Tài liệu thiết kế hệ thống tiếp theo cần chuyển baseline này thành quy tắc có thể triển khai, tối thiểu bằng cách xác định:

- Hoạt động khởi nghiệp đại diện cho vòng chơi đầu tiên.
- Mục tiêu người chơi, điều kiện bắt đầu/kết thúc hoạt động và phản hồi nhận được.
- Nguồn lực nào thực sự cần thiết; cách hành động làm thay đổi chúng.
- Cách lựa chọn ảnh hưởng đến cơ hội, cộng đồng hoặc thông tin.
- Một ví dụ progression mở ra hành động hay mục tiêu mới.
- Cách lưu và khôi phục trạng thái chỉ khi cần cho trải nghiệm đã chốt.
- Tiêu chí kiểm thử dựa trên các câu hỏi nghiệm thu ở Mục 13.

Không cần đặc tả toàn bộ các hệ thống trong một lượt. Bắt đầu bằng các luật đủ để tạo được một vòng chơi hoàn chỉnh, sau đó mở rộng theo kết quả prototype.

## 16. Thuật ngữ

| Thuật ngữ | Ý nghĩa trong tài liệu |
| :--- | :--- |
<<<<<<< HEAD
| Core Experience | Cảm nhận và giá trị lặp lại mà người chơi tìm đến trong Banyan Days. |
=======
| Core Experience | Cảm nhận và giá trị lặp lại mà người chơi tìm đến trong Start Again. |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Core Loop | Chuỗi hành động lặp lại để người chơi đạt một mục tiêu gameplay và thấy kết quả. |
| Meaningful Choice | Quyết định tạo khác biệt nhận biết được trong chi phí, cách tiếp cận, quan hệ, thông tin, tiến triển hoặc mục tiêu sau đó. |
| Progression | Thay đổi giúp người chơi có thêm khả năng, cơ hội, hiểu biết hoặc trạng thái mới. |
| Restart / Reset | Cơ chế bắt đầu lại một lượt chơi và quyết định giữ/mất tiến trình; hiện không thuộc baseline. |
| Lát cắt trải nghiệm | Phạm vi nhỏ nhưng liền mạch, đủ để kiểm chứng một phần lời hứa của game. |

---

*Hết tài liệu Game Core & Core Experience.*
