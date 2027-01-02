extends Node2D

const World = preload("res://scripts/player/market_world.gd")
const RunState = preload("res://scripts/managers/run_state.gd")
const Store = preload("res://scripts/managers/save_store.gd")
const Settings = preload("res://scripts/managers/settings_store.gd")
const Content = preload("res://scripts/managers/content.gd")
const Side = preload("res://scripts/managers/side_quests.gd")
const FreePlay = preload("res://scripts/managers/free_play.gd")
const TouchControls = preload("res://scripts/player/touch_controls.gd")
const Careers = preload("res://scripts/managers/careers.gd")
const Mixing = preload("res://scripts/managers/mixing.gd")
const Workbench = preload("res://scripts/managers/workbench.gd")
const Soundscape = preload("res://scripts/audio/soundscape.gd")
const PORTRAITS := {
	"Minh": preload("res://runtime_assets/dialogue/portraits/minh.png"),
	"Thu": preload("res://runtime_assets/dialogue/portraits/thu.png"),
	"Bình": preload("res://runtime_assets/dialogue/portraits/binh.png"),
	"Hạnh": preload("res://runtime_assets/dialogue/portraits/hanh.png"),
	"Lâm": preload("res://runtime_assets/dialogue/portraits/lam.png"),
	"Khách quen": preload("res://runtime_assets/dialogue/portraits/customer_regular.png"),
	"Khách vãng lai": preload("res://runtime_assets/dialogue/portraits/walk_in_customer.png"),
}
const INK := Color("#263238")
const PAPER := Color("#f5f0e6")
const TEAL := Color("#477c78")
const CLOUD := Color("#e6ded0")
const SUN := Color("#e4b85c")

var world = World.new()
var run = RunState.new()
var free = FreePlay.new()
var store = Store.new()
var settings = Settings.new()
var layer := CanvasLayer.new()
var hud := Label.new()
var footer := Label.new()
var veil := ColorRect.new()
var panel := PanelContainer.new()
var column := VBoxContainer.new()
var modal := ""
var in_game := false
var notice := ""
var notice_seconds := 0.0
var save_error := ""
var error_label: Label
var retry_button: Button
var amounts := {}
var quantity_labels := {}
var cost_label: Label
var first_focus := false
var settings_origin := "menu"
var touch := TouchControls.new()
var mix_amounts: Dictionary = {}
var bench := Workbench.new()
var bench_feedback: Label
var soundscape := Soundscape.new()

func _ready() -> void:
	get_tree().auto_accept_quit = false
	get_tree().quit_on_go_back = false
	settings.load_settings()
	settings.apply()
	world.reduce_motion = settings.reduce_motion
	add_child(soundscape)
	soundscape.apply_levels(settings.music_volume, settings.effects_volume)
	add_child(world)
	add_child(layer)
	_make_ui()
	layer.add_child(touch)
	world.touch_controls = touch
	touch.interact_requested.connect(_interact_world)
	touch.pause_requested.connect(_pause)
	_main_menu()

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_GO_BACK_REQUEST and is_node_ready():
		if in_game and modal == "":
			_pause()
		elif in_game:
			var cancel := InputEventAction.new()
			cancel.action = "ui_cancel"
			cancel.pressed = true
			get_viewport().push_input(cancel)
		return
	if what != NOTIFICATION_WM_CLOSE_REQUEST or not is_node_ready():
		return
	if not in_game or _save():
		get_tree().quit()
	else:
		_pause()

func _style(color: Color, border: Color, width: int, padding: int) -> StyleBoxFlat:
	var box := StyleBoxFlat.new()
	box.bg_color = color
	box.border_color = border
	box.set_border_width_all(width)
	box.content_margin_left = padding
	box.content_margin_right = padding
	box.content_margin_top = padding
	box.content_margin_bottom = padding
	return box

func _make_ui() -> void:
	var theme := Theme.new()
	theme.default_font_size = 12
	theme.set_color("font_color", "Label", INK)
	theme.set_color("font_color", "Button", INK)
	theme.set_color("font_hover_color", "Button", INK)
	theme.set_color("font_pressed_color", "Button", INK)
	theme.set_color("font_focus_color", "Button", INK)
	theme.set_color("font_disabled_color", "Button", Color("#77756f"))
	theme.set_stylebox("normal", "Button", _style(PAPER, TEAL, 1, 3))
	theme.set_stylebox("hover", "Button", _style(CLOUD, TEAL, 1, 3))
	theme.set_stylebox("pressed", "Button", _style(SUN, TEAL, 1, 3))
	theme.set_stylebox("disabled", "Button", _style(CLOUD, CLOUD, 1, 3))
	var focus := _style(Color(0, 0, 0, 0), TEAL, 2, 3)
	theme.set_stylebox("focus", "Button", focus)
	theme.set_stylebox("normal", "LineEdit", _style(PAPER, TEAL, 1, 2))
	theme.set_stylebox("focus", "LineEdit", _style(Color(0, 0, 0, 0), TEAL, 2, 2))
	theme.set_color("font_color", "LineEdit", INK)
	theme.set_color("caret_color", "LineEdit", INK)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = theme
	layer.add_child(root)
	var top := ColorRect.new()
	top.color = PAPER
	top.size = Vector2(480, 38)
	top.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(top)
	hud.position = Vector2(7, 2)
	hud.size = Vector2(468, 35)
	hud.add_theme_font_size_override("font_size", 11)
	top.add_child(hud)
	var bottom := ColorRect.new()
	bottom.color = PAPER
	bottom.position = Vector2(0, 244)
	bottom.size = Vector2(480, 26)
	bottom.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(bottom)
	footer.position = Vector2(7, 2)
	footer.size = Vector2(467, 23)
	footer.add_theme_font_size_override("font_size", 10)
	bottom.add_child(footer)
	veil.color = Color(0.12, 0.17, 0.17, 0.62)
	veil.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	veil.mouse_filter = Control.MOUSE_FILTER_STOP
	root.add_child(veil)
	panel.add_theme_stylebox_override("panel", _style(PAPER, INK, 2, 7))
	panel.position = Vector2(40, 34)
	panel.size = Vector2(400, 202)
	veil.add_child(panel)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	column.add_theme_constant_override("separation", 4)
	scroll.add_child(column)

func _clear() -> void:
	for child in column.get_children():
		column.remove_child(child)
		child.queue_free()
	quantity_labels.clear()
	cost_label = null

func _open(name: String) -> void:
	if is_instance_valid(touch) and touch.is_inside_tree():
		touch.set_active(false)
	modal = name
	first_focus = false
	world.enabled = false
	world.interacting = name in ["prep", "order", "feedback"]
	world.talking = name in ["thu", "thu_context", "consent", "review", "review_confirm"]
	world.queue_redraw()
	veil.visible = true
	if name == "menu":
		panel.position = Vector2(60, 20)
		panel.size = Vector2(360, 230)
	else:
		panel.position = Vector2(24, 8)
		panel.size = Vector2(432, 254)
	_clear()
	if save_error != "" and name != "menu":
		error_label = _label(save_error, 11)
		retry_button = _button("Thử lưu lại", _retry_save)

func _label(value: String, size_px: int = 12) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_font_size_override("font_size", _text_px(size_px))
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var speaker_name := value.get_slice(":", 0).strip_edges()
	if value.contains(":") and PORTRAITS.has(speaker_name):
		var row := HBoxContainer.new()
		column.add_child(row)
		var portrait := TextureRect.new()
		portrait.texture = PORTRAITS[speaker_name]
		portrait.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		portrait.custom_minimum_size = Vector2(38, 44)
		row.add_child(portrait)
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(label)
	else:
		column.add_child(label)
	return label

func _button(value: String, action: Callable, disabled := false) -> Button:
	var button := Button.new()
	button.text = value
	button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	button.add_theme_font_size_override("font_size", _text_px(12))
	button.disabled = disabled
	button.custom_minimum_size.y = 21
	column.add_child(button)
	button.pressed.connect(soundscape.click)
	button.pressed.connect(action)
	if not first_focus and not disabled and modal != "consent":
		first_focus = true
		_focus(button)
	return button

func _text_px(base: int) -> int:
	var scales := [0.9, 1.0, 1.25]
	return maxi(9, roundi(base * float(scales[settings.text_size])))

func _focus(button: Button) -> void:
	_focus_if_visible.call_deferred(button)

func _focus_if_visible(button: Button) -> void:
	if is_instance_valid(button) and button.is_inside_tree() and button.is_visible_in_tree():
		button.grab_focus()

func _main_menu() -> void:
	in_game = false
	notice = ""
	_open("menu")
	_label("Banyan Days", 24)
	_label("A Place to Begin Again.", 14)
	_label("Build a Life. Rebuild What Matters.", 11)
	_label("Một quầy nhỏ ở quê nhà đang chờ Minh.")
	var available: bool = not store.load_run().is_empty()
	_focus(_button("Chơi mới", _new_game))
	_button("Tiếp tục", _continue_game, not available)
	_button("Cài đặt", _settings.bind("menu"))
	if store.has_files() and not available:
		_label("Không đọc được bản lưu. Chơi mới cần xác nhận.", 10)
	if not OS.has_feature("mobile"):
		_button("Thoát", func(): get_tree().quit())

func _new_game() -> void:
	if store.has_files():
		_open("confirm")
		_label("Bắt đầu lại?", 17)
		_label("Bản lưu hiện tại sẽ được thay bằng lượt chơi mới.")
		_button("Xác nhận chơi mới", _start_run)
		_focus(_button("Hủy", _main_menu))
	else:
		_start_run()

func _start_run() -> void:
	run.new_run()
	free.bind(run.data)
	in_game = true
	world.set_position_from_save(run.data.position)
	_save()
	_intro()

func _intro() -> void:
	_open("intro")
	_label("Ngày trở về", 17)
	_label("Minh trở về quê với 30 triệu đồng và chiếc laptop. Anh bắt đầu lại bằng một quầy đồ uống nhỏ gần chợ.")
	_label("Minh nhớ những chuyến giao từng chạy vòng qua nhiều điểm. Anh và Lâm đã làm một công cụ để giảm những vòng đi ấy.")
	_label("Sau khi chuyển nhượng cổ phần, Minh về quê. Một lời hẹn xem lại lịch giao vẫn còn dang dở trong sổ.")
	_label("Dùng WASD hoặc phím mũi tên để đi. Nhấn E hoặc Enter khi đến gần dấu vàng.")
	_label("Minh tự nhắc mình điều gì trên đường về?")
	_button("Tính xem vốn đủ mở quầy thế nào", _choose_intro.bind("practical"))
	_button("Tìm một việc có thể nhìn từ đầu đến cuối", _choose_intro.bind("reflective"))

