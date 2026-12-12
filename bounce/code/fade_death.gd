extends MeshInstance2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	modulate.a = 0
	for i in range(80):
		modulate.a += 0.0125
		await get_tree().create_timer(0.01).timeout


func _process(delta: float) -> void:
	position = Global.player_pos
