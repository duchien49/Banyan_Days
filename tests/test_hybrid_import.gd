extends SceneTree
## Run in the isolated import project created by tools/test_hybrid_import.ps1.

func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var manifest = JSON.parse_string(FileAccess.get_file_as_string("res://qa_assets/manifest.json"))
	if not manifest is Array or manifest.is_empty():
		push_error("Missing portrait manifest")
		quit(1)
		return
	var failures := 0
	for entry in manifest:
		var filename: String = String(entry.output).get_file()
		var texture := load("res://qa_assets/portraits/" + filename) as Texture2D
		if texture == null:
			failures += 1
			continue
		var image := texture.get_image()
		if image == null or image.get_width() != int(entry.width) or image.get_height() != int(entry.height):
			failures += 1
		elif image.detect_alpha() == Image.ALPHA_NONE or image.has_mipmaps():
			failures += 1
	var pixel_texture := load("res://qa_assets/minh_idle.png") as Texture2D
	if pixel_texture == null:
		failures += 1
	elif pixel_texture.get_image().has_mipmaps():
		failures += 1
	if int(ProjectSettings.get_setting("rendering/textures/canvas_textures/default_texture_filter")) != 0:
		failures += 1
	var sprites = JSON.parse_string(FileAccess.get_file_as_string("res://qa_assets/sprite_manifest.json"))
	if not sprites is Array or sprites.is_empty():
		failures += 1
	else:
		for entry in sprites:
			var filename: String = String(entry.output).get_file()
			var texture := load("res://qa_assets/sprites/" + filename) as Texture2D
			if texture == null:
				failures += 1
				continue
			var image := texture.get_image()
			if image == null or image.get_width() != int(entry.width) or image.get_height() != int(entry.height):
				failures += 1
			elif image.detect_alpha() == Image.ALPHA_NONE or image.has_mipmaps():
				failures += 1
			if int(entry.width) != int(entry.frame_width) * int(entry.columns) or int(entry.height) != int(entry.frame_height) * int(entry.rows):
				failures += 1
	var expressions = JSON.parse_string(FileAccess.get_file_as_string("res://qa_assets/expression_manifest.json"))
	if not expressions is Array or expressions.is_empty():
		failures += 1
	else:
		for entry in expressions:
			var filename: String = String(entry.output).get_file()
			var texture := load("res://qa_assets/expressions/" + filename) as Texture2D
			if texture == null:
				failures += 1
				continue
			var image := texture.get_image()
			if image == null or image.get_width() != int(entry.width) or image.get_height() != int(entry.height):
				failures += 1
			elif image.detect_alpha() == Image.ALPHA_NONE or image.has_mipmaps():
				failures += 1
	if failures > 0:
		push_error("Hybrid import checks failed: %d" % failures)
		quit(1)
		return
	print("Hybrid import checks passed for %d portraits, %d expressions and %d sprite sheets" % [manifest.size(), expressions.size(), sprites.size()])
	quit()
