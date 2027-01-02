# Banyan Days — Dialogue Script Campaign

## Cách đọc

Đây là thoại sáng tác cho [Campaign Story Bible](CAMPAIGN%20STORY%20BIBLE.md) và [Quest Catalog](QUEST%20CATALOG%20-%20CAMPAIGN.md). Mỗi cảnh có ID ổn định. Các lựa chọn A, B, C dẫn đến câu trả lời tương ứng, rồi về nút kết cảnh. Nội dung dài hạn là bản thảo sản xuất. Thoại trong build hiện tại được điều khiển bằng GDScript. Lựa chọn mở đầu cùng các cảnh d_c21 đến d_c33, d_c41 đến d_c43 và d_c51 đến d_c53 đã được tích hợp. Các cảnh d_c61 đến d_c63 đã có luồng Godot. Các cảnh d_c71–d_c73 và d_e00 đã có luồng Godot. Các quest phụ vẫn là thiết kế.

Dấu ngoặc vuông là chỉ dẫn diễn xuất. Người chơi có thể đóng cảnh trước khi xác nhận. Chỉ ghi lựa chọn khi xác nhận, không ghi khi xem một dòng. Các câu của Minh do người chơi lựa chọn hoặc nhân vật nói theo nhánh đã chọn.

## Hồi mở đầu

### d_p00 — Chiếc ghế trống

[Cuối ngày. Bàn làm việc gần như đã dọn hết. Lâm đặt bản bàn giao lên bàn.]

**Lâm** — Phần việc còn lại tôi đã ghi ở trang cuối. Cậu xem rồi mình chốt nhé.

**Minh** — Tôi xem rồi. Còn chuyện các đơn nhỏ bị dời lịch, có ai nhận việc rà lại chưa?

**Lâm** — Báo cáo chung vẫn tốt hơn kỳ trước. Tôi đã hỏi bên vận hành. Họ đang chờ người phụ trách tuyến gửi thêm số liệu.

**Minh** — Hồi duyệt thử tôi cũng nói chờ thêm một kỳ.

[Minh cầm bút, nhìn dòng tên người bàn giao.]

Chọn cách tự nhắc mình khi về quê.

- A · practical — **Minh** — Trước hết phải tính xem ba mươi triệu đủ mở một quầy nhỏ thế nào.
- B · reflective — **Minh** — Tôi muốn có một việc mà mình nhìn được từ đầu đến cuối.

[Trên đường về, Minh mở sổ. Anh ghi tiền thuê, nguyên liệu và một dòng chưa gạch đi được về lịch giao.]

**Minh** — Về tới nơi, mình hỏi giá thuê trước. Những chuyện còn lại, cứ viết ra cho rõ.

Kết cảnh — ghi intro_tone theo lựa chọn. Mở Q_C11.

## Hồi I — Quầy nhỏ, vấn đề thật

### d_c11 — Mở cửa

[Ở chợ, cô Hạnh đang kiểm tra chỗ đặt bàn. Minh đợi cô nói xong với một người bán.]

**Hạnh** — Quầy này còn trống. Cháu muốn bán gì?

**Minh** — Cháu tính bán trà sữa với trà trái cây. Cháu muốn hỏi chỗ nhận hàng và giờ người ta thường ghé.

**Hạnh** — Hàng tới thì để bên hông, chừa lối đi. Tiền thuê cháu hỏi chủ quầy trực tiếp. Cô giới thiệu được, còn giá thì hai bên tự chốt.

**Minh** — Dạ. Cháu sẽ hỏi trước khi mang bàn vào.

[Thu tới với một rổ trái cây và trà.]

**Thu** — Anh là Minh phải không? Tôi mang phần hàng mình hẹn. Anh kiểm xem đủ rồi hãy nhận.

**Minh** — Cảm ơn chị. Tôi ghi số lượng với giá vào sổ nhé?

**Thu** — Ghi để tính tiền thì được. Có gì lệch anh nói ngay, để tôi còn kiểm với anh.

Kết cảnh — mở bảng chuẩn bị quầy.

### d_c12 — Hai công thức

[Minh xem dự báo ba đơn. Trên bàn là danh sách nguyên liệu và giá.]

**Minh** — Hai ly trà sữa, một ly trà trái cây. Mình cần đủ trà và đường cho cả ba, rồi mới tính sữa với trái cây.

**Thu** — Trái cây tôi bán theo phần. Anh lấy dư thì nhớ tính chỗ bán tiếp. Hàng chín đâu có chờ mình.

Nếu thiếu nguyên liệu để mở ca

**Minh** — Chỗ này chưa đủ cho một ly nào. Mình xem lại lượng nhập đã.

**Thu** — Anh sửa số lượng đi. Tôi chờ anh chốt.

Nếu vượt vốn

**Minh** — Số tiền này vượt phần mình có. Giảm lượng rồi tính lại.

Nếu xác nhận hợp lệ

**Thu** — Tôi giao đúng số anh vừa chốt. Phần còn lại anh giữ để xoay những buổi sau nhé.

Kết cảnh — chỉ mua khi người chơi xác nhận và điều kiện kinh tế hợp lệ.

### d_c13 — Ba ly đầu tiên

[Khách quen đứng chờ. Khách vãng lai nhìn bảng món.]

**Khách quen** — Cho tôi một ly trà sữa. Hôm trước tôi ghé, quầy còn đóng.

**Minh** — Dạ, hôm nay tôi mở rồi. Tôi pha theo món trên bảng nhé.

**Khách quen** — Ừ, tôi đứng đây đợi được.

[Đơn thứ hai]

**Khách vãng lai** — Tôi lấy trà trái cây. Có sẵn không?

**Minh** — Tôi xem nguyên liệu rồi báo ngay.

Nếu pha đúng

**Khách** — Đúng món tôi gọi rồi. Cảm ơn nhé.

Nếu pha sai

**Khách** — Tôi gọi món khác. Ly này tôi không lấy đâu.

**Minh** — Tôi xin lỗi. Tôi ghi lại để lần sau kiểm trước khi pha.

Nếu thiếu hàng

**Minh** — Tôi thiếu nguyên liệu cho món này. Tôi chưa thể pha ly đó.

