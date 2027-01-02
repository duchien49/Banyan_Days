# Chuẩn chân dung hội thoại

Ưu tiên master minh họa cao 1024–2048 px khi nguồn hỗ trợ. Giữ tỷ lệ và alpha, PNG lossless, linear trên TextureRect, tắt mipmap mặc định. Không tự tăng độ phân giải hoặc tái tạo chi tiết.

Kiểm tra tóc trên nền sáng/tối, mắt, hình dáng mặt, màu áo và ánh sáng theo cảnh. Dùng biểu cảm đã duyệt của đúng nhân vật. Nếu thiếu, báo UNAVAILABLE.

`scenes/ui/HybridDialogue.tscn` nhận texture độc lập với nền qua `show_line`. Truyền texture của biểu cảm đã duyệt, tên, lời thoại và danh sách lựa chọn. Scene phát tín hiệu khi tiếp tục hoặc chọn đáp án.
