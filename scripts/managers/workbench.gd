extends RefCounted
## Short, deterministic practice exercises for freelance jobs.
## Labels and targets are shown to the player before each exercise.

const EXERCISES := {
	"grocery": [
		{"kind": "sequence", "brief": "Xếp ba lô hàng theo hạn dùng, gần nhất trước.", "items": ["Hạn ngày 8", "Hạn ngày 3", "Hạn ngày 5"], "answer": [1, 2, 0]},
		{"kind": "levels", "brief": "Kiểm kho và ghi số còn lại cho từng mặt hàng.", "items": ["Sữa: 8 nhập, 3 bán", "Trà: 6 nhập, 2 bán"], "answer": [5, 4], "max": 10}],
	"photo": [
		{"kind": "levels", "brief": "Chỉnh ảnh thử. Mục tiêu phơi sáng 6 và độ nét 8 trên thang 0–10.", "items": ["Phơi sáng", "Độ nét"], "answer": [6, 8], "max": 10},
		{"kind": "select", "brief": "Chọn các yếu tố được phép xuất hiện trong ảnh sản phẩm.", "items": ["Ly trà", "Mặt khách chưa đồng ý", "Nhãn giá đã xác nhận", "Số điện thoại riêng"], "answer": [0, 2]}],
	"code": [
		{"kind": "sequence", "brief": "Sắp xếp luồng xử lý số lượng đơn hàng.", "items": ["Lưu đơn hợp lệ", "Nhận dữ liệu", "Kiểm tra số lượng > 0"], "answer": [1, 2, 0]},
		{"kind": "select", "brief": "Debug cảnh báo: dữ liệu mới đã lưu nhưng giao diện còn giờ cũ. Chọn các bước cần kiểm tra.", "items": ["Đọc giá trị đã lưu", "Ẩn cảnh báo", "Kiểm tra cập nhật nhãn", "Xóa mọi đơn"], "answer": [0, 2]}],
	"creator": [
		{"kind": "select", "brief": "Chuẩn bị bài giới thiệu đã được đồng ý. Chỉ chọn thông tin được phép đăng.", "items": ["Tên món công khai", "Số riêng người bán", "Giá đã xác nhận", "Ảnh khách từ chối"], "answer": [0, 2]},
		{"kind": "sequence", "brief": "Sắp xếp quy trình xuất bản bài review.", "items": ["Đăng bản đã duyệt", "Xác nhận phạm vi", "Gửi bản nháp cho chủ thể"], "answer": [1, 2, 0]}],
	"repair": [
		{"kind": "levels", "brief": "Máy có 10 GB trống, cần thêm 4 GB. Khách cho phép dọn tối đa 3 GB cache và 2 GB tệp tạm. Chọn tổng 4 GB.", "items": ["Cache (tối đa 3 GB)", "Tệp tạm (tối đa 2 GB)"], "answer": [3, 1], "max": 3, "limits": [3, 2], "total": 4},
		{"kind": "sequence", "brief": "Màn hình đen còn con trỏ. Sắp xếp các bước chẩn đoán an toàn.", "items": ["Khởi động lại giao diện", "Lưu công việc đang mở", "Kiểm tra tiến trình giao diện"], "answer": [1, 2, 0]}],
	"commerce": [
		{"kind": "match", "brief": "Ghép đơn với nhãn kiện theo mã hàng.", "items": ["Đơn A · trà", "Đơn B · bánh", "Đơn C · quả"], "options": ["Kiện quả", "Kiện trà", "Kiện bánh"], "answer": [1, 2, 0]},
		{"kind": "select", "brief": "Chọn những kiện có thể gửi ngay khi chỉ còn trà và quả.", "items": ["Đơn trà đủ hàng", "Đơn bánh hết hàng", "Đơn quả đủ hàng"], "answer": [0, 2]}],
	"studio": [
		{"kind": "levels", "brief": "Bản thử yêu cầu âm giọng 7, tiếng nền 3 trên thang 0–10.", "items": ["Mic giọng", "Âm nền"], "answer": [7, 3], "max": 10},
		{"kind": "select", "brief": "Chọn góc quay được phép cho buổi họp.", "items": ["Bàn có người đồng ý", "Người đã từ chối", "Biển tên được phép quay", "Tài liệu riêng trên bàn"], "answer": [0, 2]}],
	"finance": [
		{"kind": "levels", "brief": "Sổ giả lập có 10 phần vốn. Phân bổ 4 phần chi phí, 6 phần dự phòng.", "items": ["Chi phí", "Dự phòng"], "answer": [4, 6], "max": 10},
		{"kind": "match", "brief": "Ghép khoản ghi sổ với loại tương ứng.", "items": ["Tiền mua hàng", "Tiền bán hàng", "Khoản chưa xác minh"], "options": ["Thu", "Chờ xác minh", "Chi"], "answer": [2, 0, 1]}],
	"events": [
		{"kind": "levels", "brief": "Có 28 khách. Phân 20 khách lượt đầu và 8 khách lượt sau.", "items": ["Lượt đầu", "Lượt sau"], "answer": [20, 8], "max": 28},
		{"kind": "sequence", "brief": "Sắp xếp việc bàn giao ca sự kiện.", "items": ["Người mới nhận ca", "Chốt giờ bàn giao", "Người cũ báo việc còn mở"], "answer": [1, 2, 0]}],
	"breakfast": [
		{"kind": "levels", "brief": "Khách gọi 2 phần bánh và 1 phần trái cây. Đong đúng số phần.", "items": ["Bánh", "Trái cây"], "answer": [2, 1], "max": 6},
		{"kind": "select", "brief": "Chọn nguyên liệu còn hạn để phục vụ.", "items": ["Bánh còn hạn", "Sữa quá hạn", "Quả mới kiểm tra", "Hàng hỏng"], "answer": [0, 2]}],
	"tutoring": [
		{"kind": "levels", "brief": "Chia 12 vật thành ba nhóm bằng nhau.", "items": ["Nhóm 1", "Nhóm 2", "Nhóm 3"], "answer": [4, 4, 4], "max": 12},
		{"kind": "sequence", "brief": "Sắp xếp một lượt hướng dẫn học viên tự sửa bài.", "items": ["Học viên thử lại", "Xem bước đã làm", "Gợi ý bước tiếp theo"], "answer": [1, 2, 0]}]
}

