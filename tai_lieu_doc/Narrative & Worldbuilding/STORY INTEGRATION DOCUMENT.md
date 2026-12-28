# STORY INTEGRATION DOCUMENT — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Tên tài liệu | Story Integration Document — Banyan Days |
| Phiên bản | 1.1 |
| Trạng thái | Baseline tích hợp narrative cho MVP và hướng mở rộng nghề |
| Ngày cập nhật | 01/12/2026 |
| Story canon | [STORY.md](STORY.md) |
| Narrative Design | [NARRATIVE DESIGN DOCUMENT.md](NARRATIVE%20DESIGN%20DOCUMENT.md) |
| Character bible | [CHARACTER DOCUMENT.md](CHARACTER%20DOCUMENT.md) |
| NPC Database | [NPC DATABASE.md](NPC%20DATABASE.md) |
| World canon | [WORLD BUILDING DOCUMENT.md](WORLD%20BUILDING%20DOCUMENT.md) |
| Location/Level Design | [LOCATION LEVEL DESIGN DOCUMENT.md](LOCATION%20LEVEL%20DESIGN%20DOCUMENT.md) |
| GDD — Quê Khởi Nghiệp đã tích hợp | [GDD - Quê Khởi Nghiệp.md](GDD%20-%20Qu%C3%AA%20Kh%E1%BB%9Fi%20Nghi%E1%BB%87p.md) |
| GDD prototype | [GAME DESIGN DOCUMENT (GDD).md](../Game%20Vision%20%26%20Game%20Design/GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) |
| Luật hệ thống | [GAME SYSTEM.md](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) |
| Phạm vi | Ánh xạ canon sang gameplay, nhân vật, nghề, objectives, cờ và MVP |

> **Quyền sở hữu:** STORY.md quyết định điều gì thực sự xảy ra. GDD quyết định người chơi trải nghiệm câu chuyện qua hoạt động nào. Game System quyết định state/event được ghi và khôi phục ra sao. Tài liệu này nối ba lớp đó; nó không tạo thêm canon hoặc thay luật hệ thống.

---

Phần mở rộng có kịch bản, quest và thoại tại [Campaign Story Bible](CAMPAIGN%20STORY%20BIBLE.md), [Quest Catalog](QUEST%20CATALOG%20-%20CAMPAIGN.md) và [Dialogue Script](DIALOGUE%20SCRIPT%20-%20CAMPAIGN.md). Các chương sau MVP cần được thiết kế dữ liệu và triển khai riêng.

## 1. Quyết định tích hợp

Tuyến truyện chính theo Minh được tích hợp vào concept “Quê Khởi Nghiệp” bằng cách giữ lại vốn khởi đầu 30.000.000 VND, laptop cá nhân, ý tưởng xây dựng sự nghiệp tại quê và danh sách 12 nghề như nguồn mở rộng. Quầy đồ uống là nghề đại diện cho MVP; 12 nghề không đồng nghĩa với 12 tuyến truyện, 12 ending hoặc 12 minigame phải làm trong prototype.

Tuyến chính kể việc Minh trở về sau khi mất quyền kiểm soát công ty logistics, gây dựng công việc nhỏ, cùng cộng đồng kiểm tra bất bình đẳng trong lịch giao nhận và nhận trách nhiệm về thiết kế cũ của mình. Nguyên nhân là một quy tắc ưu tiên tạo hệ quả lặp lại; canon không có âm mưu bí mật, hack hay một phản diện toàn năng.

### 1.1. Ma trận nguồn và quyết định

