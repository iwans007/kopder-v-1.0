extends Button

func _ready() -> void:
	pressed.connect(_on_jump_button_pressed)

func _on_jump_button_pressed() -> void:
	var current := get_tree().current_scene
	if current == null:
		return
	var player := current.find_child("Player", true, false)
	if player and player.has_method("trigger_jump"):
		player.trigger_jump()

