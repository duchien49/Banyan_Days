extends SceneTree

const Bench = preload("res://scripts/managers/workbench.gd")
const Careers = preload("res://scripts/managers/careers.gd")
const Free = preload("res://scripts/managers/free_play.gd")
const Main = preload("res://scenes/main/Main.tscn")
const RunState = preload("res://scripts/managers/run_state.gd")
var checks := 0
var failures := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error(message)

func _initialize() -> void:
	call_deferred("run_checks")

func solve(bench) -> void:
	var exercise: Dictionary = bench.current()
	match exercise.kind:
		"sequence", "select":
			for index in exercise.answer:
				bench.set_value(index)
		"levels", "match":
			for i in exercise.answer.size():
				bench.set_value(i, exercise.answer[i])

func run_checks() -> void:
	var bench = Bench.new()
	check(not bench.begin("missing") and not bench.passes(), "invalid job rejected")
	check(Bench.EXERCISES.size() == Careers.JOBS.size(), "all careers have practice")
	var game = Main.instantiate()
	root.add_child(game)
	await process_frame
	for id in Careers.JOBS:
		check(bench.begin(id), "start " + id)
		game._bench_start(id)
		for step in 2:
			check(not bench.passes(), "empty exercise rejected: " + id)
			check(game.modal == "bench", "practice UI renders")
			solve(bench)
			solve(game.bench)
			check(bench.passes(), "solution accepted: " + id)
			game._bench_check()
			check(game.modal == "bench_result", "practice result renders")
			if step == 0:
				check(not bench.finished() and bench.next(), "advance after passing")
				game._bench_next()
		check(bench.finished(), "job finished: " + id)
		check(not bench.next(), "cannot advance past final exercise")
	bench.begin("repair")
	bench.set_value(0, 2)
	bench.set_value(1, 2)
	check(bench.passes(), "alternate valid cleanup allocation")
	bench.set_value(0, 99)
	check(not bench.passes() and bench.values[0] == 3, "cleanup limits enforced")
	game.store.directory = "user://test-runs/workbench-ui-" + str(Time.get_ticks_usec())
	game.run.new_run()
	game.run.data.stage = "ending"
	game.run.data.objective_id = RunState.OBJECTIVES.ending
	game.in_game = true
	game._start_freeplay()
	check(game.free.active(), "UI test starts post-story mode")
	var before_pay: int = game.free.balance()
	game._bench_start("grocery")
	for step in 2:
		solve(game.bench)
		game._bench_check()
		if step == 0:
			game._bench_next()
	check(game.bench.finished(), "UI practice has a finished state")
	game._bench_finish()
	check(int(game.run.data.careers.counts.grocery) == 1, "UI awards career progress")
	check(game.free.balance() == before_pay + int(Careers.JOBS.grocery.pay), "UI pays one reward")
	check(Free.valid(game.run.data), "UI career ledger validates")
	game.world.reduce_motion = true
	game.settings.text_size = 2
	game.settings.music_volume = 0.0
	game.settings.effects_volume = 0.25
	check(game.settings.save_settings(), "UI settings persist")
	game.queue_free()
	await process_frame
	print("Workbench: %d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)
