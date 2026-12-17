extends Area2D

var pressed
var pulsed

var size
var id
func _ready() -> void:
	rotation_degrees = randi_range(0, 360)
	if size == "small":
		scale = Vector2(0.7, 0.7)
		modulate = Color(0.5, 1.5, 1.5)
func _on_area_entered(area: Area2D) -> void:
	modulate = Color(1.5, 1.5, 1.5)


func _on_area_exited(area: Area2D) -> void:
	modulate = Color(1.0, 1.0, 1.0)

func _process(delta: float) -> void: 
	if position.distance_to(Global.player_pos) < 120 and Input.is_action_just_pressed("press"):
		pressed = true
		scale = Vector2(0.9, 0.9)
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1, 1), 0.3) \
			.set_trans(Tween.TRANS_SINE) \
			.set_ease(Tween.EASE_OUT)
		return
	
	if id == Global.jump + 1 and not pressed and not pulsed:
		pulsed = true
		var tween = create_tween()
		tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.2) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