| Nguồn | Ý tưởng/nội dung | Quyết định tích hợp |
| :--- | :--- | :--- |
| GDD “Quê Khởi Nghiệp” nguồn | Người chơi trở về quê với 30 triệu VND và một laptop | Giữ làm nguồn lực mở đầu của Minh; vốn là cấu hình cân bằng, laptop là chi tiết nền trong MVP |
| GDD “Quê Khởi Nghiệp” nguồn | 12 nghề/ngách, mỗi nghề có hoạt động và questline | Giữ 12 nghề làm danh sách khả năng dài hạn; chỉ quầy đồ uống được sản xuất trong MVP |
| GDD “Quê Khởi Nghiệp” nguồn | Tích lũy 1 triệu USD/26 tỷ VND | Giữ như tham vọng tiến trình dài hạn để đánh giá sau MVP; không dùng làm kết thúc truyện hay tiêu chí hoàn thành MVP; bỏ phép quy đổi theo tỷ giá 2025 khỏi luật cố định |
| GDD “Quê Khởi Nghiệp” nguồn | Mini-game, level up, sức khỏe và mệt mỏi | Để ngoài baseline hiện tại theo Game System; phải có đề xuất scope riêng trước khi làm |
| Game Vision/Core và GDD prototype | Nhân vật authored, trải nghiệm hiện thực, kinh doanh nhỏ, cộng đồng | Là baseline sản phẩm; Minh là nhân vật canon, quầy đồ uống là lát cắt MVP |
| STORY.md | Mất quyền kiểm soát công ty, phát hiện quy tắc giao nhận, nhận trách nhiệm, cùng cộng đồng thử giải pháp | Là tuyến canon duy nhất; các lựa chọn ảnh hưởng niềm tin và quy mô thử nghiệm chứ không thay đổi kết luận chính |

## 2. Ánh xạ tuyến truyện sang gameplay

| Beat | Nội dung canon | Người chơi làm gì | Phản hồi/tiến triển | Phạm vi |
| :--- | :--- | :--- | :--- | :--- |
| Mở đầu: trở về | Minh rời công ty và về quê với vốn/laptop | Tiếp nhận mục tiêu gần, đến khu chợ/quầy | Objective khởi tạo; giới thiệu lý do Minh bắt đầu lại | MVP: giới thiệu ngắn |
| Chương 1: mở cửa | Minh chọn nguồn hàng, Thu giao nguyên liệu, Minh chuẩn bị quầy và phục vụ khách | Mua nguyên liệu, chọn công thức, xử lý đơn authored | Số dư, tồn kho và kết quả ca được phản hồi rõ | MVP |
| Chương 1: sai lệch | Phiếu ghi giao đúng hạn nhưng hộ nhận nhớ khác | Hỏi người liên quan hoặc ghi nhận giờ nhận; không kết luận vội | Manh mối ở trạng thái đã phát hiện, objective kế tiếp được mở | MVP: một dấu hiệu |
| Chương 2: mẫu hình | Những lần trễ lặp lại ở một số hộ nhỏ | Đối chiếu chứng từ mà chủ hộ cho phép | Người chơi hiểu đây có thể là vấn đề theo quy tắc, không phải một sự cố đơn lẻ | Toàn game; gieo một phần trong MVP |
| Chương 3: lời kể có giới hạn | Bình mô tả thứ tự ưu tiên trong phạm vi anh biết | Xin phép đối chiếu mốc giao; tôn trọng thông tin không được chia sẻ | Cờ đồng thuận/lời kể; không lưu dữ liệu cá nhân ngoài phạm vi nội dung | Toàn game |
| Chương 4: mã cũ | Minh nhận ra mô hình giống công cụ anh từng thiết kế; Lâm giải thích tiêu chí | Đặt câu hỏi cụ thể, so sánh lời giải thích với chứng từ | Manh mối được hiểu; giả thuyết về vòng lặp ưu tiên được mở | Toàn game |
| Chương 5: trách nhiệm | Minh từng bỏ qua cảnh báo về đối tác nhỏ | Chọn cách thừa nhận/né tránh trong hội thoại | Thay đổi tin cậy và giọng điệu; canon vẫn ghi nhận trách nhiệm của Minh | Toàn game |
| Chương 6: bằng chứng | Nhóm tổng hợp chứng từ đã được đồng ý chia sẻ | Chọn phạm vi dữ liệu và cách ẩn danh | Độ tin cậy/nhân vật tham gia thay đổi; không kết luận vượt dữ liệu | Toàn game |
| Chương 7: thử nghiệm | Cộng đồng họp, đồng ý thử tuyến gom hàng | Phân bổ thời gian/vốn, chọn phương án công khai lịch | Quy mô và chất lượng theo dõi thay đổi | Toàn game |
| Kết thúc canon | Thử nghiệm tạo một thay đổi nhỏ nhưng chưa giải quyết toàn ngành | Đọc kết quả và chọn mục tiêu chơi tiếp | Kết thúc tuyến chính; không cần đạt mốc triệu phú USD | Toàn game |