func _choose_intro(tone: String) -> void:
	if not run.choose_intro(tone):
		return
	_save()
	_open("intro_end")
	_label("Ngày trở về", 17)
	_label("Minh: Mình tính từng khoản một trước đã." if tone == "practical" else "Minh: Lần này mình muốn hiểu cả việc xảy ra sau khi chốt sổ.")
	_button("Đến quầy", _resume_world)

func _continue_game() -> void:
	var loaded: Dictionary = store.load_run()
	if loaded.is_empty():
		_main_menu()
		return
	run.data = loaded.data
	free.bind(run.data)
	in_game = true
	world.set_position_from_save(run.data.position)
	_notify("Đã khôi phục từ bản sao lưu." if loaded.backup else "Đã tải bản lưu.")
	if run.data.stage == "prep" and run.data.story_choices.intro_tone == "unset":
		_intro()
	elif run.data.stage == "summary":
		_summary()
	else:
		_resume_world()

func _save() -> bool:
	run.data.position = world.saved_position()
	var error: String = store.save_run(run.data)
	save_error = "" if error.is_empty() else "Lưu thất bại: " + error
	_notify("Đã lưu." if error.is_empty() else save_error)
	return error.is_empty()

func _notify(message: String) -> void:
	notice = message
	notice_seconds = 3.0

func _retry_save() -> void:
	if _save():
		if is_instance_valid(error_label):
			error_label.text = "Đã lưu."
		if is_instance_valid(retry_button):
			retry_button.disabled = true
	elif is_instance_valid(error_label):
		error_label.text = save_error

func _resume_world() -> void:
	modal = ""
	veil.visible = false
	world.enabled = true
	touch.set_active(OS.has_feature("mobile"))
	world.interacting = false
	world.talking = false
	free.bind(run.data)
	world.freeplay = free.active()
	world.stage = run.data.stage
	world.household_intro = run.data.household_evidence.introduced
	world.household_sources = run.data.household_evidence.sources.duplicate()
	world.question_route = run.data.first_question.route
	world.timestamps_checked = run.data.first_question.timestamps_checked
	world.queue_redraw()
	_update_hud()

func _process(delta: float) -> void:
	notice_seconds = maxf(0, notice_seconds - delta)
	if notice_seconds == 0:
		notice = ""
	if in_game and modal == "":
		_update_hud()

func _update_hud() -> void:
	if not in_game:
		return
	var stage: String = run.data.stage
	var objective := {
		"prep": "Đến quầy để nhập hàng",
		"shift": "Đến quầy để phục vụ đơn",
		"summary": "Xem tổng kết ca",
		"thu": "Gặp Thu tại góc chợ",
		"complete": "Đối chiếu chứng từ đã được cho phép",
		"reviewed": "Gặp Hạnh và các hộ tự nguyện · %d / 2" % run.data.household_evidence.sources.size(),
		"sources": "Chọn câu hỏi đầu tiên cùng Hạnh",
		"question": "Kiểm lại mốc giờ với Thu" if run.data.first_question.route == "timestamps" and not run.data.first_question.timestamps_checked else "Chốt cuộc hẹn với Hạnh",
		"appointment": "Gặp Bình tại điểm hẹn",
		"testimony": "Đối chiếu hai mốc giờ với Thu và Bình",
		"clocks": "Xem phạm vi bản tóm tắt với Bình",
		"shared": "Liên hệ Lâm để hỏi tiêu chí xếp lịch",
		"lam_ready": "Trao đổi tiêu chí với Lâm",
		"compared": "Hỏi Lâm về đường phản ánh",
		"reflection_ready": "Xem lại quyết định cũ của Minh",
		"memory_done": "Chọn cách trình bày với nhóm",
		"account_done": "Rà phạm vi từng nguồn",
		"scoped": "Lập bảng đối chiếu",
		"table": "Mời Thu, Bình và Hạnh kiểm tra bảng",
		"recheck": "Cập nhật phạm vi sau khi nguồn rút lại",
		"verified": "Chuẩn bị bản tổng hợp cho Lâm",
		"meeting": "Dự buổi đối thoại ở chợ",
		"dialogue_done": "Thống nhất tuyến thử với nhóm",
		"pilot_ready": "Xem kết quả tuyến thử",
		"pilot_reviewed": "Đọc hậu truyện",
		"ending": "Xem lịch của nhóm tham gia",
	}
	if free.active():
		var goals := {"prep": "Nhập hàng và mở ca", "shift": "Phục vụ đơn tại quầy", "summary": "Xem tổng kết ngày"}
		var minutes: int = free.minutes()
		hud.text = "Banyan Days  |  Ngày %d  |  %02d:%02d  |  %s đ\nMục tiêu  ·  %s" % [int(free.data.day), minutes / 60, minutes % 60, _money(free.balance()), goals[free.data.phase]]
	else:
		hud.text = "Banyan Days  |  Ngày %d  |  %s đ\nMục tiêu  ·  %s" % [int(run.data.day_index), _money(int(run.data.wallet_balance)), objective[stage]]
	var prompt: String = world.target()
	var hint := "Chạm joystick: di chuyển  ·  Nút II: tạm dừng" if OS.has_feature("mobile") else "WASD / Mũi tên: di chuyển  ·  Esc: tạm dừng"
	if prompt != "":
		var names := {"thu": "Gặp Thu", "stall": "Tương tác với quầy", "hanh": "Gặp Hạnh", "delayed": "Gặp hộ thứ nhất", "on_time": "Gặp hộ thứ hai", "binh": "Gặp Bình", "phone": "Gọi Lâm tại quầy", "gathering": "Gặp nhóm ở chợ", "side_board": "Xem bảng việc ở chợ"}
		hint = ("Nút Dùng  ·  " if OS.has_feature("mobile") else "E / Enter  ·  ") + str(names.get(prompt, "")) + ("  ·  Nút II: tạm dừng" if OS.has_feature("mobile") else "  ·  Esc: tạm dừng")
	if save_error != "":
		footer.text = save_error + "  ·  Esc: tạm dừng"
	elif notice != "":
		footer.text = notice + "  ·  Esc: tạm dừng"
	else:
		footer.text = hint

func _money(value: int) -> String:
	var digits := str(value)
	var result := ""
	while digits.length() > 3:
		result = "." + digits.right(3) + result
		digits = digits.left(digits.length() - 3)
	return digits + result

func _unhandled_input(event: InputEvent) -> void:
	if not in_game or modal != "" or not event.is_pressed() or event.is_echo():
		return
	if event.is_action_pressed("pause_game"):
		_pause()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("interact"):
		_interact_world()
		get_viewport().set_input_as_handled()

func _interact_world() -> void:
	if not in_game or modal != "":
		return
	var target: String = world.target()
	if target == "stall" and free.active():
		match free.data.phase:
			"prep": _prep()
			"shift": _order()
			"summary": _summary()
	elif target == "stall":
		match run.data.stage:
			"prep": _prep()
			"shift": _order()
			"summary": _summary()
	elif target == "thu":
		match run.data.stage:
			"thu": _thu()
			"complete": _complete()
			"reviewed": _reviewed()
			"question": _timestamp_review()
	elif target == "hanh":
		if run.data.stage == "sources":
			_question()
		elif run.data.stage == "question":
			_question_followup()
		else:
			_hanh()
	elif target == "binh":
		_binh_appointment()
	elif target == "phone":
		_lam_call()
	elif target == "side_board":
		_side_list()
	elif target == "gathering":
		_gathering()
	elif target in ["delayed", "on_time"]:
		_household(target)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and not event.is_echo() and in_game and modal != "":
		if modal == "settings":
			_leave_settings()
			get_viewport().set_input_as_handled()
		elif modal == "mix":
			_order()
			get_viewport().set_input_as_handled()
		elif modal in ["career_list", "career_task", "career_result", "bench", "bench_result", "achievements"]:
			_pause()
			get_viewport().set_input_as_handled()
		elif modal in ["prep", "order", "pause", "thu", "thu_context", "consent", "complete", "review", "review_confirm", "reviewed", "journal", "intro_end", "hanh", "household", "household_confirm", "household_recorded", "sources_summary", "question", "question_followup", "timestamp_review", "binh_appointment", "binh_scope", "binh_wide", "binh_recorded", "clock_start", "clock_detail", "clock_done", "summary_draft", "summary_correct", "summary_approve", "summary_shared", "lam_call", "lam_ready", "lam_example", "lam_reflection", "reflection_ready", "memory", "account", "account_preview", "scope_review", "scope_extra", "scope_done", "table_choice", "table_view", "verify_table", "recheck_scope", "packet_choice", "packet_confirm", "meeting_ready", "forum", "forum_confirm", "pilot_plan", "pilot_confirm", "pilot_result", "ending", "side_list", "side_detail", "side_preview", "side_done", "side_boundary", "free_summary", "free_receipts"]:
			_resume_world()
			get_viewport().set_input_as_handled()

func _prep() -> void:
	_open("prep")
	amounts = {"tea": 0, "milk": 0, "fruit": 0, "sugar": 0}
	_label("Chuẩn bị quầy", 17)
	var layout := HBoxContainer.new()
	column.add_child(layout)
	var purchases := VBoxContainer.new()
	purchases.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	layout.add_child(purchases)
	for id in Content.INGREDIENTS:
		var row := HBoxContainer.new()
		purchases.add_child(row)
		var item := Label.new()
		item.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		item.text = "%s · %s đ" % [Content.INGREDIENTS[id].name, _money(int(Content.INGREDIENTS[id].cost))]
		row.add_child(item)
		var minus := Button.new()
		minus.text = "−"
		row.add_child(minus)
		minus.pressed.connect(_adjust.bind(id, -1))
		if not first_focus:
			first_focus = true
			_focus(minus)
		var quantity := LineEdit.new()
		quantity.text = "0"
		quantity.max_length = 3
		quantity.custom_minimum_size.x = 35
		quantity.alignment = HORIZONTAL_ALIGNMENT_CENTER
		row.add_child(quantity)
		quantity_labels[id] = quantity
		quantity.text_changed.connect(_quantity_typed.bind(id))
		quantity.focus_exited.connect(_normalize_quantity.bind(id))
		var plus := Button.new()
		plus.text = "+"
		row.add_child(plus)
		plus.pressed.connect(_adjust.bind(id, 1))
	var forecast := Label.new()
	forecast.custom_minimum_size.x = 145
	forecast.add_theme_font_size_override("font_size", 10)
	forecast.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	var lines := PackedStringArray(["Dự báo & công thức"])
	for id in Content.RECIPES:
		var count := 0
		var price := 0
		for order in Content.ORDERS:
			if order.recipe == id:
				count += 1
				price = int(order.price)
		lines.append("%s · %d đơn\n%s\nVốn %s đ · Bán %s đ" % [
			Content.RECIPES[id].name, count, _ingredients(Content.RECIPES[id].items),
			_money(run.recipe_cost(id)), _money(price)])
	forecast.text = "\n".join(lines)
	layout.add_child(forecast)
	cost_label = _label("Chi phí: 0 đ", 11)
	if free.active():
		_label("Trong kho · " + _ingredients(free.stock()), 11)
	_button("Mua và mở ca", _buy)
	if free.active():
		_button("Kết ngày không mở ca", _close_shift)
	_button("Quay lại", _resume_world)

