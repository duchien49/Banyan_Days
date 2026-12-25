<<<<<<< HEAD
# VERSION CONTROL GUIDE — Banyan Days
=======
# VERSION CONTROL GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Quy trình Git áp dụng cho nhóm; ignore rules và text attributes đã được thêm vào repo |
| Ngày cập nhật | 01/12/2026 |
| Hệ thống | Git; remote hiện có tên origin |
| Nhánh hiện tại khi lập tài liệu | main |

## 1. Mục đích

Giữ lịch sử thay đổi dễ đọc, hỗ trợ cộng tác an toàn và không đưa cache, build, save cá nhân hoặc secret vào repository.

## 2. Cấu hình repository đã áp dụng

- Root .gitignore loại trừ cache Godot, thư mục build/export, save cục bộ, log, file tạm và metadata hệ điều hành.
- Root .gitattributes chuẩn hóa text theo LF và giữ các định dạng ảnh/âm thanh phổ biến ở dạng binary.
- Cả hai file nằm trong repo để mọi thành viên nhận cùng quy tắc.
- Kiểm tra trạng thái Git trước thao tác; tại thời điểm viết tài liệu repo main có các tài liệu đang di chuyển/sửa và nhiều thư mục mới chưa được commit.
- Không tự stage, commit, reset, stash hay đổi branch cho các thay đổi hiện có. Người phụ trách repo sẽ review và chọn nội dung đưa vào commit.

## 3. Quy ước nhánh

- main: nhánh ổn định; chỉ nhận thay đổi đã review và có trạng thái chạy được theo mức trưởng thành dự án.
- feature/<ten-ngan>: tính năng gameplay hoặc hệ thống.
- docs/<ten-ngan>: tài liệu và quy trình.
- art/<ten-ngan>: asset, style prototype hoặc pipeline art.
- fix/<ten-ngan>: sửa lỗi có phạm vi rõ.
- Tạo branch cho mỗi thay đổi cần review. Nếu maintainer cho phép cập nhật trực tiếp trên main, vẫn kiểm tra diff và giữ commit riêng theo phạm vi.
- Tên nhánh dùng chữ thường, số và dấu gạch ngang; giữ ngắn, nêu mục đích.

## 4. Vòng làm việc

1. Đồng bộ nhánh ổn định trước khi bắt đầu; kiểm tra working tree và remote.
2. Tạo nhánh theo quy ước từ main đã cập nhật.
3. Chia thay đổi thành một mục đích review được; tránh gộp asset lớn, refactor không liên quan và chỉnh tài liệu khác chủ đề vào cùng commit.
4. Chạy kiểm tra phù hợp với thay đổi. Với tài liệu, rà link/nội dung; với project Godot, import/run và smoke-check theo thay đổi.
5. Xem git diff, git status và xác nhận không có secret, cache, save hoặc build.
6. Commit với thông điệp mô tả tác động.
7. Push branch và mở review theo quy trình nhóm; chỉ merge sau review.

## 5. Commit message

Dùng dạng:

    <type>: <mô tả ngắn ở dạng mệnh lệnh>

Types đề xuất:

- feat: thêm hành vi gameplay.
- fix: sửa hành vi sai.
- docs: cập nhật tài liệu.
- art: thêm hoặc chỉnh asset.
- refactor: đổi cấu trúc mà không đổi hành vi.
- chore: cấu hình/pipeline/công cụ.

Ví dụ:

    docs: define MVP save format
    feat: add stall order resolution
    art: add hub interaction icons

Không đưa thông tin bí mật hoặc dữ liệu người chơi vào message.

## 6. File Godot và asset

- Commit file nguồn: .gd, .tscn, .tres, shader, font có giấy phép rõ, asset nguồn được nhóm duyệt và cấu hình dự án.
- Không commit .godot cache, build/export, file save, log hoặc file tạm.
- Không bỏ qua .import sidecar theo kiểu xóa tùy tiện nếu phiên bản/workflow đang dùng cần tham chiếu đó; chỉ commit hoặc bỏ qua theo hành vi đã xác nhận của engine version được khóa.
- Asset binary lớn dùng quy trình/LFS nếu nhóm chọn và cấu hình chính thức; không tự thêm Git LFS giữa chừng.
- Mỗi asset đưa vào phải có nguồn, license/permission và ID/đường dẫn ổn định theo Asset Manifest.

## 7. Conflict và khôi phục

- Trước khi resolve conflict, hiểu ý nghĩa hai phía; không chọn ours hoặc theirs hàng loạt cho scene, project config hay dữ liệu.
- Với .tscn/.tres, dùng Godot Editor hoặc diff có nhận diện cấu trúc nếu khả thi, sau đó mở lại project để xác minh.
- Không dùng reset --hard, clean -fd, force push hoặc rewrite history trên nhánh chia sẻ trừ khi có quyết định rõ từ maintainer.
- Nếu thay đổi bị mất hoặc branch sai, dừng thao tác ghi tiếp; kiểm tra log/reflog/status để chọn cách khôi phục phù hợp.
- Không commit merge conflict marker.

## 8. Xử lý dữ liệu đã nằm trong Git

.gitignore chỉ ngăn file chưa được theo dõi. Nếu cache/build/save đã được commit, việc loại khỏi index cần một commit dọn dẹp có review; không xóa lịch sử hoặc force rewrite lịch sử dùng chung như một thao tác tự động.

## 9. Mức độ áp dụng hiện tại

- Đã tạo .gitignore và .gitattributes ở repository root.
- Repo đang có thay đổi chưa commit từ việc tổ chức tài liệu; chúng được giữ nguyên để maintainer review.
- Chưa stage hoặc tạo commit thay mặt nhóm.
- Khi project Godot production được khởi tạo, xác nhận project.godot là file ở root, khóa engine version, sau đó kiểm tra ignore rules và thử một vòng branch/commit/push/review.
- Quy tắc pull request, người review bắt buộc và bảo vệ main cần được chốt cùng maintainer nếu remote chưa thiết lập.

## 10. Danh sách kiểm tra trước commit

- [ ] Đang ở đúng branch và base đã được cập nhật.
- [ ] Thay đổi chỉ phục vụ một phạm vi dễ review.
- [ ] Không có .godot, build/export, save cá nhân, log hoặc secret.
- [ ] Diff không có nội dung ngoài ý muốn hoặc conflict marker.
- [ ] Nội dung được chạy/đọc kiểm tra tương ứng với loại thay đổi.
- [ ] Message mô tả đúng thay đổi.

## 11. Tài liệu tham chiếu

- [Godot: Version control systems](https://docs.godotengine.org/en/stable/tutorials/best_practices/version_control_systems.html)
- [Build & Export Guide](BUILD%20AND%20EXPORT%20GUIDE.md)
- [Godot Training & Knowledge Plan](GODOT%20TRAINING%20%26%20KNOWLEDGE%20PLAN.md)

---

*Hết Version Control Guide.*
