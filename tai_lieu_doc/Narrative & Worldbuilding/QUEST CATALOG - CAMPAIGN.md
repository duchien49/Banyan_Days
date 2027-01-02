# Banyan Days — Quest Catalog Campaign

## 1. Cách dùng

Tài liệu thiết kế nội dung cho [Campaign Story Bible](CAMPAIGN%20STORY%20BIBLE.md). Cảnh thoại tương ứng nằm trong [Dialogue Script](DIALOGUE%20SCRIPT%20-%20CAMPAIGN.md). Các ID dưới đây là định danh thiết kế. Q_P00 đến Q_C14 được gộp vào luồng MVP, Q_C21 đã có cảnh đối chiếu với Thu. Q_C22 có tương tác với Hạnh và hai hộ. Q_C23 có hai nhánh lựa chọn và điểm hẹn với Bình. Q_C31 có hội thoại xin phép Bình. Q_C32 có đối chiếu với Thu và Bình. Q_C33, Q_C41, Q_C42 và Q_C43 đã có luồng Godot. Q_C51–Q_C53 đã có luồng Godot. Q_C61–Q_C63 có luồng Godot. Q_C71–Q_C73 và Q_E00 đã có luồng truyện Godot. Quest phụ vẫn ở dạng thiết kế. Giữ ID cũ khi đổi tên hiển thị.

### Quy tắc tiến trình

- Quest có trạng thái locked, available, active, completed. Chỉ complete khi mục tiêu đã được xác nhận. Mở lại hội thoại không tạo giao dịch hay thưởng lần hai.
- Quest chính theo thứ tự chương. Quest phụ có thể bỏ qua, hẹn lại hoặc hoàn thành sau. Không yêu cầu điểm thiện cảm tổng để mở cốt truyện.
- Khi người chơi tạm dừng một cuộc trao đổi, giữ các bước đã hoàn thành. Cho phép quay lại tại đúng node. Lựa chọn chưa xác nhận không ghi state.
- Giờ nhận, lời kể và báo cáo là ba loại nguồn khác nhau. Mỗi nguồn có chủ, phạm vi sử dụng và trạng thái đồng thuận. Khi chủ rút đồng ý trước lúc sử dụng, loại nguồn khỏi bản trình bày và tính lại kết luận.
- Luôn có đường tiếp tục bằng nguồn hợp lệ khác, hoặc chờ xác minh thêm. Không tự biến lời từ chối thành lỗi của NPC.
- Chi phí đề xuất là chi phí cơ hội trong lịch kinh doanh. Giá, thời lượng và phần thưởng cụ thể cần thiết kế, cân bằng và kiểm thử trước khi đưa vào runtime.

## 2. Quest chính

Mỗi dòng nêu điểm mở, các bước chơi và điều kiện hoàn thành. Các cảnh dừng hoặc lời giải thích luôn có thể xem lại.

### Q_P00 — Chiếc ghế trống

- Mở khi bắt đầu lượt chơi. Cảnh dọn bàn ở thành phố, nói chuyện với Lâm, chọn cách tự nhắc về quyết định cũ, về chợ gặp cô Hạnh.
- Hoàn thành khi Minh biết quầy có thể thuê và ghi việc cần hỏi chủ quầy. Ghi cách tự giới thiệu để đổi câu hồi tưởng về sau.
- Không yêu cầu khám phá toàn thành phố. Có thể tóm tắt cảnh mở đầu khi chơi lại.
- Thoại d_p00.

### Q_C11 — Mở cửa
- Sau Q_P00. Gặp cô Hạnh tại chợ, hỏi chỗ nhận hàng, gặp Thu tại quầy.
- Xác nhận điều kiện thuê và xem dự báo hai công thức. Hoàn thành khi quầy sẵn sàng cho ca đầu.
- Trong MVP phần mở đầu và hướng dẫn này được gộp vào luồng có sẵn. Định danh mục tiêu runtime hiện tại là obj_story_open_stall.
- Thoại d_c11.

### Q_C12 — Hai công thức
- Sau Q_C11. Xem nhu cầu ba đơn, chọn lượng trà, sữa, trái cây và đường rồi xác nhận mua.
- Nếu thiếu hàng cho mọi đơn hoặc vượt vốn, giải thích và cho sửa. Hoàn thành khi mở ca hợp lệ. Hủy bảng mua không trừ tiền.
- Thoại d_c12.