func _adjust(id: String, step: int) -> void:
	amounts[id] = clampi(int(amounts[id]) + step, 0, 999)
	quantity_labels[id].text = str(amounts[id])
	cost_label.text = "Chi phí: %s đ" % _money(run.purchase_cost(amounts))

func _quantity_typed(value: String, id: String) -> void:
	if value != "" and (not value.is_valid_int() or int(value) < 0):
		quantity_labels[id].text = str(amounts[id])
		return
	amounts[id] = clampi(int(value) if value != "" else 0, 0, 999)
	cost_label.text = "Chi phí: %s đ" % _money(run.purchase_cost(amounts))

func _normalize_quantity(id: String) -> void:
	if quantity_labels.has(id) and is_instance_valid(quantity_labels[id]):
		quantity_labels[id].text = str(amounts[id])

func _buy() -> void:
	var error: String = free.buy_and_open(amounts) if free.active() else run.buy_and_open(amounts)
	if error != "":
		cost_label.text = error
		return
	_save()
	_resume_world()

func _order() -> void:
	_open("order")
	var index: int = free.next_order() if free.active() else run.next_order()
	if index < 0:
		_close_shift()
		return
	_label("Đơn %d / 3" % (index + 1), 17)
	var order: Dictionary = FreePlay.order_at(int(free.data.day), index) if free.active() else Content.ORDERS[index]
	_label(order.request)
	_label("Chọn công thức rồi đong nguyên liệu. Công thức sai vẫn dùng nguyên liệu.", 11)
	for id in Content.RECIPES:
		var recipe: Dictionary = Content.RECIPES[id]
		_button("%s · %s" % [recipe.name, _ingredients(recipe.items)], _mix_start.bind(order.id, id))
	_button("Bỏ qua đơn", _skip.bind(order.id))
	_button("Kết ca sớm", _close_shift)
	_button("Quay lại", _resume_world)

func _mix_start(order_id: String, recipe: String) -> void:
	mix_amounts = Mixing.empty()
	_mix_panel(order_id, recipe)

func _mix_panel(order_id: String, recipe: String, message: String = "") -> void:
	_open("mix")
	_label("Pha · " + str(Content.RECIPES[recipe].name), 17)
	_label("Công thức · " + _ingredients(Content.RECIPES[recipe].items), 11)
	for id in Content.INGREDIENTS:
		var row := HBoxContainer.new()
		column.add_child(row)
		var name_label := Label.new()
		name_label.text = "%s · %d" % [Content.INGREDIENTS[id].name, int(mix_amounts[id])]
		name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(name_label)
		for step in [-1, 1]:
			var button := Button.new()
			button.text = "−" if step < 0 else "+"
			row.add_child(button)
			button.pressed.connect(_mix_adjust.bind(order_id, recipe, id, step))
	if message != "":
		_label(message, 11)
	_button("Hoàn tất pha", _mix_confirm.bind(order_id, recipe))
	_button("Chọn công thức khác", _order)

func _mix_adjust(order_id: String, recipe: String, id: String, step: int) -> void:
	mix_amounts[id] = clampi(int(mix_amounts[id]) + step, 0, 9)
	_mix_panel(order_id, recipe)

func _mix_confirm(order_id: String, recipe: String) -> void:
	var actual := Mixing.recipe_for(mix_amounts)
	if actual == "":
		_mix_panel(order_id, recipe, "Định lượng chưa khớp công thức. Hãy điều chỉnh trước khi phục vụ.")
		return
	_serve(order_id, actual)

func _ingredients(items: Dictionary) -> String:
	var parts := PackedStringArray()
	for id in items:
		parts.append("%s %d" % [Content.INGREDIENTS[id].name, int(items[id])])
	return ", ".join(parts)

func _serve(order_id: String, recipe: String) -> void:
	var result: String = free.serve(order_id, recipe) if free.active() else run.serve(order_id, recipe)
	if not result.begins_with("Hoàn tất") and not result.begins_with("Sai công thức"):
		notice = result
		_order_feedback(result)
		return
	_save()
	_order_feedback(result)

func _order_feedback(result: String) -> void:
	_open("feedback")
	_label(result, 15)
	var remaining: int = free.next_order() if free.active() else run.next_order()
	if remaining < 0:
		_button("Kết ca", _close_shift)
	else:
		_button("Đơn tiếp theo", _order)

func _skip(order_id: String) -> void:
	var skipped: bool = free.skip_order(order_id) if free.active() else run.skip_order(order_id)
	if not skipped:
		_order_feedback("Đơn này không còn mở.")
		return
	_save()
	_order_feedback("Đã bỏ qua đơn.")

func _close_shift() -> void:
	if free.active():
		free.close_shift()
	else:
		run.close_shift()
	_save()
	_summary()

func _summary() -> void:
	if free.active():
		_free_summary()
		return
	_open("summary")
	var result: Dictionary = run.summary()
	_label("Tổng kết ca", 17)
	_label("Hoàn tất %d  ·  Bỏ lỡ %d" % [result.served, result.missed])
	_label("Doanh thu %s đ  ·  Chi phí nhập %s đ" % [_money(result.revenue), _money(result.cost)])
	_label("Nguyên liệu đã dùng · %s đ" % _money(result.consumed_cost), 11)
	_label("Số dư %s đ" % _money(result.balance))
	_label("Còn lại  ·  " + _ingredients(run.data.stock), 11)
	match run.data.story_choices.intro_tone:
		"practical": _label("Minh: Mình phải tính cả phần hàng còn lại cho ca sau.", 11)
		"reflective": _label("Minh: Sổ đã có số tiền. Còn chuyện sau khi giao đồ, mình muốn hiểu thêm.", 11)
	_button("Tiếp tục", _after_summary)

func _free_summary() -> void:
	_open("free_summary")
	var result: Dictionary = free.summary()
	_label("Tổng kết ngày %d" % int(free.data.day), 17)
	_label("Hoàn tất %d  ·  Bỏ lỡ %d" % [result.served, result.missed])
	_label("Doanh thu %s đ  ·  Nhập hàng %s đ" % [_money(result.revenue), _money(result.cost)])
	_label("Nguyên liệu đã dùng · %s đ" % _money(result.consumed_cost), 11)
	_label("Số dư %s đ" % _money(result.balance))
	_label("Chuyển sang ngày sau · " + _ingredients(free.stock()), 11)
	_button("Qua ngày tiếp theo", _free_next_day, int(free.data.day) >= FreePlay.MAX_DAY)
	_button("Trở lại chợ", _resume_world)

func _free_next_day() -> void:
	if free.next_day():
		_save()
		_resume_world()

func _after_summary() -> void:
	run.visit_thu()
	_save()
	_resume_world()

func _thu() -> void:
	_open("thu")
	_label("Thu · Góc chợ", 17)
	_label("Thu: Phiếu ghi chuyến này đúng giờ. Lúc hàng tới, tôi đã lỡ buổi bán cho một hộ rồi.")
	_label("Minh: Chị nhận lúc nào? Tôi muốn ghi lại để lần sau còn đối chiếu.")
	_label("Thu: Anh định dùng dòng đó ở đâu?")
	_button("Xin phép ghi giờ nhận", _consent)
	_button("Hỏi thêm về chênh lệch", _thu_context)
	_button("Để sau", _resume_world)

func _thu_context() -> void:
	_open("thu_context")
	_label("Hai mốc thời gian", 17)
	_label("Thu: Trên phiếu là giờ hoàn tất chuyến. Tôi ghi lúc hàng tới chỗ tôi. Hai mốc ấy có thể khác nhau.")
	_label("Minh: Mình cần kiểm lại từng mốc trước khi kết luận.")
	_button("Xin phép ghi giờ nhận", _consent)
	_button("Quay lại", _thu)

func _consent() -> void:
	_open("consent")
	_label("Xin phép Thu", 17)
	_label("Minh: Tôi chỉ ghi giờ nhận của chuyến hôm nay để mình đối chiếu riêng. Nếu cần dùng ở chỗ khác, tôi sẽ hỏi lại.")
	_label("Thu: Vậy được. Ghi giờ nhận thôi. Tên người mua của tôi để ngoài sổ.")
	_button("Ghi nhận với sự đồng ý của Thu", _record_clue)
	_focus(_button("Để sau", _resume_world))

func _record_clue() -> void:
	run.record_consent(true)
	_save()
	_complete()

func _complete() -> void:
	_open("complete")
	_label("Đã ghi nhận manh mối", 17)
	_label("Giờ trên phiếu và lời kể của Thu có chênh lệch. Cần thêm nguồn đối chiếu trước khi kết luận.")
	_label("Mục tiêu tiếp theo · Đối chiếu chứng từ được cho phép.")
	_button("Xem chuyến trước với Thu", _review)
	_button("Trở lại chợ", _resume_world)

func _review() -> void:
	_open("review")
	_label("Một buổi bán lỡ", 17)
	_label("Thu: Chuyến trước cũng vậy. Tôi đợi tới lúc người đặt hàng chuyển sang việc khác. Tôi phải chia lại phần hàng.")
	_label("Minh: Trên phiếu ghi giờ hoàn tất chuyến. Giờ nhận là lúc chị tự ghi.")
	_label("Thu: Tôi chỉ muốn nói về chuyến này thôi.")
	_button("Xin phép xem riêng mốc của chuyến trước", _review_confirm)
	_button("Hẹn sau ca", _resume_world)

func _review_confirm() -> void:
	_open("review_confirm")
	_label("Phạm vi đối chiếu", 17)
	_label("Minh: Tôi ghi riêng hai mốc của chuyến trước để phân biệt giờ hoàn tất và giờ nhận nhé?")
	_label("Thu: Được. Chỉ hai mốc đó thôi, không ghi tên người mua.")
	_button("Xác nhận ghi hai mốc riêng", _confirm_review)
	_focus(_button("Để sau", _resume_world))

func _confirm_review() -> void:
	if run.review_delivery():
		_save()
	_reviewed()

