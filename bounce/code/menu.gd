extends Node2D

var positioned = 1
var pressed = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if pressed:
		return
	if Input.is_action_just_pressed("up") and positioned == 0:
		$Selector.position.y -= 125
		positioned = 1
	if Input.is_action_just_pressed("down") and positioned == 1:
		$Selector.position.y += 125
		positioned = 0
	if Input.is_action_just_pressed("ui_accept"):
		if positioned == 0:
			pressed = true
			get_tree().quit()
		elif positioned == 1:
			pressed = true
			for i in range(4):
				$Play.modulate = Color(1.5, 1.5, 1.5)
				await get_tree().create_timer(0.1).timeout
				$Play.modulate = Color(1, 1, 1)
				await get_tree().create_timer(0.1).timeout
			get_tree().change_scene_to_file("res://scenes/level_selector.tscn")
