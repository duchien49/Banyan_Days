## Lời dẫn và nguyên tắc xây dựng tài liệu

<<<<<<< HEAD
Game Vision không đơn thuần là tài liệu mô tả một trò chơi. Đây là tài liệu xác định Banyan Days muốn trở thành game như thế nào, muốn mang lại trải nghiệm gì cho người chơi và cần dựa vào những nguyên tắc nào để đưa ra quyết định phát triển nhất quán.  
=======
Game Vision không đơn thuần là tài liệu mô tả một trò chơi. Đây là tài liệu xác định Start Again muốn trở thành game như thế nào, muốn mang lại trải nghiệm gì cho người chơi và cần dựa vào những nguyên tắc nào để đưa ra quyết định phát triển nhất quán.  
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
Tài liệu này được xây dựng nhằm trở thành điểm tham chiếu chung cho Game Designer, Programmer, Artist, UI/UX Designer, QA và Project Manager trong suốt quá trình phát triển dự án.

## **1.1. Thông tin tài liệu**

| Thuộc tính | Nội dung |
| ----- | ----- |
<<<<<<< HEAD
| Tên tài liệu | Game Vision Document — Banyan Days |
| Tagline chính | A Place to Begin Again. |
| Tagline marketing phụ | Build a Life. Rebuild What Matters. |
=======
| Tên tài liệu | Game Vision Document — Start Again |
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
| Phiên bản | 1.1 |
| Trạng thái | Baseline Vision — premise đã được đối chiếu với Story v1.1; tiếp tục rà soát các tài liệu liên quan  |
| Mục đích | Thống nhất tầm nhìn sản phẩm, trải nghiệm người chơi, Design Pillars và nguyên tắc ra quyết định  |
| Phạm vi | Tầm nhìn sản phẩm và nguyên tắc phát triển game |
| Đối tượng sử dụng | Project Manager, Game Designer, Programmer, Artist, Story/Narrative, UI/UX, QA  |
| Công nghệ | Godot; game 2D Stylized Pixel Art, dùng Camera A cố định 3/4 từ trên xuống theo Art Vision |
| Người phê duyệt | Project Manager / Game Design  |
| Ngày phê duyệt | 30/11/2026 |
| Ngày cập nhật | 01/12/2026 |

## **1.2. Mục đích và phạm vi**

<<<<<<< HEAD
Game Vision xác định Banyan Days muốn trở thành trò chơi như thế nào, muốn người chơi cảm nhận điều gì và những nguyên tắc nào cần được giữ vững trong suốt quá trình phát triển. Đây là điểm tham chiếu chung để đánh giá ý tưởng, tính năng, nội dung, mỹ thuật và quyết định kỹ thuật.
=======
Game Vision xác định Start Again muốn trở thành trò chơi như thế nào, muốn người chơi cảm nhận điều gì và những nguyên tắc nào cần được giữ vững trong suốt quá trình phát triển. Đây là điểm tham chiếu chung để đánh giá ý tưởng, tính năng, nội dung, mỹ thuật và quyết định kỹ thuật.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Tài liệu trả lời các câu hỏi: Vì sao dự án tồn tại? Trải nghiệm nào là trọng tâm? Người chơi mục tiêu là ai ở mức giả thuyết? Giá trị nào định hình thiết kế? Nhóm cần ưu tiên điều gì để tạo ra sản phẩm hoàn chỉnh trong nguồn lực hiện có?

| Tài liệu liên quan | Phạm vi chịu trách nhiệm |
| :---- | :---- |
| Game Vision | WHY — định hướng sản phẩm, trải nghiệm mong muốn và nguyên tắc ra quyết định. |
| Game Core & Core Experience | WHAT / HOW IT FEELS — trải nghiệm cốt lõi, hành vi chính và gameplay loop. |
| GDD / Game System | HOW — cơ chế, luật chơi, thông số, tương tác và quy tắc vận hành hệ thống. |
| Story Document / Story Bible | Cốt truyện, nhân vật, bối cảnh, sự kiện, chủ đề và canon. |
| Art Vision | Ngôn ngữ thị giác, phong cách hình ảnh, màu sắc, môi trường, nhân vật, UI và âm thanh. |
| Technical Design | Cách tổ chức và triển khai bằng Godot, scene, script, dữ liệu và công cụ. |
| Roadmap / Production Board | Thứ tự thực hiện, phân công, phụ thuộc, timeline và tiêu chí bàn giao. |

**2.1. Vision Statement**  
***“Trở về để bắt đầu lại — xây dựng một cuộc sống mới, đối mặt với những sự thật bị che giấu và tự quyết định con đường mình sẽ đi.”***

Câu tuyên bố kết nối ba trục định hướng: hành trình trở về và làm lại cuộc đời; quá trình xây dựng cuộc sống/khởi nghiệp tại quê nhà; và việc dần đối diện với những góc khuất, sự thật khắc nghiệt trong xã hội hiện đại. Đây là định vị trải nghiệm, không phải tóm tắt toàn bộ cốt truyện hay lời hứa về số lượng nhánh kết thúc.