### Q_C13 — Ba ly đầu tiên
- Sau Q_C12. Đọc yêu cầu, chọn công thức, xem phản hồi từng đơn. Có thể bỏ đơn hoặc đóng ca sớm.
- Hoàn thành khi xem tổng kết tiền, tồn và số đơn. Đơn sai dùng nguyên liệu và không sinh doanh thu. Đơn còn mở khi đóng ca thành bỏ lỡ.
- Không khóa truyện vì kết quả kinh doanh thấp. Thoại d_c13.

### Q_C14 — Giờ trên phiếu
- Sau Q_C13. Thu ở góc chợ kể giờ nhận thực tế khác phiếu. Hỏi mục đích sử dụng, xin phép ghi mốc của chuyến hôm nay.
- Khi Thu đồng ý và người chơi xác nhận, ghi nguồn riêng tư và mở mục tiêu đối chiếu. Nếu để sau, Thu giữ phiếu. Có thể hỏi lại.
- Điểm nối MVP là obj_story_record_delivery_time và obj_story_compare_delivery_records. Ghi nhận đầu tiên chưa chứng minh nguyên nhân.
- Thoại d_c14.

### Q_C21 — Một buổi bán lỡ
- Sau Q_C14 trong phần mở rộng. Thu kể một chuyến khác khiến cô bán hàng muộn. Hỏi điều cô trực tiếp thấy và điều còn chưa rõ.
- Chọn xem bản ghi riêng tư của cô hoặc hẹn sau ca. Chỉ đưa mốc được đồng ý vào sổ đối chiếu.
- Hoàn thành khi phân biệt giờ dự kiến, trạng thái phiếu và giờ nhận. Thoại d_c21.

### Q_C22 — Những cửa hàng khác
- Sau Q_C21. Cô Hạnh giới thiệu hai hộ tự nguyện và một hộ từ chối.
- So sánh mốc đã được phép. Hộ thứ nhất có chuyến dời lịch, hộ thứ hai có chuyến đúng giờ làm đối chứng. Ghi cả hai.
- Hoàn thành khi sổ có nguồn Thu và ít nhất một nguồn độc lập hợp lệ. Hộ từ chối không được ghi thông tin. Thoại d_c22.
- Trong Godot, Hạnh giới thiệu hai điểm gặp sau khi người chơi xác nhận. Mỗi hộ chỉ ghi giờ dự kiến và giờ nhận khi người chơi xác nhận phạm vi riêng tư. Hộ từ chối không có bản ghi.
- Tiến trình được lưu sau từng nguồn. Hai mốc minh họa của mỗi hộ nằm trong content.gd. Gặp Hạnh sau khi đủ hai nguồn để xem bảng đối chiếu. Q_C23 được đánh dấu có thể bắt đầu.

### Q_C23 — Câu hỏi đầu tiên
- Sau Q_C22. Chọn hỏi quy trình xếp lịch trước hoặc kiểm tra lại mốc giờ trước.
- Nhánh quy trình mở cuộc hẹn Bình sớm. Nhánh mốc giờ mở một cuộc rà soát ngắn với Thu. Cả hai dẫn tới cuộc hẹn Bình.
- Hoàn thành khi người chơi xác nhận giả thuyết còn cần kiểm tra. Thoại d_c23.
- Godot lưu nhánh trong first_question.route. Nhánh timestamps cần xác nhận lại nhãn mốc với Thu trước khi chốt hẹn. Nhánh process có phần giải thích của Hạnh và chốt hẹn trực tiếp.
- Cả hai nhánh mở điểm gặp Bình. Cuộc trao đổi Q_C31 chưa triển khai.

### Q_C31 — Sổ của tài xế
- Sau Q_C23. Gặp Bình tại điểm giao nhận sau ca. Hỏi anh đã trực tiếp đổi thứ tự điểm dừng trong chuyến nào.
- Chọn phạm vi trao đổi về chuyến của Bình. Anh có thể xin thêm thời gian. Hẹn lại luôn khả dụng.
- Hoàn thành khi Bình cho phép dùng phần mô tả quy trình của mình. Thoại d_c31.
- Trong Godot, xác nhận ghi riêng phần quy trình lưu binh_scope = private và mở Q_C32. Hỏi rộng hoặc hẹn lại không ghi lời kể. Việc dùng với nhóm cần xác nhận ở Q_C33.

