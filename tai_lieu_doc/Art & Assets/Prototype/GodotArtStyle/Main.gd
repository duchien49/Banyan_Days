extends Node2D

const INK := "#263238"
const SOFT_BLACK := "#3A4140"
const PAPER := "#F5F0E6"
const CLOUD := "#E6DED0"
const GROUND := "#9AA47F"
const CONCRETE := "#C9C1B3"
const WOOD := "#9B7354"
const BRICK := "#B85C45"
const TEAL := "#477C78"
const LEAF := "#647A50"
const SUN := "#E4B85C"
const SKY := "#7799A1"

var show_grid := false
var show_dim_test := false

<<<<<<< HEAD
func _ready() -> void:
	get_window().title = "Banyan Days - Art Style Prototype"

=======
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_G:
			show_grid = not show_grid
			queue_redraw()
		elif event.keycode == KEY_L:
			show_dim_test = not show_dim_test
			queue_redraw()

func _draw() -> void:
	_draw_environment()
	_draw_stall()
	_draw_community_corner()
	_draw_characters()
	_draw_hud()
	if show_grid:
		_draw_grid()
	if show_dim_test:
		draw_rect(Rect2(0, 0, 480, 270), Color(0.05, 0.07, 0.08, 0.32))
		_draw_hud()

func _draw_environment() -> void:
	_box(0, 0, 480, 270, GROUND)
	_box(0, 168, 480, 76, CONCRETE)
	_box(0, 168, 480, 5, SOFT_BLACK)
	_box(0, 226, 480, 3, WOOD)
	_box(0, 179, 480, 2, CLOUD)
	_box(0, 210, 480, 2, CLOUD)

	# Courtyard paving blocks, kept low-contrast so gameplay silhouettes lead.
	for x in range(8, 480, 32):
		_box(x, 188, 16, 1, "#B7B0A3")
	for x in range(24, 480, 32):
		_box(x, 220, 16, 1, "#B7B0A3")

	# Starting point landmark.
	_box(36, 73, 75, 77, SOFT_BLACK)
	_box(40, 77, 67, 69, PAPER)
	_box(34, 69, 79, 12, BRICK)
	_box(42, 61, 63, 10, BRICK)
	_box(52, 93, 15, 30, WOOD)
	_box(79, 93, 19, 19, SKY)
	_box(81, 95, 15, 15, PAPER)
	_label(Vector2(43, 139), "DIEM BAT DAU", INK, 6)

	# Lane and community landscaping.
	_box(284, 162, 20, 15, LEAF)
	_box(289, 157, 10, 8, LEAF)
	_box(310, 154, 18, 18, LEAF)
	_box(316, 148, 8, 8, LEAF)
	_box(424, 132, 32, 36, LEAF)
	_box(432, 122, 16, 14, LEAF)
	_box(430, 165, 20, 3, WOOD)
	_box(434, 157, 13, 8, WOOD)

	# Interaction waypoint.
	_box(350, 143, 10, 4, SUN)
	_box(353, 139, 4, 4, SUN)
	_label(Vector2(333, 137), "GOC CONG DONG", INK, 6)

func _draw_stall() -> void:
	# Wall, awning, supports and readable counter face.
	_box(177, 68, 126, 78, SOFT_BLACK)
	_box(181, 72, 118, 70, PAPER)
	_box(172, 62, 136, 18, BRICK)
	_box(178, 80, 124, 6, SUN)
	_box(183, 87, 114, 3, WOOD)
	_box(186, 91, 108, 33, CLOUD)
	_box(183, 124, 114, 5, SOFT_BLACK)
	_box(178, 129, 124, 18, WOOD)
	_box(184, 132, 112, 11, "#B58A61")
	_box(196, 96, 28, 20, SKY)
	_box(199, 99, 22, 14, TEAL)
	_box(233, 96, 18, 22, PAPER)
	_box(256, 94, 28, 25, CLOUD)
	_box(261, 99, 8, 13, LEAF)
	_box(271, 101, 8, 11, SUN)
	_box(185, 52, 109, 11, SOFT_BLACK)
	_box(189, 54, 101, 7, PAPER)
	_label(Vector2(195, 60), "QUAY DO UONG", INK, 7)
	_label(Vector2(205, 158), "ORDER / PHUC VU", INK, 6)

	# Receipt clue is distinct from decoration, but not hidden as a pixel hunt.
	_box(290, 116, 8, 10, PAPER)
	_box(291, 118, 5, 1, SOFT_BLACK)
	_box(291, 121, 5, 1, SOFT_BLACK)
	_box(291, 124, 4, 1, SOFT_BLACK)

