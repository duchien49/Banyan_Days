extends RefCounted

var path := "user://settings.cfg"
var fullscreen := false

func load_settings() -> void:
	var config := ConfigFile.new()
	fullscreen = false
	if config.load(path) == OK:
		var value = config.get_value("display", "fullscreen", false)
		if value is bool:
			fullscreen = value

func save_settings() -> bool:
	var config := ConfigFile.new()
	config.set_value("display", "fullscreen", fullscreen)
	return config.save(path) == OK

func apply() -> void:
	if DisplayServer.get_name() == "headless":
		return
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED)
