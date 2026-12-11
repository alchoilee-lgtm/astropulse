extends Sprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale = Vector2(0.25, 0.25)
	for i in range(20):
		scale -= Vector2(0.002, 0.002)
		position.y -= 3
		await get_tree().create_timer(0.01).timeout
		modulate.a -= 0.05