### Q_C32 — Hai chiếc đồng hồ
- Sau Q_C31. Đặt mốc hoàn tất phiếu cạnh thời điểm người nhận xác nhận. Thu và Bình phát hiện một mốc đang được gọi bằng hai tên khác nhau.
- Chọn đối chiếu với Thu hoặc Bình trước. Người còn lại vẫn được hỏi. Dòng chưa rõ giữ nhãn chưa xác minh.
- Hoàn thành khi sửa nhãn mốc và ghi giới hạn của nguồn. Thoại d_c32.
- Godot lưu thứ tự xác nhận trong clock_review. Có thể hỏi Thu hoặc Bình trước, hẹn lại và tải tiếp sau mốc đầu. Giờ bắt đầu kiểm hàng vẫn chưa rõ.

### Q_C33 — Phạm vi lời kể
- Sau Q_C32. Bình đọc bản tóm tắt lời kể. Anh bỏ chi tiết lịch cá nhân và thông tin khách khác.
- Xác nhận bản tóm tắt được phép dùng trong nhóm trao đổi. Nếu chưa đồng ý, dùng bản rút gọn hoặc hẹn lại.
- Hoàn thành khi có lời giải thích quy trình trong phạm vi cho phép. Thoại d_c33.
- Godot lưu từng bước bỏ chi tiết riêng, sửa câu và duyệt cho nhóm trong summary_review. Không lưu lịch cá nhân.

### Q_C41 — Người ở đầu dây
- Sau Q_C33. Minh liên hệ Lâm bằng kênh liên lạc cũ để đề nghị trao đổi về quy tắc vận hành.
- Chọn mở đầu bằng một câu hỏi cụ thể hoặc nói rõ mình từng góp phần thiết kế. Câu trả lời và thời lượng cuộc trao đổi khác nhau.
- Hoàn thành khi Lâm đồng ý một buổi trao đổi về tiêu chí tổng hợp. Thoại d_c41.
- Godot cho gọi tại quầy và lưu cách mở lời trong lam_opening.

### Q_C42 — Thước đo chung
- Sau Q_C41. Nghe Lâm giải thích lợi ích ghép lô lớn. Xem ví dụ giả định về thứ tự ưu tiên và lịch sử đúng giờ.
- Chọn theo dõi một chuyến nhỏ qua hai lần xếp hoặc so sánh chi phí của hai cách ghép. Cả hai đều cho thấy một góc nhìn.
- Hoàn thành khi phân biệt lợi ích toàn tuyến và ảnh hưởng lên nhóm đơn đã kiểm tra. Thoại d_c42.
- Hai ví dụ được lưu trong lam_example.

### Q_C43 — Đường về của một lời phản ánh
- Sau Q_C42. Hỏi ai nhận đề nghị xem lại lịch. Lâm xác nhận quy trình hiện chưa có đầu mối rõ cho hộ nhỏ.
- Minh nhận ra tiêu chí có nguồn từ công cụ cũ. Chọn hỏi về phạm vi áp dụng hoặc nói về quyết định mình từng ký.
- Hoàn thành khi ghi câu hỏi về trách nhiệm và mở hồi ức. Thoại d_c43.
- Godot lưu lựa chọn trong responsibility_question và mở điểm tiếp nối Q_C51.

### Q_C51 — Chữ ký cũ
- Sau Q_C43. Trong hồi ức, xem bản tổng hợp và lời cảnh báo của đồng nghiệp. Minh nhớ mình đã chọn chờ kỳ sau.
- Người chơi đọc cả chỉ số chung và ghi chú về nhóm nhỏ. Không được thay đổi quá khứ.
- Hoàn thành khi Minh viết lại điều mình biết lúc đó và việc mình chưa làm. Thoại d_c51.
- Godot xác nhận hồi ức cố định. Người chơi có thể hẹn lại.

### Q_C52 — Nói phần của mình
- Sau Q_C51. Minh chọn nói trực tiếp với nhóm hoặc gửi bản tường trình riêng để mọi người đọc trước.
- Nói trực tiếp mở lượt hỏi đáp sớm. Bản viết cho Thu thời gian sửa cách diễn đạt. Cả hai cần ghi rõ trách nhiệm của Minh.
- Hoàn thành khi nhóm nhận được phần trình bày và phản hồi. Thoại d_c52.
- Cách trình bày được lưu trong account_mode sau xác nhận.