## 3. Tích hợp nhân vật vào hoạt động

| ID | Nhân vật | Điểm gặp | Thông tin có thể cung cấp | Điều kiện/giới hạn |
| :--- | :--- | :--- | :--- | :--- |
| `pc_minh` | Minh | Quầy và các địa điểm quê nhà | Kinh nghiệm kho vận, ký ức về công cụ cũ, phần trách nhiệm của anh | Không tự biết nguyên nhân nếu chưa có chứng cứ trong game |
| `npc_thu` | Thu | Quầy nhận nguyên liệu; góc cộng đồng cho hội thoại sau ca | Hóa đơn/thời điểm hàng tới, tác động đến công việc và gia đình | Chủ động đồng ý từng loại chứng từ; có quyền không tham gia |
| `npc_binh` | Bình | Điểm giao nhận hoặc tuyến xe | Quy trình điều xe và những gì anh trực tiếp thấy | Không cung cấp lịch trình cá nhân/khách hàng không liên quan |
| `npc_hanh` | Cô Hạnh | Khu chợ, buổi họp | Nhu cầu phối hợp, chi phí, rủi ro hợp đồng và quyền khiếu nại | Không tự đại diện cho mọi hộ; cần sự đồng thuận của nhóm tham gia |
| `npc_lam` | Lâm | Liên hệ với đối tác phân phối, buổi đối thoại | Quy tắc vận hành và lý do ưu tiên đơn lớn | Không cung cấp mã nguồn/hồ sơ khách hàng; không thú nhận âm mưu không có trong canon |

NPC không chỉ là “quest giver”. Mỗi người có thể từ chối, đặt điều kiện hoặc chỉ biết một phần. Không dùng điểm thiện cảm 0–100 như điều kiện duy nhất để buộc nhân vật chia sẻ bằng chứng.

## 4. Nghề và điểm nối narrative

Các điểm nối sau là hướng thiết kế để giữ câu chuyện tương thích nếu nghề được mở rộng. Chúng không phải cam kết rằng mỗi nghề có một questline hoặc hệ thống riêng.

| Nghề trong concept nguồn | Liên hệ hợp lý với câu chuyện | Giới hạn thiết kế |
| :--- | :--- | :--- |
| Trà sữa/đồ ăn online | Hàng nguyên liệu, thời điểm giao và đơn khách; là hoạt động kinh doanh gần nhất với tuyến giao nhận | Đây là hoạt động MVP; không yêu cầu thêm minigame bấm giờ |
| Tạp hóa mini | Tồn kho, hàng thiết yếu và lịch nhập từ nhà cung cấp | Chỉ dùng chứng từ có sự đồng ý; không cần mô phỏng hàng trăm mã hàng trong MVP |
| Chụp ảnh freelance | Công việc đưa Minh gặp các hộ kinh doanh; hình ảnh có thể ghi nhận tình trạng hàng | Không chụp/đăng thông tin riêng tư để làm bằng chứng nếu chưa được phép |
| Lập trình web/mobile | Có thể tạo bảng lịch hoặc biểu mẫu công khai cho thử nghiệm tuyến gom hàng | Không hack, truy cập dữ liệu công ty hoặc dựng botnet |
| Content creator/reviewer | Có thể truyền đạt kết quả thử nghiệm cho cộng đồng | Chỉ chia sẻ dữ liệu ẩn danh/được đồng ý; không biến phát tán dữ liệu thành đường tắt mặc định |
| Sửa máy/cài phần mềm | Tạo mạng lưới dịch vụ và tiếp xúc với hộ kinh doanh | Không bắt người chơi dùng kỹ năng sửa máy để phá khóa hoặc lấy dữ liệu |
| Dropshipping/thương mại điện tử | Mở thêm góc nhìn về hoàn tất đơn và phụ thuộc giao nhận | Hệ thống quảng cáo/đấu giá không thuộc MVP |
| Studio/quay phim | Ghi lại tiến trình thử nghiệm và buổi đối thoại | Cần sự đồng ý trước khi ghi hình; không cần sản xuất minigame camera cho MVP |
| Đầu tư tài chính cá nhân | Tạo quyết định phân bổ vốn và rủi ro kinh doanh | Đầu tư không giải quyết bí ẩn hoặc tạo lợi nhuận bảo đảm; chưa có mô phỏng chứng khoán trong baseline |
| Tổ chức sự kiện/wedding planner | Kỹ năng tổ chức có thể hỗ trợ buổi họp cộng đồng | Buổi họp là nội dung authored, không kéo theo một hệ thống sự kiện lớn |
| Xe đồ ăn sáng | Tương tự quầy đồ uống: nguyên liệu tươi và giờ giao | Không cần thêm một loop kinh doanh riêng trong MVP |
| Dạy thêm/học kèm | Kết nối gia đình, trường học và đời sống cộng đồng | Có thể làm tuyến phụ về cộng đồng; không ép nghề này làm bằng chứng logistics |

