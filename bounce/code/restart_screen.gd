extends ColorRect

var finished_animation = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(1).timeout
	$RestartTextEndScreen.modulate.a = 0
	$RestartTextEndScreen.visible = true
	for i in range(10):
		$RestartTextEndScreen.modulate.a += 0.1
		await get_tree().create_timer(0.01).timeout
	$ResetText.modulate.a = 0
	$ResetText.visible = true
	for i in range(10):
		$ResetText.modulate.a += 0.1
		await get_tree().create_timer(0.01).timeout
		$Label.modulate.a = 0
		$Label.visible = true
		$Label.text = "at " + str(roundi(((Global.time / Global.beat_times[Global.beat_times.size() - 1]) * 100))) + "%"
	for i in range(10):
		$Label.modulate.a += 0.1
		await get_tree().create_timer(0.01).timeout
	finished_animation = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if finished_animation and Input.is_action_just_pressed("press"):
		get_tree().change_scene_to_file("res://scenes/timekeeper.tscn")