func _reviewed() -> void:
	_open("reviewed")
	_label("Đã phân biệt hai mốc", 17)
	_label("Sổ riêng · Phiếu ghi giờ hoàn tất chuyến. Thu ghi giờ nhận hàng.")
	_label("Minh: Một chuyến chưa đủ để kết luận. Mình cần hỏi thêm những hộ muốn đối chiếu.")
	_label("Mục tiêu tiếp theo · Tìm nguồn độc lập được cho phép.", 11)
	_button("Trở lại chợ", _resume_world)

func _hanh() -> void:
	_open("hanh")
	_label("Hạnh · Những cửa hàng khác", 17)
	_label("Hạnh: Có hai hộ muốn kể. Một hộ khác chưa tiện vì còn làm ăn với bên giao hàng.")
	_label("Minh: Cháu sẽ hỏi từng người. Ai không muốn tham gia thì cháu không ghi gì.")
	if run.data.household_evidence.introduced:
		_button("Trở lại chợ", _resume_world)
	else:
		_button("Nhờ Hạnh giới thiệu", _introduce_households)
		_button("Để sau", _resume_world)

func _introduce_households() -> void:
	if run.introduce_households():
		_save()
	_resume_world()

func _household(id: String) -> void:
	if not Content.HOUSEHOLDS.has(id):
		return
	_open("household")
	_label("Hộ thứ nhất" if id == "delayed" else "Hộ thứ hai", 17)
	_label("Hộ: Hôm đó hàng đến sau lúc tôi định bán buổi sáng." if id == "delayed" else "Hộ: Chuyến hôm đó tới đúng giờ tôi dự tính. Tôi cũng muốn anh biết có những chuyến như vậy.")
	_label("Minh: Anh chị có muốn cho tôi ghi hai mốc giờ để đối chiếu riêng không?")
	_button("Xem phạm vi đồng ý", _household_confirm.bind(id))
	_button("Để sau", _resume_world)

func _household_confirm(id: String) -> void:
	_open("household_confirm")
	_label("Xin phép ghi hai mốc", 17)
	_label("Hộ: Anh ghi giờ dự kiến và giờ nhận thôi. Đừng ghi tên cửa hàng hay người mua.")
	_label("Minh: Tôi giữ trong sổ riêng. Nếu mang đi họp, tôi sẽ hỏi lại.")
	_button("Xác nhận ghi riêng", _record_household.bind(id))
	_focus(_button("Để sau", _resume_world))

func _record_household(id: String) -> void:
	if not run.record_household(id):
		_resume_world()
		return
	_save()
	_open("household_recorded")
	_label("Đã ghi mốc được cho phép", 17)
	_label(_household_line(id))
	_button("Trở lại chợ", _resume_world)

func _household_line(id: String) -> String:
	var entry: Dictionary = Content.HOUSEHOLDS[id]
	return "Dự kiến %s · Nhận %s. %s" % [entry.planned, entry.received, entry.description]

func _sources_summary() -> void:
	_open("sources_summary")
	_label("Bảng đối chiếu riêng", 17)
	_label("Thu · Phiếu ghi giờ hoàn tất; Thu ghi giờ nhận. Hai mốc chưa cho biết nguyên nhân.", 11)
	for id in run.data.household_evidence.sources:
		_label(_household_line(id), 11)
	_label("Hạnh: Có chuyến trễ, có chuyến đúng giờ. Cứ giữ cả hai trong sổ.")
	_label("Minh: Mình chưa biết nguyên nhân. Cần hỏi thêm về thứ tự giao hoặc kiểm lại các mốc.")
	if run.data.stage == "sources":
		_button("Chọn câu hỏi đầu tiên", _question)
	_button("Trở lại chợ", _resume_world)

func _question() -> void:
	_open("question")
	_label("Câu hỏi đầu tiên", 17)
	_label("Minh: Mình nên bắt đầu từ đâu? Thứ tự xe đi hay những mốc giờ chưa khớp?")
	_button("Xem lại bảng đối chiếu", _sources_summary)
	_button("Hỏi về thứ tự điểm dừng", _choose_question.bind("process"))
	_button("Kiểm lại giờ nhận với Thu", _choose_question.bind("timestamps"))
	_button("Để sau", _resume_world)

func _choose_question(route: String) -> void:
	if not run.choose_question(route):
		return
	_save()
	_question_followup()

func _question_followup() -> void:
	_open("question_followup")
	_label("Hướng tìm hiểu", 17)
	if run.data.first_question.route == "process":
		_label("Minh: Tôi sẽ hỏi Bình về cách đổi thứ tự điểm dừng.")
		_label("Hạnh: Hỏi phần anh ấy trực tiếp làm. Chuyện ngoài ca thì để người có trách nhiệm trả lời.")
	else:
		_label("Minh: Tôi kiểm lại giờ nhận với Thu trước.")
		if not run.data.first_question.timestamps_checked:
			_label("Hạnh: Cháu hỏi lại Thu ở góc chợ nhé.")
			_button("Trở lại chợ", _resume_world)
			return
		_label("Thu đã xác nhận cách ghi mốc. Cuộc hẹn với Bình có thể bắt đầu.")
	_label("Minh: Mình có dấu hiệu lặp lại. Muốn biết vì sao, phải kiểm tra thêm.")
	_button("Chốt cuộc hẹn với Bình", _schedule_binh)
	_button("Để sau", _resume_world)

func _timestamp_review() -> void:
	_open("timestamp_review")
	_label("Kiểm lại mốc giờ", 17)
	_label("Thu: Tôi nhớ có một dòng anh đang đặt nhầm chỗ.")
	_label("Thu: Giờ trên phiếu là lúc hoàn tất chuyến. Dòng của tôi là lúc nhận hàng.")
	_label("Minh: Tôi sửa nhãn trong sổ riêng theo phần chị đã cho phép.")
	if not run.data.first_question.timestamps_checked:
		_button("Xác nhận nhãn mốc giờ", _check_timestamps)
	else:
		_button("Trở lại chợ", _resume_world)
	_button("Để sau", _resume_world)

func _check_timestamps() -> void:
	if run.check_timestamps():
		_save()
	_resume_world()

func _schedule_binh() -> void:
	if run.schedule_binh():
		_save()
	_resume_world()

func _binh_appointment() -> void:
	if run.data.stage == "clocks":
		_clock_done()
		return
	if run.data.stage == "testimony":
		_clock_start()
		return
	_open("binh_appointment")
	_label("Bình · Điểm giao nhận", 17)
	_label("Bình: Tôi có ít phút trước khi về. Anh muốn hỏi chuyến nào?")
	_label("Minh: Chuyến điểm dừng nhỏ bị chuyển xuống cuối. Tôi muốn hiểu lúc đó anh nhận lịch thế nào.")
	_label("Bình: Tôi nhận thứ tự điểm dừng cho ca của mình. Hôm ấy có lô lớn cần giao trước. Tôi theo lịch mới, tới nơi thì người nhận đang bận việc khác.")
	_button("Xin ghi cách nhận lịch của ca này", _binh_scope)
	_button("Hỏi về toàn bộ các tuyến", _binh_wide)
	_button("Hẹn lại sau ca", _resume_world)

func _binh_wide() -> void:
	_open("binh_wide")
	_label("Bình: Tôi không biết tất cả các tuyến. Nếu cần phần đó, anh nên hỏi người vận hành.")
	_button("Hỏi về ca anh trực tiếp phụ trách", _binh_scope)
	_button("Hẹn lại", _resume_world)

func _binh_scope() -> void:
	_open("binh_scope")
	_label("Phạm vi lời kể", 17)
	_label("Minh: Tôi có thể ghi cách nhận lịch trong ca anh vừa kể vào sổ riêng không?")
	_label("Bình: Ghi cách làm thôi. Tôi cần đọc lại phần anh viết trước khi đem nói với nhóm.")
	_button("Xác nhận ghi riêng phần quy trình", _record_binh)
	_focus(_button("Để sau", _resume_world))

func _record_binh() -> void:
	if run.record_binh_process():
		_save()
	_binh_recorded()

func _binh_recorded() -> void:
	_open("binh_recorded")
	_label("Đã ghi lời kể riêng", 17)
	_label("Bình nhận lịch đã đổi và làm theo thứ tự mới trong ca anh phụ trách.")
	_label("Phạm vi · Ghi riêng. Chưa được phép trình bày với nhóm.", 11)
	_label("Mục tiêu tiếp theo · Đối chiếu hai mốc giờ.", 11)
	_button("Bắt đầu đối chiếu", _clock_start)
	_button("Trở lại chợ", _resume_world)

func _clock_start() -> void:
	_open("clock_start")
	_label("Hai chiếc đồng hồ", 17)
	_label("Thu và Bình cùng xem những dòng đã được phép đối chiếu riêng.")
	_label("Minh: Mình hỏi ai trước để sửa nhãn từng mốc?")
	if not run.data.clock_review.has("thu"):
		_button("Hỏi Thu về giờ nhận", _clock_detail.bind("thu"))
	if not run.data.clock_review.has("binh"):
		_button("Hỏi Bình về thứ tự giao", _clock_detail.bind("binh"))
	_button("Để sau", _resume_world)

func _clock_detail(person: String) -> void:
	if run.data.stage != "testimony" or person not in ["thu", "binh"] or run.data.clock_review.has(person):
		return
	_open("clock_detail")
	_label("Mốc của Thu" if person == "thu" else "Thứ tự của Bình", 17)
	if person == "thu":
		_label("Thu: Tôi xác nhận được lúc hàng tới chỗ tôi. Khoảng trước đó tôi không nhìn thấy.")
		_label("Minh: Tôi ghi là giờ nhận hàng. Thời gian trước đó còn chưa rõ.")
	else:
		_label("Bình: Tôi xác nhận được thứ tự tôi đi. Tôi chưa chắc phút nào người nhận bắt đầu kiểm hàng.")
		_label("Minh: Tôi ghi là thứ tự điểm dừng. Giờ bắt đầu kiểm hàng còn chưa rõ.")
	_button("Xác nhận nhãn mốc", _confirm_clock.bind(person))
	_button("Để sau", _resume_world)

func _confirm_clock(person: String) -> void:
	if not run.confirm_clock(person):
		return
	_save()
	if run.data.stage == "clocks":
		_clock_done()
	else:
		_clock_start()

func _clock_done() -> void:
	_open("clock_done")
	_label("Đã đối chiếu hai mốc", 17)
	_label("Thu xác nhận giờ nhận. Bình xác nhận thứ tự điểm dừng. Thời gian bắt đầu kiểm hàng vẫn chưa rõ.")
	_label("Minh: Mình để trống phần chưa biết. Điền đại cho kín bảng chỉ làm lần sau khó kiểm hơn.")
	_label("Mục tiêu tiếp theo · Bình đọc lại bản tóm tắt.", 11)
	_button("Xem bản tóm tắt", _summary_draft)
	_button("Trở lại chợ", _resume_world)