func _draw_community_corner() -> void:
	_box(346, 110, 61, 8, SOFT_BLACK)
	_box(350, 112, 53, 4, WOOD)
	_box(352, 119, 5, 9, WOOD)
	_box(396, 119, 5, 9, WOOD)
	_box(364, 99, 4, 12, SOFT_BLACK)
	_box(358, 95, 16, 5, TEAL)
	_label(Vector2(346, 88), "DIEM HEN", INK, 6)

func _draw_characters() -> void:
	# Customer at the service side and Minh on the public side of the counter.
	_draw_person(218, 145, TEAL)
	_draw_person(142, 189, TEAL)
	_draw_person(328, 185, BRICK)
	_box(143, 213, 14, 2, SOFT_BLACK)
	_box(329, 209, 14, 2, SOFT_BLACK)
	_box(219, 169, 14, 2, SOFT_BLACK)
	_label(Vector2(135, 228), "MINH", INK, 6)
	_label(Vector2(320, 224), "THU", INK, 6)
	_label(Vector2(207, 180), "KHACH", INK, 6)

	# Interactable marker uses a simple shape and warm accent.
	_box(326, 173, 10, 3, SUN)
	_box(329, 169, 4, 4, SUN)

func _draw_person(x: int, y: int, shirt: String) -> void:
	# 16 x 24 pixel reference character built from crisp pixel clusters.
	_box(x + 5, y, 6, 3, INK)
	_box(x + 3, y + 3, 10, 6, "#D9AA83")
	_box(x + 3, y + 3, 10, 2, INK)
	_box(x + 1, y + 9, 14, 8, shirt)
	_box(x, y + 10, 2, 6, shirt)
	_box(x + 14, y + 10, 2, 6, shirt)
	_box(x + 4, y + 17, 4, 5, INK)
	_box(x + 9, y + 17, 4, 5, INK)
	_box(x + 3, y + 22, 5, 2, SOFT_BLACK)
	_box(x + 9, y + 22, 5, 2, SOFT_BLACK)

func _draw_hud() -> void:
	_box(8, 8, 177, 36, INK)
	_box(10, 10, 173, 32, PAPER)
<<<<<<< HEAD
	_label(Vector2(16, 21), "Banyan Days  |  MVP ART TEST", INK, 7)
=======
	_label(Vector2(16, 21), "START AGAIN  |  MVP ART TEST", INK, 7)
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f
	_label(Vector2(16, 34), "CAMERA A  -  3/4 TOP-DOWN  -  2D", TEAL, 6)
	_box(337, 8, 135, 36, INK)
	_box(339, 10, 131, 32, PAPER)
	_label(Vector2(345, 22), "3 DON  |  CA 01", INK, 7)
	_label(Vector2(345, 34), "G: GRID     L: LOW LIGHT", TEAL, 6)

	_box(8, 244, 464, 18, INK)
	_box(10, 246, 460, 14, PAPER)
	_label(Vector2(16, 256), "Duong di ro  |  Quay  |  Thu  |  UI status co nhan va icon", INK, 7)
	if show_grid:
		_label(Vector2(404, 256), "GRID ON", TEAL, 6)
	elif show_dim_test:
		_label(Vector2(408, 256), "LOW LIGHT", BRICK, 6)

func _draw_grid() -> void:
	var grid_color := Color(0.08, 0.10, 0.11, 0.35)
	for x in range(0, 481, 16):
		draw_line(Vector2(x, 0), Vector2(x, 270), grid_color, 1.0)
	for y in range(0, 271, 16):
		draw_line(Vector2(0, y), Vector2(480, y), grid_color, 1.0)

func _box(x: int, y: int, width: int, height: int, color_value: String) -> void:
	draw_rect(Rect2(x, y, width, height), Color.html(color_value))

func _label(position: Vector2, text_value: String, color_value: String, font_size: int) -> void:
	draw_string(ThemeDB.fallback_font, position, text_value, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size, Color.html(color_value))
