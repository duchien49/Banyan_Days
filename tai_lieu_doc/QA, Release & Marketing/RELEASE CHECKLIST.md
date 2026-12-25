<<<<<<< HEAD
# RELEASE CHECKLIST — Banyan Days
=======
# RELEASE CHECKLIST — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Checklist cho prototype/playtest; chưa có release candidate |
| Quy trình | [Platform / Build Requirements](PLATFORM%20BUILD%20REQUIREMENTS.md), [QA Test Plan](QA%20TEST%20PLAN.md), [Build & Export Guide](../Technical%20%26%20Programming/BUILD%20AND%20EXPORT%20GUIDE.md) |

## 1. Phân loại bản phát hành

- **Internal build:** dành cho team, không dùng như bằng chứng phát hành.
- **Playtest build:** chuyển cho nhóm tester có mục tiêu và feedback channel; chưa phải public launch.
- **Public release:** chỉ mở checklist công khai sau khi platform, product metadata, quyền asset, support và người duyệt được xác nhận.

Hiện trạng dự án: chưa có production build hoặc platform public đã chọn.

## 2. Trước khi tạo candidate

- [ ] Root project hợp lệ; exact Godot/editor/export template được khóa.
- [ ] Build source commit/revision rõ; diff được review; không có secret/cache/save cá nhân.
- [ ] Platform/architecture/preset đúng [Platform / Build Requirements](PLATFORM%20BUILD%20REQUIREMENTS.md).
- [ ] Version/build label duy nhất; release notes ghi những thay đổi và known issues.
- [ ] Game khởi động, menu/New Game/Continue và luồng MVP hoàn thành được.
- [ ] MUST test cases PASS hoặc có waiver/owner; không còn S0/S1 mở.
- [ ] Save/load/corrupt/backup, economy/order/idempotency được smoke-check.
- [ ] Input keyboard/mouse, resolution/scale, UI feedback, offline launch được kiểm tra.
- [ ] Art/audio có nguồn, quyền sử dụng, asset ID; font/branding/license metadata được kiểm tra.
- [ ] Không có debug UI, placeholder ngoài chủ đích, file local test hoặc nội dung narrative chưa duyệt.

## 3. Chuyển playtest build

- [ ] Mục tiêu phiên, tester profile ẩn danh, thời lượng và kênh hỗ trợ được chuẩn bị.
- [ ] Có hướng dẫn cài/mở/thoát, cách gửi bug/feedback và giới hạn build.
- [ ] Thông báo dữ liệu nào được ghi; không thu telemetry nếu chưa có thiết kế/approval.
- [ ] Kết quả được lưu trong Playtest Report; bug tách trong Bug Tracking Sheet.
- [ ] Artifact, checksum nếu cần, build ID và người nhận được ghi ở nơi nhóm kiểm soát.

## 4. Bổ sung trước public release

- [ ] Platform đã chọn; yêu cầu kỹ thuật/store hiện hành được đối chiếu với tài liệu chính thức của platform đó.
- [ ] [Store Page Specification](STORE%20PAGE%20SPECIFICATION.md) hoàn chỉnh và thông tin sản phẩm đã được duyệt.
- [ ] [Marketing Asset Plan](MARKETING%20ASSET%20PLAN.md) hoàn tất cho kênh phát hành, mọi ảnh/video là build thật hoặc được ghi là concept.
- [ ] Rating, privacy notice, support contact, localization, pricing/availability và quyền asset được xác nhận bởi Project Owner.
- [ ] Candidate build clean install/update/launch/save tested trên matrix đã duyệt.
- [ ] Known issues, rollback/replacement, owner hỗ trợ và quyết định launch ghi vào Decision Log.
- [ ] Post-launch owner và mức support có/không được chốt; không hứa update chưa có capacity.

## 5. Phê duyệt

| Cổng | Người chịu trách nhiệm | Kết quả / ngày |
| :--- | :--- | :--- |
| QA exit | QA owner TBD | Chưa thực hiện |
| Build/export | Tech Lead TBD | Chưa thực hiện |
| Nội dung/asset rights | Owner liên quan TBD | Chưa thực hiện |
| Public launch approval | Project Owner TBD | Chưa thực hiện; chưa có platform |

---

*Hết Release Checklist.*
