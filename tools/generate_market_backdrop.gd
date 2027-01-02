extends SceneTree
## Raster source for the Camera A market backdrop. Draws at native viewport scale.
## Run with -- --write. Existing artwork is never overwritten.

const OUTPUT := "res://runtime_assets/world/market_day_v02.png"
const INK := Color("#263238")
const GROUND := Color("#9aa47f")
const GRASS := Color("#647a50")
const GRASS_LIGHT := Color("#aab38d")
const ROAD := Color("#c9c1b3")
const ROAD_SHADE := Color("#b6aea1")
const ROAD_LIGHT := Color("#d5cdbf")
const PAPER := Color("#f5f0e6")
const CLOUD := Color("#e6ded0")
const WOOD := Color("#9b7354")
const WOOD_DARK := Color("#77594a")
const WOOD_LIGHT := Color("#b58a61")
const ROOF := Color("#b85c45")
const ROOF_DARK := Color("#914a3b")
const ROOF_LIGHT := Color("#ca7357")
const TEAL := Color("#477c78")
const GLASS := Color("#7799a1")
const SUN := Color("#e4b85c")
var canvas: Image

func rect(x: int, y: int, w: int, h: int, color: Color) -> void:
	canvas.fill_rect(Rect2i(x, y, w, h), color)

func polygon(points: Array, color: Color) -> void:
	var low := 999
	var high := 0
	for p in points:
		low = mini(low, int(p.y))
		high = maxi(high, int(p.y))
	for y in range(low, high + 1):
		var crossings: Array[float] = []
		for i in points.size():
			var a: Vector2i = points[i]
			var b: Vector2i = points[(i + 1) % points.size()]
			if (a.y <= y and b.y > y) or (b.y <= y and a.y > y):
				crossings.append(a.x + float(y - a.y) * (b.x - a.x) / (b.y - a.y))
		crossings.sort()
		for i in range(0, crossings.size() - 1, 2):
			var left := ceili(crossings[i])
			rect(left, y, floori(crossings[i + 1]) - left + 1, 1, color)

func oval(x: int, y: int, w: int, h: int, color: Color) -> void:
	for yy in h:
		var dy := (float(yy) + 0.5 - h * 0.5) / (h * 0.5)
		var half := floori(w * 0.5 * sqrt(maxf(0.0, 1.0 - dy * dy)))
		rect(x + floori(w * 0.5) - half, y + yy, maxi(1, half * 2), 1, color)

func roof(x: int, y: int, w: int, depth: int) -> void:
	polygon([Vector2i(x + 9, y), Vector2i(x + w - 9, y), Vector2i(x + w + 2, y + depth), Vector2i(x - 2, y + depth)], ROOF_DARK)
	polygon([Vector2i(x + 10, y + 1), Vector2i(x + w - 10, y + 1), Vector2i(x + w, y + depth - 2), Vector2i(x, y + depth - 2)], ROOF)
	for yy in range(y + 3, y + depth - 1, 4):
		var inset := maxi(0, 9 - (yy - y))
		rect(x + inset, yy, w - inset * 2, 1, ROOF_DARK)
		for xx in range(x + inset + 2 + (yy % 3) * 2, x + w - inset - 3, 8):
			rect(xx, yy - 2, 5, 1, ROOF_LIGHT)
			rect(xx + 5, yy - 1, 1, 2, ROOF_DARK)
	rect(x - 2, y + depth - 1, w + 4, 2, WOOD_DARK)
	rect(x, y + depth + 1, w, 1, INK)

func pot(x: int, y: int) -> void:
	oval(x, y + 12, 15, 3, WOOD_DARK)
	polygon([Vector2i(x + 2, y + 8), Vector2i(x + 13, y + 8), Vector2i(x + 11, y + 14), Vector2i(x + 4, y + 14)], ROOF_DARK)
	rect(x + 1, y + 8, 13, 2, ROOF_LIGHT)
	rect(x + 4, y + 10, 2, 3, ROOF)
	rect(x + 7, y + 3, 2, 6, GRASS)
	oval(x + 1, y + 2, 7, 4, GRASS)
	oval(x + 7, y, 7, 5, GRASS)
	rect(x + 3, y + 2, 3, 1, GRASS_LIGHT)
	rect(x + 9, y + 1, 3, 1, GRASS_LIGHT)

