# BUG TRACKING SHEET — Banyan Days

## Thông tin bảng

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Đã chạy kiểm thử MVP tự động và smoke-check Windows cục bộ |
| Quy trình | [QA Test Plan](QA%20TEST%20PLAN.md), [Test Case / Test Checklist](TEST%20CASE%20TEST%20CHECKLIST.md) |

## 1. Quy tắc ghi bug

- Mỗi bug có một ID ổn định, một triệu chứng chính, steps tái hiện tối thiểu, expected/actual và build/revision.
- Ghi severity, priority, blocker, tần suất, evidence path, owner, trạng thái, workaround và verification build.
- Không ghi thông tin cá nhân người test trong report; evidence dùng dữ liệu tổng hợp.
- Bug đã sửa chỉ đóng sau khi retest trên build mới. Nếu không tái hiện, chuyển Need Info/Unable to Reproduce và giữ evidence.
- Bảng này là nguồn trạng thái ban đầu. Nếu issue nhiều/concurrent, nhóm có thể chuyển sang tracker đã chọn và giữ link/ID truy vết.

## 2. Trạng thái và mức độ

**Trạng thái:** NEW → TRIAGED → IN PROGRESS → FIXED → RETEST → CLOSED; thêm BLOCKED, DEFERRED, NEED INFO khi phù hợp.

**Severity:** S0 Blocker, S1 Critical, S2 Major, S3 Minor theo [QA Test Plan](QA%20TEST%20PLAN.md). **Priority:** P0–P3 là thứ tự xử lý; không tự suy ra severity chỉ từ priority.

## 3. Defect register

Lỗi export đầu tiên được ghi dưới đây. Chưa ghi nhận lỗi gameplay qua bộ test tự động.

| Bug ID | Build / revision | Title | Repro steps | Expected / actual | Severity / priority | Status | Owner | Evidence / workaround | Verify build |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| BUG-001 | 0.1.0, bản export đầu trong working tree | Export thiếu script phụ thuộc | Export preset chỉ chọn scene rồi mở bản xuất | Mong đợi menu chạy, thực tế lỗi preload | S1 / P1 | CLOSED | Codex trong phiên | Chuyển preset sang all_resources và loại test/công cụ | Debug/release bản sao sạch, 63 kiểm tra đạt |

## 4. Blocker môi trường đã quan sát (không phải bug gameplay đã test)

| ID | Mô tả | Tác động | Trạng thái | Điều kiện gỡ |
| :--- | :--- | :--- | :--- | :--- |
| ENV-001 | Root từng có thư mục project.godot chứa temp.gd | Từng chặn project root | CLOSED | Placeholder được giữ tại project_placeholder, project root đã chạy |
| ENV-002 | Art prototype từng chưa được chạy | Cần bằng chứng import và render | CLOSED / LOCAL | Xem báo cáo rà soát trước và báo cáo triển khai MVP |

## 5. Mẫu bug report mới

| Trường | Giá trị cần ghi |
| :--- | :--- |
| ID / ngày / reporter | BUG-### / YYYY-MM-DD / role hoặc tên dùng nội bộ |
| Title | [Area] triệu chứng ngắn, có thể tìm kiếm |
| Build / commit / engine | Exact version và revision |
| Environment | OS, architecture, resolution, input device |
| Preconditions | Save/data/config cần thiết |
| Steps | Đánh số, ngắn, tái hiện được |
| Expected / actual | Kết quả mong đợi / quan sát |
| Repro rate | Bao nhiêu lần tái hiện trên tổng số lần |
| Severity / priority | S0–S3 / P0–P3 và lý do |
| Evidence | Path tới screenshot/log không chứa dữ liệu cá nhân |
| Workaround / owner / status | Nếu có |
| Fix / verify build | Commit/revision, test case đã retest |

---

*Hết Bug Tracking Sheet.*