### Q_C53 — Những gì được dùng
- Sau Q_C52. Rà từng nguồn với chủ thông tin. Gỡ chi tiết chưa được đồng ý, đề nghị bản tóm tắt ẩn danh.
- Nếu có người rút đồng ý, cập nhật bản làm việc và mở việc hỏi nguồn khác.
- Hoàn thành khi mọi nguồn dự định trình bày có phạm vi phù hợp. Thoại d_c53.
- Godot lưu scope_review khi Thu đồng ý, khi bỏ nguồn rút và khi thu hẹp hoặc xin thêm quyền. Bản ghi riêng của nguồn đã rút không xuất hiện trong bản họp.

### Q_C61 — Bảng đối chiếu
- Sau Q_C53. Tạo bảng ngày giao, khung dự kiến, giờ nhận, nguồn và mức xác minh.
- Chọn trình bày theo ngày hoặc theo nhóm chuyến. Mỗi cách mở một đoạn giải thích khác nhau.
- Hoàn thành khi có ít nhất hai nguồn độc lập được phép dùng và một dòng đối chứng hoặc ghi rõ thiếu đối chứng. Thoại d_c61.
- Godot lưu cách xếp theo ngày hoặc nhóm chuyến trong table_order. Bảng ghi giới hạn của từng nguồn.

### Q_C62 — Điều chưa biết
- Sau Q_C61. Mời Thu và Bình kiểm tra phần của mình. Cô Hạnh rà phạm vi đồng ý của các hộ.
- Đánh dấu điều chưa rõ. Nếu nguồn rút lại, thu hẹp kết luận và quay về Q_C53 để cập nhật. Không xóa lịch sử việc đã xác minh hợp lệ.
- Hoàn thành khi kết luận chỉ nói về nhóm chuyến đã kiểm tra. Thoại d_c62.
- Nếu hộ đã cho phép bổ sung rút quyền, Godot giữ lịch sử xác minh và mở bước rà lại Q_C53. Bản họp sau đó thu hẹp về Thu và Bình.

### Q_C63 — Bản tổng hợp
- Sau Q_C62. Chọn bản ngắn cho buổi họp hoặc bản có phụ lục được phép để đọc riêng.
- Lâm nhận bản tổng hợp đã đồng ý và nhận lời dự đối thoại. Nếu chưa đủ nguồn, nhóm hẹn lại.
- Hoàn thành khi có bản trình bày và danh sách người muốn tham dự. Thoại d_c63.
- Người chơi xác nhận bản ngắn hoặc phụ lục trong phạm vi nhóm. Godot lưu meeting_packet và mở điểm tiếp nối Q_C71.

### Q_C71 — Buổi đối thoại ở chợ
- Sau Q_C63. Cô Hạnh điều phối. Minh nói phần trách nhiệm của mình, Thu nêu tác động, Bình nói giới hạn lịch xe, Lâm giải thích chi phí.
- Chọn trả lời Lâm bằng câu hỏi về chi phí hoặc quyền yêu cầu xem lại. Phần thảo luận sau thay đổi theo câu hỏi. Godot lưu câu hỏi trong forum_question sau khi nhóm xác nhận.
- Hoàn thành khi nhóm thống nhất thử phương án có giới hạn. Thoại d_c71.

### Q_C72 — Một tuyến thử
- Sau Q_C71. Các hộ tự chọn tham gia. Phân công người báo lịch, người xác nhận giờ nhận và đầu mối phản ánh.
- Chọn giữ lịch quầy để thử nhóm nhỏ, dành thêm thời gian phối hợp, hoặc kiểm tra kỹ trước khi mở rộng. Ghi pilot_focus. Godot trình bày vai trò và mốc xem lại trước khi xác nhận người tham gia.
- Hoàn thành khi người tham gia đồng ý, trách nhiệm rõ và có mốc xem lại. Không dùng doanh thu để mua sự đồng thuận. Thoại d_c72.

### Q_C73 — Chuyến hàng chưa đúng hẹn
- Sau Q_C72. Theo dõi một số chuyến thử. Một chuyến vẫn trễ, người nhận được báo và có cách ghi nhận.
- So sánh điều đã cải thiện và chi phí phát sinh. Các hộ quyết định tiếp tục trong phạm vi phù hợp.
- Hoàn thành khi có tổng kết trung thực gửi cho Lâm theo phạm vi đã đồng ý. Thoại d_c73. Godot dùng kết quả chuyến thử đã viết trong kịch bản và mở hậu truyện sau khi xác nhận.

