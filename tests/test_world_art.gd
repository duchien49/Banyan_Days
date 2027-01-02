extends SceneTree

const World = preload("res://scripts/player/market_world.gd")
const BACKDROP = preload("res://runtime_assets/world/market_day_v02.png")
var checks := 0
var failures := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error(message)

func _initialize() -> void:
	var image := BACKDROP.get_image()
	check(image != null, "market backdrop loads")
	if image != null:
		check(image.get_width() == 480 and image.get_height() == 244, "backdrop matches viewport content bounds")
		check(image.detect_alpha() == Image.ALPHA_NONE, "backdrop is fully opaque")
	check(BACKDROP.resource_path.ends_with("market_day_v02.png"), "runtime uses reviewed version")
	var world = World.new()
	root.add_child(world)
	world.set_position_from_save([240, 157])
	check(world.target() == "stall", "default world points to the shop")
	world.stage = "ending"
	world.household_intro = true
	check(world._targets().has("gathering"), "community scene target draws over backdrop")
	check(world._targets().has("side_board"), "quest board target draws over backdrop")
	world.queue_free()
	print("Market art: %d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)
