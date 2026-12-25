# TEST CASE / TEST CHECKLIST — Banyan Days

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Cập nhật | 02/12/2026 |
| Trạng thái | Kiểm thử tự động đạt 63 kiểm tra; các bước nghiệm thu thủ công còn NOT RUN |
| Hướng dẫn | [QA Test Plan](QA%20TEST%20PLAN.md), [Bug Tracking Sheet](BUG%20TRACKING%20SHEET.md) |

**Quy ước trạng thái:** NOT RUN, PASS, FAIL, BLOCKED, N/A. Chỉ chọn PASS/FAIL sau khi có build/revision và ghi evidence. Ước lượng giá, thời lượng và số dư phải lấy từ data đã duyệt, không tự đặt trong case.

Bằng chứng tự động trên source và Windows debug/release được ghi tại [MVP Implementation Report](MVP%20IMPLEMENTATION%20REPORT.md). Bảng dưới theo dõi nghiệm thu thủ công trên máy độc lập.

## 1. Test case register

| ID | Ưu tiên | Khu vực / tình huống | Steps tóm tắt | Expected result | Trạng thái / build / bug |
| :--- | :--- | :--- | :--- | :--- | :--- |
| TC-001 | MUST | Khởi động và Main Menu | Mở candidate build từ môi trường sạch | Game mở menu; New Game/Exit hiện; Continue chỉ bật nếu save hợp lệ | NOT RUN / TBD |
| TC-002 | MUST | New Game lần đầu | Chọn New Game, xác nhận và bắt đầu | Run mới khởi tạo với state hợp lệ, vào đúng điểm đầu | NOT RUN / TBD |
| TC-003 | MUST | Hủy ghi đè run | Có run/save, chọn New Game rồi hủy confirm | Run/save cũ không thay đổi | NOT RUN / TBD |
| TC-004 | MUST | Continue hợp lệ | Tạo checkpoint, thoát, mở lại và Continue | Location, tiền, stock, order, objective và story state khớp checkpoint | NOT RUN / TBD |
| TC-005 | MUST | Save thiếu/hỏng | Chạy riêng fixture thiếu hoặc JSON hỏng; mở menu | Game không crash; Continue bị disable hoặc backup được báo; file hỏng không bị ghi đè | NOT RUN / TBD |
| TC-006 | MUST | Di chuyển/collision | Dùng WASD và arrows đi trong hub, thử vật cản | Hai bộ phím điều khiển cùng action; collision giữ nhân vật trong vùng hợp lệ | NOT RUN / TBD |
| TC-007 | MUST | Interaction range | Đứng ngoài rồi vào vùng target, bấm interact | Ngoài vùng không kích hoạt; trong vùng gọi đúng target/prompt | NOT RUN / TBD |
| TC-008 | MUST | Modal chặn world input | Mở Dialogue/Order panel, giữ phím move/interact | Nhân vật không di chuyển/tương tác world phía sau modal | NOT RUN / TBD |
| TC-009 | MUST | Mua stock hợp lệ | Chọn lượng nguyên liệu có tổng phí trong số dư rồi xác nhận | Tiền giảm và stock tăng đúng một lần trong cùng transaction | NOT RUN / TBD |
| TC-010 | MUST | Mua vượt vốn | Chọn lượng có giá cao hơn số dư rồi xác nhận | Lệnh bị từ chối; tiền và stock giữ nguyên; thiếu hụt được báo | NOT RUN / TBD |
| TC-011 | MUST | Mở ca thiếu hàng | Phân bổ stock không đủ bất kỳ order nào rồi thử start | Ca không mở; người chơi được biết điều kiện thiếu và có thể chỉnh lại | NOT RUN / TBD |
| TC-012 | MUST | Order đúng recipe | Chọn order và recipe phù hợp, đủ stock | Recipe tiêu hao đúng; order resolve một lần; revenue phản ánh đúng data | NOT RUN / TBD |
| TC-013 | MUST | Recipe không phù hợp | Gửi recipe sai nhưng đủ stock | Theo rule: nguyên liệu dùng bị trừ, không có doanh thu, phản hồi rõ, run tiếp tục | NOT RUN / TBD |
| TC-014 | MUST | Order thiếu nguyên liệu | Chọn recipe không đủ stock | Bị từ chối trước khi thay state/tiêu phí; lý do rõ | NOT RUN / TBD |
| TC-015 | MUST | Chống resolve trùng | Gửi lại cùng order/action ID sau khi đã resolve | Không trừ thêm stock, cộng thêm tiền hoặc tăng progress | NOT RUN / TBD |
| TC-016 | MUST | Đóng ca sớm | Mở ca rồi đóng khi còn order open | Order còn lại chuyển missed theo rule; không tiêu stock thêm; summary khớp log | NOT RUN / TBD |
| TC-017 | MUST | Shift summary | Hoàn tất/đóng ca rồi xem summary nhiều lần | Tổng order, doanh thu, chi phí, balance và stock khớp event; xem lại không cộng lại | NOT RUN / TBD |
| TC-018 | MUST | Objective progression | Thực hiện event đúng thứ tự và phát lại event | Objective chuyển đúng trạng thái; event lặp không cộng progress/reward lần hai | NOT RUN / TBD |
| TC-019 | MUST | Thu consent/clue | Mở dialogue, đọc, thoát trước choice; sau đó xác nhận choice consent | Chỉ choice xác nhận mới set consent/clue; mở/thoát không ghi; scope consent đúng nguồn/mục đích | NOT RUN / TBD |
| TC-020 | MUST | Replay dialogue | Hoàn tất beat, mở lại dialogue nếu replay được | Thoại theo replay policy; state command không phát lại | NOT RUN / TBD |
| TC-021 | MUST | Save boundary | Lưu sau transaction/objective resolve; thử lỗi ghi trên fixture an toàn | Save chỉ báo success khi commit file; lỗi không phá bản tốt và cho retry | NOT RUN / TBD |
| TC-022 | MUST | Settings tách run | Đổi setting được hỗ trợ, tạo New Game và tải run | Setting giữ nguyên, không thay RunSave; setting hỏng về default an toàn | NOT RUN / TBD |
| TC-023 | MUST | Camera/scale readability | Chạy ở canvas/window target, quan sát player/NPC/UI và lối đi | Pixel sắc ở scale dự kiến; text/prompt đọc được; điểm tương tác thiết yếu không bị che | NOT RUN / TBD |
| TC-024 | MUST | Export/offline smoke | Chép build export sang máy test sạch, ngắt mạng và mở | Build chạy offline, luồng MVP vào được, không cần Editor/account; save local hoạt động | NOT RUN / TBD |