### Q_E00 — Ngày mở cửa
- Sau Q_C73. Minh mở quầy. Đọc các đoạn hậu truyện theo lựa chọn đã lưu.
- Kết thúc khi xem lịch giao và đầu mối phản ánh của nhóm. Cho phép tiếp tục kinh doanh và các quest phụ đã mở.
- Kết thúc chính giữ nguyên. Thoại d_e00. Godot lưu checkpoint kết thúc và đoạn hậu truyện theo pilot_focus.

## 3. Quest phụ

### Q_S01 — Một bình trà vừa đủ
- Người giao việc là khách quen. Mở sau Q_C13. Khách muốn ly vừa vị trong giờ nghỉ.
- Chơi lại một đơn theo yêu cầu, hỏi khẩu vị và xem phản hồi. Chọn giải thích công thức hoặc ghi nhớ yêu cầu cho lần sau.
- Hoàn thành khi khách xác nhận món. Nhận phản hồi về cách phục vụ. Thoại d_s01.

### Q_S02 — Khách qua đường
- Khách vãng lai xuất hiện sau Q_C13. Họ cần biết món nào có thể làm ngay.
- Kiểm tra hàng, báo thời gian hoặc đề nghị món khác. Khách có quyền từ chối.
- Hoàn thành khi thông báo đúng khả năng phục vụ. Ghi một phản hồi về bảng món. Thoại d_s02.

### Q_S03 — Rổ trái cây của Thu
- Thu nhờ sau Q_C21. Một rổ trái cây chín nhanh cần tìm đầu ra phù hợp.
- Hỏi lượng có thể bán, chọn mua cho quầy trong giới hạn vốn hoặc giới thiệu một hộ muốn nhận hàng.
- Hoàn thành khi Thu xác nhận phương án. Hệ quả là một cuộc hẹn cung ứng tiếp theo, không phải hàng miễn phí. Thoại d_s03.

### Q_S04 — Tờ phiếu dễ đọc
- Thu đề nghị sau Q_C22. Cùng cô xem mẫu ghi thời điểm nhận của chính cô.
- Chọn mẫu một dòng hoặc mẫu có ghi chú. Thu thử đọc và yêu cầu sửa chỗ khó hiểu.
- Hoàn thành khi cô chọn được mẫu dùng cho mình. Có thể sửa lại. Thoại d_s04.

### Q_S05 — Chỗ chờ của Bình
- Bình đề nghị sau Q_C31. Anh muốn thời gian chờ nhận được tính vào buổi trao đổi.
- Cùng quan sát một điểm dừng được phép, phân biệt thời gian lái và chờ. Chọn cách ghi ngắn hoặc ghi theo mốc.
- Hoàn thành khi Bình xác nhận mô tả. Mở ghi chú giúp thảo luận thử nghiệm. Thoại d_s05.

### Q_S06 — Một ca đổi lịch
- Bình nhờ sau Q_C33. Một lần đổi lịch khiến anh phải chờ tại chợ.
- Nghe mô tả trong phạm vi ca của anh, hỏi người nhận về thời gian của họ nếu họ muốn.
- Hoàn thành khi ghi hai góc nhìn riêng. Không yêu cầu lịch của khách khác. Thoại d_s06.

### Q_S07 — Ghế trong buổi họp
- Cô Hạnh nhờ sau Q_C22. Một số hộ muốn góp ý nhưng không muốn dự họp.
- Đề nghị hình thức góp ý riêng hoặc thẻ ý kiến không tên. Từng hộ tự quyết định.
- Hoàn thành khi Hạnh xác nhận ai muốn nhận lời mời và cách liên hệ phù hợp. Thoại d_s07.

### Q_S08 — Ai nhận phản ánh
- Cô Hạnh nhờ sau Q_C63. Nhóm cần một đầu mối cho chuyến thử.
- Thảo luận lịch trực và cách chuyển phản ánh khi người phụ trách vắng mặt. Chọn một phương án có người tự nguyện nhận.
- Hoàn thành khi có người phụ trách chính và người thay. Nếu chưa có, thu nhỏ nhóm thử. Thoại d_s08.