**Khách** — Vậy để tôi xem món khác có hợp không.

[Đơn cuối hoặc khi đóng ca sớm]

**Minh** — Tổng kết thôi. Tiền thu được là một phần, mình còn phải nhìn hàng đã dùng và hàng còn lại.

Kết cảnh — hiển thị tổng kết thực tế. Thoại không trao thêm tiền.

### d_c14 — Giờ trên phiếu

[Thu đứng ở góc chợ. Cô chỉ vào phiếu mình đang giữ.]

**Thu** — Phiếu ghi chuyến này đúng giờ. Lúc hàng tới, tôi đã lỡ buổi bán cho một hộ rồi.

**Minh** — Chị nhận lúc nào? Tôi muốn ghi lại để lần sau còn đối chiếu.

**Thu** — Anh định dùng dòng đó ở đâu?

Chọn trước khi ghi.

- A · Xin phép ghi mốc riêng — **Minh** — Tôi chỉ ghi giờ nhận của chuyến hôm nay để mình đối chiếu riêng. Nếu cần dùng ở chỗ khác, tôi sẽ hỏi lại.
  - **Thu** — Vậy được. Ghi giờ nhận thôi. Tên người mua của tôi để ngoài sổ.
  - Xác nhận ghi nhận thì mở mục tiêu đối chiếu.
- B · Để sau — **Minh** — Tôi hiểu. Chị cứ giữ phiếu. Khi nào chị tiện, mình nói tiếp.
  - **Thu** — Ừ. Tôi còn phải xem phần hàng hôm nay bán được bao nhiêu.

[Chưa xác nhận thì không tạo manh mối. Có thể gặp lại Thu.]

## Hồi I — Những lần trễ giống nhau

### d_c21 — Một buổi bán lỡ

[Thu đang lựa phần trái cây còn bán được.]

**Thu** — Chuyến trước cũng vậy. Tôi đợi tới khi người đặt hàng chuyển sang việc khác. Hàng vẫn bán được, nhưng tôi phải chia lại.

**Minh** — Trên phiếu ghi thời điểm nào?

**Thu** — Giờ hoàn tất chuyến. Còn lúc tôi nhận là lúc tôi tự ghi ở đây.

**Minh** — Hai dòng này đang nói hai việc khác nhau. Mình xem phần chị đã đồng ý cho đối chiếu nhé?

- A · Xem bây giờ — **Thu** — Được, nhưng tôi chỉ nói chuyến này. Chỗ nào anh chưa hiểu thì hỏi lại.
- B · Hẹn sau ca — **Thu** — Tốt. Để tôi bán nốt chỗ hàng này đã.

**Minh** — Tôi sẽ ghi rõ dòng nào là giờ nhận. Chỗ nào chưa có nguồn thì để trống.

Kết cảnh — phân biệt giờ nhận với trạng thái phiếu.

### d_c22 — Những cửa hàng khác

[Hạnh giới thiệu Minh với những người bán muốn trao đổi.]

**Hạnh** — Có người muốn kể, có người đang làm ăn với bên giao hàng nên họ chưa tiện. Cháu cứ hỏi từng người.

**Hộ thứ nhất** — Tôi được báo đổi lịch. Hàng đến sau lúc tôi dự tính bán buổi sáng.

**Minh** — Anh chị có muốn cho tôi ghi mốc dự kiến và giờ nhận để so với chuyến của Thu không?

**Hộ thứ nhất** — Ghi hai mốc thôi. Đừng ghi tên cửa hàng vào bản mang đi họp.

**Hộ thứ hai** — Chuyến của tôi hôm đó tới đúng giờ. Tôi cũng muốn ghi để anh khỏi tưởng chuyến nào cũng trễ.

**Minh** — Cảm ơn. Chuyến đúng giờ cũng cần có trong bảng.

[Nếu một hộ từ chối]

**Hộ thứ ba** — Tôi xin không tham gia. Tôi chưa muốn nói chuyện hợp đồng lúc này.

**Minh** — Dạ, tôi hiểu. Tôi sẽ không ghi thông tin của anh chị.

**Hạnh** — Vậy là rõ. Giờ cháu có hai góc nhìn, cứ giữ đúng phạm vi họ đã cho.

Kết cảnh — chỉ dùng nguồn đã được đồng ý.

### d_c23 — Câu hỏi đầu tiên

[Minh mở sổ ở quầy. Anh có thể dành một buổi ngắn để hỏi thêm.]

**Minh** — Mình nên bắt đầu từ đâu? Thứ tự xe đi hay những mốc giờ chưa khớp?

- A · process — **Minh** — Tôi sẽ hỏi Bình về cách đổi thứ tự điểm dừng.
  - **Hạnh** — Hỏi phần anh ấy trực tiếp làm. Chuyện ngoài ca thì để người có trách nhiệm trả lời.
- B · timestamps — **Minh** — Tôi kiểm lại giờ nhận với Thu trước.
  - **Thu** — Được. Tôi nhớ có một dòng anh đang đặt nhầm chỗ.

[Hai nhánh cùng mở cuộc hẹn với Bình. Nhánh A có phần giải thích quy trình sớm. Nhánh B có một dòng được sửa trước khi gặp anh.]

**Minh** — Mình có dấu hiệu lặp lại. Muốn biết vì sao, phải kiểm tra thêm.

## Hồi II — Sổ của tài xế

### d_c31 — Sổ của tài xế

[Bình nghỉ sau ca tại điểm giao nhận. Anh đặt túi đồ xuống.]

**Bình** — Tôi có ít phút trước khi về. Anh muốn hỏi chuyến nào?

**Minh** — Chuyến điểm dừng nhỏ bị chuyển xuống cuối. Tôi muốn hiểu lúc đó anh nhận lịch thế nào.

**Bình** — Tôi nhận thứ tự điểm dừng cho ca của mình. Hôm ấy có lô lớn cần giao trước. Tôi theo lịch mới, tới nơi thì người nhận đang bận việc khác.

**Minh** — Tôi có thể ghi cách đổi lịch trong ca anh vừa kể không?

**Bình** — Ghi cách làm thôi. Tôi cần đọc lại phần anh viết trước khi đem nói với nhóm.

