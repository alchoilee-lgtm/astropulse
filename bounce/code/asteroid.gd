extends Area2D

var size

func _ready() -> void:
	rotation_degrees = randi_range(0, 360)
	if size == "small":
		scale = Vector2(0.5, 0.5)
func _on_area_entered(area: Area2D) -> void:
	modulate = Color(1.5, 1.5, 1.5)


func _on_area_exited(area: Area2D) -> void:
	modulate = Color(1.0, 1.0, 1.0)