**2.2. Product Vision**  
<<<<<<< HEAD
Banyan Days là một trò chơi 2D lấy bối cảnh thế giới hiện thực, xoay quanh hành trình một nhân vật trở về quê và bắt đầu xây dựng lại cuộc sống thông qua con đường khởi nghiệp. Trong quá trình đó, người chơi từng bước tham gia vào đời sống địa phương, phát triển công việc và các mối quan hệ, đồng thời khám phá những vấn đề, mâu thuẫn và sự thật khắc nghiệt ẩn sau vẻ bình dị của cộng đồng.
=======
Start Again là một trò chơi 2D lấy bối cảnh thế giới hiện thực, xoay quanh hành trình một nhân vật trở về quê và bắt đầu xây dựng lại cuộc sống thông qua con đường khởi nghiệp. Trong quá trình đó, người chơi từng bước tham gia vào đời sống địa phương, phát triển công việc và các mối quan hệ, đồng thời khám phá những vấn đề, mâu thuẫn và sự thật khắc nghiệt ẩn sau vẻ bình dị của cộng đồng.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Trò chơi hướng đến sự kết hợp giữa trải nghiệm xây dựng/phát triển, mô phỏng đời sống và kể chuyện có chiều sâu. Yếu tố bí ẩn và kịch tính được dùng để tạo tò mò, thúc đẩy khám phá và làm nổi bật các vấn đề xã hội; chúng không biến thế giới game thành vũ trụ Fantasy hay siêu nhiên. Nền tảng của thế giới vẫn là đời sống con người và những vấn đề có thể tồn tại trong xã hội hiện đại.

Người chơi cần cảm nhận được mối liên hệ giữa công sức bỏ ra, quyết định được đưa ra và sự thay đổi trong cuộc sống của nhân vật cũng như môi trường xung quanh. Tầm nhìn ưu tiên một hành trình có ý nghĩa và nhất quán hơn số lượng tính năng.

**2.3. Elevator Pitch**  
<<<<<<< HEAD
Banyan Days là game 2D kể về hành trình trở về quê để khởi nghiệp và làm lại cuộc đời. Người chơi từng bước xây dựng công việc, hòa nhập với cuộc sống địa phương và khám phá những câu chuyện phía sau cộng đồng tưởng chừng bình yên. Bên cạnh cảm giác phát triển và tiến bộ, trò chơi khai thác những góc khuất của xã hội hiện đại bằng sắc thái bí ẩn, kịch tính nhưng vẫn đặt trong một thế giới gần gũi và hiện thực.
=======
Start Again là game 2D kể về hành trình trở về quê để khởi nghiệp và làm lại cuộc đời. Người chơi từng bước xây dựng công việc, hòa nhập với cuộc sống địa phương và khám phá những câu chuyện phía sau cộng đồng tưởng chừng bình yên. Bên cạnh cảm giác phát triển và tiến bộ, trò chơi khai thác những góc khuất của xã hội hiện đại bằng sắc thái bí ẩn, kịch tính nhưng vẫn đặt trong một thế giới gần gũi và hiện thực.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

**2.4. Experience Promise**

| Lời hứa | Người chơi cần cảm nhận | Nguyên tắc thể hiện |
| :---- | :---- | :---- |
| Một khởi đầu có mục đích | Việc trở về quê và bắt đầu lại có lý do, mục tiêu và ý nghĩa. | Động lực nhân vật cần được kể rõ, không dựa vào giải thích mơ hồ. |
| Nỗ lực tạo ra thay đổi | Hành động góp phần phát triển công việc, cuộc sống hoặc trạng thái câu chuyện. | Tiến triển phải nhận biết được, không chỉ tăng chỉ số. |
| Một cộng đồng có chiều sâu | Nhân vật và địa điểm có đời sống, quan hệ và vấn đề riêng. | Nội dung nhất quán, có nguyên nhân và hệ quả. |
| Khám phá dẫn đến nhận thức mới | Người chơi dần hiểu con người, sự kiện và vấn đề ẩn phía sau. | Bí ẩn cần được gieo, phát triển và hé lộ có chủ đích. |
| Quyết định có trọng lượng | Người chơi hiểu các quyết định quan trọng và tác động của chúng. | Không hứa hẹn phân nhánh lớn nếu nội dung/nguồn lực chưa hỗ trợ. |

**3.1. Nền tảng thể loại**  
<<<<<<< HEAD
Banyan Days không nên được định vị bằng một danh sách thể loại dài. Các yếu tố thể loại chỉ có giá trị khi mô tả đúng hoạt động người chơi thực hiện và cùng phục vụ một trải nghiệm thống nhất.
=======
Start Again không nên được định vị bằng một danh sách thể loại dài. Các yếu tố thể loại chỉ có giá trị khi mô tả đúng hoạt động người chơi thực hiện và cùng phục vụ một trải nghiệm thống nhất.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

| Thành phần | Vai trò | Nguyên tắc |
| :---- | :---- | :---- |
| Life Simulation | Tạo cảm giác sống, làm việc và tham gia đời sống cộng đồng. | Hoạt động đời sống cần có mục đích và liên kết với hành trình. |
| Business / Development Simulation | Thể hiện quá trình bắt đầu, vận hành và phát triển hoạt động khởi nghiệp. | Cơ chế quản lý cụ thể phải được chốt trong Game Core/GDD. |
| Narrative-driven Experience | Dẫn dắt hành trình nhân vật và các vấn đề xã hội. | Cốt truyện có động lực, nhịp độ và tính nhất quán. |
| Mystery / Drama Elements | Tạo tò mò, căng thẳng và chiều sâu câu chuyện. | Là sắc thái kể chuyện trong thế giới hiện thực. |
| Progression | Cho thấy nhân vật, công việc và hành trình thay đổi. | Tiến triển phải có ý nghĩa, không chỉ là chỉ số. |