## 5. Objectives, manh mối, event và cờ

Các ID dưới đây là định danh nội dung đề xuất. Trước khi đưa vào build, Narrative/Design và Programming cần kiểm tra ID trùng, điều kiện mở, điều kiện hoàn thành và event đang được hỗ trợ. State phải tuân thủ schema trong Game System.

### 5.1. Objectives đề xuất

| `objective_id` | Mở khi | Hoàn thành khi | Kết quả |
| :--- | :--- | :--- | :--- |
| `obj_story_open_stall` | Run mới bắt đầu | Người chơi chuẩn bị quầy và hoàn thành đơn đầu theo luồng MVP | Mở hội thoại/beat kế |
| `obj_story_record_delivery_time` | Kết ca có sai lệch đầu tiên | Người chơi xem/ghi nhận thời điểm nhận và nghe một góc nhìn có liên quan | Ghi manh mối đầu, mở mục tiêu tiếp theo |
| `obj_story_compare_delivery_records` | Có ít nhất một chứng từ được cho phép dùng | Đối chiếu đủ nguồn authored của beat | Chuyển manh mối từ phát hiện sang hiểu |
| `obj_story_confirm_route_pattern` | Có nhiều ghi nhận độc lập | Người chơi xem tổng hợp và xác nhận giới hạn kết luận | Mở đối thoại với Lâm/cô Hạnh |
| `obj_story_prepare_community_pilot` | Các hộ đồng ý thảo luận | Chốt phạm vi, lịch và người ghi nhận kết quả | Mở thử nghiệm tuyến gom hàng |
| `obj_story_review_pilot` | Thử nghiệm đã chạy | Xem kết quả và điều chưa đạt | Khép tuyến chính, đặt mục tiêu dài hạn |

Trong MVP chỉ cần triển khai hai objectives đầu ở mức cần thiết để kết thúc lát cắt và đưa ra mục tiêu kế. Các objectives còn lại thuộc tuyến toàn game.

### 5.2. Manh mối và cờ đề xuất

| ID | Kiểu/miền giá trị | Khi nào ghi | Dùng cho |
| :--- | :--- | :--- | :--- |
| `clue.delivery_receipt_mismatch` | Trạng thái `unknown/discovered/understood` | Sau khi người chơi xem phiếu và nghe mốc nhận hàng khác | Phân biệt thấy sai lệch với hiểu ý nghĩa |
| `story.thu_evidence_consent` | Boolean | Thu xác nhận cho phép dùng chứng từ cụ thể | Điều kiện hiển thị bằng chứng của Thu |
| `story.binh_testimony_consent` | Boolean | Bình đồng ý chia sẻ lời kể trong phạm vi đã nêu | Mở thông tin quy trình; không lưu lịch trình cá nhân |
| `clue.route_priority_pattern` | Trạng thái `unknown/discovered/understood` | Khi có đủ ghi nhận độc lập và người chơi xem tổng hợp | Theo dõi độ chắc chắn của giả thuyết |
| `story.minh_acknowledges_design_role` | Boolean | Sau beat ký ức/hội thoại về lựa chọn trước đây | Điều kiện cho lời thoại/đối thoại cộng đồng |
| `story.evidence_sharing_mode` | Enum `none/anonymized/raw` | Sau khi người chơi chọn cách chia sẻ | Tác động tin cậy và ai tiếp tục tham gia |
| `story.community_pilot_status` | Enum `unproposed/agreed/running/reviewed` | Theo trạng thái thử nghiệm | Theo dõi tiến trình kết thúc |