Nếu người chơi muốn hỏi rộng hơn

**Bình** — Tôi không biết tất cả các tuyến. Nếu cần phần đó, anh nên hỏi người vận hành.

Nếu hẹn lại

**Bình** — Mai tôi có thể ghé lại sau ca. Anh cứ giữ câu hỏi ở đây.

Kết cảnh — Bình cho phép ghi phần mô tả quy trình, chưa cho phép trình bày công khai.

### d_c32 — Hai chiếc đồng hồ

[Thu và Bình cùng xem bản mốc giờ đã được phép dùng.]

**Thu** — Dòng này tôi ghi lúc nhận hàng. Tôi còn phải kiểm số thùng rồi mới ký.

**Bình** — Bên tôi gọi giờ hoàn tất là lúc kết thúc điểm dừng. Có khi người nhận ký sau.

**Minh** — Vậy hai giờ này chưa đo cùng một việc. Tôi sửa nhãn trước.

Chọn người kiểm tra trước.

- A · Thu — **Thu** — Tôi xác nhận được lúc hàng tới chỗ tôi. Khoảng trước đó tôi không nhìn thấy.
- B · Bình — **Bình** — Tôi xác nhận được thứ tự tôi đi. Tôi chưa chắc phút nào người nhận bắt đầu kiểm hàng.

[Minh hỏi người còn lại. Dòng chưa xác minh giữ nguyên nhãn chưa rõ.]

**Minh** — Mình để trống phần chưa biết. Điền đại cho kín bảng chỉ làm lần sau khó kiểm hơn.

### d_c33 — Phạm vi lời kể

[Bình đọc bản tóm tắt. Anh dừng ở một đoạn.]

**Bình** — Bỏ dòng giờ tôi rời nhà nhé. Nó chẳng giúp giải thích thứ tự giao hàng.

**Minh** — Tôi bỏ. Phần còn lại chỉ nói việc đổi thứ tự trong ca anh phụ trách.

**Bình** — Vậy tôi đồng ý cho nhóm mình dùng bản này. Khi trình bày, đừng ghi như thể tôi biết cách tính cả tuyến.

Nếu Bình muốn sửa thêm

**Bình** — Câu này nghe như tôi tự đổi lịch. Anh viết lại là tôi nhận lịch đã đổi.

**Minh** — Tôi sửa rồi. Anh đọc lại giúp tôi.

Nếu chưa đồng ý

**Minh** — Mình dừng ở đây. Anh có thể gửi bản rút gọn khi thấy phù hợp.

Kết cảnh — xác nhận đúng bản tóm tắt và phạm vi người xem.

## Hồi II — Mô hình quen thuộc

### d_c41 — Người ở đầu dây

[Minh gọi Lâm qua liên hệ cũ. Bên kia có tiếng người trao đổi công việc.]

**Lâm** — Minh à? Tôi có ít phút. Cậu cần trao đổi chuyện gì?

Chọn cách mở lời.

- A · scope — **Minh** — Tôi đang đối chiếu vài chuyến ở chợ. Tôi muốn hỏi tiêu chí xếp lịch khi một đơn nhỏ bị dời.
  - **Lâm** — Câu đó tôi trả lời được ở mức quy trình chung. Gửi tôi phạm vi chuyến anh đang xem.
- B · responsibility — **Minh** — Tôi nghĩ cách tính này có liên quan đến công cụ mình từng làm. Tôi muốn hỏi phần nào còn giữ từ bản cũ.
  - **Lâm** — Tôi sẽ giải thích phần tiêu chí được dùng hiện nay. Chuyện cũ mình nói sau khi xem lại đúng phạm vi.

**Minh** — Tôi sẽ gửi câu hỏi cụ thể. Tôi không cần hồ sơ khách hàng.

**Lâm** — Được. Mình hẹn một buổi trao đổi về cách xếp lịch.

### d_c42 — Thước đo chung

[Lâm dùng hai tờ giấy minh họa hai cách ghép chuyến.]

**Lâm** — Nếu xe chạy gần đầy, chi phí chia cho mỗi đơn thấp hơn. Với nhiều hộ, giá giao ổn định nhờ cách ghép đó.

**Minh** — Nhưng khi điểm nhỏ bị dời, lịch sử của nó cũng xấu đi?

**Lâm** — Có thể. Tiêu chí đúng giờ được dùng để dự tính chuyến sau. Nó giúp dự báo, nhưng cần biết độ trễ đến từ đâu.

Chọn cách kiểm tra ví dụ.

- A · Theo một đơn nhỏ — **Minh** — Cho tôi xem một đơn bị dời sẽ được tính thế nào ở lần xếp tiếp.
  - **Lâm** — Trong ví dụ này, điểm đúng giờ giảm. Nếu các yếu tố khác giữ nguyên, đơn có thể lại xuống cuối.
- B · So chi phí ghép — **Minh** — Nếu giữ chỗ cho đơn nhỏ, chi phí tăng ở đâu?
  - **Lâm** — Có thể phải chờ thêm hoặc chạy chưa đủ tải. Mình cần tính khoản đó trước khi hứa với mọi người.

**Minh** — Tôi cần nhìn cả chi phí và những chuyến đã bị dời. Chỉ số trung bình chưa nói hết phần này.

### d_c43 — Đường về của một lời phản ánh

**Minh** — Nếu người nhận thấy lịch bị dời nhiều lần, họ hỏi ai để xem lại?

**Lâm** — Họ có thể báo qua đầu mối hợp đồng. Với một hộ mua ít, đường đó chưa rõ. Tôi không có một câu trả lời tốt hơn cho trường hợp anh vừa nêu.

**Minh** — Hồi mình làm bản đầu, tôi cũng để phần xem lại sang kỳ sau.

[Minh nhìn hai dòng tiêu chí. Cấu trúc ưu tiên quen thuộc hiện rõ.]

**Minh** — Tôi nhận ra cách xếp này. Tôi từng đồng ý cho dùng nó khi nhóm nhỏ đã báo chênh lệch.

**Lâm** — Tôi nhớ buổi đó. Chúng ta cần nhìn lại điều mình đã biết lúc ấy và phần nào do đối tác điều chỉnh sau này.

