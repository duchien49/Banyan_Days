extends Control
## Landscape touch controls. Each finger owns its control until it is released.

signal interact_requested
signal pause_requested

const PAD := Rect2(8, 166, 68, 70)
const INTERACT := Rect2(412, 188, 60, 48)
const PAUSE := Rect2(438, 39, 36, 24)
const CENTER := Vector2(42, 201)
var fingers: Dictionary = {}
var direction := Vector2.ZERO
var active := false

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	set_active(false)

func set_active(value: bool) -> void:
	active = value
	visible = value
	set_process_input(value)
	if not value:
		fingers.clear()
		direction = Vector2.ZERO
	queue_redraw()

func _pad_direction(point: Vector2) -> Vector2:
	var offset := point - CENTER
	if offset.length() < 8:
		return Vector2.ZERO
	if absf(offset.x) > absf(offset.y):
		return Vector2(signf(offset.x), 0)
	return Vector2(0, signf(offset.y))

func _update_direction() -> void:
	direction = Vector2.ZERO
	for finger in fingers.values():
		if finger.kind == "pad":
			direction = _pad_direction(finger.position)
			break
	queue_redraw()

func _input(event: InputEvent) -> void:
	if not active:
		return
	if event is InputEventScreenTouch:
		if not event.pressed:
			fingers.erase(event.index)
			_update_direction()
			return
		var kind := ""
		if PAD.has_point(event.position):
			kind = "pad"
		elif INTERACT.has_point(event.position):
			kind = "interact"
		elif PAUSE.has_point(event.position):
			kind = "pause"
		if kind != "":
			fingers[event.index] = {"kind": kind, "position": event.position}
			_update_direction()
			if kind == "interact":
				interact_requested.emit()
			elif kind == "pause":
				pause_requested.emit()
	elif event is InputEventScreenDrag and fingers.has(event.index):
		fingers[event.index].position = event.position
		_update_direction()

func _draw() -> void:
	if not active:
		return
	var fill := Color(0.15, 0.20, 0.22, 0.72)
	var edge := Color("#f5f0e6")
	draw_rect(PAD, fill)
	draw_rect(INTERACT, fill)
	draw_rect(PAUSE, fill)
	for rect in [PAD, INTERACT, PAUSE]:
		draw_rect(rect, edge, false, 1)
	var font := ThemeDB.fallback_font
	for item in [["▲", Vector2(36, 183)], ["▼", Vector2(36, 230)], ["◀", Vector2(14, 207)], ["▶", Vector2(58, 207)]]:
		draw_string(font, item[1], item[0], HORIZONTAL_ALIGNMENT_LEFT, -1, 11, edge)
	draw_string(font, Vector2(417, 216), "Dùng", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, edge)
	draw_string(font, Vector2(445, 55), "Ⅱ", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, edge)