**3.2. Bản sắc cốt lõi**

* Bối cảnh hiện thực: xã hội, con người và đời sống hiện đại là nền tảng của thế giới game.  
* Trở về và làm lại: hành trình nhân vật gắn với quê nhà, khởi nghiệp và xây dựng lại cuộc sống.  
* Phát triển song hành với khám phá: quá trình xây dựng cuộc sống đi cùng việc tìm hiểu cộng đồng và những sự thật phía sau.  
* Bí ẩn có cơ sở hiện thực: kịch tính đến từ con người, hoàn cảnh, mâu thuẫn và vấn đề xã hội; không mặc định có phép thuật hay thế lực siêu nhiên.  
* Quy mô có kiểm soát: ưu tiên chiều sâu của trải nghiệm đại diện hơn mở rộng quá nhiều hệ thống.

<<<<<<< HEAD
**3.3. Những điều Banyan Days không hướng tới**
=======
**3.3. Những điều Start Again không hướng tới**
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

* Không phải game Fantasy thuần túy hoặc một thế giới siêu nhiên.  
* Không lấy chiến đấu, phép thuật hay phiêu lưu giả tưởng làm bản sắc mặc định.  
* Không mặc định là mô phỏng kinh doanh chuyên sâu với hàng loạt biến số tài chính.  
* Không hứa hẹn thế giới mở rộng lớn, hàng trăm NPC có lịch trình phức tạp hoặc cốt truyện phân nhánh sâu khi chưa có căn cứ sản xuất.  
* Không dùng vấn đề xã hội chỉ như chi tiết gây sốc; nội dung cần có ngữ cảnh, hệ quả và thái độ kể chuyện có trách nhiệm.

**4.1. Chủ đề trung tâm**  
Chủ đề trung tâm là cơ hội làm lại cuộc đời và cái giá của việc xây dựng một tương lai mới trong một xã hội có những bất công, áp lực và sự thật không dễ đối diện. Hành trình trở về quê không chỉ là thay đổi địa điểm sống; đó là điểm khởi đầu để nhân vật đối diện với bản thân, cộng đồng và những vấn đề rộng hơn.

**4.2. Bối cảnh hiện thực với sắc thái bí ẩn**  
<<<<<<< HEAD
Thế giới Banyan Days phải được nhận diện là thế giới gần với đời sống thực. Địa điểm, nhân vật, sự kiện và các yếu tố trình bày có thể được cách điệu để tạo bản sắc, nhưng không được khiến người chơi hiểu nhầm rằng trò chơi diễn ra trong vũ trụ Fantasy.
=======
Thế giới Start Again phải được nhận diện là thế giới gần với đời sống thực. Địa điểm, nhân vật, sự kiện và các yếu tố trình bày có thể được cách điệu để tạo bản sắc, nhưng không được khiến người chơi hiểu nhầm rằng trò chơi diễn ra trong vũ trụ Fantasy.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Sắc thái bí ẩn được tạo ra thông qua thông tin chưa đầy đủ, hành vi khó hiểu, mâu thuẫn lợi ích, bí mật cá nhân hoặc vấn đề xã hội bị che giấu. Kịch tính cần xuất phát từ nguyên nhân có thể hiểu được trong bối cảnh.

**4.3. Nguyên tắc kể chuyện**

* Nhân vật chính cần có động lực rõ ràng cho việc trở về quê và bắt đầu khởi nghiệp; nguyên nhân cụ thể phải tuân theo Story Document.  
* Các vấn đề xã hội cần được thể hiện qua nhân vật, hoàn cảnh và hệ quả cụ thể, tránh biến thành lời thuyết giảng.  
* NPC cần có vai trò, mục tiêu và quan hệ phù hợp; không phải nhân vật nào cũng cần tuyến truyện lớn.  
* Bí mật và thông tin quan trọng cần được hé lộ có nhịp độ, có dấu hiệu dẫn dắt và có thể giải thích khi người chơi nhìn lại.  
* Không tự ý thêm, xóa hoặc thay đổi canon khi thiết kế tính năng. Mọi thay đổi ảnh hưởng cốt truyện phải được ghi nhận và phê duyệt.  
* Mức độ tác động của lựa chọn lên câu chuyện phải phù hợp quy mô nội dung và khả năng kiểm thử.

**4.4. Phân định Vision và Story**  
Game Vision xác định vai trò của câu chuyện và cảm xúc mà trò chơi muốn tạo ra. Story Document chịu trách nhiệm về sự kiện, nhân vật, quan hệ, diễn biến, bí mật và canon cụ thể. Story v1.1 đã được đối chiếu với Vision/Core; khi canon thay đổi, cần rà lại để bảo đảm Vision không diễn giải sai hoặc bổ sung nội dung ngoài ý đồ tác giả.

**5.1. Nhóm người chơi giả định**  
Khảo sát dự án hiện ghi nhận khoảng 47 người tham gia, phần lớn ở độ tuổi 18–22 và có tần suất chơi game khoảng 3–4 lần mỗi tuần. Đây là tín hiệu tham khảo ban đầu, chưa đủ để đại diện toàn bộ thị trường hoặc khẳng định chắc chắn chân dung người chơi.

