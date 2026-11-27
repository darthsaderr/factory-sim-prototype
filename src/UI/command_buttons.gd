extends CanvasLayer
class_name CommandButtons
@onready var spawn_dialog: SpawnDialog = $"../SpawnDialog"

@export var pacing: bool = false


func _on_pace_button_pressed() -> void:
	pacing = true


func _on_spawn_press_button_pressed() -> void:
	spawn_dialog.visible = true
