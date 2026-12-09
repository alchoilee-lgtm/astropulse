extends Area2D




func _on_area_entered(area: Area2D) -> void:
	modulate = Color(1.5, 1.5, 1.5)


func _on_area_exited(area: Area2D) -> void:
	modulate = Color(1.0, 1.0, 1.0)
