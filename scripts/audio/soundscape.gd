extends Node
## Original synthesized audio. No external samples or network access are used.

const RATE := 22050
const BEAT := 60.0 / 96.0
const BARS := 4
const NOTES := [
	[0.0, 62, 0.32], [0.5, 69, 0.22], [1.25, 66, 0.26], [2.0, 64, 0.28], [3.0, 69, 0.20],
	[4.0, 71, 0.26], [4.75, 69, 0.20], [5.5, 66, 0.24], [6.5, 64, 0.22], [7.25, 66, 0.18],
	[8.0, 69, 0.28], [9.0, 74, 0.20], [9.75, 71, 0.22], [10.5, 69, 0.26], [11.25, 66, 0.20],
	[12.0, 64, 0.27], [13.0, 66, 0.20], [14.0, 69, 0.23], [15.0, 62, 0.26],
]
const BASS := [[0.0, 50], [2.0, 57], [4.0, 47], [6.0, 54], [8.0, 55], [10.0, 62], [12.0, 57], [14.0, 52]]

var music := AudioStreamPlayer.new()
var effects := AudioStreamPlayer.new()
var click_sound: AudioStreamWAV
var effects_enabled := true

static func _pluck(samples: PackedFloat32Array, beat: float, note: int, gain: float, duration: float) -> void:
	var frequency := 440.0 * pow(2.0, (note - 69) / 12.0)
	var start := roundi(beat * BEAT * RATE)
	var frames := roundi(duration * RATE)
	for i in frames:
		var t := float(i) / RATE
		var envelope := minf(t / 0.008, 1.0) * exp(-5.0 * t) * minf((duration - t) / 0.025, 1.0)
		var phase := TAU * frequency * t
		var wave := sin(phase) + 0.28 * sin(phase * 2.0) + 0.10 * sin(phase * 3.0)
		var index := (start + i) % samples.size()
		samples[index] += wave * envelope * gain

static func _wav(samples: PackedFloat32Array, looping: bool) -> AudioStreamWAV:
	var bytes := PackedByteArray()
	bytes.resize(samples.size() * 2)
	for i in samples.size():
		bytes.encode_s16(i * 2, roundi(clampf(samples[i], -0.95, 0.95) * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = RATE
	wav.stereo = false
	wav.data = bytes
	if looping:
		wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
		wav.loop_begin = 0
		wav.loop_end = samples.size()
	return wav

static func make_music() -> AudioStreamWAV:
	var samples := PackedFloat32Array()
	samples.resize(roundi(BARS * 4 * BEAT * RATE))
	for note in NOTES:
		_pluck(samples, float(note[0]), int(note[1]), float(note[2]) * 0.34, 0.72)
	for note in BASS:
		_pluck(samples, float(note[0]), int(note[1]), 0.055, 0.78)
	return _wav(samples, true)

static func make_click() -> AudioStreamWAV:
	var samples := PackedFloat32Array()
	samples.resize(roundi(RATE * 0.085))
	for i in samples.size():
		var t := float(i) / RATE
		var envelope := minf(t / 0.003, 1.0) * pow(1.0 - t / 0.085, 2.0)
		samples[i] = 0.14 * envelope * sin(TAU * 660.0 * t)
	return _wav(samples, false)

func _ready() -> void:
	add_child(music)
	add_child(effects)
	if DisplayServer.get_name() == "headless":
		return
	music.stream = make_music()
	click_sound = make_click()
	effects.stream = click_sound

func apply_levels(music_level: float, effects_level: float) -> void:
	effects_enabled = effects_level > 0.0
	music.volume_db = linear_to_db(maxf(music_level, 0.0001))
	effects.volume_db = linear_to_db(maxf(effects_level, 0.0001))
	music.stream_paused = music_level <= 0.0
	if music.is_inside_tree() and music.stream != null and music_level > 0.0 and not music.playing:
		music.play()
	if effects_level <= 0.0 and effects.playing:
		effects.stop()

func click() -> void:
	if effects_enabled and effects.is_inside_tree() and effects.stream != null:
		effects.play()