[Người chơi có thể hỏi phạm vi áp dụng hoặc nói về quyết định cũ. Cả hai mở hồi ức.]

**Minh** — Tôi sẽ viết lại phần mình đã biết trước khi đề nghị ai trả lời thêm.

## Hồi II — Chữ ký cũ

### d_c51 — Chữ ký cũ

[Hồi ức. Trên bàn là bản tổng hợp của buổi duyệt. Một đồng nghiệp không nêu tên chỉ vào ghi chú cuối trang.]

**Đồng nghiệp** — Thời gian trung bình giảm rồi. Nhưng nhóm đối tác nhỏ này bị dời nhiều hơn. Mình có kiểm riêng không?

**Minh khi ấy** — Tôi thấy rồi. Cho chạy thêm một kỳ. Khi đủ số liệu, mình sẽ xem nhóm đó.

**Lâm khi ấy** — Nếu chờ thêm, hợp đồng mới phải lùi. Tôi cần biết ai nhận phần rà soát.

[Minh nhìn vào ô trách nhiệm còn trống.]

**Minh hiện tại** — Tôi đã ký. Tôi không ghi ai theo dõi lời hẹn. Sau đó tôi cũng không hỏi lại.

[Người chơi đọc bản tổng hợp và ghi chú. Không có lựa chọn thay đổi chữ ký.]

**Minh** — Tôi biết có chênh lệch. Tôi đã coi việc chờ là đủ.

### d_c52 — Nói phần của mình

[Trở lại chợ. Hạnh và Thu ngồi cạnh bàn.]

**Hạnh** — Cháu muốn nói với mọi người thế nào? Có người cần nghe trực tiếp, có người muốn đọc trước.

Chọn cách trình bày.

- A · conversation — **Minh** — Tôi muốn nói ngay với nhóm. Mọi người có thể hỏi điều tôi vừa kể.
  - **Thu** — Vậy anh nói rõ anh đã biết gì lúc ký. Tôi không cần nghe anh hứa sẽ sửa hết.
  - **Minh** — Tôi biết đơn nhỏ bị dời nhiều hơn. Tôi vẫn đồng ý chờ, và không giao ai theo dõi.
- B · written — **Minh** — Tôi sẽ viết phần mình đã quyết định. Mọi người đọc và sửa chỗ tôi diễn đạt chưa rõ trước.
  - **Thu** — Được. Tôi muốn đọc lúc rảnh. Câu nào nói thay tôi thì tôi sẽ yêu cầu sửa.
  - **Minh** — Tôi tách việc mình làm khỏi lời kể của người khác.

**Hạnh** — Chúng ta giữ phần trách nhiệm của cháu trong cả hai cách. Ai muốn góp ý thì có chỗ để nói.

Kết cảnh — ghi account_mode và hoàn thành bản trình bày đã được nhóm tiếp nhận.

### d_c53 — Những gì được dùng

[Trên bàn là danh sách nguồn và phạm vi đồng ý.]

**Thu** — Tôi đồng ý cho nhóm đọc giờ nhận của hai chuyến này. Tôi chưa đồng ý để tên người mua xuất hiện trong buổi họp.

**Minh** — Tôi sẽ dùng mốc giờ trong bản tổng hợp không tên. Chị muốn xem bản đó trước chứ?

**Thu** — Có. Tôi cần biết người nghe sẽ hiểu nó ra sao.

**Bình** — Bản của tôi chỉ có thứ tự điểm dừng và lúc đổi lịch. Tôi đã bỏ lịch riêng rồi.

**Hạnh** — Hộ kia vừa xin rút dòng của họ. Mình bỏ dòng đó khỏi bảng trình bày. Nếu thiếu nguồn, cứ nói là thiếu.

Nếu người chơi hỏi thêm nguồn

**Minh** — Tôi sẽ hỏi lại mục đích sử dụng trước khi đưa vào bảng.

Nếu người chơi chọn thu hẹp

**Minh** — Mình trình bày ít chuyến hơn. Phần kết luận cũng thu lại cho đúng.

Kết cảnh — các nguồn dự định dùng đều có phạm vi phù hợp. Nguồn rút lại không còn trong bản trình bày.

## Hồi III — Bằng chứng có sự đồng thuận

### d_c61 — Bảng đối chiếu

[Minh kẻ bảng trên giấy. Các cột gồm chuyến, khung dự kiến, giờ nhận, nguồn và trạng thái.]

**Minh** — Tôi sẽ để mỗi dòng là một chuyến. Chỗ nào có lời kể mà chưa có mốc đối chiếu thì đánh dấu riêng.

Chọn cách đọc bảng.

- A · date — **Minh** — Mình đi theo ngày để xem lịch đã đổi lúc nào.
  - **Thu** — Nhìn vậy tôi thấy chuyến đúng giờ nằm giữa hai chuyến trễ. Giữ cả dòng đó nhé.
- B · route — **Minh** — Mình ghép các chuyến có cùng cách đổi thứ tự.
  - **Bình** — Nhớ ghi chuyến nào tôi trực tiếp phụ trách. Chuyến khác tôi không xác nhận được.

**Hạnh** — Bản cho buổi họp chỉ giữ phần từng người đã cho phép. Bản làm việc cũng phải giới hạn người xem.

Kết cảnh — có ít nhất hai nguồn độc lập hợp lệ, hoặc ghi rõ điều còn thiếu trước khi quay lại xác minh.

### d_c62 — Điều chưa biết

[Thu chỉ vào một dòng có hai mốc. Bình xem phần mô tả của mình.]

**Thu** — Dòng này đúng với phần tôi nhớ. Còn chuyến bên kia tôi không biết.

**Bình** — Tôi xác nhận thứ tự điểm dừng. Tôi không xác nhận được giờ người nhận ký nếu lúc đó tôi đã đi.

**Minh** — Tôi ghi giới hạn ngay bên cạnh. Từ những chuyến này, mình thấy cách dời lịch có thể lặp lại.

**Hạnh** — Và những hộ không tham gia thì mình không nói thay họ.

Nếu một nguồn rút đồng ý

**Hạnh** — Họ đổi ý trước buổi họp. Mình cần cập nhật bản tổng hợp.