func _summary_draft() -> void:
	if run.data.stage != "clocks":
		_summary_shared()
		return
	_open("summary_draft")
	_label("Phạm vi lời kể", 17)
	_label("Bình đọc bản nháp: Bỏ dòng giờ tôi rời nhà nhé. Nó chẳng giúp giải thích thứ tự giao hàng.")
	_label("Bản nháp còn câu dễ hiểu nhầm rằng Bình tự đổi lịch.", 11)
	if run.data.summary_review == "unset":
		_button("Bỏ chi tiết riêng theo yêu cầu", _redact_summary)
	elif run.data.summary_review == "redacted":
		_button("Sửa câu mô tả lịch", _summary_correct)
	else:
		_button("Xin Bình duyệt bản sửa", _summary_approve)
	_button("Hẹn lại", _resume_world)

func _redact_summary() -> void:
	if run.redact_summary():
		_save()
	_summary_draft()

func _summary_correct() -> void:
	_open("summary_correct")
	_label("Sửa bản tóm tắt", 17)
	_label("Bình: Câu này nghe như tôi tự đổi lịch. Anh viết lại là tôi nhận lịch đã đổi.")
	_label("Minh: Tôi sửa rồi. Anh đọc lại giúp tôi.")
	_button("Xác nhận câu đã sửa", _correct_summary)
	_button("Hẹn lại", _resume_world)

func _correct_summary() -> void:
	if run.correct_summary():
		_save()
	_summary_draft()

func _summary_approve() -> void:
	_open("summary_approve")
	_label("Bản tóm tắt đã sửa", 17)
	_label("Bình nhận lịch đã đổi và theo thứ tự mới trong ca anh phụ trách.")
	_label("Bình: Tôi đồng ý cho nhóm mình dùng bản này. Đừng ghi như thể tôi biết cách tính cả tuyến.")
	_button("Xác nhận phạm vi nhóm trao đổi", _approve_summary)
	_button("Để sau", _resume_world)

func _approve_summary() -> void:
	if run.approve_summary():
		_save()
	_summary_shared()

func _summary_shared() -> void:
	_open("summary_shared")
	_label("Bản tóm tắt được duyệt", 17)
	_label("Bình nhận lịch đã đổi trong ca anh phụ trách.")
	_label("Phạm vi · Nhóm trao đổi. Không có lịch cá nhân hay thông tin khách khác.", 11)
	_button("Trở lại chợ", _resume_world)

func _lam_call() -> void:
	match run.data.stage:
		"scoped": _table_choice()
		"table": _table_view()
		"recheck": _recheck_scope()
		"verified": _packet_choice()
		"meeting": _meeting_ready()
		_: pass
	if run.data.stage in ["scoped", "table", "recheck", "verified", "meeting"]:
		return
	if run.data.stage == "account_done":
		_scope_review()
		return
	if run.data.stage == "memory_done":
		_account()
		return
	if run.data.stage == "reflection_ready":
		_memory()
		return
	if run.data.stage == "compared":
		_lam_comparison()
		return
	if run.data.stage == "lam_ready":
		_lam_ready()
		return
	_open("lam_call")
	_label("Gọi Lâm", 17)
	_label("Lâm: Minh à? Tôi có ít phút. Cậu cần trao đổi chuyện gì?")
	_button("Hỏi tiêu chí xếp lịch của chuyến nhỏ", _contact_lam.bind("scope"))
	_button("Nói mình từng góp phần làm công cụ", _contact_lam.bind("responsibility"))
	_button("Gọi sau", _resume_world)

func _contact_lam(opening: String) -> void:
	if run.contact_lam(opening):
		_save()
	_lam_ready()

func _lam_ready() -> void:
	_open("lam_ready")
	_label("Hẹn trao đổi với Lâm", 17)
	if run.data.lam_opening == "scope":
		_label("Minh: Tôi muốn hỏi tiêu chí xếp lịch khi một đơn nhỏ bị dời.")
		_label("Lâm: Tôi trả lời được ở mức quy trình chung. Gửi tôi phạm vi chuyến anh đang xem.")
	else:
		_label("Minh: Tôi nghĩ cách tính này có liên quan đến công cụ mình từng làm.")
		_label("Lâm: Tôi sẽ giải thích tiêu chí hiện nay. Chuyện cũ mình nói sau khi xem đúng phạm vi.")
	_label("Minh: Tôi sẽ gửi câu hỏi cụ thể. Tôi không cần hồ sơ khách hàng.")
	_label("Lâm: Được. Mình hẹn một buổi trao đổi về cách xếp lịch.")
	_button("Xem ví dụ xếp chuyến", _lam_comparison)
	_button("Trở lại chợ", _resume_world)

func _lam_comparison() -> void:
	_open("lam_example")
	_label("Thước đo chung", 17)
	_label("Lâm: Nếu xe gần đầy, chi phí chia cho mỗi đơn thấp hơn. Nhiều hộ giữ được giá giao ổn định.")
	_label("Minh: Khi điểm nhỏ bị dời, lịch sử đúng giờ của nó cũng xấu đi?")
	_label("Lâm: Có thể. Tiêu chí đúng giờ giúp dự báo chuyến sau, nhưng cần biết độ trễ đến từ đâu.")
	if run.data.stage == "lam_ready":
		_button("Theo một đơn nhỏ", _compare_example.bind("small_order"))
		_button("So chi phí ghép chuyến", _compare_example.bind("cost"))
	else:
		if run.data.lam_example == "small_order":
			_label("Lâm: Trong ví dụ này, điểm đúng giờ giảm. Nếu các yếu tố khác giữ nguyên, đơn có thể lại xuống cuối.")
		else:
			_label("Lâm: Giữ chỗ cho đơn nhỏ có thể phải chờ thêm hoặc chạy chưa đủ tải. Mình cần tính khoản đó.")
		_label("Minh: Tôi cần nhìn cả chi phí và những chuyến đã bị dời.")
		if run.data.stage == "compared":
			_button("Hỏi về quyền yêu cầu xem lại", _lam_reflection)
		else:
			_button("Xem câu hỏi trách nhiệm", _reflection_ready)
	_button("Trở lại chợ", _resume_world)

func _compare_example(example: String) -> void:
	if run.compare_example(example):
		_save()
	_lam_comparison()

func _lam_reflection() -> void:
	_open("lam_reflection")
	_label("Đường về của một lời phản ánh", 17)
	_label("Minh: Nếu người nhận thấy lịch bị dời nhiều lần, họ hỏi ai để xem lại?")
	_label("Lâm: Họ có thể báo qua đầu mối hợp đồng. Với một hộ mua ít, đường đó chưa rõ.")
	_button("Hỏi phạm vi áp dụng của tiêu chí", _ask_responsibility.bind("scope"))
	_button("Nói về quyết định mình từng ký", _ask_responsibility.bind("decision"))
	_button("Để sau", _resume_world)

func _ask_responsibility(question: String) -> void:
	if run.ask_responsibility(question):
		_save()
	_reflection_ready()

func _reflection_ready() -> void:
	_open("reflection_ready")
	_label("Nhớ lại quyết định cũ", 17)
	if run.data.responsibility_question == "scope":
		_label("Minh: Tôi nhận ra cấu trúc ưu tiên này. Phần nào từ công cụ cũ còn được áp dụng?")
		_label("Lâm: Mình cần xem lại phần tiêu chí hiện dùng và phần đối tác đã điều chỉnh.")
	else:
		_label("Minh: Tôi từng đồng ý dùng cách xếp này khi nhóm nhỏ đã báo chênh lệch.")
	_label("Lâm: Chúng ta cần nhìn lại điều mình biết lúc ấy và phần đối tác điều chỉnh sau này.")
	_label("Minh: Tôi sẽ viết lại phần mình đã biết trước khi đề nghị ai trả lời thêm.")
	_label("Mục tiêu tiếp theo · Xem lại chữ ký cũ.", 11)
	_button("Xem lại bản duyệt", _memory)
	_button("Trở lại chợ", _resume_world)

func _memory() -> void:
	_open("memory")
	_label("Chữ ký cũ", 17)
	_label("Đồng nghiệp: Thời gian trung bình giảm rồi. Nhóm đối tác nhỏ bị dời nhiều hơn. Mình có kiểm riêng không?")
	_label("Minh khi ấy: Tôi thấy rồi. Cho chạy thêm một kỳ. Khi đủ số liệu, mình sẽ xem nhóm đó.")
	_label("Lâm khi ấy: Nếu chờ thêm, hợp đồng mới phải lùi. Tôi cần biết ai nhận phần rà soát.")
	_label("Minh hiện tại: Tôi đã ký. Tôi không ghi ai theo dõi lời hẹn. Sau đó tôi cũng không hỏi lại.")
	_button("Ghi lại điều mình đã biết", _confirm_memory)
	_button("Để sau", _resume_world)

func _confirm_memory() -> void:
	if run.confirm_memory():
		_save()
	_account()

func _account() -> void:
	_open("account")
	_label("Nói phần của mình", 17)
	_label("Hạnh: Cháu muốn nói với mọi người thế nào? Có người cần nghe trực tiếp, có người muốn đọc trước.")
	_button("Nói trực tiếp với nhóm", _account_preview.bind("conversation"))
	_button("Viết để mọi người đọc trước", _account_preview.bind("written"))
	_button("Để sau", _resume_world)

func _account_preview(mode: String) -> void:
	_open("account_preview")
	if mode == "conversation":
		_label("Trao đổi trực tiếp", 17)
		_label("Thu: Anh nói rõ anh đã biết gì lúc ký nhé.")
		_label("Minh: Tôi biết đơn nhỏ bị dời nhiều hơn. Tôi vẫn đồng ý chờ, và không giao ai theo dõi.")
	else:
		_label("Bản trình bày của Minh", 17)
		_label("Tôi biết nhóm đơn nhỏ bị dời nhiều hơn. Tôi đồng ý chờ thêm một kỳ và chưa giao ai theo dõi.")
		_label("Thu: Tôi sẽ đọc phần của anh trước. Chỗ nào nói thay tôi, tôi sẽ yêu cầu sửa.")
	_label("Hạnh: Ai muốn góp ý thì có chỗ để nói.")
	_button("Xác nhận nhóm đã nhận phần trình bày", _confirm_account.bind(mode))
	_button("Chọn cách khác", _account)

func _confirm_account(mode: String) -> void:
	if run.account_to_group(mode):
		_save()
	_scope_review()