## 2. Truy vết Feature Specification

| Feature | Test cases chính |
| :--- | :--- |
| FS-01 Main Menu | TC-001 |
| FS-02 New Game/Continue/Save | TC-002–005, TC-021 |
| FS-03 Movement/interaction | TC-006–008 |
| FS-04 Objectives/progress | TC-018 |
| FS-05 Venture/stock | TC-009–011 |
| FS-06 Order resolution | TC-012–015 |
| FS-07 Shift summary | TC-016–017 |
| FS-08 Dialogue/clue/choice | TC-019–020 |
| FS-09 Onboarding/feedback and cross-cutting build readability | TC-007–008, TC-023–024 |
| FS-10 Settings | TC-022 |

## 3. Checklist trước mỗi test run

- [ ] Build/revision và exact engine version được ghi.
- [ ] OS, architecture, resolution/window scale và input device được ghi.
- [ ] Save fixture đã backup; test không dùng dữ liệu cá nhân.
- [ ] Điều kiện trước test được reset theo steps, không giả định state từ run trước.
- [ ] Expected result đối chiếu với Game System/Feature Spec mới nhất.
- [ ] Mỗi FAIL/BLOCKED có Bug ID hoặc lý do blocker.
- [ ] Screenshot/video/log được lưu tại nơi nhóm thống nhất; dữ liệu nhạy cảm không đưa vào evidence.

## 4. Regression checklist cho candidate build

- [ ] New Game, overwrite cancel/confirm, Continue.
- [ ] Movement, target selection, modal input/focus.
- [ ] Mua stock, hai recipe, ba order, wrong order, đóng sớm, summary.
- [ ] Thu dialogue, consent, clue/objective và replay/idempotency.
- [ ] Save/load, backup, corrupt/missing file, settings riêng.
- [ ] Art readability, viewport/window scale, offline export, quit/reopen.
- [ ] Không có lỗi S0/S1 mở; waiver cho defect chấp nhận tạm có owner.

---

*Hết Test Case / Test Checklist.*