### Q_S09 — Câu hỏi gửi Lâm
- Mở sau Q_C42. Lâm đồng ý trả lời một câu hỏi về tiêu chí chung trong phạm vi có thể chia sẻ.
- Chọn hỏi về chi phí ghép hoặc điều kiện xem lại lịch. Nếu hỏi ngoài phạm vi, Lâm từ chối và đề nghị câu hỏi hẹp hơn.
- Hoàn thành khi ghi câu trả lời cùng giới hạn. Không mở hồ sơ của bên thứ ba. Thoại d_s09.

### Q_S10 — Bản tổng kết còn chỗ trống
- Mở sau Q_C73. Lâm muốn biết phần thử nghiệm chưa đạt.
- Cùng xem chi phí, mốc trễ và phản ánh đã được phép dùng. Chọn ghi thêm một điều chưa biết hoặc đề xuất lần đo sau.
- Hoàn thành khi bản tổng kết được cập nhật. Không hứa thay đổi toàn mạng lưới. Thoại d_s10.

## 4. Biến và lựa chọn đề xuất

| Trường | Giá trị | Lúc ghi | Hệ quả |
|---|---|---|---|
| intro_tone | practical, reflective | Q_P00 | Câu tự sự hồi tưởng |
| first_method | process, timestamps | Q_C23 | Cuộc gặp sớm với Bình hoặc rà soát với Thu |
| lam_approach | scope, responsibility | Q_C41 | Cách Lâm mở đầu buổi trao đổi |
| account_mode | conversation, written | Q_C52 | Hỏi đáp trực tiếp hoặc phản hồi bản viết |
| report_view | date, route | Q_C61 | Thứ tự đọc bảng |
| pilot_focus | stall, coordination, verification | Q_C72 | Quy mô, chi phí cơ hội và đoạn hậu truyện |
| consent_by_source | map source_id → trạng thái và phạm vi | Khi chủ nguồn xác nhận hoặc rút lại | Chỉ nguồn hợp lệ được dùng |
| evidence_by_id | map source_id → loại, trạng thái xác minh | Sau đối chiếu | Quyết định giới hạn kết luận |

Trạng thái đồng thuận gồm unasked, granted, declined, withdrawn. Phạm vi cần ghi mục đích và nhóm người xem. Ví dụ ev_thu_day1 chỉ cho phép ghi mốc của chuyến đầu trong trao đổi riêng. Muốn trình bày ở buổi họp phải xin phép phạm vi mới. Lưu ID và trạng thái, tránh chép dữ liệu cá nhân vào save.

## 5. Nhánh kết quả

- Chọn stall thì quầy giữ lịch, nhóm thử nhỏ, lời kết nhấn vào sự đều đặn.
- Chọn coordination thì Minh báo trước một buổi đóng quầy để phối hợp. Chỉ mở thêm hộ tự nguyện khi có người thay ca.
- Chọn verification thì nhóm kiểm tra thêm, báo cáo đầu tiên hẹp hơn. Lời kết ghi rõ ngày xem lại.
- Cả ba hướng đều có chuyến trễ và cách ghi nhận. Các quest phụ chỉ thêm cảnh và ghi chú nếu hoàn thành. Không tạo kết thúc thắng thua tuyệt đối.

## 6. Sơ đồ và đường đi mẫu

Luồng chính

    P00 → C11 → C12 → C13 → C14
    C14 → C21 → C22 → C23
    C23 → [hỏi quy trình / kiểm mốc giờ] → C31 → C32 → C33
    C33 → C41 → C42 → C43 → C51
    C51 → C52 [nói trực tiếp / viết trước] → C53
    C53 → C61 → C62 → C63 → C71
    C71 → C72 [quầy / phối hợp / kiểm tra] → C73 → E00

Các nhánh trong ngoặc lưu lựa chọn rồi trở về tuyến chính. Chúng thay đổi cảnh phụ, cách phân công và lời kết. Không có lựa chọn nào tự cấp quyền dùng chứng từ.

