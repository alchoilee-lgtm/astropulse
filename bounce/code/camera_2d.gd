extends Camera2D

var last_mode = "jump"
var current_mode = "jump"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	last_mode = current_mode
	current_mode = Global.play_mode
	if Global.play_mode == "hole":
		zoom = Vector2(0.4, 0.4)
		rotate(1 * delta)
		var tween = create_tween()
		tween.tween_property(self, "zoom", Vector2(0.5, 0.5), 0.4) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
	if current_mode != last_mode:
		var tween = create_tween()
		tween.tween_property(self, "rotation", 0, 0.4) \
		.set_trans(Tween.TRANS_SINE) \
		.set_ease(Tween.EASE_OUT)
