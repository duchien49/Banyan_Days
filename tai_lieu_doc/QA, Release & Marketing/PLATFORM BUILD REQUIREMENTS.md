<<<<<<< HEAD
# PLATFORM / BUILD REQUIREMENTS — Banyan Days
=======
# PLATFORM / BUILD REQUIREMENTS — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Baseline cho prototype desktop; target phát hành và thông số máy chưa xác nhận |
| Nguồn kỹ thuật | [Technical Design](../Technical%20%26%20Programming/TECHNICAL%20DESIGN%20DOCUMENT.md), [Build & Export Guide](../Technical%20%26%20Programming/BUILD%20AND%20EXPORT%20GUIDE.md) |

## 1. Quyết định hiện tại và phần còn mở

| Hạng mục | Baseline hiện có | Trạng thái |
| :--- | :--- | :--- |
| Dạng build MVP | Desktop prototype, offline, một người chơi | Baseline tài liệu |
| Input | Keyboard/mouse; gamepad/touch chưa thuộc MVP | Baseline tài liệu |
| Hệ điều hành thử nghiệm | Windows được nêu là môi trường thử; chưa phải cam kết phát hành | Cần xác nhận máy/phiên bản OS |
| Platform public release | Chưa chọn cửa hàng/nền tảng | TBD; store page bị chặn cho tới lúc chọn |
| Godot | 4.2+ là baseline trong technical/art docs | Exact engine version cần khóa trước project production |
| Architecture/export preset | Chưa được kiểm tra trên project production | Xác nhận theo target thực tế |
| Canvas/render | 2D Compatibility; 480 × 270, cửa sổ thử 960 × 540, nearest/integer scale | Baseline cần runtime check |
| Ngôn ngữ/localization | Chưa chốt ngôn ngữ phát hành/phiên bản dịch | TBD |
| Save/network | Local single save, offline; không cần account/server | Baseline MVP |

## 2. Yêu cầu build thử nghiệm

- Có file project.godot hợp lệ ở root và mở được bằng exact Godot version đã khóa.
- Export desktop từ preset lưu cùng project; ghi engine, preset, commit, artifact ID và ngày build.
- Build chạy offline, không phụ thuộc editor, account hoặc dịch vụ từ xa.
- Input chính dùng keyboard/mouse; mọi luồng MUST HAVE có thể hoàn thành bằng input này.
- Save ở user data của game, không trong thư mục cài/build; Continue/backup theo Save / Load Specification.
- Kiểm tra viewport 480 × 270 và kích thước window thử theo Art/Technical baseline; điều chỉnh chỉ qua review nếu prototype chứng minh cần.
- Không xuất debug secrets, đường dẫn local, save fixture cá nhân, log nhạy cảm hoặc asset không có quyền sử dụng.

## 3. Ma trận platform cần điền trước release target

| Trường | Giá trị cần xác nhận | Người xác nhận |
| :--- | :--- | :--- |
| Platform/cửa hàng | TBD | Project Owner |
| Hệ điều hành và phiên bản tối thiểu | TBD | Tech Lead |
| Architecture | TBD | Tech Lead |
| GPU/API/render compatibility | TBD sau khi test build | Tech Lead |
| RAM/dung lượng cài đặt tối thiểu | TBD sau khi có build đại diện | Tech Lead |
| Resolution/window/fullscreen support | TBD; baseline pixel canvas ở trên | Art + Tech |
| Input bắt buộc / gamepad | TBD; hiện keyboard/mouse | Design + QA |
| Ngôn ngữ giao diện/metadata | TBD | Narrative/Marketing |
| Save location/quyền truy cập | TBD theo platform; local save baseline | Tech Lead |
| Rating/privacy/support requirements | Xác định theo platform được chọn | Project Owner |

Không điền cấu hình tối thiểu dựa trên máy phát triển duy nhất. Sau khi có scene và build đại diện, thử trên máy cấu hình thấp nhất có thể tiếp cận và ghi model/OS thực tế.

## 4. Điều kiện chốt platform

1. Platform hỗ trợ build offline/local-save dự kiến và phù hợp năng lực phát hành của nhóm.
2. Nhóm biết yêu cầu account, build signing, store metadata, phí/điều khoản hiện hành và dữ liệu người chơi nếu có.
3. Có máy test đại diện và owner chịu trách nhiệm build/support.
4. Các ràng buộc platform được ghi vào Decision Log; thay đổi target sau đó đi qua Change Request.

---

*Hết Platform / Build Requirements.*
