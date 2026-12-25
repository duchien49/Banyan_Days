extends SceneTree

# Original MVP pixel sprites. Existing files are left untouched.
const DIR := "res://assets/characters/spritesheets"
const INK := Color("#263238")
const HAIR := Color("#3a4140")
const SKIN := Color("#d9aa83")
const SKIN_SHADE := Color("#b98163")
const TEAL := Color("#477c78")
const BRICK := Color("#b85c45")
const PAPER := Color("#f5f0e6")
const WOOD := Color("#9b7354")
const SUN := Color("#e4b85c")

func _initialize() -> void:
	if not OS.get_cmdline_user_args().has("--write"):
		print("Pass -- --write to create missing MVP sprites.")
		quit()
		return
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(DIR))
	for spec in [
		["sa_chr_minh_idle_mvp.png", false, "idle", 2],
		["sa_chr_minh_walk_mvp.png", false, "walk", 4],
		["sa_chr_minh_interact_mvp.png", false, "interact", 2],
		["sa_chr_thu_idle_mvp.png", true, "idle", 2],
		["sa_chr_thu_talk_mvp.png", true, "talk", 2],
	]:
		var path: String = DIR.path_join(spec[0])
		if FileAccess.file_exists(path):
			print("Kept existing ", path)
			continue
		var frames: int = spec[3]
		var sheet := Image.create_empty(16 * frames, 24 * 4, false, Image.FORMAT_RGBA8)
		sheet.fill(Color.TRANSPARENT)
		for direction in range(4):
			for frame in range(frames):
				var sprite := _sprite(spec[1], spec[2], direction, frame)
				sheet.blit_rect(sprite, Rect2i(0, 0, 16, 24), Vector2i(frame * 16, direction * 24))
		if sheet.save_png(path) != OK:
			push_error("Could not write " + path)
			quit(1)
			return
		print("Created ", path)
	quit()

func _sprite(thu: bool, mode: String, direction: int, frame: int) -> Image:
	# Rows are down, left, right, up. The ground anchor is (8, 23).
	var im := Image.create_empty(16, 24, false, Image.FORMAT_RGBA8)
	im.fill(Color.TRANSPARENT)
	var shirt := BRICK if thu else TEAL
	var step := 0
	if mode == "walk":
		step = [0, 1, 0, -1][frame]
	_rect(im, 2, 22, 12, 2, INK)
	_rect(im, 4, 17, 4, 5 + mini(step, 0), INK)
	_rect(im, 9, 17, 4, 5 - maxi(step, 0), INK)
	_rect(im, 3, 21 + mini(step, 0), 5, 2, WOOD)
	_rect(im, 9, 21 - maxi(step, 0), 5, 2, WOOD)
	_rect(im, 3, 9, 10, 9, INK)
	_rect(im, 4, 9, 8, 8, shirt)
	_rect(im, 1, 10, 3, 6, shirt)
	_rect(im, 12, 10, 3, 6, shirt)
	_rect(im, 1, 15, 2, 3, SKIN)
	_rect(im, 13, 15, 2, 3, SKIN)
	if mode in ["interact", "talk"] and frame == 1:
		_rect(im, 12, 11, 3, 3, shirt)
		_rect(im, 14, 9, 2, 3, SKIN)
	if direction == 0:
		_rect(im, 6, 10, 4, 5, PAPER)
		_rect(im, 5, 15, 6, 2, shirt)
	_rect(im, 4, 1, 8, 2, INK)
	_rect(im, 2, 3, 12, 5, INK)
	_rect(im, 3, 5, 10, 4, SKIN)
	_rect(im, 5, 9, 6, 1, SKIN_SHADE)
	_rect(im, 3, 3, 10, 2, HAIR)
	if thu:
		_rect(im, 2, 4, 2, 7, HAIR)
		_rect(im, 12, 4, 2, 7, HAIR)
	else:
		_rect(im, 4, 2, 6, 1, HAIR)
	if direction == 3:
		_rect(im, 3, 5, 10, 4, HAIR)
	elif direction == 0:
		if not (mode == "idle" and frame == 1):
			_rect(im, 5, 6, 2, 1, INK)
			_rect(im, 9, 6, 2, 1, INK)
	else:
		_rect(im, 4 if direction == 1 else 10, 6, 2, 1, INK)
	if mode == "talk" and frame == 1 and direction == 0:
		_rect(im, 7, 8, 2, 1, INK)
	return im

func _rect(im: Image, x: int, y: int, w: int, h: int, color: Color) -> void:
	im.fill_rect(Rect2i(x, y, w, h), color)
