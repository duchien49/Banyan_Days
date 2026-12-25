extends Node2D

const INK := Color("#263238")
const PAPER := Color("#f5f0e6")
const CLOUD := Color("#e6ded0")
const GROUND := Color("#9aa47f")
const PAVING := Color("#c9c1b3")
const WOOD := Color("#9b7354")
const BRICK := Color("#b85c45")
const TEAL := Color("#477c78")
const LEAF := Color("#647a50")
const SUN := Color("#e4b85c")
const SKY := Color("#7799a1")
const STALL := Vector2(240, 157)
const THU := Vector2(355, 188)
const INTERACT_RADIUS := 28.0
const SPEED := 75.0
const MINH_IDLE = preload("res://assets/characters/spritesheets/sa_chr_minh_idle_mvp.png")
const MINH_WALK = preload("res://assets/characters/spritesheets/sa_chr_minh_walk_mvp.png")
const MINH_INTERACT = preload("res://assets/characters/spritesheets/sa_chr_minh_interact_mvp.png")
const THU_IDLE = preload("res://assets/characters/spritesheets/sa_chr_thu_idle_mvp.png")
const THU_TALK = preload("res://assets/characters/spritesheets/sa_chr_thu_talk_mvp.png")

var body := CharacterBody2D.new()
var enabled := false
var stage := "prep"
var facing := Vector2.DOWN
var moving := false
var walk_time := 0.0
var interacting := false
var talking := false
var animation_tick := -1

func _ready() -> void:
	_bind_action("move_up", [KEY_W, KEY_UP])
	_bind_action("move_down", [KEY_S, KEY_DOWN])
	_bind_action("move_left", [KEY_A, KEY_LEFT])
	_bind_action("move_right", [KEY_D, KEY_RIGHT])
	_bind_action("interact", [KEY_E, KEY_ENTER])
	_bind_action("pause_game", [KEY_ESCAPE])
	for pair in [["ui_up", KEY_W], ["ui_down", KEY_S], ["ui_left", KEY_A], ["ui_right", KEY_D]]:
		var event := InputEventKey.new()
		event.keycode = pair[1]
		InputMap.action_add_event(pair[0], event)
	body.motion_mode = CharacterBody2D.MOTION_MODE_FLOATING
	var shape := CollisionShape2D.new()
	var rect := RectangleShape2D.new()
	rect.size = Vector2(10, 6)
	shape.shape = rect
	shape.position.y = -3
	body.add_child(shape)
	add_child(body)
	_block(Rect2(36, 73, 75, 77))
	_block(Rect2(177, 68, 126, 79))
	_block(Rect2(346, 109, 61, 19))
	_block(Rect2(421, 142, 36, 28))
	queue_redraw()

func _bind_action(action: String, keys: Array) -> void:
	if InputMap.has_action(action):
		return
	InputMap.add_action(action)
	for key in keys:
		var event := InputEventKey.new()
		event.keycode = key
		InputMap.action_add_event(action, event)

func _block(area: Rect2) -> void:
	var solid := StaticBody2D.new()
	var collider := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = area.size
	collider.shape = shape
	solid.position = area.get_center()
	solid.add_child(collider)
	add_child(solid)

func set_position_from_save(pos: Array) -> void:
	body.position = Vector2(float(pos[0]), float(pos[1]))
	queue_redraw()

func saved_position() -> Array:
	return [roundi(body.position.x), roundi(body.position.y)]

func target() -> String:
	var destination := THU if stage in ["thu", "complete"] else STALL
	if body.position.distance_to(destination) > INTERACT_RADIUS:
		return ""
	return "thu" if destination == THU else "stall"

func _physics_process(delta: float) -> void:
	if not enabled:
		return
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	# Four-direction movement, with a stable choice when two keys are held.
	if absf(direction.x) > absf(direction.y):
		direction = Vector2(signf(direction.x), 0)
	elif direction != Vector2.ZERO:
		direction = Vector2(0, signf(direction.y))
	if direction != Vector2.ZERO:
		facing = direction
	body.velocity = direction * SPEED
	body.move_and_slide()
	body.position = body.position.clamp(Vector2(12, 65), Vector2(468, 238))
	moving = direction != Vector2.ZERO
	walk_time = fmod(walk_time + delta * 8.0, 2.0)
	queue_redraw()

func _process(_delta: float) -> void:
	var tick := int(Time.get_ticks_msec() / 250.0)
	if tick != animation_tick:
		animation_tick = tick
		queue_redraw()

func _box(x: int, y: int, w: int, h: int, color: Color) -> void:
	draw_rect(Rect2(x, y, w, h), color)

