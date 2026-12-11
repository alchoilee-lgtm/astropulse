extends Area2D

var perfect = preload("res://scenes/perfect.tscn")
var entered = 0
var last_entered = 0
var distance_from_inside = 0

func _on_area_entered(area: Area2D) -> void:
	modulate = Color(1.5, 1.5, 1.5)
	last_entered = entered
	entered = 1

func _on_area_exited(area: Area2D) -> void:
	modulate = Color(1.0, 1.0, 1.0)
	last_entered = entered
	entered = 0
	

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("press") and entered == 1:
		var perfect_clone = perfect.instantiate()
		get_parent().add_child(perfect_clone)
		perfect_clone.position = position
		queue_free()
	#elif entered == 0 and last_entered == 1:
		#get_tree().paused = true
