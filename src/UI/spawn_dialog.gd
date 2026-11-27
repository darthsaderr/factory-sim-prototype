extends CanvasLayer
class_name SpawnDialog
@onready var spawn_dialog: SpawnDialog = $"."

@onready var x_text_input: TextEdit = $Control/Panel/xTextInput
@onready var y_text_input: TextEdit = $Control/Panel/yTextInput

@export var spawning: bool = false
@export var spawn_x: float = 0.0
@export var spawn_y: float = 0.0


func _on_spawn_button_pressed() -> void:
	spawn_x = x_text_input.text.to_float()
	spawn_y = y_text_input.text.to_float()
	spawning = true
	spawn_dialog.visible = false


func _on_cancel_button_pressed() -> void:
	spawn_dialog.visible = false