**Minh** — Tôi bỏ phần đó. Nếu còn ít nguồn, mình hẹn lại hoặc trình bày một nhận xét hẹp hơn.

Kết cảnh — kiểm lại phạm vi, không suy ra động cơ cá nhân.

### d_c63 — Bản tổng hợp

[Minh đưa Lâm bản tổng hợp đã được phép chia sẻ.]

**Minh** — Đây là các chuyến chúng tôi đối chiếu được. Tôi ghi cả chuyến đúng giờ và chỗ còn chưa rõ.

**Lâm** — Tôi đọc thấy vấn đề ở vòng lặp. Một lần dời có thể ảnh hưởng lịch sử đúng giờ. Anh muốn buổi họp quyết định điều gì?

**Minh** — Tôi muốn bàn một cách thử lịch nhận có xác nhận. Các hộ sẽ tự chọn tham gia.

**Lâm** — Vậy tôi có thể dự. Tôi sẽ giải thích phần chi phí và giới hạn vận hành. Phần nào cần thêm dữ liệu thì mình ghi lại.

Nếu chọn bản ngắn

**Lâm** — Bản này đủ để mở câu hỏi. Phụ lục đã được phép dùng thì mình giữ cho lúc trao đổi riêng.

Nếu chọn bản có phụ lục

**Lâm** — Tôi sẽ xem phụ lục trong phạm vi nhóm đã đồng ý. Buổi họp nên dùng phần tổng hợp.

## Hồi III — Buổi đối thoại ở chợ

### d_c71 — Buổi đối thoại

[Hạnh sắp ghế thành vòng nhỏ. Những hộ không dự có thể gửi ý kiến theo cách họ chọn.]

**Hạnh** — Hôm nay mình bàn những chuyến đã được đồng ý đưa vào bảng. Ai muốn nói thì nói phần mình biết.

**Minh** — Tôi từng góp phần làm tiêu chí ưu tiên này. Tôi đã biết nhóm đơn nhỏ bị dời nhiều hơn và vẫn đồng ý chờ. Phần đó tôi chịu trách nhiệm.

**Thu** — Với tôi, hàng tới muộn là phải đổi cách bán. Có hôm tôi bán được ít hơn, tiền nhập vẫn phải trả.

**Bình** — Khi lịch đổi, tôi cần biết chỗ nào có người nhận. Nếu đến nơi mà họ đang bận, cả tuyến lại chờ.

**Lâm** — Ghép đơn lớn giúp xe đủ tải và giữ chi phí thấp. Nếu thay lịch, tôi cần biết ai xác nhận điểm dừng và ai chịu phần chờ.

Chọn câu hỏi tiếp.

- A · Chi phí — **Minh** — Nếu thử một nhóm nhỏ, mình có thể tách chi phí chờ và chi phí chạy thêm không?
  - **Lâm** — Có thể tính riêng trong phạm vi thử. Tôi cần số chuyến và người ghi nhận.
- B · Quyền xem lại — **Minh** — Khi một hộ báo lịch bị dời, ai có thể trả lời và trong bao lâu?
  - **Lâm** — Tôi có thể nhận phần rà soát phía vận hành trong đợt thử. Nhóm cần một đầu mối nhận phản ánh ở chợ.

**Hạnh** — Mình ghi hai việc ấy vào đề xuất. Hộ nào chưa muốn tham gia cứ tiếp tục cách làm hiện tại.

### d_c72 — Một tuyến thử

[Nhóm xem bảng phân công. Có một ô chưa ai nhận.]

**Hạnh** — Ai báo khi lịch thay đổi? Ai xác nhận giờ nhận? Nếu người phụ trách vắng thì ai nhận phản ánh?

**Thu** — Tôi có thể xác nhận phần hàng của tôi. Tôi cần biết lịch trước để xếp việc bán.

**Bình** — Tôi ghi thời gian chờ của chuyến tôi phụ trách nếu lịch có chỗ cho việc đó.

Chọn quy mô Minh có thể giữ lời.

- A · stall — **Minh** — Tôi giữ lịch quầy. Mình thử với nhóm nhỏ trước, tôi ghi phần nhận tại quầy.
  - **Hạnh** — Ít hộ hơn, nhưng ta có thể theo dõi đều. Sau đợt này mới bàn mở rộng.
- B · coordination — **Minh** — Tôi báo trước một buổi đóng quầy để phối hợp thêm các hộ muốn tham gia.
  - **Thu** — Vậy cần có người thay anh ở phần nhận hàng. Tôi sẽ hỏi ai muốn nhận việc đó.
- C · verification — **Minh** — Tôi muốn kiểm lại những mốc còn thiếu trước. Bản thử đầu sẽ có phạm vi hẹp hơn.
  - **Bình** — Tôi có thể cùng xem lại phần giờ chờ. Khi rõ rồi mình hãy thêm điểm dừng.

[Hạnh hỏi từng người có đồng ý nhận việc không. Nếu thiếu người, nhóm thu nhỏ lịch thử. Ghi mốc xem lại và phương án khi chuyến trễ.]

**Lâm** — Tôi sẽ xem kết quả trong phạm vi đã thống nhất. Chưa có cơ sở để hứa đổi cả mạng lưới.

### d_c73 — Chuyến hàng chưa đúng hẹn

[Cuối đợt thử. Một chuyến vẫn đến trễ. Thu đã nhận được báo lịch thay đổi.]

**Thu** — Hàng vẫn tới muộn. Nhưng lần này tôi biết trước, tôi đã báo lại cho người mua.

**Bình** — Tôi có ghi phần chờ. Điểm dừng đó cần thêm thời gian so với lịch mình đặt.

**Minh** — Tôi sẽ ghi cả phần chưa đạt. Nếu chỉ nhìn số chuyến đúng giờ, mình lại bỏ mất chuyện người nhận phải đổi việc.

**Hạnh** — Hộ nào muốn tiếp tục thì xác nhận lại. Hộ cần dừng có thể dừng sau chuyến này.

**Lâm** — Bản tổng kết giúp tôi thấy điều gì đã cải thiện và phần chi phí còn phải xem. Tôi đồng ý một buổi rà soát tiếp trong phạm vi này.

