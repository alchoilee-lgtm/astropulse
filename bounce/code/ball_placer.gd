extends Area2D

var asteroid = preload("res://scenes/asteroid.tscn")
var touching = 1
var direction = -1
var start = 0
var positions = []


func _ready() -> void:
	position = Vector2(540.0, 559.0)
	var index = positions.size()
	for i in index:
		var asteroid_clone = asteroid.instantiate()
		get_parent().add_child.call_deferred(asteroid_clone)
		asteroid_clone.position = positions[i]



func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept"):
		Global.button_clicked = 1
		positions.append(round(position))
		print(positions)
		if start == 0:
			$Music.play()
			start = 1    
	if Global.button_clicked == 0:
		pass
	if Global.button_clicked == 1:
		if direction == -1:
			rotation = Vector2(-1, -1).angle()
			direction = 1
			Global.button_clicked = 2
		elif direction == 1:
			rotation = Vector2(1, -1).angle()
			direction = -1
			Global.button_clicked = 2
	if Global.button_clicked == 2:
		position += transform.x * 600 * delta


func _on_area_entered(area: Area2D) -> void:
	touching = 1


func _on_area_exited(area: Area2D) -> void:
	touching = 0
