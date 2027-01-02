extends RefCounted
## Optional work after the campaign. Each job has two authored decisions.

const JOBS := {
	"grocery": {"name": "Tạp hóa mini", "pay": 45000, "tasks": [
		["Một thùng sữa sắp hết hạn, thùng mới vừa tới. Xếp hàng thế nào?", ["Đưa thùng mới ra trước", "Đưa thùng sắp hết hạn ra trước", "Trộn tất cả không xem hạn"], 1, "Hàng hết hạn trước cần được bán trước."],
		["Khách đặt 3 chai, kệ còn 2. Làm gì?", ["Xác nhận 2 chai và hẹn phần còn thiếu", "Ghi đã giao 3 chai", "Lấy hàng chưa kiểm"], 0, "Xác nhận tồn thực giúp tránh giao thiếu."]]},
	"photo": {"name": "Chụp ảnh freelance", "pay": 65000, "tasks": [
		["Chủ quầy muốn ảnh sản phẩm, khách đang ngồi trong khung. Bạn làm gì?", ["Chụp rõ mặt khách luôn", "Xin phép hoặc đổi góc tránh khách", "Đăng ảnh trước rồi hỏi"], 1, "Đổi góc giúp giữ đúng phạm vi chụp."],
		["Ảnh sản phẩm tối và rung. Cách xử lý?", ["Giữ máy ổn định, thêm ánh sáng phù hợp", "Tăng rung để tạo hiệu ứng", "Xóa chi tiết sản phẩm"], 0, "Ánh sáng và độ ổn định giúp ảnh rõ hơn."]]},
	"code": {"name": "Lập trình web/mobile", "pay": 75000, "tasks": [
		["Debug code · Warning: số lượng âm. Cần sửa ở đâu?", ["Kiểm tra đầu vào trước khi lưu", "Ẩn dòng cảnh báo", "Đổi màu chữ cảnh báo"], 0, "Kiểm tra đầu vào ngăn số lượng âm đi vào dữ liệu."],
		["Trang lịch hiển thị giờ cũ sau khi đổi. Kiểm tra gì trước?", ["Xóa toàn bộ lịch", "So sánh dữ liệu mới với phần hiển thị", "Gửi mật khẩu cho khách"], 1, "Đối chiếu dữ liệu và giao diện giúp khoanh vùng lỗi."]]},
	"creator": {"name": "Content creator", "pay": 60000, "tasks": [
		["Một hộ đồng ý phỏng vấn riêng. Có thể đăng ngay không?", ["Đăng toàn bộ", "Hỏi lại phạm vi được công bố", "Đăng tên rồi xóa sau"], 1, "Phỏng vấn riêng cần được cho phép trước khi công bố."],
		["Giá món trong bài chưa được xác nhận. Bạn làm gì?", ["Hỏi chủ quầy và ghi ngày xác nhận", "Tự điền giá cao nhất", "Bỏ qua mọi thông tin"], 0, "Xác nhận giá giúp bài giới thiệu chính xác."]]},
	"repair": {"name": "Sửa máy và phần mềm", "pay": 70000, "tasks": [
		["Sửa máy tính · Máy báo đầy bộ nhớ lưu trữ. Bước đầu?", ["Xóa mọi ảnh của khách", "Kiểm tra dung lượng và hỏi trước khi dọn", "Cài lại ngay"], 1, "Kiểm tra và xin phép bảo vệ dữ liệu của khách."],
		["Màn hình đen chỉ còn con trỏ. Bạn thử gì trước?", ["Kiểm tra tiến trình giao diện và lưu việc đang làm", "Xóa ổ đĩa", "Thay mọi linh kiện"], 0, "Kiểm tra giao diện là một bước chẩn đoán ban đầu."]]},
	"commerce": {"name": "Thương mại điện tử", "pay": 55000, "tasks": [
		["Nhà cung cấp báo hết hàng khi có đơn mới. Bạn làm gì?", ["Báo khách và xác nhận phương án", "Đánh dấu đã giao", "Bán thêm cùng món"], 0, "Khách cần biết tình trạng hàng thực tế."],
		["Mã vận đơn không khớp nhãn kiện. Bước tiếp?", ["Gửi ngay", "Đối chiếu đơn và nhãn trước khi gửi", "Dùng mã của đơn khác"], 1, "Đối chiếu tránh gửi sai kiện."]]},
	"studio": {"name": "Studio và quay phim", "pay": 70000, "tasks": [
		["Buổi họp có người không muốn xuất hiện. Bạn đặt máy thế nào?", ["Quay tất cả", "Chọn góc tránh người từ chối", "Quay rồi đăng riêng"], 1, "Tôn trọng lựa chọn của người tham dự."],
		["Âm thanh phỏng vấn lẫn tiếng gió. Làm gì?", ["Thử vị trí mic và nghe lại", "Tăng âm lượng tối đa", "Bỏ kiểm tra"], 0, "Nghe thử giúp phát hiện tiếng gió trước khi quay tiếp."]]},
	"finance": {"name": "Quản lý vốn cá nhân", "pay": 40000, "tasks": [
		["Sổ giả lập có 100 phần vốn, cần giữ 40 cho chi phí. Phần còn lại?", ["40", "60", "100"], 1, "100 trừ 40 còn 60 phần vốn."],
		["Hai phương án có lợi nhuận dự kiến bằng nhau, một phương án chưa rõ chi phí. Bạn ghi gì?", ["Ghi rõ chi phí còn cần xác minh", "Coi lợi nhuận chắc chắn", "Xóa chi phí"], 0, "Dữ liệu chưa rõ cần được đánh dấu."]]},
	"events": {"name": "Tổ chức sự kiện", "pay": 65000, "tasks": [
		["Phòng họp chỉ chứa 20 người, có 28 người đăng ký. Bạn làm gì?", ["Xếp đủ 28 người", "Chia hai lượt hoặc đổi phòng phù hợp", "Bỏ danh sách"], 1, "Sức chứa quyết định cách tổ chức an toàn."],
		["Người phụ trách tiếp nhận đổi ca. Cần chốt gì?", ["Giờ bàn giao và người nhận", "Chỉ đổi tên trên bảng", "Không cần báo"], 0, "Bàn giao rõ giúp không bỏ sót phản ánh."]]},
	"breakfast": {"name": "Xe đồ ăn sáng", "pay": 50000, "tasks": [
		["Có 6 phần bánh, khách đặt 4. Sau khi giao còn bao nhiêu?", ["2", "4", "10"], 0, "6 trừ 4 còn 2 phần."],
		["Nguyên liệu đã quá hạn dùng. Bạn làm gì?", ["Dùng hết cho đỡ phí", "Loại khỏi phần phục vụ", "Trộn với hàng mới"], 1, "Không dùng nguyên liệu quá hạn để phục vụ."]]},
	"tutoring": {"name": "Dạy thêm và học kèm", "pay": 45000, "tasks": [
		["Học viên chưa hiểu phép chia 12 cho 3. Bạn giải thích bằng cách nào?", ["Chia 12 vật thành 3 nhóm bằng nhau", "Chỉ đọc đáp án", "Bỏ qua câu hỏi"], 0, "Chia nhóm giúp nhìn thấy kết quả mỗi nhóm là 4."],
		["Học viên làm sai nhưng đã thử đúng bước đầu. Bạn phản hồi gì?", ["Chỉ nói sai", "Chỉ ra bước đúng và cùng kiểm bước sau", "Làm hộ tất cả"], 1, "Phản hồi theo từng bước giúp người học tự sửa."]]}
}

