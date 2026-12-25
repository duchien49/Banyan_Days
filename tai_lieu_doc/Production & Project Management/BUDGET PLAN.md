<<<<<<< HEAD
# BUDGET PLAN — Banyan Days
=======
# BUDGET PLAN — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Khung dự toán MVP; chưa có budget cap, báo giá hoặc khoản chi được duyệt |
| Tiền tệ lập kế hoạch | VND (đề xuất theo bối cảnh game; Project Owner xác nhận) |
| Liên kết | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [Roadmap](PRODUCTION%20ROADMAP.md), [Capacity](TEAM%20CAPACITY%20PLAN.md) |

> **Lưu ý:** ô TBD là chưa biết, không phải 0 VND. Tài liệu này không phê duyệt chi tiêu. Chưa có quyền hạn hoặc ngân sách được xác nhận; không cam kết mua/thuê trước khi Project Owner duyệt.

## 1. Phạm vi dự toán

Chỉ dự toán để tạo và kiểm chứng MVP: app/menu, một hub, quầy đồ uống, hai công thức/ba đơn, beat Thu, UI cơ bản, local save, art/audio đủ đọc, playtest và build desktop thử nghiệm. Không tính 12 nghề, cloud/server, admin, multiplayer, nhiều ending hoặc mở rộng sản phẩm sau MVP.

## 2. Bảng ngân sách cần điền

| Mã | Nhóm chi phí | Cách tính | Dự toán | Thực chi | Nguồn/quote | Trạng thái |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| B-01 | Nhân công trả phí/contractor | Giờ hoặc gói × đơn giá đã duyệt | TBD | TBD | TBD | Chưa có roster/rate |
| B-02 | Art/animation bổ sung | Asset/giờ × quote; loại trừ phần nhóm tự làm | TBD | TBD | TBD | Chưa có nhu cầu/quote |
| B-03 | Audio/music/SFX | Gói asset hoặc commission và quyền sử dụng | TBD | TBD | TBD | Chỉ làm nếu thiếu asset phù hợp |
| B-04 | Công cụ/phần mềm/dịch vụ | Số seat/tháng × giá tại thời điểm mua | TBD | TBD | TBD | Ưu tiên công cụ đã có; chưa phát sinh |
| B-05 | Thiết bị/test | Chỉ thiết bị thiếu để build hoặc kiểm thử target | TBD | TBD | TBD | TBD |
| B-06 | Playtest | Số người × hỗ trợ/incentive nếu có | TBD | TBD | TBD | Chốt sau test plan |
| B-07 | Phân phối/đóng gói | Theo kênh phát hành đã chọn và phí hiện hành | TBD | TBD | TBD | MVP hiện chỉ cần build thử nghiệm |
| B-08 | Dự phòng | Tỷ lệ trên chi phí trực tiếp được duyệt | TBD | TBD | Tỷ lệ do Project Owner xác nhận | Chưa đặt |

Tách rõ **cash spend** khỏi **in-kind** (giờ tự làm, thiết bị sẵn có, asset đã có quyền sử dụng). In-kind vẫn có thể ghi giờ/giá trị quy đổi để thấy phụ thuộc, nhưng không gộp thành tiền mặt phải chi.

## 3. Công thức dự toán

- Chi phí dòng = số lượng × đơn giá/quote, cộng phí bắt buộc nếu có.
- Dự toán tiền mặt MVP = tổng các dòng chi tiền mặt được duyệt + dự phòng được duyệt.
- Chi phí nhân công nội bộ (nếu cần đo) = giờ dự kiến × rate quy đổi; báo riêng khỏi cash spend nếu không trả tiền.
- Sai lệch = thực chi − ngân sách được duyệt; mọi forecast vượt cap phải dừng cam kết và mở quyết định/CR.
- Lưu ngày lấy quote, nhà cung cấp, quyền sử dụng, thuế/phí có liên quan và ngày hết hạn quote.

## 4. Nguyên tắc kiểm soát

1. Project Owner/approver ghi tên và mức duyệt trước khi phát sinh chi.
2. Mỗi khoản có mục đích gắn với MUST HAVE/đầu ra, người yêu cầu, số tiền tối đa và bằng chứng quote.
3. Không ký subscription dài hạn, thuê ngoài hoặc mua asset trước khi xác nhận license/quyền sử dụng và nguồn thanh toán.
4. Không dùng tài sản cá nhân hoặc phí chưa được duyệt làm “đã có ngân sách”.
5. Cập nhật actual sau khi thanh toán; đối soát theo tháng hoặc từng milestone nếu chưa có kỳ tháng.
6. Mọi thay đổi làm tăng cap, đổi mục đích hoặc kéo thêm thời gian phải có quyết định ghi trong Decision Log và, nếu thay đổi scope, CR.

## 5. Forecast theo milestone

| Mốc | Chi phí có thể phát sinh | Gate trước khi dự toán |
| :--- | :--- | :--- |
| M0 | Không gian lưu trữ/tool đã có; xử lý project setup | Xác nhận tài khoản/tool hiện có và owner |
| M1 | Có thể phát sinh thiết bị/công cụ thiếu | Chỉ sau khi project chạy và xác định thiếu gì |
| M2–M3 | Art, animation, audio hoặc contractor nếu capacity nội bộ không đủ | Có estimate, trade-off scope và approval |
| M4–M5 | Playtest, build/distribution hoặc incentive | Chốt target, số phiên test và kênh build |

## 6. Cổng chốt ngân sách

Trước khi đưa con số tổng vào Board, Project Owner xác nhận: cap tiền mặt; có/không tính công lao động nội bộ; thời kỳ budget; người duyệt; nguồn quỹ; khoản contingency; và mức chi cần duyệt riêng. Cho tới lúc đó, tổng ngân sách là **chưa xác định**, không phải zero.

---

*Hết Budget Plan.*