Không tạo cờ toàn cục `reputation` hoặc `friendship_score` chỉ để điều khiển câu chuyện này. Nếu cần phản ứng cá nhân, dùng cờ/tiers có tên gắn với NPC và một quy tắc rõ ràng. Các flag chỉ đổi sau khi dialogue choice/objective hợp lệ được xác nhận.

### 5.3. Domain event

| Event từ Game System | Narrative dùng để |
| :--- | :--- |
| `activity_resolved` | Mở/tiến objective sau hoạt động kinh doanh hoặc đối chiếu authored |
| `order_resolved` | Cập nhật phản hồi sau đơn; không suy diễn giao hàng cộng đồng từ kết quả bán trong quầy |
| `transaction_recorded` | Kiểm tra điều kiện phân bổ vốn nếu objective yêu cầu |
| `objective_changed` | Cập nhật HUD, checkpoint và mục tiêu tiếp theo |
| `story_flag_changed` | Cập nhật điều kiện hội thoại và save state |

Event không tự tạo manh mối. Narrative chỉ tiến khi nội dung authored có điều kiện đầy đủ, ví dụ người chơi đã nhận được chứng từ có đồng thuận và đã xem bản tổng hợp.

## 6. Lựa chọn và hệ quả

| Lựa chọn | Hệ quả nhìn thấy | Điều không thay đổi |
| :--- | :--- | :--- |
| Tập trung vốn vào nguồn hàng địa phương hay nguồn ổn định giá thấp | Vốn/tồn kho, phản hồi của Thu và số hộ người chơi gặp | Không khóa tuyến chính |
| Ghi lại giờ giao hay bỏ qua sai lệch | Tốc độ hiểu vấn đề và mục tiêu xuất hiện tiếp | Không kết luận có người phạm tội |
| Xin lời kể trong phạm vi hẹp hay gây áp lực lấy thêm thông tin | Bình có tiếp tục tham gia không; mức tin cậy | Không cho phép dùng dữ liệu ngoài quyền của Bình |
| Chia sẻ dữ liệu thô hay ẩn danh và có đồng thuận | Một số nhân vật có thể rút lui/tiếp tục; giọng điệu buổi họp | Chỉ cho phép chia sẻ dữ liệu thô khi từng người liên quan đồng ý rõ phạm vi; không công khai dữ liệu cá nhân. Canon vẫn yêu cầu trình bày giới hạn và nguồn |
| Dành nguồn lực cho quầy hay thử nghiệm cộng đồng | Quy mô, số hộ tham gia và nhịp triển khai | Không đổi một lần thử nghiệm thành giải pháp toàn ngành |
| Buộc tội Lâm hay yêu cầu rà soát theo chứng cứ | Quan hệ công việc và độ hợp tác trong buổi đối thoại | Lâm không thành phản diện hoặc thú nhận âm mưu |

Tuyến có một kết thúc canon. Các lựa chọn làm đổi cách đi đến đó và chất lượng kết quả; không dùng một lựa chọn sai để xóa nhiều giờ tiến trình hoặc khóa nội dung cốt lõi không thể phục hồi.

## 7. Lát cắt narrative cho MVP