| Nhóm giả định | Nhu cầu / động lực | Điều cần kiểm chứng |
| :---- | :---- | :---- |
| Nhóm ưu tiên | Thích game có tiến trình rõ, hoạt động xây dựng/phát triển, khám phá thế giới và câu chuyện có chiều sâu. | Có hứng thú với chủ đề trở về quê, khởi nghiệp và đời sống cộng đồng không? |
| Nhóm bổ trợ | Thích mô phỏng đời sống, tương tác NPC, trải nghiệm thư giãn có mục tiêu hoặc câu chuyện xã hội. | Mức quan tâm đến quản lý công việc, quan hệ và tình huống kịch tính. |
| Không phải trọng tâm mặc định | Ưu tiên nhịp độ cao, cạnh tranh hoặc chiến đấu liên tục. | Không tối ưu cho nhóm này nếu nhu cầu không thuộc core experience. |

**5.2. Giả thuyết động lực**

* Muốn thấy nỗ lực của mình tạo ra thay đổi cụ thể.  
* Muốn khám phá một cộng đồng có con người, câu chuyện và bí mật đáng quan tâm.  
* Muốn trải nghiệm cảm giác tự xây dựng công việc hoặc cuộc sống từ điểm khởi đầu.  
* Muốn hiểu nguyên nhân và hệ quả của những vấn đề được đặt ra trong câu chuyện.  
* Muốn có nhịp chơi đủ thư giãn để tham gia đời sống nhưng vẫn có mục tiêu tiếp tục.

**5.3. Cách xác nhận**

1. Hoàn thiện prototype thể hiện rõ hoạt động đại diện cho trải nghiệm chính.  
2. Tuyển người chơi phù hợp với giả thuyết mục tiêu, không chỉ dựa vào thành viên hoặc bạn bè trong nhóm.  
3. Quan sát hành vi trước khi giải thích ý đồ: họ tự chọn làm gì, mắc kẹt ở đâu và muốn tiếp tục vì điều gì.  
4. Phỏng vấn sau phiên chơi về mức độ hiểu mục tiêu, cảm giác tiến triển, sự quan tâm đến câu chuyện và hoạt động họ muốn lặp lại.  
5. Cập nhật chân dung người chơi dựa trên bằng chứng.

Design Pillars là nguyên tắc dùng để lựa chọn giữa các phương án thiết kế. Mỗi tính năng lớn cần giải thích được nó hỗ trợ trụ cột nào và tạo giá trị gì cho trải nghiệm.

**Pillar 1 — Build a New Beginning: Xây dựng một khởi đầu mới**  
Người chơi cảm nhận hành trình bắt đầu lại thông qua mục tiêu và thay đổi cụ thể trong cuộc sống/công việc của nhân vật.

* Ưu tiên hoạt động giúp người chơi xây dựng, cải thiện hoặc duy trì điều có ý nghĩa.  
* Tiến triển cần thể hiện bằng thay đổi nhận biết được.  
* Tránh chuỗi thao tác lặp lại không có quyết định hoặc kết quả đáng kể.  
* Kiểm chứng: người chơi chỉ ra điều gì đã thay đổi nhờ hành động của mình.

**Pillar 2 — A Living Community: Cộng đồng có đời sống**  
Quê nhà không chỉ là phông nền. Địa điểm, NPC và mối quan hệ góp phần tạo cảm giác về cộng đồng có đời sống và vấn đề riêng.

* Mỗi nhân vật/địa điểm cần có vai trò rõ trong trải nghiệm hoặc câu chuyện.  
* Tương tác có phản hồi dễ hiểu và phù hợp bối cảnh.  
* Ưu tiên chiều sâu và nhất quán hơn số lượng NPC/địa điểm.  
* Kiểm chứng: người chơi nhớ và mô tả được nét đặc trưng của cộng đồng.

**Pillar 3 — Mystery Rooted in Reality: Bí ẩn bắt nguồn từ hiện thực**  
Sự tò mò và kịch tính khiến người chơi muốn tìm hiểu điều gì thực sự xảy ra, nhưng vẫn tin các sự kiện thuộc về thế giới hiện thực.

* Gieo manh mối và câu hỏi có chủ đích; thông tin hé lộ cần liên kết.  
* Xung đột xuất phát từ con người, lợi ích, hoàn cảnh hoặc vấn đề xã hội đã xây dựng.  
* Không lạm dụng cú sốc hoặc twist không có chuẩn bị.  
* Kiểm chứng: người chơi tò mò, đưa ra giả thuyết và thấy thông tin hé lộ có cơ sở.

**Pillar 4 — Meaningful Progress and Decisions: Tiến triển và quyết định có ý nghĩa**  
Người chơi hiểu hành động và quyết định đóng góp gì cho mục tiêu trước mắt hoặc hành trình dài hơn.

* Phản hồi giúp người chơi hiểu kết quả hành động.  
* Quyết định quan trọng có khác biệt thực tế tương xứng với mức độ nhấn mạnh.  
* Không tạo lựa chọn giả chỉ để tăng số lượng hội thoại/nhánh.  
* Kiểm chứng: người chơi giải thích được lý do chọn và điều thay đổi sau đó.

**Pillar 5 — Finish the Experience: Hoàn thiện trải nghiệm**  
Ưu tiên lát cắt gameplay nhỏ nhưng liền mạch, có thể chơi, kiểm thử và đánh giá, thay vì nhiều tính năng dở dang.

