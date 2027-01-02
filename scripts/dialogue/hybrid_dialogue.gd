extends Control
## Standalone dialogue view. The caller owns dialogue progression and approved assets.

signal continue_requested
signal choice_selected(index: int)

@onready var portrait: TextureRect = %Portrait
@onready var speaker: Label = %Speaker
@onready var body: Label = %Body
@onready var choices: VBoxContainer = %Choices
@onready var next_button: Button = %Next


func _ready() -> void:
	next_button.pressed.connect(func() -> void: continue_requested.emit())
	hide()


func show_line(texture: Texture2D, speaker_name: String, line: String, options: Array[String] = []) -> void:
	portrait.texture = texture
	portrait.visible = texture != null
	speaker.text = speaker_name
	body.text = line
	for child in choices.get_children():
		choices.remove_child(child)
		child.queue_free()
	for index in options.size():
		var button := Button.new()
		button.text = options[index]
		button.pressed.connect(func() -> void: choice_selected.emit(index))
		choices.add_child(button)
	choices.visible = not options.is_empty()
	next_button.visible = options.is_empty()
	show()
	if options.is_empty():
		next_button.grab_focus()
	else:
		(choices.get_child(0) as Button).grab_focus()


func set_portrait(texture: Texture2D) -> void:
	portrait.texture = texture
	portrait.visible = texture != null
