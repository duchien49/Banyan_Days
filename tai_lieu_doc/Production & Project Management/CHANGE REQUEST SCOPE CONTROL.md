<<<<<<< HEAD
# CHANGE REQUEST / SCOPE CONTROL — Banyan Days
=======
# CHANGE REQUEST / SCOPE CONTROL — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Quy trình nhẹ cho MVP; Project Owner/approver cần được nêu tên |
| Liên kết | [MVP Scope](../Game%20Vision%20%26%20Game%20Design/MVP%20SCOPE%20DOCUMENT.md), [Production Board](PRODUCTION%20BOARD.md), [Decision Log](DECISION%20LOG.md) |

## 1. Khi nào cần Change Request

Mở CR khi đề xuất làm một trong các việc sau:

- Thêm/bỏ/đổi MUST HAVE hoặc acceptance criterion của MVP.
- Thêm nghề, khu vực, NPC/quest ngoài beat đã duyệt, hệ thống online, admin, minigame hoặc VFX feature.
- Đổi target platform, kiến trúc dữ liệu/save, engine version hoặc yêu cầu tích hợp.
- Thay milestone, thời gian, ngân sách, license hoặc nhu cầu capacity đáng kể.
- Thay canon hoặc thông tin người chơi được biết trong beat MVP.

Sửa lỗi so với acceptance đã duyệt đi theo bug workflow và không tự động là scope change. Chỉnh chính tả/format không đổi nghĩa có thể được owner tài liệu sửa và ghi lịch sử thông thường.

## 2. Quy trình 5 bước

1. **Đề xuất:** tạo CR ID, mô tả vấn đề, giả thuyết người chơi và người yêu cầu.
2. **Phân tích:** owner bị ảnh hưởng ước lượng effort và tác động scope, schedule, capacity, budget, art, code, narrative, QA và tài liệu.
3. **Trade-off:** đề xuất feature/đầu ra nào được bỏ, thu nhỏ hoặc dời; nếu không có trade-off, ghi rõ nhu cầu thêm nguồn lực/lịch.
4. **Quyết định:** Project Owner (tên cần điền) phê duyệt/từ chối/hoãn sau khi các owner liên quan được hỏi; ghi DEC ID.
5. **Cập nhật:** chỉ sau khi Approved mới sửa MVP Scope/GDD/Game System/Feature Spec, Board, Roadmap, Risk và docs chuyên môn liên quan; link commit hoặc revision.

Trong lúc chưa có Project Owner được nêu tên, CR đổi scope có trạng thái **Proposed/Pending** và không được triển khai như cam kết.

## 3. Mẫu Change Request

| Trường | Nội dung |
| :--- | :--- |
| CR ID / ngày / requester | CR-YYYY-### / TBD / TBD |
| Tên thay đổi | Một câu mô tả cụ thể |
| Vấn đề / giả thuyết | Ai gặp vấn đề gì? Feature kiểm chứng điều gì? |
| Hiện trạng và phạm vi bị ảnh hưởng | ID feature, milestone, tài liệu/scene/data liên quan |
| Lựa chọn | Không làm / làm phiên bản nhỏ / đề xuất đầy đủ |
| Tác động | Effort theo role, dependency, lịch, budget, risk, QA và narrative/art |
| Trade-off | Phần nào rời MVP nếu thêm? Nếu không có, cần thêm capacity/budget nào? |
| Tiêu chí chấp nhận | Kết quả quan sát được và cách xác minh |
| Quyết định | Approved / Rejected / Deferred / Withdrawn; DEC ID; approver và ngày |
| Triển khai | Owner, Board/Roadmap IDs, commit/revision, docs đã cập nhật |

## 4. Quy tắc scope MVP

- MVP Scope là bộ lọc; feature xuất hiện trong concept cũ, Use Case rộng hoặc yêu cầu phổ biến trong game không tự động được đưa vào.
- Thay đổi story phải được Story/Narrative owner và Project Owner review trước khi tạo content/code.
- Không mở rộng để “cho đủ tài liệu”; chỉ làm thay đổi phục vụ giả thuyết/acceptance của MVP.
- CR có thể được chấp thuận nhưng dời ra sau MVP; trạng thái Deferred không phải cam kết sẽ làm.
- Nếu phát hiện mâu thuẫn giữa tài liệu, tạo CR/DEC để xác định nguồn chuẩn; không chọn ngầm trong implementation.

---

*Hết Change Request / Scope Control.*