* Tích hợp sớm các thành phần cần thiết cho luồng chơi hoàn chỉnh.  
* Ưu tiên chức năng cốt lõi, khả năng hiểu và độ ổn định trước trang trí.  
* Đánh giá chi phí sản xuất, tích hợp, sửa lỗi và bảo trì trước khi nhận thêm tính năng.  
* Kiểm chứng: người ngoài nhóm có thể tự trải nghiệm mục tiêu thử nghiệm qua một bản build.

**6.1. Thứ tự ưu tiên khi các Pillar xung đột**

1. Bảo đảm phạm vi có thể hoàn thành và tạo được bản chơi thử.  
2. Bảo vệ trải nghiệm xây dựng một khởi đầu mới và tiến triển có ý nghĩa.  
3. Bảo đảm câu chuyện, cộng đồng và sắc thái bí ẩn nhất quán với thế giới hiện thực.  
4. Tăng chiều sâu lựa chọn và tương tác khi có đủ nguồn lực.  
5. Mở rộng nội dung, biến thể và polish sau khi trải nghiệm nền tảng ổn định.

**7.1. Trải nghiệm mong muốn**  
<<<<<<< HEAD
Banyan Days hướng tới sự đan xen giữa cảm giác xây dựng/phát triển và động lực khám phá câu chuyện. Người chơi nên thấy mình đang từng bước tạo dựng một cuộc sống mới, đồng thời có lý do để quan tâm đến con người và những sự việc diễn ra xung quanh.
=======
Start Again hướng tới sự đan xen giữa cảm giác xây dựng/phát triển và động lực khám phá câu chuyện. Người chơi nên thấy mình đang từng bước tạo dựng một cuộc sống mới, đồng thời có lý do để quan tâm đến con người và những sự việc diễn ra xung quanh.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

| Chặng trải nghiệm | Cảm nhận cần hướng tới | Câu hỏi kiểm chứng |
| :---- | :---- | :---- |
| Tiếp cận câu chuyện | Hiểu bối cảnh khởi đầu và lý do nhân vật bắt đầu hành trình. | Người chơi hiểu vì sao nhân vật trở về và điều họ hướng tới không? |
| Bắt đầu hành động | Hiểu hoạt động chính và mục tiêu gần nhất. | Người chơi tự biết nên làm gì tiếp theo không? |
| Xây dựng và phát triển | Nhận ra nỗ lực tạo ra kết quả. | Người chơi thấy điều gì được cải thiện hoặc mở ra không? |
| Tham gia cộng đồng | Quan tâm đến NPC, địa điểm và quan hệ. | Người chơi có lý do tương tác ngoài phần thưởng tức thời không? |
| Khám phá vấn đề | Tò mò và muốn hiểu sự thật phía sau sự kiện. | Manh mối có tạo tò mò mà không gây khó hiểu không? |
| Tiếp tục hành trình | Có mục tiêu tiếp theo và mong muốn tiếp tục. | Người chơi tự nêu được điều muốn làm tiếp không? |

**7.2. Nguyên tắc gameplay cấp Vision**

* Hoạt động chính phải gắn với chủ đề trở về, xây dựng cuộc sống và khởi nghiệp; hoạt động cụ thể được chốt trong Game Core.  
* Mỗi hoạt động cần có mục đích, phản hồi và kết quả dễ hiểu.  
* Tiến triển nên mở ra thay đổi về khả năng, lựa chọn, nội dung hoặc trạng thái phù hợp với thiết kế thực tế.  
* Hoạt động đời sống và nội dung kể chuyện cần bổ trợ nhau, tránh tạo hai trò chơi tách rời.  
* Độ phức tạp tăng dần theo khả năng tiếp nhận của người chơi.  
* Không đưa cơ chế chiến đấu, phép thuật, crafting, farming, kinh tế hoặc hệ thống phổ biến khác vào Vision như tính năng đã xác nhận nếu Game Core chưa xác định.

**7.3. Ranh giới với Game Core**  
Game Vision không tự định nghĩa core loop chính xác. Game Core and Core Experience sẽ xác định hành động lặp lại thường xuyên nhất, vòng lặp ngắn/trung/dài hạn, nhịp độ, cảm xúc theo từng giai đoạn và quan hệ giữa hoạt động khởi nghiệp, đời sống, tương tác và khám phá cốt truyện.

**8.1. Thế giới**  
Thế giới cần tạo cảm giác gần gũi, có tính đời sống và có dấu ấn địa phương. Khu vực, công trình, đồ vật, hoạt động và nhân vật cần phục vụ cảm nhận về một cộng đồng cụ thể thay vì chỉ là phông nền để di chuyển.

**8.2. Sắc thái cảm xúc**

| Lớp cảm xúc | Vai trò |
| :---- | :---- |
| Gần gũi và đời thường | Tạo nền tảng để người chơi tin vào thế giới và quan tâm đến cuộc sống tại đây. |
| Hy vọng và nỗ lực | Thể hiện động lực làm lại và cảm giác tiến triển. |
| Tò mò và bất an | Dẫn dắt khám phá những vấn đề chưa được nói ra. |
| Kịch tính và suy ngẫm | Giúp người chơi đối diện sự thật và hệ quả của vấn đề xã hội. |

Không nên duy trì sắc thái u tối hoặc căng thẳng liên tục. Sự tương phản giữa đời sống bình thường, hy vọng và những sự thật khó khăn có thể tạo nhịp cảm xúc hiệu quả hơn.

