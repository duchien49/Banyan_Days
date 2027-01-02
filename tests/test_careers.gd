extends SceneTree

const Careers = preload("res://scripts/managers/careers.gd")
const Free = preload("res://scripts/managers/free_play.gd")
const Content = preload("res://scripts/managers/content.gd")
const Touch = preload("res://scripts/player/touch_controls.gd")
const Mixing = preload("res://scripts/managers/mixing.gd")
var failures := 0
var checks := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error(message)

func _initialize() -> void:
	call_deferred("run_checks")

func run_checks() -> void:
	check(Mixing.recipe_for(Mixing.empty()) == "", "empty mix rejected")
	for id in Content.RECIPES:
		check(Mixing.recipe_for(Content.RECIPES[id].items) == id, "recipe quantities match")
	check(Mixing.recipe_for({"unknown": 1}) == "", "unknown ingredient rejected")
	var stock := {}
	for id in Content.INGREDIENTS:
		stock[id] = 0
	var snapshot := {"stage": "ending", "wallet_balance": 30000000, "stock": stock}
	var free = Free.new()
	check(free.start(snapshot), "free play starts")
	var expected := 30000000
	for id in Careers.JOBS:
		var answers := []
		for task in Careers.JOBS[id].tasks:
			check(int(task[2]) >= 0 and int(task[2]) < task[1].size(), "valid task answer")
			answers.append(int(task[2]))
		check(not free.complete_job(id, [99, 99]), "invalid answers rejected")
		check(free.complete_job(id, answers), "job completes: " + id)
		expected += int(Careers.JOBS[id].pay)
		check(free.balance() == expected, "job pay added once")
		check(not free.complete_job(id, answers), "duplicate job rejected")
		check(Careers.valid(snapshot) and Free.valid(snapshot), "career and ledger validate")
		check(free.minutes() == 510, "job advances time")
		free.close_shift()
		check(free.next_day(), "next day advances")
	check(free.buy_and_open({"tea": 3, "milk": 2, "fruit": 1, "sugar": 3}) == "", "purchase after jobs")
	check(Careers.valid(snapshot) and Free.valid(snapshot), "mixed ledger validates")
	var invalid: Dictionary = snapshot.duplicate(true)
	invalid.careers.counts.grocery += 1
	check(not Free.valid(invalid), "fabricated earnings rejected")
	var touch = Touch.new()
	root.add_child(touch)
	touch.set_active(true)
	var press := InputEventScreenTouch.new()
	press.index = 1
	press.pressed = true
	press.position = Vector2(65, 201)
	touch._input(press)
	check(touch.direction == Vector2.RIGHT, "touch pad moves right")
	press.pressed = false
	touch._input(press)
	check(touch.direction == Vector2.ZERO, "touch release stops movement")
	touch.queue_free()
	print("Career and touch tests: %d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)