| Bước | Nội dung được sản xuất | Điều kiện hoàn tất |
| :--- | :--- | :--- |
| 1 | Intro ngắn: Minh trở về với vốn và laptop, cần bắt đầu công việc | Người chơi nêu/nhận ra mục tiêu gần |
| 2 | Chuẩn bị quầy đồ uống, hai công thức, ba đơn authored | Người chơi hoàn tất một ca có kết quả đọc được |
| 3 | Một phiếu giao và thời điểm nhận không khớp | Người chơi biết đây là dấu hiệu cần kiểm tra, chưa phải bằng chứng đủ |
| 4 | Một hội thoại có mục đích với Thu, nhà cung cấp liên quan trực tiếp đến ca | Có lựa chọn hoặc phản hồi khác nhau dễ nhận ra; người chơi xin phép trước khi dùng chứng từ |
| 5 | Mở objective tiếp theo về ghi nhận/đối chiếu | Người chơi biết bước tiếp theo; save/load giữ tiến trình |

Không đưa Lâm, hệ thống công ty toàn vùng, 12 nghề, nhiều chương hoặc kết thúc đầy đủ vào lát cắt chỉ để tạo cảm giác “có nhiều nội dung”. Chỉ dùng chúng khi MVP đã kiểm chứng loop và nhóm đã xác nhận scope story tiếp theo.

## 8. Yêu cầu nội dung và kiểm tra nhất quán

Trước khi đưa scene, quest hoặc hội thoại vào build, kiểm tra:

1. **Canon:** tên/động lực/sự kiện/kết quả có khớp STORY.md không?
2. **Nguồn:** manh mối có nguồn cụ thể, có đồng thuận khi cần và nêu giới hạn kết luận không?
3. **Vai trò gameplay:** hành động có gắn với loop kinh doanh, cộng đồng hoặc mục tiêu kế tiếp không?
4. **Quyền riêng tư:** lời kể, hóa đơn và hình ảnh có được sử dụng đúng phạm vi đã xin phép không?
5. **State:** objective/flag có ID duy nhất, kiểu dữ liệu và điều kiện mở/ghi rõ không?
6. **Lặp lại:** event/dialogue/choice chạy lại có trao tiến trình hoặc reward trùng không?
7. **Scope:** nội dung thuộc MVP, SHOULD/COULD HAVE hay backlog dài hạn?
8. **Career consistency:** hoạt động nghề có thể đổi mà không làm hỏng nguyên nhân/kết luận chính của câu chuyện không?

Không thêm vào narrative: Trojan Horse, botnet thiết bị người chơi, hack hệ thống logistics, tài phiệt bí mật thao túng quê nhà, bằng chứng thu thập trái phép, sức khỏe/burnout làm điều kiện sống còn hoặc ending giàu có tức thì.

## 9. Quan hệ với tài liệu khác

| Tài liệu | Phần Story Integration sử dụng |
| :--- | :--- |
| [GAME VISION DOCUMENT.md](../Game%20Vision%20%26%20Game%20Design/GAME%20VISION%20DOCUMENT.md) | Lời hứa, thế giới hiện thực và hành trình trở về |
| [GAME CORE AND CORE EXPERIENCE.md](../Game%20Vision%20%26%20Game%20Design/GAME%20CORE%20AND%20CORE%20EXPERIENCE.md) | Loop và vai trò của tiến triển/cộng đồng |
| [GDD - Quê Khởi Nghiệp.md](GDD%20-%20Qu%C3%AA%20Kh%E1%BB%9Fi%20Nghi%E1%BB%87p.md) | Nguồn vốn, nghề, mục tiêu kinh tế và tích hợp narrative |
| [GAME DESIGN DOCUMENT (GDD).md](../Game%20Vision%20%26%20Game%20Design/GAME%20DESIGN%20DOCUMENT%20%28GDD%29.md) | Luồng người chơi và hoạt động đại diện MVP |
| [GAME SYSTEM.md](../Game%20Vision%20%26%20Game%20Design/GAME%20SYSTEM.md) | Objective state, story flags, event và save/load |
| [MVP SCOPE DOCUMENT.md](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md) | Ranh giới nội dung được làm trong prototype |
| [FEATURE SPECIFICATION.md](../Game%20Vision%20%26%20Game%20Design/FEATURE%20SPECIFICATION.md) | Dialogue, objective, feedback và tiêu chí hành vi |

---

*Hết Story Integration Document.*