**8.3. Quan hệ với Art Vision**  
Game Vision xác định thế giới là hiện thực và có sắc thái bí ẩn/kịch tính. Art Vision v1.0 chuyển định hướng thành ngôn ngữ hình ảnh 2D Stylized Pixel Art với Camera A, tỷ lệ, palette, ánh sáng, môi trường, nhân vật, UI và animation. Mỹ thuật có thể cách điệu nhưng không làm sai lệch bản chất hiện thực của bối cảnh. Runtime test Godot được ghi riêng trong Art Style Prototype Report.

**9.1. Tầm nhìn dài hạn và MVP**  
<<<<<<< HEAD
Tầm nhìn dài hạn mô tả trải nghiệm Banyan Days muốn hướng tới. MVP là phạm vi nhỏ nhất đủ hoàn chỉnh để kiểm chứng các giả thuyết quan trọng. MVP phải có luồng chơi liền mạch để người chơi hiểu mục tiêu, thực hiện hành động, nhận kết quả và biết bước tiếp theo.
=======
Tầm nhìn dài hạn mô tả trải nghiệm Start Again muốn hướng tới. MVP là phạm vi nhỏ nhất đủ hoàn chỉnh để kiểm chứng các giả thuyết quan trọng. MVP phải có luồng chơi liền mạch để người chơi hiểu mục tiêu, thực hiện hành động, nhận kết quả và biết bước tiếp theo.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

**9.2. Nguyên tắc xác định MVP**

* Chọn lát cắt đại diện cho hành trình trở về và bắt đầu xây dựng cuộc sống.  
* Chỉ đưa vào hệ thống cần thiết để người chơi trải nghiệm hoạt động cốt lõi đã chốt trong Game Core.  
* Có đủ bối cảnh và nội dung để hiểu động lực, nhưng không cần sản xuất toàn bộ cốt truyện.  
* Chỉ đưa vào NPC, địa điểm và tương tác có vai trò trực tiếp đối với lát cắt trải nghiệm.  
* Có điểm bắt đầu, mục tiêu thử nghiệm, trạng thái kết thúc và cách thu thập phản hồi.  
* Không mở rộng tính năng nếu chưa xác định giá trị, phụ thuộc, chi phí và tiêu chí hoàn thành.

**9.3. Khung ưu tiên MoSCoW**

| Mức | Định nghĩa áp dụng |
| :---- | :---- |
| MUST HAVE | Thành phần không thể thiếu để kiểm chứng lát cắt trải nghiệm; thiếu nó người chơi không thể hiểu hoặc hoàn thành luồng thử nghiệm. |
| SHOULD HAVE | Thành phần cải thiện đáng kể độ rõ ràng, cảm xúc hoặc khả năng đánh giá nhưng có thể lùi. |
| COULD HAVE | Nội dung, biến thể hoặc polish có giá trị nhưng không quyết định kiểm chứng giả thuyết chính. |
| OUT OF SCOPE | Tính năng lớn chưa có căn cứ, không phục vụ mục tiêu thử nghiệm hoặc vượt nguồn lực. |

Không chốt danh sách tính năng MVP trong Game Vision. Danh sách đó phải được xây dựng từ Game Core, Game System, năng lực nhóm và Production Board.

**10.1. Nguyên tắc**  
Không đặt KPI định lượng tùy ý khi chưa có baseline. Trước tiên xác định giả thuyết, quan sát người chơi và ghi nhận mức cơ sở; sau đó nhóm mới thống nhất ngưỡng mục tiêu.

**10.2. Nhóm chỉ số đề xuất**

| Điều cần đánh giá | Cách kiểm chứng | Thời điểm |
| :---- | :---- | :---- |
| Hiểu động lực nhân vật | Yêu cầu người chơi mô tả lý do nhân vật bắt đầu hành trình. | Sau phần mở đầu. |
| Hiểu mục tiêu hiện tại | Quan sát người chơi tự nêu mục tiêu và hành động tiếp theo. | Đầu phiên chơi. |
| Hiểu hoạt động cốt lõi | Quan sát khả năng tự thực hiện vòng gameplay đại diện. | Prototype. |
| Cảm nhận tiến triển | Hỏi điều gì đã thay đổi sau hoạt động. | Sau một mốc phát triển. |
| Quan tâm cộng đồng/câu chuyện | Ghi nhận NPC, địa điểm hoặc tình tiết người chơi chủ động nhắc đến. | Cuối phiên chơi. |
| Hiệu quả bí ẩn | Hỏi người chơi tò mò điều gì và manh mối nào gợi ra suy đoán. | Sau nội dung có chủ đích. |
| Khả năng hoàn thành | Kiểm thử luồng chơi từ đầu đến cuối, ghi nhận lỗi chặn. | Mỗi bản build. |
| Khả năng sản xuất | Theo dõi tiến độ, việc bị chặn, lỗi tồn đọng và chi phí tích hợp. | Mỗi sprint/tuần. |

**10.3. Definition of Done cho prototype**

* Build khởi chạy được và người chơi có thể bắt đầu phiên thử nghiệm.

* Có thể trải nghiệm hành động đại diện cho giả thuyết cần kiểm chứng.

* Trạng thái, phản hồi và điều kiện kết thúc thử nghiệm hoạt động đúng.

* Có hướng dẫn vừa đủ để người chơi hiểu nhiệm vụ mà không cần thành viên nhóm điều khiển hộ.

