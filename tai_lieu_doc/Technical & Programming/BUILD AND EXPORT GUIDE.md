<<<<<<< HEAD
# BUILD AND EXPORT GUIDE — Banyan Days
=======
# BUILD AND EXPORT GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Quy trình chuẩn bị build desktop MVP; chưa thể chạy do production project chưa được khởi tạo |
| Ngày cập nhật | 01/12/2026 |
| Nền tảng mục tiêu | Windows desktop trước; nền tảng khác chỉ thêm khi được xác nhận |
| Engine | Godot 4.x; khóa một phiên bản cụ thể trước khi tạo project production |

## 1. Mục đích

Hướng dẫn tạo bản build có thể chuyển cho người khác chạy, giữ đúng cấu hình đã kiểm tra và tránh đưa cache, save cá nhân hoặc dữ liệu phát triển vào gói phát hành.

## 2. Điều kiện trước khi export

1. Project production có file project.godot hợp lệ tại thư mục gốc; hiện workspace chỉ có một thư mục tên project.godot chứa placeholder rỗng.
2. Nhóm thống nhất phiên bản Godot 4.x và ghi số phiên bản chính xác trong release note.
3. Cài Export Templates cùng phiên bản engine.
4. Dự án mở và chạy được từ Editor; không còn lỗi parse/import nghiêm trọng.
5. Asset được nhập từ nguồn hợp lệ và đạt [Asset Acceptance Checklist](../Art%20%26%20Assets/ASSET%20ACCEPTANCE%20CHECKLIST.md).
6. Nội dung chạy qua kiểm tra nội bộ: New Game, di chuyển/tương tác, 3 order MVP, objective/đối thoại Thu, lưu/tải.
7. Chọn một commit/revision làm nguồn build; working tree cho build cần sạch hoặc mọi thay đổi phải được ghi rõ.

## 3. Export preset

- Tạo preset Windows Desktop trong Project > Export.
- Chọn architecture theo máy đích của nhóm; ưu tiên x86_64 nếu không có yêu cầu khác.
<<<<<<< HEAD
- Đặt tên artifact có phiên bản, ví dụ BanyanDays_0.1.0_windows_x86_64.
=======
- Đặt tên artifact có phiên bản, ví dụ StartAgain_0.1.0_windows_x86_64.
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
- Dùng preset debug cho QA nội bộ. Chỉ tạo release preset khi signing, debug symbols và yêu cầu phân phối đã được thống nhất.
- Cấu hình icon, product name, version và file filters khi có metadata chính thức; không tự điền thông tin pháp lý chưa được cung cấp.
- Lưu export preset trong repo sau khi được xác nhận, nhưng không lưu secret, certificate hoặc khóa ký.
- Không bật chế độ chỉ export các file được chọn nếu chưa kiểm tra dependency và import của asset.

## 4. Quy trình build

1. Mở project bằng đúng phiên bản Godot đã khóa.
2. Chạy project trong Editor và xem Output/Debugger.
3. Chọn preset phù hợp và export vào thư mục build cục bộ bị Git ignore.
4. Chạy executable trên máy không phụ thuộc Editor; kiểm tra khởi động, menu, luồng gameplay MVP, save/load, thoát và mở lại.
5. Ghi phiên bản game, phiên bản engine, commit hash, preset, thời điểm build và người xác nhận.
6. Nén artifact chỉ sau khi smoke-check đạt; tạo checksum nếu build được chia sẻ qua kênh cần xác nhận tính toàn vẹn.
7. Lưu artifact ở nơi nhóm đã thống nhất; không commit binary build vào repo trừ khi có quyết định riêng.

## 5. Smoke-check desktop

- Mở game từ thư mục export với quyền người dùng tiêu chuẩn.
- Màn hình và cửa sổ có kích thước hợp lý; input chuột và bàn phím hoạt động.
- Hoàn tất lát cắt MVP từ New Game đến kết ca/tóm tắt theo flow hiện hành.
- Tắt game khi đang có save, mở lại và tiếp tục được.
- Save hỏng hoặc thiếu không làm crash; người chơi nhận thông báo phục hồi phù hợp.
- Không có debug console, đường dẫn phát triển, asset placeholder ngoài chủ đích hoặc nội dung chưa duyệt trong bản chuyển giao.
- Xác nhận artifact khởi chạy trên môi trường sạch đại diện cho người nhận.

## 6. Build lỗi và rollback

- Nếu export thất bại, lưu nguyên log lỗi và không phân phối artifact tạo dở.
- Nếu smoke-check thất bại, đánh dấu build không đạt, sửa trên nhánh làm việc và tạo artifact mới từ revision mới.
- Không thay thế bản build đã được nhóm xác nhận bằng file cùng tên; tăng version/build label.
- Giữ lại revision/source build tốt gần nhất để tái tạo hoặc rollback.

## 7. Quy ước artifact

| Loại | Nơi lưu |
| :--- | :--- |
| Build cục bộ, export thử | build/ hoặc exports/ ở root; đã được Git ignore |
| Export preset | export_presets.cfg trong repo sau khi xác nhận cấu hình |
| Save thử nghiệm | user:// của game; không commit |
| Log phát hành | Release note / build record theo quy trình nhóm |
| Signing secret | Secret manager hoặc máy phát hành được kiểm soát; không nằm trong repo |

## 8. Tài liệu tham chiếu

- [Godot: Exporting projects](https://docs.godotengine.org/en/stable/tutorials/export/exporting_projects.html)
- [Platform / Build Requirements](../QA,%20Release%20%26%20Marketing/PLATFORM%20BUILD%20REQUIREMENTS.md)
- [Version Control Guide](VERSION%20CONTROL%20GUIDE.md)
- [Save / Load Specification](SAVE%20LOAD%20SPECIFICATION.md)
- [Asset Acceptance Checklist](../Art%20%26%20Assets/ASSET%20ACCEPTANCE%20CHECKLIST.md)

---

*Hết Build & Export Guide.*
