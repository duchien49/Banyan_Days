# VFX GUIDE — MVP REQUIREMENT CHECK

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Không cần sản xuất VFX độc lập cho MVP |
| Ngày cập nhật | 01/12/2026 |

## 1. Quyết định scope

MVP không có combat, phép thuật, thời tiết động hoặc sự kiện cần particle. Các feedback bắt buộc có thể được truyền bằng HUD, icon, nhãn, âm thanh nhẹ và state change. Vì vậy không tạo particle system, shader effect hoặc thư viện VFX riêng.

## 2. Feedback được dùng

- Tương tác khả dụng: icon/outline UI ổn định, không particle.
- Đơn hoàn tất/lỗi: status label, icon và cập nhật order panel.
- Objective/clue: đổi trạng thái marker/UI và văn bản có ngữ cảnh.
- Mở/đóng panel: transition UI ngắn nếu hỗ trợ readability.

Các tín hiệu này thuộc UI Visual Guide; không được đăng ký thành VFX asset trừ khi triển khai độc lập bằng particle/shader.

## 3. Không sản xuất MVP

Không bloom/glow phủ scene, màn hình rung, burst hạt, phép sáng, trail, chromatic aberration, full-screen vignette hoặc hiệu ứng mất kiểm soát thời lượng. Nếu playtest chứng minh tín hiệu UI chưa đủ, đề xuất từng hiệu ứng nhỏ cùng lý do, chi phí, fallback và tiêu chí tắt.

---

*Kết luận: VFX guide này ghi quyết định không sản xuất VFX riêng trong MVP.*
