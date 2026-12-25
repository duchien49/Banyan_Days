# DECISION LOG — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Ghi nhận baseline từ tài liệu nguồn; chưa có lịch sử họp/biên bản quyết định |
| Quy trình liên quan | [Change Request / Scope Control](CHANGE%20REQUEST%20SCOPE%20CONTROL.md), [Meeting Notes / Action Items](MEETING%20NOTES%20ACTION%20ITEMS.md) |

## 1. Quy ước

- **Inherited baseline:** quyết định xuất hiện nhất quán trong tài liệu hiện hành; ngày và người ký chính thức chưa được ghi nhận.
- **Applied:** thao tác đã thấy được áp dụng trong workspace.
- **Proposed:** đề xuất quản lý chưa được Project Owner/nhóm xác nhận; không biến thành cam kết.
- Mỗi quyết định mới phải nêu bối cảnh, lựa chọn, hệ quả, owner, ngày và tài liệu/code cần đồng bộ.

## 2. Nhật ký quyết định

| ID | Quyết định | Trạng thái / nguồn | Ngày / người duyệt | Ảnh hưởng và theo dõi |
| :--- | :--- | :--- | :--- | :--- |
| DEC-001 | MVP là lát cắt một quầy đồ uống: hai công thức, ba đơn authored, tổng kết ca, beat Thu/manh mối và objective kế tiếp. | Inherited baseline — MVP Scope, GDD, Game System | Ngày/approver chưa ghi | Giữ làm production scope; đổi qua CR. |
| DEC-002 | MVP offline, một run local; không có admin portal, cloud/account, nhiều venture hay hệ thống tài chính nâng cao. | Inherited baseline — MVP Scope/Game System; Admin Use Case không nằm trong bộ hiện hành | Ngày/approver chưa ghi | Không tạo task cho feature ngoài scope. |
| DEC-003 | Nội dung static dùng Godot Resource; run state dùng JSON; Settings tách riêng; không cần SQL/database server cho MVP. | Inherited baseline — Data Structure và Save/Load Specification | Ngày/approver chưa ghi | Kiểm chứng qua M2–M3; thay đổi format cần migration plan. |
| DEC-004 | Art baseline là Camera A, pixel art stylized trong bối cảnh hiện đại; không sản xuất VFX riêng nếu MVP không cần. | Inherited baseline — Art Vision/Guides; runtime check còn pending | Ngày/approver chưa ghi | Giữ hướng art; xác nhận thực tế bằng prototype, không coi desk review là test. |
| DEC-005 | .gitignore và .gitattributes đã được thêm ở root; thay đổi chưa stage/commit. | Applied — quan sát repo | 02/12/2026; người lập tài liệu | Maintainer review diff trước baseline commit. |
| DEC-006 | Tạo roadmap theo gate tương đối; chưa ấn ngày milestone khi chưa có capacity/effort. | Proposed — Production Roadmap | Chờ Project Owner | Chuyển sang lịch sau khi PM-01 và M1 effort được xác nhận. |
| DEC-007 | Không phát sinh khoản chi mới trước khi có cap và người duyệt ngân sách. | Proposed — Budget Plan | Chờ Project Owner | Dùng như kiểm soát tạm thời; cần phê duyệt/điều chỉnh. |
| DEC-008 | Tên Project Lead, owner theo role, engine version cụ thể và xử lý thư mục project.godot chưa được xác nhận. | Open decision | Chưa có | Action tại [Meeting Notes / Action Items](MEETING%20NOTES%20ACTION%20ITEMS.md); blocker cho M0. |
| DEC-009 | Desktop/offline là baseline cho MVP test; platform phát hành/store chưa chọn. Store page, public campaign và post-launch ở trạng thái deferred. | Inherited baseline + open decision — Platform/Build Requirements và QA group docs | Chưa có approver | Trước public distribution cần quyết định platform, build matrix, support owner và budget; không chặn chuẩn bị QA nội bộ. |
| DEC-010 | Giữ nội dung thư mục placeholder cũ tại project_placeholder và tạo project.godot hợp lệ ở root. Dùng Godot 4.5.1 trên develop. | Applied — triển khai phiên 24/12/2026 | Chủ dự án giao quyền triển khai trong phiên | Giải PM-02/03; không di chuyển thư viện ảnh. |
| DEC-011 | Dùng catalog Godot Resource cho dữ liệu cân bằng, JSON cho run và ConfigFile cho hiển thị. | Applied — triển khai phiên 24/12/2026 | Theo DEC-003 | Thông số chỉ là baseline thử nghiệm; cần playtest trước khi chốt. |
| DEC-012 | Dùng sprite pixel MVP nguyên bản và cảnh chợ procedural trong bản thử nghiệm. | Applied — triển khai phiên 24/12/2026 | Chờ review mỹ thuật | Giữ nguyên ảnh nguồn; chưa đánh dấu asset Approved. |

## 3. Mẫu quyết định mới

| Trường | Nội dung cần ghi |
| :--- | :--- |
| ID | DEC-### theo thứ tự tăng |
| Ngày, người đề xuất | Ngày quyết định và vai trò/tên |
| Bối cảnh / vấn đề | Vấn đề cần giải quyết và lý do cần quyết định lúc này |
| Lựa chọn đã cân nhắc | Các phương án thực tế, bao gồm không làm nếu phù hợp |
| Quyết định và lý do | Phương án được chọn và dữ kiện/giả định hỗ trợ |
| Hệ quả | Scope, lịch, chi phí, rủi ro, gameplay/art/tech bị ảnh hưởng |
| Người duyệt / trạng thái | Approved, Proposed, Rejected hoặc Superseded |
| Tài liệu cần cập nhật | Link chính xác tới nguồn liên quan |

Quyết định thay đổi MUST HAVE hoặc budget phải đồng thời được ghi trong CR và cập nhật Board/Roadmap. Không sửa lịch sử; tạo DEC mới để supersede quyết định cũ và ghi quan hệ hai ID.

---

*Hết Decision Log.*
