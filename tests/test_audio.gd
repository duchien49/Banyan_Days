extends SceneTree

const Soundscape = preload("res://scripts/audio/soundscape.gd")
const Settings = preload("res://scripts/managers/settings_store.gd")
var checks := 0
var failures := 0

func check(condition: bool, message: String) -> void:
	checks += 1
	if not condition:
		failures += 1
		push_error(message)

func _initialize() -> void:
	var music := Soundscape.make_music()
	var click := Soundscape.make_click()
	for stream in [music, click]:
		check(stream.format == AudioStreamWAV.FORMAT_16_BITS and stream.mix_rate == Soundscape.RATE, "PCM format")
		var data: PackedByteArray = stream.data
		var peak := 0
		for i in range(0, data.size(), 2):
			peak = maxi(peak, absi(data.decode_s16(i)))
		check(peak > 100 and peak < 32767, "audible unclipped signal")
	check(music.loop_mode == AudioStreamWAV.LOOP_FORWARD and music.loop_end == music.data.size() / 2, "music loop")
	check(click.loop_mode == AudioStreamWAV.LOOP_DISABLED, "click is one shot")
	var settings = Settings.new()
	settings.path = "user://test-audio-settings.cfg"
	settings.music_volume = 0.75
	settings.effects_volume = 0.0
	check(settings.save_settings(), "audio settings save")
	settings.music_volume = 0.0
	settings.effects_volume = 1.0
	settings.load_settings()
	check(is_equal_approx(settings.music_volume, 0.75) and is_zero_approx(settings.effects_volume), "audio settings restore")
	check(settings._volume(5.0, 0.5) == 1.0 and settings._volume("bad", 0.5) == 0.5, "invalid volume handled")
	print("Audio: %d checks, %d failures" % [checks, failures])
	quit(1 if failures else 0)