func crate(x: int, y: int) -> void:
	polygon([Vector2i(x, y + 3), Vector2i(x + 4, y), Vector2i(x + 15, y), Vector2i(x + 12, y + 4)], WOOD_LIGHT)
	rect(x, y + 4, 13, 8, WOOD_DARK)
	rect(x + 1, y + 5, 11, 6, WOOD)
	rect(x + 2, y + 6, 9, 1, WOOD_LIGHT)
	rect(x + 2, y + 9, 9, 1, WOOD_DARK)

func _initialize() -> void:
	if not OS.get_cmdline_user_args().has("--write"):
		print("Pass -- --write to create the market backdrop.")
		quit()
		return
	if FileAccess.file_exists(OUTPUT):
		print("Kept existing ", OUTPUT)
		quit()
		return
	canvas = Image.create_empty(480, 244, false, Image.FORMAT_RGBA8)
	canvas.fill(GROUND)
	# Low-contrast grass clusters and the worn concrete lane.
	var rng := RandomNumberGenerator.new()
	rng.seed = 40619
	for i in 86:
		var x := rng.randi_range(3, 476)
		var y := rng.randi_range(43, 160)
		rect(x, y, 3, 1, GRASS)
		rect(x + 1, y - 1, 1, 1, GRASS_LIGHT)
	polygon([Vector2i(116, 149), Vector2i(405, 149), Vector2i(419, 170), Vector2i(107, 170)], ROAD)
	rect(0, 168, 480, 76, ROAD)
	rect(0, 168, 480, 2, WOOD)
	rect(0, 170, 480, 2, ROAD_LIGHT)
	for y in range(176, 242, 8):
		var shift := 12 if (y / 8) % 2 == 0 else 0
		for x in range(-12 + shift, 480, 24):
			var left := maxi(0, x)
			var right := mini(479, x + 22)
			if right > left:
				rect(left, y + 5, right - left, 1, ROAD_SHADE)
				rect(left + 1, y + 1, 1, 4, ROAD_SHADE)
				rect(left + 4, y + 1, mini(9, right - left - 3), 1, ROAD_LIGHT)
	rect(0, 240, 480, 2, ROAD_SHADE)
	# Home facade, shaded threshold, shutters and tiled roof.
	polygon([Vector2i(31, 140), Vector2i(110, 140), Vector2i(118, 151), Vector2i(36, 151)], WOOD_DARK)
	rect(36, 77, 75, 68, WOOD_DARK)
	rect(39, 81, 68, 59, CLOUD)
	rect(41, 83, 64, 53, PAPER)
	rect(49, 91, 20, 47, WOOD_DARK)
	rect(52, 94, 14, 43, WOOD)
	for x in range(54, 66, 4):
		rect(x, 96, 1, 38, WOOD_LIGHT)
	rect(62, 115, 2, 3, SUN)
	rect(77, 92, 25, 22, WOOD_DARK)
	rect(79, 94, 21, 18, GLASS)
	rect(81, 96, 7, 6, CLOUD)
	rect(89, 94, 2, 18, WOOD)
	rect(79, 103, 21, 2, WOOD)
	rect(39, 137, 68, 3, WOOD)
	roof(34, 60, 79, 18)
	pot(23, 132)
	pot(102, 134)
	# Stall: recessed work area, awning, containers, counter and sign.
	polygon([Vector2i(173, 141), Vector2i(302, 141), Vector2i(313, 151), Vector2i(178, 151)], WOOD_DARK)
	rect(177, 78, 126, 67, WOOD_DARK)
	rect(181, 82, 118, 60, CLOUD)
	rect(184, 88, 112, 35, WOOD)
	rect(187, 91, 106, 30, PAPER)
	rect(193, 96, 33, 21, WOOD_DARK)
	rect(195, 98, 29, 17, GLASS)
	rect(197, 99, 10, 5, CLOUD)
	rect(208, 98, 2, 17, WOOD)
	rect(195, 106, 29, 2, WOOD)
	rect(246, 95, 43, 22, WOOD_DARK)
	rect(248, 97, 39, 18, CLOUD)
	rect(248, 105, 39, 2, WOOD)
	for x in [251, 260, 270, 279]:
		rect(x, 99, 5, 6, TEAL if x % 2 else SUN)
		rect(x + 1, 98, 3, 1, WOOD_DARK)
		rect(x, 109, 5, 5, WOOD_LIGHT)
	roof(173, 56, 134, 23)
	for x in range(177, 302, 12):
		rect(x, 81, 6, 7, SUN)
		rect(x + 6, 81, 6, 7, PAPER)
		rect(x, 88, 6, 2, WOOD_LIGHT)
		rect(x + 6, 88, 6, 2, CLOUD)
	rect(180, 122, 120, 4, INK)
	polygon([Vector2i(177, 125), Vector2i(302, 125), Vector2i(299, 131), Vector2i(180, 131)], WOOD_LIGHT)
	rect(180, 131, 119, 14, WOOD_DARK)
	rect(183, 133, 113, 10, WOOD)
	for x in range(187, 296, 10):
		rect(x, 134, 1, 8, WOOD_DARK)
		rect(x + 2, 135, 5, 1, WOOD_LIGHT)
	for x in [228, 234, 240]:
		rect(x, 117, 4, 6, CLOUD)
		rect(x + 1, 117, 2, 1, PAPER)
	oval(248, 118, 17, 5, WOOD_DARK)
	for x in [250, 255, 260]:
		oval(x, 115 + x % 2, 5, 4, SUN if x % 2 else ROOF)
	rect(277, 119, 12, 3, PAPER)
	rect(279, 120, 7, 1, WOOD)
	rect(184, 48, 112, 9, WOOD_DARK)
	rect(186, 50, 108, 5, PAPER)
	# Sign text is drawn by Godot for localization and crisp rendering.
	crate(149, 138)
	crate(162, 142)
	# Community bench and roadside tree.
	polygon([Vector2i(343, 164), Vector2i(402, 164), Vector2i(408, 170), Vector2i(349, 170)], ROAD_SHADE)
	rect(350, 149, 4, 17, WOOD_DARK)
	rect(395, 149, 4, 17, WOOD_DARK)
	rect(348, 143, 54, 6, WOOD_DARK)
	rect(350, 144, 50, 3, WOOD_LIGHT)
	rect(347, 152, 57, 4, WOOD)
	rect(349, 152, 53, 1, WOOD_LIGHT)
	oval(414, 160, 47, 9, GRASS)
	polygon([Vector2i(435, 143), Vector2i(443, 143), Vector2i(445, 165), Vector2i(434, 165)], WOOD_DARK)
	rect(436, 148, 3, 15, WOOD)
	for cluster in [[417, 134, 21, 20], [430, 122, 25, 25], [440, 134, 20, 19], [426, 139, 27, 17]]:
		oval(cluster[0], cluster[1], cluster[2], cluster[3], GRASS)
	for cluster in [[421, 136, 12, 7], [434, 125, 14, 8], [444, 137, 11, 7], [430, 142, 14, 6]]:
		oval(cluster[0], cluster[1], cluster[2], cluster[3], Color("#789065"))
		rect(cluster[0] + 3, cluster[1] + 1, 4, 1, GRASS_LIGHT)
	pot(404, 146)
	if canvas.save_png(OUTPUT) != OK:
		push_error("Cannot save " + OUTPUT)
		quit(1)
		return
	print("Created ", OUTPUT)
	quit()