* Có cách ghi nhận hành vi, phản hồi và lỗi.

* Nhóm biết kết quả thử nghiệm sẽ dẫn đến quyết định thiết kế nào.

**11.1. Non-Goals**

<<<<<<< HEAD
* Không biến Banyan Days thành game Fantasy chỉ vì sử dụng thủ pháp hình ảnh cách điệu.  
=======
* Không biến Start Again thành game Fantasy chỉ vì sử dụng thủ pháp hình ảnh cách điệu.  
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
* Không triển khai mọi thể loại hoặc hệ thống có thể liên tưởng từ Life Simulation hay RPG.  
* Không xây dựng thế giới quá rộng trước khi một khu vực đại diện có trải nghiệm hoàn chỉnh.  
* Không tạo hàng loạt NPC, nhiệm vụ hoặc nhánh truyện nếu không có vai trò rõ ràng.  
* Không dùng vấn đề xã hội chỉ để gây sốc hoặc tạo bi kịch thiếu chiều sâu.  
* Không ưu tiên số lượng tính năng hơn khả năng tích hợp, kiểm thử và hoàn thiện.  
* Không mở rộng MVP bằng ý tưởng chưa được đánh giá tác động đến timeline và nguồn lực.

**11.2. Design Guardrails**  
Một đề xuất cần được xem xét lại nếu:

1. Không thể giải thích nó hỗ trợ trải nghiệm trở về, xây dựng cuộc sống, cộng đồng hoặc khám phá câu chuyện như thế nào.  
2. Làm thế giới lệch khỏi nền tảng hiện thực đã thống nhất.  
3. Tạo hệ thống phụ nhưng không cải thiện trải nghiệm cốt lõi.  
4. Làm tăng đáng kể khối lượng nội dung, UI, animation, cân bằng hoặc kiểm thử mà không có giá trị tương xứng.  
5. Mâu thuẫn với canon hoặc làm thay đổi động lực nhân vật mà chưa được phê duyệt.  
6. Làm chậm việc tạo ra bản build có thể chơi và đánh giá.  
7. Không có tiêu chí rõ ràng để xác định tính năng đã hoàn thành hoặc có hiệu quả.

**11.3. Quy trình thay đổi**  
Đề xuất → đánh giá giá trị đối với Vision → kiểm tra ảnh hưởng đến Story, Game Core, Art và Technical Design → đánh giá chi phí/rủi ro → thử nghiệm hoặc phê duyệt → cập nhật tài liệu liên quan. Thay đổi ảnh hưởng premise, core experience, canon hoặc MVP phải được Project Manager/Game Design điều phối và nhóm thống nhất.

| Rủi ro | Ảnh hưởng | Hướng giảm thiểu |
| :---- | :---- | :---- |
| Vision không khớp Story | Định vị và trải nghiệm kể chuyện sai lệch. | Đối chiếu premise, động lực nhân vật và chủ đề với Story Document. |
| Vision không khớp Game Core | Gameplay không thực hiện lời hứa sản phẩm. | Chốt hành động chính và core loop; cập nhật Vision nếu cần. |
| Quá nhiều yếu tố thể loại | Phạm vi phình to, trải nghiệm thiếu trọng tâm. | Xác định hoạt động ưu tiên và loại bỏ tính năng không phục vụ nó. |
| Chủ đề xã hội bị xử lý hời hợt | Câu chuyện mất thuyết phục hoặc khai thác bi kịch thiếu trách nhiệm. | Xây dựng ngữ cảnh, hệ quả và kiểm tra tính nhạy cảm. |
| Quy mô vượt năng lực nhóm | Không hoàn thiện được bản chơi có chất lượng. | Chia nhỏ lát cắt, tích hợp sớm và quản lý phạm vi. |
| Mỹ thuật bị hiểu thành Fantasy | Hình ảnh có thể làm sai lệch định vị hiện thực. | Đã ghi Camera A, thế giới hiện đại và cổng nghiệm thu trong Art Vision v1.0; tiếp tục áp dụng checklist cho từng asset. |
| Thiếu tiêu chí nghiệm thu | Khó xác định khi nào tính năng/prototype hoàn thành. | Gắn tiêu chí kiểm thử với từng mục tiêu và task. |

| Định hướng Vision | Tài liệu chuyển hóa | Câu hỏi cần trả lời |
| :---- | :---- | :---- |
| Trở về và làm lại cuộc đời | Story Document | Động lực, biến cố khởi đầu và hành trình nhân vật là gì? |
| Khởi nghiệp / xây dựng cuộc sống | Game Core, GDD, Game System | Người chơi thực hiện hoạt động gì, ra quyết định nào và tiến triển ra sao? |
| Cộng đồng có đời sống | Story, GDD, Art Vision | NPC, địa điểm, tương tác và bối cảnh hỗ trợ trải nghiệm thế nào? |
| Bí ẩn bắt nguồn từ hiện thực | Story Document, Content Design | Manh mối, tiết lộ và nhịp kịch tính được tổ chức ra sao? |
| Tiến triển và quyết định có ý nghĩa | Game Core, GDD, Game System | Hành động và quyết định tạo ra thay đổi gì? |
| Hoàn thiện trải nghiệm trong phạm vi nhỏ | Roadmap, Production Board, QA | Lát cắt MVP gồm gì, ai làm, khi nào xong và nghiệm thu thế nào? |
| Thế giới hiện thực, mỹ thuật cách điệu | Art Vision | Ngôn ngữ hình ảnh nào tạo bản sắc mà không biến bối cảnh thành Fantasy? |

