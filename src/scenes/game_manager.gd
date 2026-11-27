extends Node
class_name GameManager
@onready var command_buttons: CanvasLayer = $UI/CommandButtons
@onready var crash_dummy: Node3D = $CrashDummy
@onready var spawn_dialog: SpawnDialog = $UI/SpawnDialog
@onready var factory_level: Node3D = $FactoryLevel

var press_scene = preload("res://src/scenes/hydraulic_press.tscn")

var tick_duration: float = 0.5  # 2 ticks per second
var accumulator: float = 0.0


func _process(delta: float) -> void:
	accumulator += delta

	while accumulator >= tick_duration:
		simulate_tick()
		accumulator -= tick_duration


func simulate_tick() -> void:
	if command_buttons.pacing:
		crash_dummy.pace()
	if spawn_dialog.spawning:
		spawn_press()


func spawn_press() -> void:
	var hp = press_scene.instantiate()
	factory_level.add_child(hp, true)
	var hydraulic_press = factory_level.get_children()
	hydraulic_press[-1].global_position.x = spawn_dialog.spawn_x
	hydraulic_press[-1].global_position.z = spawn_dialog.spawn_y
