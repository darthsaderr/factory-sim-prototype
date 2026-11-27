extends Node3D
var moving_r: bool = true
var moving_l: bool = false


func move(dir: Vector3, dist: float) -> void:
	translate(dir * dist)


func pace() -> void:
	var start_x = -1.0
	var goal_x = 9.0

	if moving_r:
		#print("pace right")
		global_position = global_position.move_toward(Vector3(goal_x, 0.0, 0.0), 2.0)
		if position.x >= goal_x:
			moving_r = false
			moving_l = true

	elif moving_l:
		#print("pace left")
		global_position = global_position.move_toward(Vector3(start_x, 0.0, 0.0), 2.0)
		if position.x <= start_x:
			moving_l = false
			moving_r = true
