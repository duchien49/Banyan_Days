extends RefCounted

const Content = preload("res://scripts/managers/content.gd")

# Each outcome records the player's confirmed choice only. Private source details stay out of saves.
const QUESTS := {
	"Q_S01": {
		"title": "Một bình trà vừa đủ", "unlock": "summary",
		"intro": "Khách quen: Ly trà sữa hôm trước hơi ngọt với tôi. Hôm nay tôi muốn ít đường hơn, anh nhé.",
		"choices": {
			"explain": {"label": "Giải thích cách giảm đường", "reply": "Minh: Tôi sẽ giảm phần đường thêm vào. Sữa vẫn có vị ngọt riêng.\nKhách: Vậy tôi chọn ly ít đường như thế."},
			"remember": {"label": "Hỏi có muốn lưu sở thích", "reply": "Minh: Tôi có thể nhớ mức ít đường cho lần sau nếu anh muốn.\nKhách: Anh nhớ giúp tôi nhé. Hôm nay tôi cũng chọn ít đường."}
		}
	},
	"Q_S02": {
		"title": "Khách qua đường", "unlock": "summary",
		"intro": "Khách vãng lai: Tôi chỉ nghỉ một lát. Quầy có món nào làm ngay được không?",
		"choices": {
			"milk": {"label": "Báo khả năng làm trà sữa", "reply": "Minh: Trà sữa đủ nguyên liệu, pha khoảng 10 phút. Anh có thể xem rồi quyết định.\nKhách: Cảm ơn, tôi xem còn kịp không."},
			"fruit": {"label": "Báo khả năng làm trà trái cây", "reply": "Minh: Trà trái cây đủ nguyên liệu, pha khoảng 10 phút. Anh có thể xem rồi quyết định.\nKhách: Cảm ơn, tôi sẽ chọn nếu đủ thời gian."},
			"decline": {"label": "Để khách đi tiếp và góp ý bảng món", "reply": "Khách: Hôm nay tôi phải đi rồi. Bảng món nên ghi thêm thời gian chờ.\nMinh: Cảm ơn anh. Tôi sẽ ghi lại góp ý đó."}
		}
	},
	"Q_S03": {
		"title": "Rổ trái cây của Thu", "unlock": "reviewed",
		"intro": "Thu: Rổ này chín nhanh. Anh cần bao nhiêu cho đợt tới? Tôi chỉ hẹn phần anh thực sự dùng được.",
		"choices": {
			"buy": {"label": "Hẹn mua một phần theo giá nguyên liệu", "reply": "Minh: Tôi hẹn lấy một phần theo giá hiện tại. Chị xác nhận lại trước khi giao nhé.\nThu: Được, tôi ghi cuộc hẹn. Hàng và tiền sẽ trao khi mình nhận chuyến sau."},
			"refer": {"label": "Hỏi một hộ muốn nhận phần dư", "reply": "Minh: Tôi sẽ hỏi một hộ có muốn nhận lời giới thiệu không.\nThu: Được, chỉ giới thiệu khi họ đồng ý. Mình hẹn hỏi lại vào buổi chợ tới."}
		}
	},
	"Q_S04": {
		"title": "Tờ phiếu dễ đọc", "unlock": "sources",
		"intro": "Thu: Tôi muốn ghi giờ mình nhận hàng cho dễ đọc. Anh xem cùng tôi một mẫu nhé.",
		"choices": {
			"line": {"label": "Đọc thử mẫu một dòng", "reply": "Minh: Giờ nhận, số phần hàng.\nThu: Thêm chữ giờ tôi bắt đầu nhận là rõ rồi. Tôi dùng mẫu ngắn này."},
			"notes": {"label": "Đọc thử mẫu có ghi chú", "reply": "Minh: Giờ nhận, số phần, ghi chú khi đổi lịch.\nThu: Tốt. Ghi chú để trống nếu không đổi, tôi dùng mẫu này."}
		}
	},
	"Q_S05": {
		"title": "Chỗ chờ của Bình", "unlock": "testimony",
		"intro": "Bình: Ở điểm dừng tôi phụ trách, tôi đồng ý cho anh xem lúc chờ nhận. Mình ghi riêng thời gian lái nhé.",
		"choices": {
			"short": {"label": "Ghi mô tả ngắn về thời gian chờ", "reply": "Minh: Xe đến rồi chờ kiểm hàng. Thời gian lái nằm ở phần trước.\nBình: Đúng, ghi ngắn vậy đủ cho tôi."},
			"times": {"label": "Ghi các mốc đến, nhận và rời điểm", "reply": "Minh: Tôi tách giờ đến, bắt đầu nhận và rời điểm.\nBình: Đúng. Khoảng giữa lúc đến và bắt đầu nhận là thời gian chờ."}
		}
	},
	"Q_S06": {
		"title": "Một ca đổi lịch", "unlock": "shared",
		"intro": "Bình: Lần đổi lịch ấy tôi phải chờ ở chợ. Anh có thể hỏi tôi về ca của tôi. Thu cũng cần tự chọn có kể phần của chị ấy không.",
		"choices": {
			"driver": {"label": "Nghe Bình trước, rồi hỏi Thu", "reply": "Bình: Tôi đồng ý ghi phần tôi chờ.\nThu: Tôi cũng đồng ý ghi giờ tôi bắt đầu nhận.\nMinh: Tôi giữ hai lời kể riêng, chỗ chưa rõ vẫn để mở."},
			"receiver": {"label": "Hỏi Thu trước, rồi xin phép Bình", "reply": "Thu: Tôi đồng ý kể phần tôi nhận hàng.\nBình: Tôi đồng ý ghi phần chờ trong ca của tôi.\nMinh: Tôi ghi rõ mỗi người biết phần nào."}
		}
	},
	"Q_S07": {
		"title": "Ghế trong buổi họp", "unlock": "sources",
		"intro": "Hạnh: Có hộ muốn góp ý mà không tiện dự họp. Mình có thể gửi lời mời, để từng hộ tự chọn.",
		"choices": {
			"private": {"label": "Đề nghị lời mời trao đổi riêng", "reply": "Hạnh: Tôi sẽ hỏi hộ nào muốn nói riêng và họ muốn liên hệ lúc nào.\nMinh: Chỉ ghi nội dung khi họ đồng ý nhé."},
			"card": {"label": "Đề nghị thẻ góp ý không tên", "reply": "Hạnh: Tôi sẽ mời họ dùng thẻ không tên. Ai không muốn góp ý cứ để trống.\nMinh: Chị chỉ chuyển phần họ cho phép chia sẻ."}
		}
	},
	"Q_S08": {
		"title": "Ai nhận phản ánh", "unlock": "meeting",
		"intro": "Hạnh: Trước chuyến thử, mình cần người nhận phản ánh và người thay. Cả hai phải tự nguyện nhận việc.",
		"choices": {
			"morning": {"label": "Hẹn Hạnh trực sáng, nhóm thay buổi sau", "reply": "Hạnh: Tôi nhận buổi sáng. Người thay đã đồng ý nhận phần sau.\nMinh: Tôi ghi giờ bàn giao và cách báo khi có việc mới."},
			"small": {"label": "Thu nhỏ nhóm theo giờ có người trực", "reply": "Hạnh: Mình chỉ thử trong giờ tôi và người thay đã xác nhận.\nMinh: Tôi ghi phạm vi nhỏ đó và đầu mối bàn giao."}
		}
	},
	"Q_S09": {
		"title": "Câu hỏi gửi Lâm", "unlock": "compared",
		"intro": "Lâm: Tôi có thể giải thích tiêu chí chung. Anh muốn hỏi chi phí ghép chuyến hay điều kiện xem lại lịch?",
		"choices": {
			"cost": {"label": "Hỏi về chi phí ghép chuyến", "reply": "Lâm: Ghép chuyến có thể giảm vòng đi, nhưng phải tính cả thời gian chờ. Tôi không thể chia sẻ hồ sơ khách khác.\nMinh: Tôi ghi giới hạn đó cùng câu trả lời."},
			"review": {"label": "Hỏi khi nào xem lại lịch", "reply": "Lâm: Khi giờ nhận lệch nhiều lần hoặc có phản ánh đủ rõ, nhóm cần hẹn rà lại. Hồ sơ bên thứ ba vẫn nằm ngoài phạm vi.\nMinh: Tôi ghi tiêu chí chung và hẹn xem lại."}
		}
	},
	"Q_S10": {
		"title": "Bản tổng kết còn chỗ trống", "unlock": "pilot_reviewed",
		"intro": "Lâm: Chuyến thử vẫn có điểm chưa đạt. Mình xem phần chi phí, mốc trễ và phản ánh đã được phép dùng nhé.",
		"choices": {
			"unknown": {"label": "Ghi thêm điều chưa biết", "reply": "Minh: Tôi chưa biết thời gian chờ ở những điểm chưa có người xác nhận. Tôi để trống và ghi lý do.\nLâm: Được, mình giữ giới hạn đó trong bản tổng kết."},
			"measure": {"label": "Đề xuất lần đo tiếp theo", "reply": "Minh: Lần tới tôi đề nghị đo riêng giờ đến và giờ nhận ở điểm tự nguyện.\nLâm: Tôi ghi ngày xem lại. Nhóm sẽ quyết định có tham gia hay không."}
		}
	}
}