[Nếu pilot_focus là stall]

**Minh** — Quầy vẫn giữ lịch. Nhóm nhỏ có thể tiếp tục theo dõi trong những buổi tôi mở cửa.

[Nếu pilot_focus là coordination]

**Minh** — Tôi đã báo trước buổi đóng quầy. Nhóm ghi cả thời gian phối hợp và việc người thay ca đã nhận.

[Nếu pilot_focus là verification]

**Minh** — Tôi giữ kết luận ở những chuyến đã kiểm tra. Mốc còn thiếu sẽ được ghi là chưa rõ.

Kết cảnh — lưu kết quả và mở hậu truyện.

## Hậu truyện

### d_e00 — Ngày mở cửa

[Sáng. Lịch của nhóm tham gia được treo ở chỗ mọi người đã đồng ý. Minh chuẩn bị trà.]

**Thu** — Hôm nay anh lấy bao nhiêu trà?

**Minh** — Tôi xem dự báo rồi. Chị có đủ phần đó không? Nếu lịch đổi, mình xác nhận lại trước nhé.

**Thu** — Được. Tôi sẽ báo giờ nhận như mình đã hẹn.

[Cô Hạnh kiểm tra đầu mối phản ánh.]

**Hạnh** — Có gì chưa rõ thì ghi lại để buổi sau cùng xem. Mọi người còn quyền đổi cách tham gia.

[Bình ghé qua sau khi hoàn tất điểm dừng.]

**Bình** — Lịch hôm nay có chỗ ghi thời gian chờ rồi. Tôi sẽ báo nếu nó chưa đủ.

[Minh đọc lời nhắn của Lâm.]

**Lâm** — Tôi đã nhận bản tổng kết. Lần rà soát tới, mình bắt đầu từ những chuyến còn chênh nhé.

[Chọn đoạn kết theo pilot_focus. Các đoạn bổ sung có thể xuất hiện nếu quest phụ tương ứng đã hoàn thành.]

- stall — **Minh** — Tôi muốn quầy mở đều. Mỗi lần giao, mình xác nhận như đã hẹn.
- coordination — **Minh** — Buổi phối hợp làm quầy phải đóng một ca. Lần sau tôi sẽ báo sớm để khách sắp xếp.
- verification — **Minh** — Bản tổng kết còn vài dòng chưa rõ. Tôi để ngày xem lại bên cạnh chúng.

**Minh** — Mình bắt đầu từ chuyến hôm nay thôi.

[Kết thúc tuyến chính. Người chơi có thể trở lại quầy và các việc cộng đồng đã mở.]

## Quest phụ

### d_s01 — Một bình trà vừa đủ

**Khách quen** — Hôm nay tôi muốn trà ít ngọt. Lần trước uống lúc đang làm việc thấy ngọt quá.

**Minh** — Tôi có thể điều chỉnh lượng đường. Chị muốn tôi ghi lại yêu cầu cho lần sau không?

**Khách quen** — Ghi giúp tôi ít ngọt thôi. Hôm nào tôi muốn khác tôi sẽ nói.

Nếu giải thích công thức

**Minh** — Tôi sẽ nói rõ phần nào tôi thay đổi để lần sau mình dễ chọn.

Nếu ghi yêu cầu

**Khách quen** — Vậy lần sau anh hỏi lại tôi một câu là được.

### d_s02 — Khách qua đường

**Khách vãng lai** — Tôi sắp phải đi. Món nào làm được ngay?

**Minh** — Để tôi kiểm hàng. Tôi sẽ báo món có thể pha và thời gian chờ.

Nếu có hàng

**Khách vãng lai** — Vậy tôi chọn món đó. Cảm ơn đã nói trước.

Nếu thiếu hàng

**Minh** — Món anh hỏi đang thiếu nguyên liệu. Tôi có thể giới thiệu món còn đủ hàng.

**Khách vãng lai** — Hôm nay tôi đi trước nhé. Tôi sẽ ghé lại khi có thời gian.

### d_s03 — Rổ trái cây của Thu

**Thu** — Rổ này chín nhanh. Anh bán được bao nhiêu thì nói thật, tôi còn tính phần còn lại.

**Minh** — Tôi xem lượng khách dự kiến. Tôi không muốn nhận quá rồi để hàng hỏng.

Nếu mua một phần

**Thu** — Phần này được. Tôi ghi đúng số anh nhận, phần kia tôi mang về.

Nếu giới thiệu hộ khác

**Minh** — Tôi biết một hộ có thể cần. Tôi hỏi họ trước rồi giới thiệu hai bên nhé.

**Thu** — Được, để tôi tự chốt giá với họ.

### d_s04 — Tờ phiếu dễ đọc

**Thu** — Tôi muốn nhìn một dòng là biết giờ nhận. Mẫu này có quá nhiều chỗ phải điền.

**Minh** — Mình thử một dòng giờ nhận, hoặc thêm chỗ ghi lịch đổi?

**Thu** — Cho tôi xem cả hai. Nếu tôi đang bận thì mẫu dài có thể khó dùng.

Nếu chọn mẫu ngắn

**Thu** — Mẫu này dễ ghi. Hôm nào có đổi lịch tôi ghi riêng.

Nếu chọn mẫu có ghi chú

**Thu** — Giữ ô ghi chú, nhưng để nó là tùy chọn. Tôi không phải viết cả câu mỗi chuyến.

### d_s05 — Chỗ chờ của Bình

**Bình** — Xe tới chợ chưa có nghĩa là giao xong. Có hôm tôi phải chờ người nhận thu xếp chỗ.

**Minh** — Tôi ghi riêng thời gian lái và thời gian chờ nhé?

**Bình** — Được. Nếu ghi theo mốc thì tôi kiểm lại dễ hơn. Chuyến nào không chắc thì để trống.

Nếu chọn ghi ngắn

**Minh** — Tôi ghi lý do chờ đã được anh xác nhận.

Nếu chọn ghi theo mốc

**Bình** — Tôi đọc lại giờ tới và giờ xong. Phần còn lại để sau.

### d_s06 — Một ca đổi lịch

**Bình** — Hôm ấy lịch đổi khi tôi đã gần tới chợ. Tôi phải quay lại sau điểm dừng lớn.