func _draw() -> void:
	_box(0, 0, 480, 270, GROUND)
	_box(0, 168, 480, 76, PAVING)
	_box(0, 168, 480, 4, WOOD)
	_box(0, 226, 480, 3, WOOD)
	_box(0, 179, 480, 2, CLOUD)
	_box(0, 210, 480, 2, CLOUD)
	_box(117, 149, 292, 19, PAVING)
	# Small, low-contrast paving joints keep the walking surface readable.
	for y in [174, 192, 201, 216, 233]:
		for x in range(0, 480, 24):
			var offset: int = 12 if y % 2 else 0
			_box(x + offset, y, 1, 4, Color("#b6aea1"))
			_box(x + offset + 2, y + 4, 9, 1, Color("#d5cdbf"))
	for x in range(8, 480, 32):
		_box(x, 188, 16, 1, Color("#b7b0a3"))
		_box(x + 12, 220, 15, 1, Color("#b7b0a3"))
	for i in range(34):
		var x := (i * 67 + 13) % 480
		var y := (i * 23 + 17) % 63 + 45
		_box(x, y, 3, 1, LEAF)
		_box(x + 1, y - 2, 1, 2, LEAF)
	# House and market stall share the Camera A palette.
	_box(36, 73, 75, 77, INK)
	_box(40, 77, 67, 69, PAPER)
	_box(34, 69, 79, 12, BRICK)
	_box(42, 61, 63, 10, BRICK)
	_roof_detail(42, 61, 63)
	_box(52, 93, 15, 42, WOOD)
	_box(79, 93, 19, 19, SKY)
	_box(81, 95, 15, 15, CLOUD)
	_box(88, 95, 1, 15, WOOD)
	_box(81, 102, 15, 1, WOOD)
	_box(58, 113, 2, 3, SUN)
	_box(39, 140, 65, 3, WOOD)
	_plant(25, 136)
	_plant(105, 136)
	_box(177, 68, 126, 79, INK)
	_box(181, 72, 118, 70, PAPER)
	_box(172, 62, 136, 18, BRICK)
	_roof_detail(176, 62, 128)
	for x in range(180, 301, 20):
		_box(x, 80, 10, 7, SUN)
		_box(x + 10, 80, 10, 7, CLOUD)
	_box(186, 91, 108, 33, CLOUD)
	_box(196, 96, 28, 20, SKY)
	_box(199, 99, 22, 14, TEAL)
	_box(209, 99, 1, 14, WOOD)
	_box(199, 106, 22, 1, WOOD)
	_box(256, 94, 28, 25, PAPER)
	_box(261, 99, 8, 13, LEAF)
	_box(271, 101, 8, 11, SUN)
	_box(183, 124, 114, 5, INK)
	_box(178, 129, 124, 18, WOOD)
	_box(184, 132, 112, 11, Color("#b58a61"))
	for x in range(190, 295, 14):
		_box(x, 133, 1, 9, WOOD)
	# Cups, fruit basket and delivery note sit on the counter.
	_box(227, 116, 4, 8, PAPER)
	_box(233, 116, 4, 8, PAPER)
	_box(239, 116, 4, 8, PAPER)
	_box(250, 119, 12, 5, WOOD)
	_box(252, 116, 4, 4, SUN)
	_box(257, 117, 4, 3, BRICK)
	_box(280, 119, 9, 5, PAPER)
	_box(282, 120, 5, 1, WOOD)
	_box(185, 52, 109, 10, INK)
	_box(188, 54, 103, 6, PAPER)
	draw_string(ThemeDB.fallback_font, Vector2(197, 60), "QUẦY ĐỒ UỐNG", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, INK)
	_box(346, 110, 61, 8, INK)
	_box(350, 112, 53, 4, WOOD)
	_box(352, 119, 5, 9, WOOD)
	_box(396, 119, 5, 9, WOOD)
	_box(351, 105, 48, 5, WOOD)
	_box(354, 103, 42, 2, CLOUD)
	_crate(151, 144)
	_crate(164, 146)
	_box(421, 142, 36, 28, LEAF)
	_box(426, 132, 27, 24, LEAF)
	_box(432, 124, 16, 16, GROUND)
	_box(435, 159, 8, 12, WOOD)
	_box(426, 137, 10, 5, Color("#789065"))
	_box(439, 132, 9, 5, Color("#789065"))
	_plant(407, 150)
	_sprite(THU_TALK if talking else THU_IDLE, THU, 1 if talking and animation_tick % 2 else 0, 0)
	var marker := THU if stage in ["thu", "complete"] else STALL
	_box(int(marker.x) - 3, int(marker.y) - 33, 6, 3, SUN)
	_box(int(marker.x) - 2, int(marker.y) - 30, 4, 2, SUN)
	if is_instance_valid(body) and body.is_inside_tree():
		var direction := 0
		if facing == Vector2.LEFT:
			direction = 1
		elif facing == Vector2.RIGHT:
			direction = 2
		elif facing == Vector2.UP:
			direction = 3
		if interacting:
			_sprite(MINH_INTERACT, body.position.round(), animation_tick % 2, direction)
		elif moving and enabled:
			_sprite(MINH_WALK, body.position.round(), int(walk_time * 2) % 4, direction)
		else:
			_sprite(MINH_IDLE, body.position.round(), animation_tick % 2, direction)

func _sprite(texture: Texture2D, anchor: Vector2, frame: int, direction: int) -> void:
	draw_texture_rect_region(texture, Rect2(anchor - Vector2(8, 24), Vector2(16, 24)),
		Rect2(frame * 16, direction * 24, 16, 24))

func _roof_detail(x: int, y: int, width: int) -> void:
	_box(x, y + 2, width, 2, Color("#ca7357"))
	_box(x, y + 8, width, 1, Color("#9f503e"))
	for xx in range(x + 5, x + width - 3, 12):
		_box(xx, y + 4, 1, 4, Color("#a95140"))
		_box(xx + 5, y + 10, 1, 4, Color("#a95140"))

func _plant(x: int, y: int) -> void:
	_box(x + 2, y + 7, 8, 5, WOOD)
	_box(x + 1, y + 6, 10, 2, BRICK)
	_box(x + 5, y + 1, 2, 6, LEAF)
	_box(x + 2, y + 2, 4, 3, LEAF)
	_box(x + 7, y, 4, 4, LEAF)

func _crate(x: int, y: int) -> void:
	_box(x, y, 12, 10, INK)
	_box(x + 1, y + 1, 10, 8, WOOD)
	_box(x + 2, y + 3, 8, 1, CLOUD)
	_box(x + 3, y + 5, 6, 1, Color("#b58a61"))