static func available(id: String, stage: String) -> bool:
	return QUESTS.has(id) and Content.STAGES.find(stage) >= Content.STAGES.find(QUESTS[id].unlock)

static func valid(progress: Variant, stage: String) -> bool:
	if not progress is Dictionary:
		return false
	for id in progress:
		if not id is String or not available(id, stage):
			return false
		if not progress[id] is String or not QUESTS[id].choices.has(progress[id]):
			return false
	return true

const EPILOGUE := {
	"Q_S01": "Khách quen: Hôm nay vẫn cho tôi ít ngọt nhé.\nMinh: Dạ, tôi hỏi lại để chắc.",
	"Q_S02": "Khách vãng lai: Hôm nay anh có món nào làm ngay được không?\nMinh: Tôi kiểm hàng rồi báo thời gian từng món để anh chọn.",
	"Q_S03": "Thu: Lần trước mình đã chốt phần ai nhận rồi. Hôm nay anh cứ báo lượng mình cần trước.",
	"Q_S04": "Thu: Mẫu giờ nhận giờ gọn rồi. Hôm có đổi lịch tôi mới thêm một dòng.",
	"Q_S05": "Bình: Phần chờ đã có chỗ ghi. Tôi sẽ ghi đúng những điểm mình trực tiếp phụ trách.",
	"Q_S06": "Minh: Lần đổi lịch hôm đó mình đã ghi hai lời kể riêng. Chỗ chưa rõ vẫn để mở nhé.",
	"Q_S07": "Hạnh: Có hộ gửi ý kiến riêng. Tôi chỉ chuyển phần họ đồng ý cho nhóm nghe.",
	"Q_S08": "Hạnh: Hôm nay tôi nhận phản ánh tới trưa. Sau đó người thay đã xác nhận nhận việc rồi.",
	"Q_S09": "Lâm: Câu hỏi hôm trước giúp tôi xác định phần cần trả lời. Tôi gửi lại trong bản tổng hợp.",
	"Q_S10": "Minh: Bản tổng kết còn dòng cần kiểm tra.\nLâm: Tôi đã thấy ngày xem lại bên cạnh."
}