**Minh** — Người nhận có được báo trước không?

**Bình** — Tôi không biết họ nhận tin lúc nào. Anh hỏi họ nếu họ muốn nói.

[Người nhận đồng ý trao đổi.]

**Người nhận** — Tôi chỉ biết hàng tới sau lúc tôi đã chuyển sang việc khác.

**Minh** — Tôi ghi hai lời kể riêng. Phần thời điểm báo vẫn chưa xác minh.

### d_s07 — Ghế trong buổi họp

**Hạnh** — Có hộ muốn góp ý nhưng không tiện ngồi họp. Cháu nghĩ mình nhận ý kiến thế nào cho họ dễ từ chối?

**Minh** — Họ có thể nói riêng với cô hoặc gửi một thẻ ý kiến không tên nếu muốn.

**Hạnh** — Cô sẽ hỏi từng hộ. Ai không muốn gửi thì mình để họ yên.

Nếu chọn trao đổi riêng

**Hạnh** — Cô chỉ chuyển phần họ cho phép nhóm nghe.

Nếu chọn thẻ không tên

**Hạnh** — Cô sẽ đọc lại nội dung với người gửi trước khi đưa vào buổi họp.

### d_s08 — Ai nhận phản ánh

**Hạnh** — Lịch thử có người báo và người nhận rồi. Khi cô vắng, ai nhận phản ánh?

**Minh** — Mình cần hỏi người thay trước. Tôi có thể nhận trong buổi quầy đóng, còn lúc bán thì phải có người khác.

**Hạnh** — Vậy cô ghi giờ trực. Nếu không có người thay, mình giảm số chuyến thử.

**Minh** — Tôi sẽ hỏi người nhận việc rồi mới ghi tên.

### d_s09 — Câu hỏi gửi Lâm

**Lâm** — Anh muốn hỏi phần chi phí hay cách xem lại lịch? Tôi có thể trả lời về quy trình chung.

Nếu hỏi chi phí

**Minh** — Một điểm dừng nhỏ làm thay đổi chi phí ghép chuyến thế nào?
**Lâm** — Nó có thể tăng thời gian chờ. Mình cần tính cả chi phí nếu dời lịch và người nhận phải đổi việc.

Nếu hỏi xem lại

**Minh** — Hộ nhỏ gửi đề nghị xem lại qua đâu?
**Lâm** — Hiện họ hỏi qua đầu mối hợp đồng. Tôi đồng ý thử một đầu mối rõ hơn cho nhóm tham gia.

Nếu hỏi thông tin ngoài phạm vi

**Lâm** — Tôi không thể chia sẻ hồ sơ của hộ khác. Anh có thể hỏi về tiêu chí chung.

### d_s10 — Bản tổng kết còn chỗ trống

**Lâm** — Tôi thấy số chuyến trễ giảm trong nhóm thử. Phần nào mình vẫn chưa biết?

**Minh** — Chúng tôi chưa biết kết quả có giữ được khi thêm hộ hay không. Có một chuyến chờ lâu hơn dự kiến.

**Hạnh** — Ghi điều đó vào bản tổng kết. Nếu thử tiếp, nhóm cần chọn cách đo và người theo dõi.

Nếu chọn ghi giới hạn

**Lâm** — Tôi sẽ giữ ghi chú này khi xem kết quả.

Nếu chọn đề xuất lần đo tiếp

**Minh** — Tôi đề nghị ghi thời gian chờ và giờ nhận ở cùng một chuyến.

**Lâm** — Được, nếu các hộ tham gia đồng ý phạm vi đó.

## Các đoạn gọi lại lựa chọn

Các đoạn dưới đây chèn vào cảnh tương ứng. Chúng dùng lựa chọn đã xác nhận ở Quest Catalog.

### d_c32 — Mở theo first_method

Nếu process

**Bình** — Hôm ấy tôi nhận thứ tự mới trước điểm dừng cuối. Giờ hoàn tất trên phiếu là lúc tôi kết thúc điểm đó.

**Thu** — Còn dòng của tôi là lúc tôi bắt đầu nhận. Mình cần hai cột.

Nếu timestamps

**Thu** — Tôi đã sửa nhãn giờ nhận trong sổ. Anh hỏi Bình xem bên anh ấy gọi giờ hoàn tất là lúc nào.

**Bình** — Là lúc kết thúc điểm dừng. Hai mốc có thể cách nhau vì tôi còn chờ kiểm hàng.

### d_c62 — Mở theo report_view

Nếu date

**Thu** — Chuyến đúng giờ nằm giữa hai chuyến trễ. Mình giữ nó để thấy hôm nào lịch vẫn chạy được.

**Minh** — Tôi sẽ hỏi thêm thứ tự các điểm dừng trong hai chuyến còn lại.

Nếu route

**Bình** — Hai chuyến tôi phụ trách có đổi thứ tự. Chuyến kia tôi không biết trực tiếp.

**Minh** — Tôi sẽ kiểm lại giờ nhận từng chuyến với chủ nguồn.

### d_c63 — Mở theo account_mode

Nếu conversation

**Hạnh** — Hôm trước mọi người hỏi trực tiếp rồi. Bản tóm tắt này đã ghi lại câu trả lời chưa?

**Minh** — Rồi. Chỗ chưa trả lời được tôi để riêng để buổi họp xem tiếp.

Nếu written

**Thu** — Tôi đã đọc bản anh gửi. Câu này cần sửa thành giờ tôi nhận hàng, anh nhé.

**Minh** — Tôi sửa rồi. Chị xem lại trước khi nhóm dùng bản này.

### d_c71 — Mở theo lam_approach

Nếu scope

**Lâm** — Tôi mang phần so chi phí ghép chuyến như đã hẹn. Mình còn cần tính thời gian chờ khi đổi lịch.

**Minh** — Tôi sẽ ghi phần đó cùng tác động lên người nhận.

Nếu responsibility

**Lâm** — Tôi muốn ghi rõ phần tiêu chí chúng ta từng duyệt và phần đối tác điều chỉnh sau này.

**Minh** — Tôi sẽ nói phần mình đã biết lúc ký. Những thay đổi sau đó mình xem theo nguồn đã đối chiếu.


