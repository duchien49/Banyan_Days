extends SceneTree

const State = preload("res://scripts/managers/run_state.gd")
const Store = preload("res://scripts/managers/save_store.gd")
const Settings = preload("res://scripts/managers/settings_store.gd")
const Content = preload("res://scripts/managers/content.gd")
const Main = preload("res://scenes/main/Main.tscn")
var failures := 0
var checks := 0

func check(condition: bool, description: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error("FAIL: " + description)

func _initialize() -> void:
	call_deferred("_run")

func _run() -> void:
	var ids := {}
	for order in Content.ORDERS:
		check(not ids.has(order.id) and Content.RECIPES.has(order.recipe) and order.price > 0, "catalog order references are valid")
		ids[order.id] = true
	for recipe in Content.RECIPES.values():
		for ingredient in recipe.items:
			check(Content.INGREDIENTS.has(ingredient) and recipe.items[ingredient] > 0, "catalog ingredient references are valid")
	for path in [
		"res://assets/characters/spritesheets/sa_chr_minh_idle_mvp.png",
		"res://assets/characters/spritesheets/sa_chr_minh_walk_mvp.png",
		"res://assets/characters/spritesheets/sa_chr_minh_interact_mvp.png",
		"res://assets/characters/spritesheets/sa_chr_thu_idle_mvp.png",
		"res://assets/characters/spritesheets/sa_chr_thu_talk_mvp.png",
	]:
		check(ResourceLoader.exists(path), "sprite resource available: " + path)
	var state = State.new()
	var store = Store.new()
	store.directory = "user://test-runs/" + str(Time.get_ticks_usec())
	state.new_run()
	check(store.valid(state.data), "new state validates")
	var before: Dictionary = state.data.duplicate(true)
	check(state.buy_and_open({}) != "" and state.data == before, "empty purchase is rejected without changes")
	check(state.buy_and_open({"tea": 99, "milk": -1}) != "" and state.data == before, "invalid quantity is rejected")
	check(state.buy_and_open({"tea": 999, "milk": 999, "fruit": 999, "sugar": 999}) != "" and state.data == before, "overspending is rejected")
	check(state.buy_and_open({"tea": 3, "milk": 2, "fruit": 1, "sugar": 3}) == "", "purchase opens shift")
	check(int(state.data.wallet_balance) == 29845000, "purchase cost deducted once")
	check(state.buy_and_open({"tea": 1}) != "", "duplicate purchase is rejected")
	check(state.serve("order_01", "milk_tea").contains("Hoàn tất"), "first order served")
	var after_first: Dictionary = state.data.duplicate(true)
	check(state.serve("order_01", "milk_tea").contains("không còn") and state.data == after_first, "duplicate order rejected")
	check(state.serve("order_02", "milk_tea").contains("Sai"), "wrong recipe consumes stock")
	check(state.serve("order_03", "milk_tea").contains("Thiếu"), "missing ingredients rejected")
	state.skip_order("order_03")
	state.close_shift()
	var summary: Dictionary = state.summary()
	check(summary.served == 1 and summary.missed == 2 and summary.revenue == 65000 and summary.cost == 155000, "summary matches transactions")
	check(summary.consumed_cost == 100000, "summary includes ingredients used for correct and wrong recipes")
	check(store.valid(state.data), "closed shift validates")
	state.visit_thu()
	state.record_consent(false)
	check(state.data.stage == "thu" and state.data.clue == "hidden", "no clue without consent")
	state.record_consent(true)
	check(state.data.stage == "complete" and store.valid(state.data), "consented clue validates")
	var completed: Dictionary = state.data.duplicate(true)
	state.record_consent(true)
	check(state.data == completed, "repeated consent does not change completed state")
	check(store.save_run(state.data) == "", "first save succeeds")
	var loaded: Dictionary = store.load_run()
	check(not loaded.is_empty() and not loaded.backup and loaded.data.stage == "complete", "primary load restores state")
	check(int(loaded.data.wallet_balance) == int(state.data.wallet_balance), "balance survives JSON round trip")
	check(store.save_run(state.data) == "", "second save rotates backup")
	var file := FileAccess.open(store.directory.path_join("slot_01.json"), FileAccess.WRITE)
	file.store_string("{invalid")
	file.close()
	loaded = store.load_run()
	check(not loaded.is_empty() and loaded.backup, "corrupt primary recovers backup")
	check(store.save_run(loaded.data) == "", "recovered state can be saved")
	check(not store.load_run().backup, "recovered primary is readable")
	var failing_store = Store.new()
	failing_store.directory = store.directory.path_join("slot_01.json")
	check(failing_store.save_run(state.data) != "" and not store.load_run().is_empty(), "write failure preserves valid save")
	var invalid: Dictionary = state.data.duplicate(true)
	invalid.wallet_balance = -1
	check(not store.valid(invalid), "negative balance rejected")
	invalid = state.data.duplicate(true)
	invalid.schema_version = 999
	check(not store.valid(invalid), "unknown schema rejected")
	invalid = state.data.duplicate(true)
	invalid.transaction_log.append(invalid.transaction_log[0].duplicate(true))
	check(not store.valid(invalid), "duplicate transaction rejected")
	var settings = Settings.new()
	settings.path = store.directory.path_join("settings.cfg")
	settings.fullscreen = true
	check(settings.save_settings(), "settings saved separately")
	settings.fullscreen = false
	settings.load_settings()
	check(settings.fullscreen, "settings round trip")
	state.new_run()
	check(settings.fullscreen and state.data.stage == "prep", "new run preserves settings")
	check(state.buy_and_open({"tea": 1, "milk": 1, "sugar": 1}) == "", "partial stock can open a shift")
	state.close_shift()
	var early: Dictionary = state.summary()
	check(early.served == 0 and early.missed == 3 and early.revenue == 0, "early closure marks remaining orders missed")
	check(state.summary() == early, "repeated summary does not change finances")

	var game = Main.instantiate()
	root.add_child(game)
	await process_frame
	game.store.directory = "user://test-runs/ui-" + str(Time.get_ticks_usec())
	check(game.modal == "menu", "main menu opens")
	game._new_game()
	check(game.modal == "intro" and game.in_game, "new game opens introduction")
	var run_id: String = game.run.data.run_id
	game._return_menu()
	game._new_game()
	check(game.modal == "confirm", "existing save requires new game confirmation")
	game._main_menu()
	game._continue_game()
	check(game.run.data.run_id == run_id, "cancel new game preserves existing run")
	game._resume_world()
	var initial_x: float = game.world.body.position.x
	Input.action_press("move_right")
	for i in range(8):
		await physics_frame
	Input.action_release("move_right")
	check(game.world.body.position.x > initial_x, "movement action moves player")
	game._prep()
	var modal_position: Vector2 = game.world.body.position
	Input.action_press("move_right")
	for i in range(8):
		await physics_frame
	Input.action_release("move_right")
	check(game.world.body.position == modal_position, "modal blocks world movement")
	game._resume_world()
	game.world.set_position_from_save([240, 158])
	Input.action_press("move_up")
	for i in range(30):
		await physics_frame
	Input.action_release("move_up")
	check(game.world.body.position.y >= 152, "stall collision blocks movement")
	game.world.set_position_from_save([240, 157])
	check(game.world.target() == "stall", "stall interaction target in range")
	game._prep()
	game._quantity_typed("999", "tea")
	check(game.amounts.tea == 999, "typed quantities update the purchase")
	game._quantity_typed("0", "tea")
	game._adjust("tea", 3)
	game._adjust("milk", 2)
	game._adjust("fruit", 1)
	game._adjust("sugar", 3)
	game._buy()
	check(game.modal == "" and game.run.data.stage == "shift", "UI purchase opens shift")
	game._order()
	game._serve("order_01", "milk_tea")
	game._order()
	game._serve("order_02", "fruit_tea")
	game._order()
	game._serve("order_03", "milk_tea")
	game._close_shift()
	check(game.modal == "summary" and game.run.summary().served == 3, "three orders reach summary")
	game._after_summary()
	game.world.set_position_from_save([355, 188])
	check(game.world.target() == "thu", "Thu interaction target in range")
	game._thu()
	game._consent()
	game._resume_world()
	check(game.run.data.clue == "hidden", "leaving consent does not record clue")
	game._thu()
	game._consent()
	game._record_clue()
	check(game.modal == "complete" and game.run.data.clue == "discovered", "UI reaches clue and next objective")
	game._resume_world()
	game._return_menu()
	game._continue_game()
	check(game.run.data.stage == "complete", "continue restores narrative stage")
	game.queue_free()
	await process_frame
	print("Banyan Days: %d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)
