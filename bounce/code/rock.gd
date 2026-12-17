extends Area2D


var entered = 0
var last_entered = 0
var distance_from_inside = 0


func _ready() -> void:
	rotation_degrees = randi_range(0, 360)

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
		var tween = create_tween()
		tween.tween_property($Star, "scale", Vector2(1.3, 1.3), 0.1) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT) \
