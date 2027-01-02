extends SceneTree

func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var scene := load("res://scenes/ui/HybridDialogue.tscn") as PackedScene
	if scene == null:
		push_error("Dialogue scene failed to load")
		quit(1)
		return
	var view = scene.instantiate()
	root.add_child(view)
	var options: Array[String] = ["Có", "Để sau"]
	var events: Array = []
	view.choice_selected.connect(func(index: int) -> void: events.append(index))
	view.continue_requested.connect(func() -> void: events.append("continue"))
	view.show_line(null, "Thu", "Chào Minh.", options)
	var valid: bool = view.visible and view.choices.get_child_count() == 2 and view.portrait.texture_filter == 2
	view.choices.get_child(1).pressed.emit()
	view.show_line(null, "Minh", "Chào Thu.")
	view.next_button.pressed.emit()
	valid = valid and view.next_button.visible and view.choices.get_child_count() == 0
	valid = valid and events == [1, "continue"]
	view.queue_free()
	if not valid:
		push_error("Dialogue checks failed")
		quit(1)
		return
	print("Hybrid dialogue checks passed")
	quit()
