extends CPUParticles2D




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation_degrees = 0
	position = Global.player_pos - Vector2(0, 500)
