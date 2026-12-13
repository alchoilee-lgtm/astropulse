extends Area2D

var touching = 0
var first_time = 0
var turned_radians = 0.0
var dir = 0.0

func _process(delta: float) -> void:
	if touching == 1:
		if turned_radians >= 1.0 * PI:
			Global.started_rotating = 0
			touching = 0
			Global.jump += 1
			return
		if first_time == 0:
			Global.started_rotating = 1
			look_at(Global.player_pos)
			print(rotation_degrees)
			if Global.player_dir == 1:
				dir = 1.0 
			if Global.player_dir == -1:
				dir = -1.0
			first_time = 1
		var angular_speed = 800.0 / 150.0
		var step = angular_speed * delta
		rotation += step * dir
		turned_radians += step
		Global.planet_orbit_pos = $Pivot.global_position
	
func _on_area_entered(area: Area2D) -> void:
	if first_time == 0:
		touching = 1


func _on_area_exited(area: Area2D) -> void:
	touching = 0
	