func _scope_review() -> void:
	_open("scope_review")
	_label("Những gì được dùng", 17)
	match run.data.scope_review:
		"unset":
			_label("Thu: Tôi đồng ý cho nhóm đọc giờ nhận của hai chuyến này. Tên người mua để ngoài bản họp.")
			_label("Minh: Chị có muốn xem bản không tên trước chứ? Thu: Có.")
			_button("Xác nhận phạm vi với Thu", _scope_step.bind("thu_group"))
		"thu_group":
			_label("Bình: Bản của tôi chỉ có thứ tự điểm dừng và lúc đổi lịch trong ca tôi phụ trách.")
			_label("Hạnh: Hộ thứ hai vừa rút dòng của họ khỏi bản trình bày. Mình bỏ dòng đó.")
			_button("Loại nguồn đã rút khỏi bản họp", _scope_step.bind("filtered"))
		"filtered":
			_label("Minh: Mình cần điều chỉnh kết luận theo những nguồn còn được phép.")
			_button("Thu hẹp nhận xét theo nguồn còn lại", _scope_step.bind("narrow"))
			_button("Hỏi thêm quyền dùng mốc của hộ thứ nhất", _scope_extra)
	_button("Hẹn lại", _resume_world)

func _scope_extra() -> void:
	_open("scope_extra")
	_label("Xin phép bổ sung", 17)
	_label("Minh: Anh chị có cho nhóm trao đổi đọc hai mốc của chuyến này, không kèm tên không?")
	_label("Hộ: Được, chỉ hai mốc đó cho nhóm thôi.")
	_button("Xác nhận phạm vi bổ sung", _scope_step.bind("extra"))
	_button("Để sau", _resume_world)

func _scope_step(step: String) -> void:
	if run.review_scope(step):
		_save()
	if run.data.stage == "scoped":
		_scope_done()
	else:
		_scope_review()

func _scope_done() -> void:
	_open("scope_done")
	_label("Phạm vi đã rà", 17)
	_label("Thu · Giờ nhận được phép dùng trong nhóm. Bình · Thứ tự điểm dừng trong ca phụ trách.")
	if run.data.scope_review == "extra":
		_label("Hộ thứ nhất · Hai mốc được phép dùng trong nhóm.")
	_label("Dòng đã rút không có trong bản trình bày. Kết luận giới hạn ở các chuyến còn nguồn.")
	_label("Mục tiêu tiếp theo · Lập bảng đối chiếu.", 11)
	_button("Lập bảng đối chiếu", _table_choice)
	_button("Trở lại chợ", _resume_world)

func _table_choice() -> void:
	_open("table_choice")
	_label("Bảng đối chiếu", 17)
	_label("Minh: Mỗi dòng cần có nguồn, mốc giờ và phần còn chưa rõ.")
	_button("Xếp theo ngày giao", _arrange_table.bind("date"))
	_button("Xếp theo nhóm chuyến", _arrange_table.bind("route"))
	_button("Để sau", _resume_world)

func _arrange_table(order: String) -> void:
	if run.arrange_table(order):
		_save()
	_table_view()

func _table_view() -> void:
	_open("table_view")
	_label("Bảng theo ngày" if run.data.table_order == "date" else "Bảng theo nhóm chuyến", 17)
	if run.data.table_order == "date":
		_label("Chuyến trước · Thu ghi giờ nhận. Giờ bắt đầu kiểm hàng chưa rõ.", 11)
		_label("Chuyến hôm nay · Thu ghi giờ nhận. Bình chỉ xác nhận thứ tự ca mình phụ trách.", 11)
	else:
		_label("Nhóm đổi thứ tự · Bình xác nhận lịch đã đổi trong ca phụ trách.", 11)
		_label("Mốc nhận · Thu xác nhận hai chuyến. Giờ người nhận ký sau khi Bình đi vẫn chưa rõ.", 11)
	if run.data.scope_review == "extra":
		_label("Hộ thứ nhất · Dự kiến %s, nhận %s." % [Content.HOUSEHOLDS.delayed.planned, Content.HOUSEHOLDS.delayed.received], 11)
	if run.data.scope_review != "extra":
		_label("Thiếu dòng đối chứng được phép chia sẻ cho nhóm.", 11)
	_label("Thu: Giữ cả chuyến đúng giờ khi có quyền dùng nguồn đối chứng." if run.data.table_order == "date" else "Bình: Mỗi chuyến chỉ ghi phần tôi trực tiếp phụ trách.", 11)
	_label("Hạnh: Bản họp chỉ giữ phần đã được cho phép.")
	if run.data.stage == "scoped":
		_button("Lưu cách xếp bảng", _table_choice)
	elif run.data.stage == "table":
		_button("Mời mọi người kiểm tra", _verify_table)
	_button("Trở lại chợ", _resume_world)

func _verify_table() -> void:
	_open("verify_table")
	_label("Điều chưa biết", 17)
	_label("Thu: Tôi xác nhận giờ nhận của mình. Chuyến khác tôi không biết.")
	_label("Bình: Tôi xác nhận thứ tự điểm dừng. Tôi không biết giờ người nhận ký sau khi tôi đi.")
	if run.data.scope_review == "extra":
		_label("Hạnh: Hộ thứ nhất vừa rút quyền dùng dòng của họ trong bản họp.")
	else:
		_label("Hạnh: Các hộ chưa cho phép dùng thêm dòng nào trong bản họp.")
	_button("Ghi giới hạn và cập nhật bảng", _confirm_table)
	_button("Hẹn lại", _resume_world)

func _confirm_table() -> void:
	if not run.verify_sources():
		return
	_save()
	if run.data.stage == "recheck":
		_recheck_scope()
	else:
		_packet_choice()

func _recheck_scope() -> void:
	_open("recheck_scope")
	_label("Cập nhật phạm vi", 17)
	_label("Minh: Tôi bỏ dòng đã rút khỏi bản họp. Lịch sử xác minh riêng vẫn được giữ.")
	_label("Hạnh: Giờ còn Thu và Bình. Mình ghi rõ phần thiếu đối chứng.")
	_button("Thu hẹp kết luận và xác nhận", _narrow_table)
	_button("Hẹn lại", _resume_world)

func _narrow_table() -> void:
	if run.narrow_after_withdrawal():
		_save()
	_packet_choice()

func _packet_choice() -> void:
	_open("packet_choice")
	_label("Bản tổng hợp", 17)
	_label("Minh: Trong các chuyến đã kiểm tra, lịch có thể bị dời lặp lại. Mình cần kiểm thêm trước khi kết luận rộng hơn.")
	_button("Chuẩn bị bản ngắn cho buổi họp", _packet_confirm.bind("short"))
	_button("Chuẩn bị bản có phụ lục cho nhóm", _packet_confirm.bind("appendix"))
	_button("Để sau", _resume_world)

func _packet_confirm(packet: String) -> void:
	_open("packet_confirm")
	_label("Xác nhận phạm vi gửi", 17)
	_label("Thu và Bình: Nhóm trao đổi, gồm Lâm, có thể đọc phần tóm tắt đã duyệt.")
	_label("Hạnh: Bản họp dùng phần tổng hợp. Phụ lục chỉ có các dòng được phép cho nhóm." if packet == "appendix" else "Hạnh: Bản ngắn giữ câu hỏi và giới hạn của các nguồn.")
	if packet == "appendix" and run.data.scope_review == "extra":
		_label("Minh: Tôi chỉ đưa phần Thu và Bình đã duyệt vào phụ lục.")
	_button("Xác nhận gửi bản này", _prepare_meeting.bind(packet))
	_button("Chọn lại", _packet_choice)

func _prepare_meeting(packet: String) -> void:
	if run.prepare_meeting(packet):
		_save()
	_meeting_ready()

func _meeting_ready() -> void:
	_open("meeting_ready")
	_label("Hẹn buổi đối thoại", 17)
	_label("Lâm: Tôi đọc được câu hỏi về vòng lặp. Anh muốn buổi họp quyết định điều gì?")
	_label("Minh: Tôi muốn bàn một cách thử lịch nhận có xác nhận. Các hộ sẽ tự chọn tham gia.")
	_label("Lâm: Tôi có thể dự và giải thích chi phí, giới hạn vận hành.")
	_label("Bản đã chọn · " + ("Có phụ lục cho nhóm" if run.data.meeting_packet == "appendix" else "Bản ngắn"), 11)
	_label("Người muốn dự · Minh, Hạnh, Thu, Bình, Lâm. Các hộ tự quyết định tham gia.", 11)
	_button("Vào buổi đối thoại", _gathering)
	_button("Trở lại chợ", _resume_world)

func _gathering() -> void:
	match run.data.stage:
		"meeting": _forum()
		"dialogue_done": _pilot_plan()
		"pilot_ready": _pilot_result()
		"pilot_reviewed", "ending": _ending()

func _forum() -> void:
	_open("forum")
	_label("Buổi đối thoại ở chợ", 17)
	_label("Hạnh: Ai muốn nói thì nói phần mình biết. Mình dùng bảng đã được cho phép.")
	_label("Minh: Tôi góp phần làm tiêu chí ưu tiên. Tôi biết đơn nhỏ bị dời nhiều hơn và vẫn đồng ý chờ.")
	_label("Thu: Hàng tới muộn khiến tôi phải đổi việc bán.")
	_label("Bình: Khi người nhận đang bận, cả tuyến có thể phải chờ.")
	_label("Lâm: Ghép đơn lớn giúp giảm chi phí. Khi đổi lịch, ai xác nhận điểm dừng?")
	_button("Hỏi chi phí của tuyến thử", _forum_confirm.bind("cost"))
	_button("Hỏi đầu mối xem lại lịch", _forum_confirm.bind("review"))
	_button("Hẹn lại", _resume_world)

func _forum_confirm(question: String) -> void:
	_open("forum_confirm")
	_label("Ghi đề xuất của nhóm", 17)
	if question == "cost":
		_label("Lâm: Có thể tính riêng chi phí chờ và chạy thêm trong phạm vi thử.")
	else:
		_label("Lâm: Tôi có thể nhận phần rà soát phía vận hành. Nhóm cần đầu mối nhận phản ánh ở chợ.")
	_label("Hạnh: Mình ghi hai việc ấy vào đề xuất. Các hộ tự chọn tham gia.")
	_button("Xác nhận nhóm đã thống nhất thử", _conclude_forum.bind(question))
	_button("Quay lại", _forum)

func _conclude_forum(question: String) -> void:
	if run.conclude_dialogue(question):
		_save()
	_pilot_plan()

func _pilot_plan() -> void:
	_open("pilot_plan")
	_label("Một tuyến thử", 17)
	_label("Thu: Tôi có thể xác nhận giờ nhận của mình. Bình: Tôi ghi thời gian chờ trong ca tôi phụ trách.")
	_label("Hạnh: Cần chốt người báo lịch, người nhận phản ánh và ngày xem lại.")
	_button("Giữ lịch quầy, thử nhóm nhỏ", _pilot_confirm.bind("stall"))
	_button("Dành một buổi phối hợp", _pilot_confirm.bind("coordination"))
	_button("Kiểm mốc còn thiếu trước", _pilot_confirm.bind("verification"))
	_button("Để sau", _resume_world)