Nếu phát hiện mâu thuẫn giữa các tài liệu, không âm thầm sửa một bên. Cần ghi nhận tên tài liệu, phiên bản, vị trí, mô tả mâu thuẫn, ảnh hưởng, phương án và quyết định cuối cùng.   
Game Vision chốt định hướng sản phẩm ở cấp cao nhưng không tự điền các chi tiết thuộc phạm vi tài liệu khác.

| Nội dung cần xác nhận | Tài liệu chịu trách nhiệm | Cách xử lý |
| :---- | :---- | :---- |
| Nguyên nhân cụ thể khiến nhân vật trở về quê; biến cố mở đầu; mục tiêu cốt truyện | Story Document | Giữ đúng canon; điều chỉnh câu chữ Vision nếu có khác biệt. |
| Hoạt động người chơi làm thường xuyên nhất; core loop; nhịp độ | Game Core & Core Experience | Xác định trải nghiệm chính và kiểm tra lời hứa sản phẩm. |
| Cơ chế khởi nghiệp, tài nguyên, kinh tế, nhiệm vụ, quan hệ, lựa chọn | GDD / Game System | Chỉ xác nhận khi có quy tắc và mô tả cụ thể. |
| Phạm vi MVP, timeline, người phụ trách và năng lực triển khai | Production Board / Roadmap | Đánh giá theo nguồn lực thực tế. |
| Phong cách pixel, Camera A, tỷ lệ, màu sắc, animation | Art Vision | Bảo đảm mỹ thuật cách điệu nhưng giữ thế giới hiện thực. |
| Nền tảng phát hành, thời lượng chơi, mô hình kinh doanh | Product / Production Plan | Không tự giả định khi chưa có quyết định. |

**14.1. Quy tắc cập nhật Vision**  
Nếu tài liệu tiếp theo cung cấp bằng chứng cho thấy một chi tiết trong Vision chưa chính xác, Vision phải được cập nhật. Vision là chuẩn định hướng nhưng không bất biến. Mọi thay đổi phải có lý do, phiên bản và ghi nhận quyết định.

<<<<<<< HEAD
Banyan Days là trò chơi 2D phát triển bằng Godot, lấy thế giới hiện thực làm nền tảng. Trò chơi xoay quanh hành trình một nhân vật trở về quê, bắt đầu xây dựng lại cuộc sống thông qua con đường khởi nghiệp, tham gia đời sống cộng đồng và dần khám phá những sự thật khắc nghiệt ẩn sau bề mặt bình dị. Sắc thái bí ẩn và kịch tính tạo động lực khám phá nhưng không biến bối cảnh thành thế giới Fantasy.

Trải nghiệm Banyan Days hướng tới kết hợp cảm giác xây dựng/phát triển với đời sống cộng đồng và kể chuyện có chiều sâu. Người chơi cần hiểu vì sao mình bắt đầu, thấy nỗ lực tạo ra thay đổi, quan tâm đến con người và có động lực tìm hiểu những vấn đề đang diễn ra.
=======
Start Again là trò chơi 2D phát triển bằng Godot, lấy thế giới hiện thực làm nền tảng. Trò chơi xoay quanh hành trình một nhân vật trở về quê, bắt đầu xây dựng lại cuộc sống thông qua con đường khởi nghiệp, tham gia đời sống cộng đồng và dần khám phá những sự thật khắc nghiệt ẩn sau bề mặt bình dị. Sắc thái bí ẩn và kịch tính tạo động lực khám phá nhưng không biến bối cảnh thành thế giới Fantasy.

Trải nghiệm Start Again hướng tới kết hợp cảm giác xây dựng/phát triển với đời sống cộng đồng và kể chuyện có chiều sâu. Người chơi cần hiểu vì sao mình bắt đầu, thấy nỗ lực tạo ra thay đổi, quan tâm đến con người và có động lực tìm hiểu những vấn đề đang diễn ra.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

Năm Design Pillars định hình quyết định thiết kế:

1. Build a New Beginning — Xây dựng một khởi đầu mới.  
2. A Living Community — Cộng đồng có đời sống.  
3. Mystery Rooted in Reality — Bí ẩn bắt nguồn từ hiện thực.  
4. Meaningful Progress and Decisions — Tiến triển và quyết định có ý nghĩa.  
5. Finish the Experience — Hoàn thiện trải nghiệm.

Nguyên tắc sản xuất là ưu tiên một lát cắt gameplay nhỏ nhưng hoàn chỉnh, có thể chơi và kiểm chứng trước khi mở rộng hệ thống, nội dung hoặc phạm vi thế giới. Thành công được đánh giá qua khả năng người chơi hiểu mục tiêu, cảm nhận tiến triển, quan tâm đến cộng đồng/câu chuyện và khả năng nhóm hoàn thiện trải nghiệm trong nguồn lực hiện có.

Bản v1.0 này là baseline để hoàn thiện các tài liệu tiếp theo. Các chi tiết thuộc Game Core, Story, GDD, Game System, Art Vision và Production Plan sẽ được đối chiếu và cập nhật có kiểm soát; không xem cơ chế hoặc phạm vi chưa xác nhận là tính năng đã chốt.

