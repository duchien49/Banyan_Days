<<<<<<< HEAD
# UI VISUAL GUIDE — Banyan Days
=======
# UI VISUAL GUIDE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Baseline UI MVP; cần kiểm tra font và tương phản trong build |
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | HUD, order/recipe, dialogue/choice, summary, menu và thông báo |

## 1. Hướng thị giác

UI hiện đại, gọn và gần đời sống; gợi bảng ghi/chứng từ vận hành khi phù hợp nhưng không giả lập giấy cổ. UI phải đọc nhanh trên canvas 480 × 270 và không cạnh tranh với nhân vật hoặc props tương tác.

## 2. Hệ màu và hình dạng

- Dùng SA-PAPER/SA-CLOUD cho panel sáng, SA-INK cho nội dung chính.
- Dùng SA-TEAL cho focus/selection, màu trạng thái theo Color Palette Guide.
- Góc panel vuông hoặc bo nhẹ nhất quán; viền 1 px ở canvas gốc, không dùng ornament fantasy.
- Bóng panel đơn giản và tương phản thấp; tránh glow, bloom, transparency làm chữ nhòe.
- Màu nền gameplay không được bê nguyên vào panel nếu giảm tương phản.

## 3. Typography

- Chọn một font hỗ trợ đầy đủ tiếng Việt và dấu; chỉ khóa font sau khi kiểm tra build/font license.
- Phân cấp tối đa: tiêu đề, nội dung, helper/metadata.
- Ở canvas gốc, chữ quan trọng không nhỏ hơn 8 px nếu font thực tế cho phép; điều chỉnh bằng playtest đọc.
- Không dùng toàn chữ in hoa cho đoạn nội dung. Số tiền, số lượng và trạng thái phải phân biệt rõ.
- Hiển thị chữ đủ dấu; không dùng ảnh chữ cho văn bản gameplay.

## 4. Component MVP

| Component | Nội dung bắt buộc | Quy tắc hành vi |
| :--- | :--- | :--- |
| HUD/objective | Mục tiêu gần và trạng thái ca | Không che nhân vật/quầy |
| Interaction hint | Hành động và phím/nút | Có icon/nhãn; hiển thị khi khả dụng |
| Order/recipe panel | Yêu cầu, giá/chi phí và trạng thái | Không chỉ dựa vào màu |
| Dialogue/choice | Portrait nhân vật đang nói, tên người nói, nội dung, lựa chọn | Focus bàn phím rõ; consent không được chọn sẵn; portrait không che mặt bằng panel/text |
| Shift summary | Đơn, doanh thu, chi phí, số dư/tồn kho | Phân biệt tổng và từng khoản |
| Menu/pause/save | New/Continue/Pause, trạng thái lưu | Thao tác phá hủy cần xác nhận theo GDD |
| Toast/status | Thành công, cảnh báo, lỗi | Có nội dung nguyên nhân/hệ quả, tự đóng chỉ khi an toàn |

### Dialogue portrait

- Dialogue presentation ưu tiên portrait bán thân cho nhân vật có tên đang nói, bắt đầu với Minh và Thu. Khách hàng không tên không cần portrait riêng.
- Baseline concept hiện tại là portrait trong suốt 112 × 160 px trên viewport 480 × 270. Đây là kích thước sản xuất thử, cần kiểm tra runtime và bố cục trước khi khóa kỹ thuật.
- Portrait dùng trạng thái biểu cảm có chủ đích theo node thoại. Giữ silhouette, crop, ánh sáng và trang phục; chỉ thay các nét mặt cần thiết.
- Có thể cho panel thoại phủ phần thân dưới. Vùng mắt/mặt phải luôn thoáng; tên, câu thoại và choices là text/UI riêng, không vẽ vào PNG.
- Reference hội thoại của người dùng là tham chiếu phân cấp trình bày, không phải chỉ dẫn đổi Art Direction sang anime hoặc sao chép UI trong ảnh.

## 5. Input và accessibility

- Desktop prototype dùng keyboard/mouse; thao tác chính có thể hoàn thành bằng bàn phím.
- Focus ring phải thấy được; khi focus chuyển, vị trí không nhảy ngoài thứ bậc.
- Không dùng màu đơn độc, âm thanh đơn độc, nhấp nháy nhanh hoặc thời gian tự biến mất ngắn cho thông tin quan trọng.
- Nội dung thoại dài được chia đoạn vừa đọc; lựa chọn phải nêu hậu quả gần khi người chơi cần biết.
- Tương phản và kích thước chữ được rà trong 1×/2×; UI không bắt buộc mô phỏng pixel art nếu làm giảm dễ đọc.

## 6. Motion

Transition ngắn và không cản thao tác. Không dùng rung màn hình hoặc hiệu ứng phát sáng như trạng thái mặc định. Focus/selection có thể đổi viền, nền và icon ngay lập tức; animation trang trí chỉ thêm sau usability review.

## 7. Review

1. Kiểm tra panel tại 480 × 270.
2. Dùng nội dung tiếng Việt có dấu và chuỗi số dài.
3. Kiểm tra state thường, focus, disabled, lỗi và thành công.
4. Kiểm tra khi scene nền sáng/tối và khi người chơi điều khiển bằng bàn phím.
5. Áp dụng Asset Acceptance Checklist cho component.

---

*Hết UI Visual Guide.*