func _pilot_confirm(focus: String) -> void:
	_open("pilot_confirm")
	_label("Chốt phạm vi thử", 17)
	match focus:
		"stall": _label("Minh: Tôi giữ lịch quầy, theo dõi nhóm nhỏ. Hạnh: Mình xem lại trước khi mở rộng.")
		"coordination": _label("Minh: Tôi báo trước buổi đóng quầy để phối hợp. Thu: Tôi sẽ hỏi người muốn nhận phần thay ca.")
		"verification": _label("Minh: Tôi kiểm lại mốc còn thiếu. Bình: Tôi cùng xem giờ chờ trong ca mình phụ trách.")
	_label("Hạnh nhận đầu mối phản ánh ở chợ. Lâm nhận rà soát phía vận hành. Thu xác nhận giờ nhận. Nhóm hẹn xem lại cuối đợt thử.")
	_button("Xác nhận những người tự nguyện tham gia", _agree_pilot.bind(focus))
	_button("Chọn lại", _pilot_plan)

func _agree_pilot(focus: String) -> void:
	if run.agree_pilot(focus):
		_save()
	_pilot_result()

func _pilot_result() -> void:
	_open("pilot_result")
	_label("Chuyến hàng chưa đúng hẹn", 17)
	_label("Thu: Hàng vẫn tới muộn. Lần này tôi biết trước để báo người mua.")
	_label("Bình: Tôi đã ghi phần chờ ở điểm dừng.")
	_label("Minh: Mình ghi cả chuyến chưa đạt và chi phí phát sinh.")
	match run.data.pilot_focus:
		"stall": _label("Minh: Quầy giữ lịch. Nhóm nhỏ tiếp tục theo dõi.")
		"coordination": _label("Minh: Quầy đã báo trước buổi đóng để phối hợp. Nhóm ghi cả thời gian thay ca.")
		"verification": _label("Minh: Mình giữ kết luận ở các chuyến đã kiểm tra. Mốc thiếu vẫn chưa rõ.")
	_label("Lâm: Tôi đồng ý một buổi rà soát tiếp trong phạm vi này. Hạnh hỏi lại các hộ muốn tiếp tục.")
	_button("Xác nhận tổng kết và lựa chọn của nhóm", _review_pilot)
	_button("Để sau", _resume_world)

func _review_pilot() -> void:
	if run.review_pilot():
		_save()
	_ending()

func _ending() -> void:
	_open("ending")
	_label("Ngày mở cửa", 17)
	_label("Thu: Hôm nay anh lấy bao nhiêu trà?")
	_label("Minh: Tôi xem dự báo rồi. Chị có đủ phần đó không? Nếu lịch đổi, mình xác nhận lại trước nhé.")
	_label("Hạnh: Lịch và đầu mối phản ánh đã có chỗ cho nhóm tham gia xem.")
	_label("Bình: Lịch hôm nay có chỗ ghi thời gian chờ rồi.")
	_label("Lâm: Tôi đã nhận bản tổng kết. Lần rà soát tới mình bắt đầu từ những chuyến còn chênh nhé.")
	match run.data.pilot_focus:
		"stall": _label("Minh: Tôi muốn quầy mở đều. Mỗi lần giao, mình xác nhận như đã hẹn.")
		"coordination": _label("Minh: Buổi phối hợp làm quầy đóng một ca. Lần sau tôi sẽ báo sớm.")
		"verification": _label("Minh: Bản tổng kết còn vài dòng chưa rõ. Tôi để ngày xem lại bên cạnh chúng.")
	_label("Minh: Mình bắt đầu từ chuyến hôm nay thôi.")
	if run.data.stage == "ending" and not free.active():
		_button("Tiếp tục kinh doanh qua ngày", _start_freeplay)
	if not run.data.side_quests.is_empty():
		_button("Nhớ lại các việc ở chợ", _side_epilogue)
	if run.data.stage == "pilot_reviewed":
		_button("Khép lại tuyến truyện chính", _finish_story)
	_button("Trở lại chợ", _resume_world)

func _start_freeplay() -> void:
	if free.start(run.data):
		_save()
		_resume_world()

func _finish_story() -> void:
	if run.finish_story():
		_save()
	_ending()

func _side_list(page: int = 0) -> void:
	_open("side_list")
	var ids: Array = []
	for id in Side.QUESTS:
		if Side.available(id, run.data.stage):
			ids.append(id)
	var pages := maxi(1, ceili(ids.size() / 3.0))
	page = clampi(page, 0, pages - 1)
	_label("Bảng việc ở chợ · %d / %d" % [page + 1, pages], 17)
	_label("Việc tự chọn. Có thể quay lại sau khi theo tuyến chính.", 11)
	if ids.is_empty():
		_label("Chưa có lời nhờ nào. Hãy tiếp tục mở quầy.")
	for i in range(page * 3, mini(page * 3 + 3, ids.size())):
		var id: String = ids[i]
		var mark := "Đã xong" if run.data.side_quests.has(id) else "Có thể làm"
		_button("%s · %s" % [Side.QUESTS[id].title, mark], _side_detail.bind(id, page))
	if pages > 1:
		_button("Trang tiếp" if page < pages - 1 else "Về trang đầu", _side_list.bind((page + 1) % pages))
	_button("Trở lại chợ", _resume_world)

func _side_detail(id: String, page: int, error: String = "") -> void:
	_open("side_detail")
	var quest: Dictionary = Side.QUESTS[id]
	_label(quest.title, 17)
	_label(quest.intro)
	if run.data.side_quests.has(id):
		var chosen: String = run.data.side_quests[id]
		_label(quest.choices[chosen].reply)
		_label("Đã hoàn thành. Xem lại không ghi thêm lựa chọn.", 11)
	else:
		if error != "":
			_label(error, 11)
		var available_stock: Dictionary = free.stock() if free.active() else run.data.stock
		var available_balance: int = free.balance() if free.active() else int(run.data.wallet_balance)
		for choice in quest.choices:
			var label_text: String = quest.choices[choice].label
			var disabled := false
			if id == "Q_S02" and choice in ["milk", "fruit"]:
				disabled = not run._has_recipe(choice + "_tea", available_stock)
				if disabled:
					label_text += " · Thiếu hàng"
			if id == "Q_S03" and choice == "buy":
				label_text += " · %s đ" % _money(int(Content.INGREDIENTS.fruit.cost))
				disabled = available_balance < int(Content.INGREDIENTS.fruit.cost)
			_button(label_text, _side_preview.bind(id, choice, page), disabled)
		if id == "Q_S09":
			_button("Hỏi về hồ sơ khách khác", _side_boundary.bind(id, page))
	_button("Về bảng việc", _side_list.bind(page))

func _side_boundary(id: String, page: int) -> void:
	_open("side_boundary")
	_label("Lâm: Tôi không thể mở hồ sơ bên thứ ba. Anh có thể hỏi tiêu chí chung về chi phí hoặc lúc xem lại lịch.")
	_button("Chọn câu hỏi trong phạm vi", _side_detail.bind(id, page))

func _side_preview(id: String, choice: String, page: int) -> void:
	_open("side_preview")
	_label(Side.QUESTS[id].title, 17)
	_label(Side.QUESTS[id].choices[choice].reply)
	if id == "Q_S01" or id == "Q_S02":
		_label("Đây là lượt trao đổi về món; chưa pha hay thu tiền.", 11)
	if id == "Q_S03":
		_label("Cuộc hẹn chưa trừ tiền hoặc nhập hàng.", 11)
	_button("Xác nhận hoàn thành", _side_finish.bind(id, choice, page))
	_button("Chọn lại", _side_detail.bind(id, page))

func _side_finish(id: String, choice: String, page: int) -> void:
	var error: String = run.complete_side(id, choice, free.stock(), free.balance()) if free.active() else run.complete_side(id, choice)
	if error != "":
		_side_detail(id, page, error)
		return
	_save()
	_open("side_done")
	_label("Đã hoàn thành · " + str(Side.QUESTS[id].title), 16)
	_label(Side.QUESTS[id].choices[choice].reply)
	_button("Về bảng việc", _side_list.bind(page))
	_button("Trở lại chợ", _resume_world)

func _side_epilogue(index: int = 0) -> void:
	var ids: Array = []
	for id in Side.QUESTS:
		if run.data.side_quests.has(id):
			ids.append(id)
	if ids.is_empty():
		_ending()
		return
	index = clampi(index, 0, ids.size() - 1)
	_open("side_done")
	var id: String = ids[index]
	_label("Nhớ lại · %d / %d" % [index + 1, ids.size()], 17)
	_label(Side.QUESTS[id].title, 14)
	_label(Side.EPILOGUE[id])
	if index + 1 < ids.size():
		_button("Đoạn tiếp", _side_epilogue.bind(index + 1))
	_button("Về hậu truyện", _ending)

func _journal() -> void:
	_open("journal")
	_label("Sổ nhiệm vụ", 17)
	var quests := {
		"Q_P00": "Chiếc ghế trống", "Q_C11": "Mở cửa", "Q_C12": "Hai công thức",
		"Q_C13": "Ba ly đầu tiên", "Q_C14": "Giờ trên phiếu", "Q_C21": "Một buổi bán lỡ",
		"Q_C62": "Điều chưa biết", "Q_C63": "Bản tổng hợp", "Q_C71": "Buổi đối thoại ở chợ",
		"Q_C72": "Một tuyến thử", "Q_C73": "Chuyến hàng chưa đúng hẹn", "Q_E00": "Ngày mở cửa",
		"Q_C22": "Những cửa hàng khác", "Q_C23": "Câu hỏi đầu tiên", "Q_C31": "Sổ của tài xế", "Q_C32": "Hai chiếc đồng hồ", "Q_C33": "Phạm vi lời kể", "Q_C41": "Người ở đầu dây", "Q_C42": "Thước đo chung", "Q_C43": "Đường về của một lời phản ánh", "Q_C51": "Chữ ký cũ", "Q_C52": "Nói phần của mình", "Q_C53": "Những gì được dùng", "Q_C61": "Bảng đối chiếu",
	}
	var labels := {"completed": "Hoàn thành", "active": "Đang làm", "locked": "Chưa mở", "available": "Có thể bắt đầu"}
	for id in quests:
		_label("%s · %s" % [quests[id], labels[run.quest_status(id)]], 11)
	for id in run.data.household_evidence.sources:
		_label(_household_line(id), 10)
	for person in run.data.clock_review:
		_label("Đã kiểm · " + ("Thu — giờ nhận" if person == "thu" else "Bình — thứ tự điểm dừng"), 10)
	_button("Xem bảng việc phụ", _side_list.bind(0))
	_button("Quay lại", _pause)