| Đường đi | Hệ quả nhìn thấy | Chi phí hoặc giới hạn |
|---|---|---|
| Quy trình trước | Bình giải thích cách nhận lịch ngay ở C31. C32 bắt đầu bằng giờ hoàn tất. | Thu vẫn cần xác nhận giờ nhận ở điểm dừng. |
| Mốc giờ trước | Thu sửa nhãn thời điểm trước C31. C32 bắt đầu bằng giờ nhận. | Thông tin thứ tự điểm dừng vẫn cần Bình xác nhận. |
| Lâm nhận câu hỏi về phạm vi | Lâm chuẩn bị ví dụ chi phí ghép chuyến cho C42 và mang phần chi phí tới C71. | Minh cần tự nêu phần trách nhiệm của mình trong buổi họp. |
| Lâm nghe Minh nói trách nhiệm trước | Lâm hỏi rõ phần nào Minh từng quyết định. Ở C71, anh yêu cầu ghi ranh giới giữa bản cũ và điều chỉnh sau này. | Câu hỏi về chi phí vẫn cần trả lời trước thử nghiệm. |
| Nói trực tiếp | C52 có lượt hỏi đáp ngay. Ở C63, nhóm rà lại bản tóm tắt qua trao đổi. | Có thể hẹn một buổi nữa nếu người tham gia chưa tiện nói. |
| Viết trước | Thu có thời gian đọc và sửa câu diễn đạt. C63 mở bằng việc xác nhận bản đã sửa. | Buổi đọc cần thời gian trước khi gửi. |
| Xem theo ngày | C62 làm rõ chuyến đúng giờ xen giữa các chuyến trễ. | Cần đối chiếu lại thứ tự điểm dừng. |
| Xem theo nhóm tuyến | C62 làm rõ các chuyến Bình trực tiếp phụ trách. | Cần đối chiếu lại giờ nhận với từng chủ nguồn. |

### Ba hướng thử nghiệm

- Giữ quầy. C72 giới hạn số chuyến vào những buổi quầy có thể nhận. C73 có nhóm nhỏ và lịch dễ theo dõi. E00 nhấn vào sự đều đặn.
- Phối hợp. Minh báo trước một buổi đóng quầy. Chỉ thêm hộ khi có người tự nguyện thay ca và đủ thời gian trao đổi. C73 ghi cả chi phí buổi đóng quầy. E00 nhắc lịch mở lại.
- Kiểm tra. Nhóm kiểm thêm các mốc còn thiếu trước khi thêm hộ. C73 có bản tổng kết hẹp hơn và ngày xem lại. E00 giữ các dòng chưa rõ.

Chỉ một pilot_focus được chọn cho mỗi lần thử. Quest phụ có thể bổ sung đoạn thoại ở E00 khi đã hoàn thành. Mọi đường đều đi đến lịch giao có xác nhận và quyền phản ánh.

### Kiểm tra đường đi

1. Chọn quy trình, nói trực tiếp và giữ quầy. Kiểm tra Bình xuất hiện đúng phạm vi, nhóm thử nhỏ và quầy giữ lịch.
2. Chọn mốc giờ, viết trước và phối hợp. Kiểm tra Thu sửa bản viết, buổi đóng quầy được báo trước và có người tự nguyện thay ca.
3. Chọn mốc giờ, viết trước và kiểm tra. Rút một nguồn trước C62. Quay về C53, bỏ nguồn và chỉ tiếp tục khi còn đủ căn cứ hoặc ghi rõ giới hạn.
4. Bỏ qua mọi quest phụ. Tuyến chính vẫn có thể hoàn thành.
5. Thử cả mười quest phụ. Chỉ mở thêm lời thoại và ghi chú tương ứng, không cộng phần thưởng hoặc đồng thuận khi phát lại.
6. Lưu và tải trước mỗi lựa chọn. Kiểm tra lựa chọn chưa xác nhận không đổi trạng thái. Sau xác nhận, cảnh tiếp theo dùng đúng biến đã lưu.

### Tích hợp nhiệm vụ phụ trong Godot

Bảng việc ở lối vào chợ mở sau ca đầu. Số việc hiển thị tăng theo checkpoint của tuyến chính. Người chơi cũng có thể mở bảng từ sổ nhiệm vụ. Các cảnh phụ dùng lựa chọn đã xác nhận và có thể xem lại. Chúng không chặn tuyến chính.

Q_S01 là lượt trao đổi và xác nhận khẩu vị. Q_S02 kiểm tra tồn kho trước khi báo món và cho phép khách đi tiếp. Q_S03 chỉ đặt lịch cung ứng theo giá hiện tại, chưa chuyển tiền hoặc nhập hàng. Các nhiệm vụ còn lại ghi lựa chọn về cách trình bày, phạm vi lời kể và lịch trực. Bản lưu chỉ giữ mã lựa chọn. Hậu truyện cho phép đọc lại các đoạn tương ứng với việc đã hoàn thành.
