# Kế hoạch hoàn thiện Banyan Days

Mục tiêu của chủ dự án là hoàn thiện bản ứng viên phát hành vào khoảng 19/01/2027. Kế hoạch được ưu tiên lại ngày 02/01/2027. Các ngày dưới đây là mốc mục tiêu và phụ thuộc kết quả nghiệm thu.

## Phạm vi bản ứng viên

- Tuyến chính đến hậu truyện, 10 nhiệm vụ phụ, quầy đồ uống và kinh doanh qua nhiều ngày.
- 11 nghề mở rộng với hai bài thực hành tương tác cho mỗi nghề, tiền công, tiến độ nghề và thành tựu. Mỗi ngày nhận một việc trước khi mở ca.
- Hội thoại có chân dung, điều khiển bàn phím, tay cầm và cảm ứng trong thế giới.
- Nhạc nền, tiếng nhấn nút, âm lượng, cỡ chữ và giảm chuyển động.
- Lưu/tải cục bộ, khôi phục bản sao, sổ giao dịch và kiểm thử tự động.
- Preset Windows/Steam Windows, Android, iOS, Linux và macOS. Mã định danh `com.banyandays.game` là giá trị dự kiến cần đối chiếu tài khoản phát hành.

## Mốc nghiệm thu

| Mốc | Đầu ra | Điều kiện |
|---|---|---|
| 02–05/01 | Tích hợp nghề, chân dung, điều khiển và cấu hình xuất | Import sạch, kiểm thử hồi quy và kiểm tra lưu/tải |
| 06–09/01 | Hoàn thiện trải nghiệm nghề và giao diện | Chơi từ đầu đến hậu truyện, rà soát điều khiển và độ đọc ở các tỷ lệ màn hình |
| 10–13/01 | Kiểm thử thiết bị và cân bằng | Ghi lỗi từ người chơi độc lập, Android/iOS thật và desktop; xử lý lỗi chặn |
| 14–16/01 | Ứng viên phát hành | Xuất và chạy trên từng nền tảng có công cụ, kiểm tra dữ liệu lưu và thao tác |
| 17–19/01 | Khóa bản phát hành | Không còn lỗi chặn, ghi bằng chứng và bàn giao gói cùng metadata |

## Bằng chứng ngày 02/01

Godot 4.5.1 đã import bản sao runtime sạch trên Windows. Bộ kiểm thử hồi quy đạt 251 kiểm tra, bộ nghề, pha chế và cảm ứng đạt 109 kiểm tra, bài thực hành nghề đạt 142 kiểm tra, âm thanh đạt 9 kiểm tra, mỹ thuật chợ đạt 7 kiểm tra, scene hội thoại độc lập đạt. Build 0.3.0 được xuất từ các thay đổi mới nhất. Môi trường sandbox không đọc được kho chứng chỉ gốc của Windows, game không dùng mạng trong phép thử này.

## Việc còn mở trước khi gọi là sẵn sàng phát hành

- Kiểm tra hình ảnh và nhịp chơi trực tiếp, bao gồm chân dung, cảnh chợ, điều khiển và giao diện trên điện thoại. Các chân dung là bản dẫn xuất từ nguồn hiện có, viền và độ đọc cần rà soát trên màn hình.
- Độ sâu, độ khó và mức lặp lại của các bài thực hành cần playtest.
- Android cần SDK/JDK, template và khóa ký. iOS cần macOS, Xcode, provisioning và chứng chỉ. macOS/Linux cần template và kiểm tra trên hệ điều hành tương ứng. Chưa xác minh các gói này trên thiết bị thật.
- Xác nhận tài khoản cửa hàng, định danh, ảnh chụp, mô tả, phân loại độ tuổi, chính sách quyền riêng tư và thông tin hỗ trợ trước khi gửi. Steam dùng gói Windows cùng depot được cấu hình trong tài khoản nhà phát hành.
- Không tự động gửi lên cửa hàng. Việc xét duyệt của cửa hàng nằm ngoài lịch nghiệm thu bản build.

## Kiểm tra lại

Chạy `godot --headless --editor --path . --import --quit`, sau đó chạy `godot --headless --path . --script res://tests/run_tests.gd` và `godot --headless --path . --script res://tests/test_careers.gd`. Dùng Godot 4.5.1 cùng export templates. Trên máy có nhiều bản Godot, dùng đường dẫn bản console tương ứng.