### d_e00 — Đoạn bổ sung theo quest phụ

Chỉ phát đoạn tương ứng khi quest đã hoàn thành. Nếu người chơi bỏ qua quest, bỏ qua đoạn đó. Các đoạn có thể xem lại cùng hậu truyện.

| Điều kiện | Đoạn thoại |
|---|---|
| Q_S01 hoàn thành | **Khách quen** — Hôm nay vẫn cho tôi ít ngọt nhé. **Minh** — Dạ, tôi hỏi lại để chắc. |
| Q_S02 hoàn thành | **Khách vãng lai** — Hôm nay anh có món nào làm ngay được không? **Minh** — Có hai món. Tôi báo thời gian từng món để anh chọn. |
| Q_S03 hoàn thành | **Thu** — Lần trước mình đã chốt phần ai nhận rồi. Hôm nay anh cứ báo lượng mình cần trước. |
| Q_S04 hoàn thành | **Thu** — Mẫu giờ nhận giờ gọn rồi. Hôm có đổi lịch tôi mới thêm một dòng. |
| Q_S05 hoàn thành | **Bình** — Phần chờ đã có chỗ ghi. Tôi sẽ ghi đúng những điểm mình trực tiếp phụ trách. |
| Q_S06 hoàn thành | **Minh** — Lần đổi lịch hôm đó mình đã ghi hai lời kể riêng. Chỗ chưa rõ vẫn để mở nhé. |
| Q_S07 hoàn thành | **Hạnh** — Có hộ gửi ý kiến riêng. Cô chỉ chuyển phần họ đồng ý cho nhóm nghe. |
| Q_S08 hoàn thành | **Hạnh** — Hôm nay cô nhận phản ánh tới trưa. Sau đó người thay đã xác nhận nhận việc rồi. |
| Q_S09 hoàn thành | **Lâm** — Câu hỏi hôm trước giúp tôi xác định phần cần trả lời. Tôi gửi lại trong bản tổng hợp. |
| Q_S10 hoàn thành | **Minh** — Bản tổng kết còn dòng cần kiểm tra. **Lâm** — Tôi đã thấy ngày xem lại bên cạnh. |


## Ghi chú biên tập và kiểm thử

- Các câu thoại có thể đọc lại. Phát lại không ghi lựa chọn, giao dịch hay đồng thuận lần hai.
- Chỉ câu xác nhận rõ mới ghi phạm vi đồng thuận. Nếu rút trước khi dùng, cảnh sau bỏ nguồn tương ứng và cho đường hẹn lại.
- Hộ thứ nhất, thứ hai và thứ ba là vai thoại tạm cho các hộ tự nguyện hoặc từ chối. Không gán danh tính thật.
- Những câu ở hồi ức là lời Minh nhớ lại theo bản ghi quyết định. Không dùng hồi ức để khẳng định điều anh chưa biết.
- Giọng Minh chuyển từ thích tìm quy luật sang hỏi người chịu tác động. Thu nói bằng chi phí và việc phải làm. Bình phân biệt điều thấy và điều chưa biết. Hạnh giữ quyền lựa chọn của từng hộ. Lâm giải thích chi phí và giới hạn vận hành.

## Tích hợp Godot

D_c71–d_c73 và d_e00 ghi câu hỏi buổi họp, phạm vi thử và đoạn kết theo pilot_focus. Kết quả tuyến thử được kể bằng cảnh viết sẵn. Các cảnh phụ đã có tại bảng việc. Vòng kinh doanh quầy qua ngày mở sau hậu truyện.

D_c61–d_c63 lưu cách xếp bảng, việc rút quyền và bản tổng hợp đã chọn. Khi nguồn rút quyền, Minh quay lại rà phạm vi và thu hẹp bảng. Cuộc hẹn với Lâm mở điểm tiếp nối buổi đối thoại.

Phần mở đầu và cảnh d_c14 đã được điều chỉnh trong scripts/managers/main.gd. Người chơi có thể hỏi thêm về hai mốc giờ trước khi xin phép Thu. Việc hỏi thêm không ghi manh mối. Chỉ xác nhận đồng thuận mới cập nhật tiến trình.

Godot 4.5.1 đã import thành công. Bộ kiểm thử source hiện bao gồm kiểm tra lựa chọn, sổ nhiệm vụ và tải save cũ. Bản xuất Windows hiện có chưa được tạo lại cho thay đổi này. Các chương dài hạn vẫn ở dạng thiết kế. Lựa chọn mở đầu được lưu vào story_choices.intro_tone và có câu hồi tưởng ở tổng kết ca. Cảnh d_c21 chỉ ghi phạm vi riêng tư khi xác nhận. Sổ nhiệm vụ hiển thị tiến trình theo checkpoint. Save phiên bản 1 thiếu trường lựa chọn được tải với giá trị trung tính. Cảnh d_c22 lưu từng nguồn được cho phép trong household_evidence và khôi phục khi tải lại. Cảnh d_c23 lưu nhánh và trạng thái kiểm mốc trong first_question, sau đó mở điểm hẹn với Bình. Cảnh d_c31 ghi binh_scope = private sau xác nhận, cho phép hẹn lại và mở Q_C32.
Cảnh d_c33 lưu bước sửa và phạm vi nhóm trong summary_review. Các cảnh d_c41–d_c43 lưu cách mở lời, ví dụ và câu hỏi trách nhiệm. D_c51–d_c53 lưu cách trình bày và phạm vi nguồn đã rà trong account_mode và scope_review. Cảnh d_c32 lưu thứ tự đối chiếu trong clock_review và giữ phần chưa xác minh ở trạng thái chưa rõ.

### Tích hợp thoại nhiệm vụ phụ

Các cảnh d_s01–d_s10 có bản tương tác tại bảng việc ở chợ. Lựa chọn chỉ được lưu sau bước xác nhận. Khi hoàn thành, người chơi có thể đọc lại cảnh và xem đoạn gọi lại ở hậu truyện. Lời thoại về món uống là lượt trao đổi trước khi pha, chưa thu tiền. Cuộc hẹn trái cây chưa phát sinh giao dịch.