func _pause() -> void:
	_open("pause")
	_label("Tạm dừng", 17)
	_focus(_button("Tiếp tục chơi", _resume_world))
	_button("Sổ nhiệm vụ", _journal)
	_button("Thành tựu", _achievements)
	if run.data.stage == "ending":
		_button("Xem hậu truyện", _ending)
	if free.active():
		_button("Sổ giao dịch gần đây", _free_receipts.bind(0))
		_button("Công việc tự do", _career_list.bind(0), free.data.phase != "prep")
	_button("Lưu", _pause_save)
	_button("Cài đặt", _settings.bind("pause"))
	_button("Về menu chính", _return_menu)
	_label(notice, 11)

func _free_receipts(page: int = 0) -> void:
	_open("free_receipts")
	var receipts: Array = free.data.receipts
	var pages := maxi(1, ceili(receipts.size() / 4.0))
	page = clampi(page, 0, pages - 1)
	_label("Biên nhận gần đây · %d / %d" % [page + 1, pages], 17)
	_label("Giữ 32 biên nhận mới nhất. Các khoản cũ đã được cộng vào tổng.", 11)
	if receipts.is_empty():
		_label("Chưa có giao dịch.")
	for i in range(page * 4, mini(page * 4 + 4, receipts.size())):
		var receipt: Dictionary = receipts[receipts.size() - 1 - i]
		var kind := "Nhập hàng" if receipt.kind == "debit" else "Công việc · " + str(Careers.JOBS.get(String(receipt.id).trim_prefix("career:"), {}).get("name", "")) if String(receipt.id).begins_with("career:") else "Bán đồ uống"
		_label("Ngày %d · %s · %s đ\nSố dư %s đ" % [int(receipt.day), kind, _money(int(receipt.amount)), _money(int(receipt.balance_after))], 11)
	if pages > 1:
		_button("Trang tiếp" if page < pages - 1 else "Về trang đầu", _free_receipts.bind((page + 1) % pages))
	_button("Về tạm dừng", _pause)

func _career_list(page: int = 0) -> void:
	_open("career_list")
	var ids := Careers.JOBS.keys()
	var progress: Dictionary = run.data.get("careers", {})
	var counts: Dictionary = progress.get("counts", Careers.empty_counts())
	var done_today := not progress.is_empty() and int(progress.last_day) == int(free.data.day)
	var pages := ceili(ids.size() / 4.0)
	page = clampi(page, 0, pages - 1)
	_label("Công việc tự do · %d / %d" % [page + 1, pages], 17)
	_label("Mỗi ngày nhận một việc trước khi mở ca. Hoàn tất hai bài thực hành để nhận tiền.", 11)
	if done_today:
		_label("Đã hoàn thành việc hôm nay. Qua ngày tiếp theo để nhận việc mới.")
	for i in range(page * 4, mini(page * 4 + 4, ids.size())):
		var id: String = ids[i]
		_button("%s · %s đ · Cấp %d" % [Careers.JOBS[id].name, _money(int(Careers.JOBS[id].pay)), 1 + int(int(counts[id]) / 3)], _bench_start.bind(id), done_today)
	if pages > 1:
		_button("Trang tiếp" if page < pages - 1 else "Về trang đầu", _career_list.bind((page + 1) % pages))
	_button("Về tạm dừng", _pause)

func _bench_start(id: String) -> void:
	if bench.begin(id):
		_bench_render()

func _bench_render() -> void:
	_open("bench")
	var exercise: Dictionary = bench.current()
	_label("%s · Thực hành %d / %d" % [Careers.JOBS[bench.job_id].name, bench.step + 1, Workbench.EXERCISES[bench.job_id].size()], 17)
	_label(exercise.brief)
	match exercise.kind:
		"sequence":
			_label("Chọn từng bước theo thứ tự.", 11)
			var selected := PackedStringArray()
			for index in bench.values:
				selected.append(exercise.items[index])
			_label(" → ".join(selected) if not selected.is_empty() else "Chưa xếp bước nào.", 11)
			for i in exercise.items.size():
				_button(exercise.items[i], _bench_pick.bind(i), bench.values.has(i))
			_button("Lùi một bước", _bench_undo, bench.values.is_empty())
		"select":
			_label("Chạm từng mục để chọn hoặc bỏ chọn.", 11)
			for i in exercise.items.size():
				_button(("[✓] " if bench.values.has(i) else "[ ] ") + str(exercise.items[i]), _bench_pick.bind(i))
		"levels":
			for i in exercise.items.size():
				var row := HBoxContainer.new()
				column.add_child(row)
				var label := Label.new()
				label.text = "%s · %d" % [exercise.items[i], bench.values[i]]
				label.custom_minimum_size.x = 145
				row.add_child(label)
				var slider := HSlider.new()
				slider.min_value = 0
				slider.max_value = bench.limit(i)
				slider.step = 1
				slider.value = bench.values[i]
				slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				row.add_child(slider)
				slider.value_changed.connect(_bench_level.bind(i, label))
		"match":
			for i in exercise.items.size():
				var row := HBoxContainer.new()
				column.add_child(row)
				var label := Label.new()
				label.text = exercise.items[i]
				label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
				row.add_child(label)
				var options := OptionButton.new()
				options.add_item("Chọn…", 0)
				for option in exercise.options:
					options.add_item(option)
				options.select(int(bench.values[i]) + 1)
				row.add_child(options)
				options.item_selected.connect(_bench_match.bind(i))
	bench_feedback = _label("", 11)
	_button("Kiểm tra kết quả", _bench_check)
	_button("Dừng công việc", _career_list.bind(0))

func _bench_pick(index: int) -> void:
	bench.set_value(index)
	_bench_render()

func _bench_undo() -> void:
	bench.undo()
	_bench_render()

func _bench_level(value: float, index: int, label: Label) -> void:
	bench.set_value(index, int(value))
	label.text = "%s · %d" % [bench.current().items[index], bench.values[index]]

func _bench_match(choice: int, index: int) -> void:
	bench.set_value(index, choice - 1)

func _bench_check() -> void:
	if not bench.passes():
		bench_feedback.text = "Kết quả chưa khớp yêu cầu. Hãy kiểm tra và điều chỉnh."
		return
	_open("bench_result")
	_label("Đạt yêu cầu", 17)
	_label(bench.current().brief)
	if bench.finished():
		_button("Hoàn thành và nhận tiền", _bench_finish)
	else:
		_button("Bài thực hành tiếp theo", _bench_next)

func _bench_next() -> void:
	if bench.next():
		_bench_render()

func _bench_finish() -> void:
	if not bench.finished():
		return
	var answers := []
	for task in Careers.JOBS[bench.job_id].tasks:
		answers.append(int(task[2]))
	_career_finish(bench.job_id, answers)

func _career_finish(id: String, answers: Array) -> void:
	if free.complete_job(id, answers):
		_save()
		_notify("Đã hoàn thành công việc.")
	_career_list(0)

func _achievements() -> void:
	_open("achievements")
	_label("Thành tựu", 17)
	var progress: Dictionary = run.data.get("careers", {})
	var counts: Dictionary = progress.get("counts", Careers.empty_counts())
	var jobs_done := 0
	for value in counts.values():
		if int(value) > 0:
			jobs_done += 1
	for entry in [["Mở cửa quầy", run.data.stage != "prep" and run.data.stage != "shift"], ["Khép lại tuyến chính", run.data.stage == "ending"], ["Một ngày kinh doanh mới", free.active() and int(free.data.day) >= 3], ["Hoàn thành việc phụ", not run.data.side_quests.is_empty()], ["Thử đủ 11 nghề tự do", jobs_done == Careers.JOBS.size()]]:
		_label("%s · %s" % [entry[0], "Đã mở" if entry[1] else "Chưa mở"], 11)
	_label("Nghề tự do đã thử · %d / %d" % [jobs_done, Careers.JOBS.size()])
	_button("Về tạm dừng", _pause)

func _pause_save() -> void:
	_save()
	_pause()

func _return_menu() -> void:
	if _save():
		_main_menu()
	else:
		_pause()

func _settings(origin: String) -> void:
	settings_origin = origin
	_open("settings")
	_label("Cài đặt", 17)
	if not OS.has_feature("mobile"):
		_button("Toàn màn hình" if not settings.fullscreen else "Cửa sổ", _toggle_display)
		_label("Hiển thị: " + ("Toàn màn hình" if settings.fullscreen else "Cửa sổ"), 11)
	_button("Nhạc nền · %d%%" % roundi(settings.music_volume * 100), _cycle_audio.bind(true))
	_button("Hiệu ứng · %d%%" % roundi(settings.effects_volume * 100), _cycle_audio.bind(false))
	_button("Cỡ chữ menu · " + ["Nhỏ", "Vừa", "Lớn"][settings.text_size], _cycle_text)
	_button("Giảm chuyển động · " + ("Bật" if settings.reduce_motion else "Tắt"), _toggle_motion)
	_button("Quay lại", _leave_settings)

func _cycle_text() -> void:
	var previous: int = settings.text_size
	settings.text_size = (previous + 1) % 3
	var saved: bool = settings.save_settings()
	if not saved:
		settings.text_size = previous
	_settings(settings_origin)
	if not saved:
		_label("Không lưu được cài đặt.", 11)

func _toggle_motion() -> void:
	settings.reduce_motion = not settings.reduce_motion
	var saved: bool = settings.save_settings()
	if not saved:
		settings.reduce_motion = not settings.reduce_motion
	world.reduce_motion = settings.reduce_motion
	world.queue_redraw()
	_settings(settings_origin)
	if not saved:
		_label("Không lưu được cài đặt.", 11)

func _cycle_audio(music: bool) -> void:
	var previous: float = settings.music_volume if music else settings.effects_volume
	var next := fmod(previous + 0.25, 1.25)
	if music:
		settings.music_volume = next
	else:
		settings.effects_volume = next
	var saved: bool = settings.save_settings()
	if not saved:
		if music:
			settings.music_volume = previous
		else:
			settings.effects_volume = previous
	soundscape.apply_levels(settings.music_volume, settings.effects_volume)
	_settings(settings_origin)
	if not saved:
		_label("Không lưu được cài đặt.", 11)

func _toggle_display() -> void:
	var previous: bool = settings.fullscreen
	settings.fullscreen = not previous
	if settings.save_settings():
		settings.apply()
	else:
		settings.fullscreen = previous
		notice = "Không lưu được cài đặt."
	_settings(settings_origin)
	if notice == "Không lưu được cài đặt.":
		_label(notice, 11)

func _leave_settings() -> void:
	if settings_origin == "menu":
		_main_menu()
	else:
		_pause()