static func empty_counts() -> Dictionary:
	var counts := {}
	for id in JOBS:
		counts[id] = 0
	return counts

static func earnings(snapshot: Dictionary) -> int:
	var result := 0
	var progress: Dictionary = snapshot.get("careers", {})
	if progress.is_empty():
		return 0
	for id in JOBS:
		result += int(progress.counts.get(id, 0)) * int(JOBS[id].pay)
	return result

static func valid(snapshot: Dictionary) -> bool:
	var progress = snapshot.get("careers", {})
	if not progress is Dictionary:
		return false
	if progress.is_empty():
		return true
	if progress.size() != 2 or not progress.get("counts") is Dictionary or not (progress.get("last_day") is int or progress.get("last_day") is float):
		return false
	var counts: Dictionary = progress.counts
	var free = snapshot.get("freeplay", {})
	if counts.size() != JOBS.size() or not free is Dictionary or not (free.get("day") is int or free.get("day") is float):
		return false
	var total := 0
	for id in JOBS:
		var n = counts.get(id)
		if not (n is int or n is float) or not is_finite(float(n)) or n != floor(float(n)) or n < 0 or n > 36500:
			return false
		total += int(n)
	var day = progress.last_day
	return total > 0 and is_finite(float(day)) and day == floor(float(day)) and day >= 2 and day <= int(snapshot.freeplay.day) and total <= int(day) - 1

static func complete(snapshot: Dictionary, id: String, answers: Array) -> bool:
	if not JOBS.has(id) or snapshot.get("freeplay", {}).is_empty() or snapshot.freeplay.phase != "prep":
		return false
	var tasks: Array = JOBS[id].tasks
	if answers.size() != tasks.size():
		return false
	for i in tasks.size():
		if not answers[i] is int or answers[i] != int(tasks[i][2]):
			return false
	var day := int(snapshot.freeplay.day)
	var progress: Dictionary = snapshot.get("careers", {})
	if not progress.is_empty() and int(progress.last_day) >= day:
		return false
	if progress.is_empty():
		progress = {"counts": empty_counts(), "last_day": day}
		snapshot["careers"] = progress
	progress.last_day = day
	progress.counts[id] = int(progress.counts[id]) + 1
	return true
