extends Node2D

const World = preload("res://scripts/player/market_world.gd")
const RunState = preload("res://scripts/managers/run_state.gd")
const Store = preload("res://scripts/managers/save_store.gd")
const Settings = preload("res://scripts/managers/settings_store.gd")
const Content = preload("res://scripts/managers/content.gd")
const INK := Color("#263238")
const PAPER := Color("#f5f0e6")
const TEAL := Color("#477c78")
const CLOUD := Color("#e6ded0")
const SUN := Color("#e4b85c")

var world = World.new()
var run = RunState.new()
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

func _ready() -> void:
	get_tree().auto_accept_quit = false
	settings.load_settings()
	settings.apply()
	add_child(world)
	add_child(layer)
	_make_ui()
	_main_menu()

func _notification(what: int) -> void:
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
	modal = name
	first_focus = false
	world.enabled = false
	world.interacting = name in ["prep", "order", "feedback"]
	world.talking = name in ["thu", "consent"]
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
	label.add_theme_font_size_override("font_size", size_px)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	column.add_child(label)
	return label

func _button(value: String, action: Callable, disabled := false) -> Button:
	var button := Button.new()
	button.text = value
	button.disabled = disabled
	button.custom_minimum_size.y = 21
	column.add_child(button)
	button.pressed.connect(action)
	if not first_focus and not disabled and modal != "consent":
		first_focus = true
		_focus(button)
	return button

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
	in_game = true
	world.set_position_from_save(run.data.position)
	_save()
	_open("intro")
	_label("Ngày trở về", 17)
	_label("Minh trở về quê với 30 triệu đồng và chiếc laptop. Anh bắt đầu lại bằng một quầy đồ uống nhỏ gần chợ.")
	_label("Dùng WASD hoặc phím mũi tên để đi. Nhấn E hoặc Enter khi đến gần dấu vàng.")
	_focus(_button("Đến quầy", _resume_world))

func _continue_game() -> void:
	var loaded: Dictionary = store.load_run()
	if loaded.is_empty():
		_main_menu()
		return
	run.data = loaded.data
	in_game = true
	world.set_position_from_save(run.data.position)
	_notify("Đã khôi phục từ bản sao lưu." if loaded.backup else "Đã tải bản lưu.")
	if run.data.stage == "summary":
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
	world.interacting = false
	world.talking = false
	world.stage = run.data.stage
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
	}
	hud.text = "Banyan Days  |  Ngày %d  |  %s đ\nMục tiêu  ·  %s" % [int(run.data.day_index), _money(int(run.data.wallet_balance)), objective[stage]]
	var prompt: String = world.target()
	var hint := "WASD / Mũi tên: di chuyển  ·  Esc: tạm dừng"
	if prompt != "":
		hint = "E / Enter  ·  " + ("Gặp Thu" if prompt == "thu" else "Tương tác với quầy") + "  ·  Esc: tạm dừng"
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
		var target: String = world.target()
		if target == "stall":
			match run.data.stage:
				"prep": _prep()
				"shift": _order()
				"summary": _summary()
		elif target == "thu":
			if run.data.stage == "thu":
				_thu()
			else:
				_complete()
		get_viewport().set_input_as_handled()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and not event.is_echo() and in_game and modal != "":
		if modal == "settings":
			_leave_settings()
			get_viewport().set_input_as_handled()
		elif modal in ["prep", "order", "pause", "thu", "consent", "complete"]:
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
	_button("Mua và mở ca", _buy)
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
	var error: String = run.buy_and_open(amounts)
	if error != "":
		cost_label.text = error
		return
	_save()
	_resume_world()

func _order() -> void:
	_open("order")
	var index: int = run.next_order()
	if index < 0:
		run.close_shift()
		_save()
		_summary()
		return
	_label("Đơn %d / 3" % (index + 1), 17)
	_label(Content.ORDERS[index].request)
	_label("Chọn công thức. Công thức sai vẫn dùng nguyên liệu.", 11)
	for id in Content.RECIPES:
		var recipe: Dictionary = Content.RECIPES[id]
		_button("%s · %s" % [recipe.name, _ingredients(recipe.items)], _serve.bind(Content.ORDERS[index].id, id))
	_button("Bỏ qua đơn", _skip.bind(Content.ORDERS[index].id))
	_button("Kết ca sớm", _close_shift)
	_button("Quay lại", _resume_world)

func _ingredients(items: Dictionary) -> String:
	var parts := PackedStringArray()
	for id in items:
		parts.append("%s %d" % [Content.INGREDIENTS[id].name, int(items[id])])
	return ", ".join(parts)

func _serve(order_id: String, recipe: String) -> void:
	var result: String = run.serve(order_id, recipe)
	if not result.begins_with("Hoàn tất") and not result.begins_with("Sai công thức"):
		notice = result
		_order_feedback(result)
		return
	_save()
	_order_feedback(result)

func _order_feedback(result: String) -> void:
	_open("feedback")
	_label(result, 15)
	if run.next_order() < 0:
		_button("Kết ca", _close_shift)
	else:
		_button("Đơn tiếp theo", _order)

func _skip(order_id: String) -> void:
	if not run.skip_order(order_id):
		_order_feedback("Đơn này không còn mở.")
		return
	_save()
	_order_feedback("Đã bỏ qua đơn.")

func _close_shift() -> void:
	run.close_shift()
	_save()
	_summary()

func _summary() -> void:
	_open("summary")
	var result: Dictionary = run.summary()
	_label("Tổng kết ca", 17)
	_label("Hoàn tất %d  ·  Bỏ lỡ %d" % [result.served, result.missed])
	_label("Doanh thu %s đ  ·  Chi phí nhập %s đ" % [_money(result.revenue), _money(result.cost)])
	_label("Nguyên liệu đã dùng · %s đ" % _money(result.consumed_cost), 11)
	_label("Số dư %s đ" % _money(result.balance))
	_label("Còn lại  ·  " + _ingredients(run.data.stock), 11)
	_button("Tiếp tục", _after_summary)

func _after_summary() -> void:
	run.visit_thu()
	_save()
	_resume_world()

func _thu() -> void:
	_open("thu")
	_label("Thu · Góc chợ", 17)
	_label("Thu: Phiếu ghi hàng đến đúng giờ, nhưng hôm nay tôi đợi khá lâu. Tôi cần biết anh sẽ dùng thông tin này vào việc gì.")
	_button("Xin phép ghi lại giờ nhận", _consent)
	_button("Để sau", _resume_world)

func _consent() -> void:
	_open("consent")
	_label("Xin phép Thu", 17)
	_label("Minh: Tôi có thể ghi giờ nhận để đối chiếu với phiếu không? Tôi sẽ hỏi chị trước khi chia sẻ.")
	_label("Thu: Được, anh có thể ghi giờ nhận của chuyến hôm nay để đối chiếu.")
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
	_label("Hết lát cắt thử nghiệm.", 11)
	_button("Trở lại chợ", _resume_world)

func _pause() -> void:
	_open("pause")
	_label("Tạm dừng", 17)
	_focus(_button("Tiếp tục chơi", _resume_world))
	_button("Lưu", _pause_save)
	_button("Cài đặt", _settings.bind("pause"))
	_button("Về menu chính", _return_menu)
	_label(notice, 11)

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
	_button("Toàn màn hình" if not settings.fullscreen else "Cửa sổ", _toggle_display)
	_label("Hiển thị: " + ("Toàn màn hình" if settings.fullscreen else "Cửa sổ"), 11)
	_button("Quay lại", _leave_settings)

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
