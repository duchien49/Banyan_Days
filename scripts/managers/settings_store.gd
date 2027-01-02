extends RefCounted

var path := "user://settings.cfg"
var fullscreen := false
var music_volume := 0.25
var effects_volume := 0.5
var text_size := 1
var reduce_motion := false

func _volume(value: Variant, fallback: float) -> float:
	if (value is int or value is float) and is_finite(float(value)):
		return clampf(float(value), 0.0, 1.0)
	return fallback

func load_settings() -> void:
	var config := ConfigFile.new()
	fullscreen = false
	music_volume = 0.25
	effects_volume = 0.5
	text_size = 1
	reduce_motion = false
	if config.load(path) == OK:
		var value = config.get_value("display", "fullscreen", false)
		if value is bool:
			fullscreen = value
		music_volume = _volume(config.get_value("audio", "music", 0.25), 0.25)
		effects_volume = _volume(config.get_value("audio", "effects", 0.5), 0.5)
		var size = config.get_value("accessibility", "text_size", 1)
		if size is int and size >= 0 and size <= 2:
			text_size = size
		var motion = config.get_value("accessibility", "reduce_motion", false)
		if motion is bool:
			reduce_motion = motion

func save_settings() -> bool:
	var config := ConfigFile.new()
	config.set_value("display", "fullscreen", fullscreen)
	config.set_value("audio", "music", music_volume)
	config.set_value("audio", "effects", effects_volume)
	config.set_value("accessibility", "text_size", text_size)
	config.set_value("accessibility", "reduce_motion", reduce_motion)
	return config.save(path) == OK

func apply() -> void:
	if DisplayServer.get_name() == "headless" or OS.has_feature("mobile"):
		return
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED)