var job_id := ""
var step := 0
var values: Array = []
var completed_steps := 0

func begin(id: String) -> bool:
	completed_steps = 0
	job_id = ""
	step = 0
	values = []
	return _reset_step(id, 0)

func _reset_step(id: String, index: int) -> bool:
	if not EXERCISES.has(id) or index < 0 or index >= EXERCISES[id].size():
		return false
	job_id = id
	step = index
	values = []
	var exercise: Dictionary = current()
	if exercise.kind == "levels":
		values.resize(exercise.items.size())
		values.fill(0)
	elif exercise.kind == "match":
		values.resize(exercise.items.size())
		values.fill(-1)
	return true

func current() -> Dictionary:
	return EXERCISES[job_id][step]

func limit(index: int) -> int:
	var exercise := current()
	if exercise.has("limits"):
		return int(exercise.limits[index])
	return int(exercise.max)

func set_value(index: int, value: int = 0) -> void:
	var exercise := current()
	if index < 0 or index >= exercise.items.size():
		return
	match exercise.kind:
		"sequence":
			if not values.has(index):
				values.append(index)
		"select":
			if values.has(index):
				values.erase(index)
			else:
				values.append(index)
		"levels":
			values[index] = clampi(value, 0, limit(index))
		"match":
			values[index] = clampi(value, -1, exercise.options.size() - 1)

func undo() -> void:
	if current().kind == "sequence" and not values.is_empty():
		values.pop_back()

func passes() -> bool:
	if job_id.is_empty():
		return false
	var exercise := current()
	if exercise.kind == "levels" and exercise.has("total"):
		var total := 0
		for value in values:
			total += int(value)
		return total == int(exercise.total)
	if exercise.kind == "select":
		var sorted := values.duplicate()
		sorted.sort()
		return sorted == exercise.answer
	return values == exercise.answer

func next() -> bool:
	if not passes() or step + 1 >= EXERCISES[job_id].size():
		return false
	completed_steps += 1
	return _reset_step(job_id, step + 1)

func finished() -> bool:
	return passes() and completed_steps == step and step == EXERCISES[job_id].size() - 1
