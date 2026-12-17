extends Area2D

var planet_side
var touching = 0
var first_time = 0
var turned_radians = 0.0
var was_holding = false
var dir

func _ready():
	dir = float(planet_side)

func _process(delta: float) -> void:
	$Planetring.rotation += 800.0 / 150.0 * delta * dir
	if touching == 1:
		if Input.is_action_pressed("press"):
			was_holding = true
	
	
		if was_holding and not Input.is_action_pressed("press"):
			Global.started_rotating = 0
			touching = 0
			Global.jump += 1
			return
		
		if first_time == 0:
			Global.started_rotating = 1
			look_at(Global.player_pos)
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
	
