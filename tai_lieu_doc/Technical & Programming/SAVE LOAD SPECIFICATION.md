# SAVE / LOAD SPECIFICATION — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Schema 1 được triển khai trong scripts/managers/save_store.gd và kiểm thử tự động |
| Ngày cập nhật | 01/12/2026 |
| Phạm vi | Một run save cục bộ, Continue, autosave, backup, migration và Settings |

## 1. Quyết định

- Offline MVP dùng một save slot: user://saves/slot_01.json.
- Backup gần nhất: user://saves/slot_01.json.bak; file đang ghi tạm có suffix .tmp.
- Cài đặt lưu riêng tại user://settings.cfg.
- Không dùng saves/ trong repo làm nơi runtime ghi save người chơi.
- Không có cloud sync, account, GlobalProfile hoặc multi-slot trong MVP.
- Schema ban đầu là version 1; mọi thay đổi không tương thích tăng schema_version và có migration riêng.

## 2. Trường được lưu

Run save chứa:

1. Metadata: schema_version, run_id, saved_at, content_version.
2. Thời gian: day_index, minutes_since_day_start.
3. Thế giới: current_location_id, unlocked_location_ids.
4. Kinh tế: wallet_balance và transaction_log.
5. Venture: stage, recipe unlocks, ingredient stock, current shift/order statuses, milestone IDs và shift summary nếu còn cần để tiếp tục.
6. Objective: trạng thái active/complete và tiến độ cần khôi phục.
7. Narrative: clue states, story flags, consent đã xác nhận và dấu đánh dấu nội dung đã dùng khi cần chống lặp.

Không lưu định nghĩa recipe/order/dialogue, node path, sprite/resource object, dữ liệu UI tạm, văn bản hội thoại tĩnh, GlobalProfile hoặc các chỉ số ngoài MVP.

## 3. Khi lưu

- Autosave sau khi một activity/transaction đã resolve hoàn toàn.
- Autosave khi objective/clue story beat được commit và sau khi kết ca.
- Lưu trước khi quay về menu hoặc thoát nếu có state dirty; báo lỗi nếu save thất bại.
- Không lưu khi command đang chạy, giao dịch mới chỉ cập nhật một nửa, hoặc chỉ mở/đóng panel.
- Lỗi ghi không xóa RunState trong bộ nhớ; UI hiển thị trạng thái save thất bại và cho thử lại.

## 4. Quy trình ghi an toàn

1. Tạo snapshot plain-data từ RunState sau state boundary hợp lệ.
2. Kiểm tra invariants của snapshot.
3. Serialize JSON và ghi vào file tạm trong cùng thư mục save.
4. Flush/close và xác nhận temp file đọc/parse được.
5. Giữ file chính hợp lệ thành backup.
6. Thay file chính bằng temp theo API filesystem được xác nhận trên target.
7. Chỉ phát save_completed khi bước thay file hoàn tất; nếu lỗi thì giữ bản chính/backup hợp lệ.

Chi tiết thay file cần kiểm tra trên Windows và target build trước khi chốt code. Không tuyên bố atomic nếu thao tác filesystem trên target chưa được thử.

## 5. Quy trình Continue/Load

1. Kiểm tra file tồn tại và kích thước không vượt giới hạn nội bộ.
2. Parse JSON; báo rõ lỗi cú pháp/encoding.
3. Kiểm tra schema_version được hỗ trợ.
4. Kiểm tra kiểu và miền giá trị: IDs tồn tại, balance/stock không âm, order/objective status hợp lệ, flag thuộc miền cho phép.
5. Nếu version cũ có migration được hỗ trợ, migrate trên bản sao tạm và validate kết quả.
6. Chỉ sau khi toàn bộ kiểm tra đạt mới hydrate RunState.
7. Nếu primary hỏng, thử backup; giữ file hỏng để điều tra và báo người chơi đã khôi phục từ backup.
8. Nếu cả hai hỏng, không tự ghi save rỗng. Continue bị disable; New Game chỉ bắt đầu sau xác nhận.

RunState trong bộ nhớ chỉ bị thay sau khi load thành công hoàn toàn.

## 6. New Game và Continue

- Continue chỉ khả dụng khi save hoặc backup có thể load/validate.
- New Game tạo run_id mới và state mặc định từ dữ liệu cân bằng đã duyệt.
- Nếu đã có run, hiển thị xác nhận trước khi thay slot.
- Settings được giữ nguyên khi tạo run mới.
- Nếu save mới không ghi được, không báo người chơi rằng New Game đã được lưu.

## 7. Settings

ConfigFile chỉ chứa lựa chọn được build hỗ trợ, ví dụ master/music/SFX volume và window mode. Mỗi giá trị được clamp/validate theo giới hạn UI. Lỗi settings quay về default an toàn và không làm hỏng run save.

## 8. Migration và tương thích nội dung

- Migration thuần dữ liệu, có hàm từ version N sang N+1 riêng.
- Không bỏ field hoặc đổi ý nghĩa âm thầm.
- Backup giữ nguyên byte trước migration.
- Nếu không có migration an toàn, Continue bị từ chối với thông báo; người chơi có thể giữ backup hoặc bắt đầu run mới sau xác nhận.
- content_version giúp phát hiện thay đổi authored content nhưng không thay schema migration.

## 9. Tiêu chí nghiệm thu khi triển khai

- Save rồi đóng/mở lại phục hồi chính xác tiền, stock, order, objective, location và consent/clue đã xác nhận.
- Mở lại/đóng dialogue không ghi lặp flag.
- Gửi cùng action/order ID lần hai không nhân đôi transaction.
- Save hỏng không bị ghi đè tự động.
- Load sai schema/ID/out-of-range không tạo state nửa cũ nửa mới.
- Settings không mất khi New Game.
- Save thất bại không phát save_completed.

---

## 10. Kinh doanh sau hậu truyện

Trường freeplay là tùy chọn trong save phiên bản 1. Save cũ thiếu trường này được tải với giá trị rỗng. Chỉ mở freeplay khi tuyến chính ở checkpoint ending.

Dữ liệu lưu ngày, pha chuẩn bị hoặc phục vụ hoặc tổng kết, đơn hiện tại, lượng mua trong ngày và tổng lượng đã mua, pha, bán. Số dư và tồn kho được tính từ trạng thái cuối tuyến chính cùng các tổng này. Khi tải, hệ thống kiểm tra đối soát và thứ tự đơn. Tối đa 32 biên nhận gần nhất được giữ để xem trong sổ. Tổng tích lũy giữ các khoản cũ hơn.

Chuyển ngày chỉ sau tổng kết. Tiền và hàng được chuyển tiếp. Thời gian tăng theo lượt pha, không tăng khi đọc menu. Không tự trừ thuế hoặc tiền thuê.

*Hết Save / Load Specification.*
