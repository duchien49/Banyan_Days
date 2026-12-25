extends SceneTree

const Main = preload("res://scenes/main/Main.tscn")

func _initialize() -> void:
	call_deferred("_capture")

func _frame() -> void:
	await RenderingServer.frame_post_draw
	await RenderingServer.frame_post_draw

func _shot(name: String) -> void:
	var path := ProjectSettings.globalize_path("res://build/" + name + ".png")
	root.get_texture().get_image().save_png(path)

func _capture() -> void:
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://build"))
	if not FileAccess.file_exists("res://build/.gdignore"):
		var ignore := FileAccess.open("res://build/.gdignore", FileAccess.WRITE)
		ignore.close()
	var game = Main.instantiate()
	root.add_child(game)
	await _frame()
	_shot("preview-menu")
	game.store.directory = "user://test-runs/capture-" + str(Time.get_ticks_usec())
	game._start_run()
	game._resume_world()
	game.world.set_position_from_save([230, 180])
	await _frame()
	_shot("preview-world")
	game._prep()
	await _frame()
	_shot("preview-prep")
	quit()
