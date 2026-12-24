extends Node2D

var level = 1

func _ready() -> void:
	pass # Replace with function body.

func position_ring():
	if level == 6:
			level = 1
	if level == 0:
		level = 5
	#Timekeeper song 
	if level == 1:
		$Planetring.position = $Timekeeper.position
	#unknown song for now
	if level == 2:
		$Planetring.position = $blank.position
	#unknown song for now
	if level == 3:
		$Planetring.position = $blank2.position
	#unknown song for now
	if level == 4:
		$Planetring.position = $blank3.position
	#unknown song for now
	if level == 5:
		$Planetring.position = $blank4.position

func _process(delta: float) -> void:
	$Planetring.rotation += 0.1
	if Input.is_action_just_pressed("ui_up"):
		level += 1
		position_ring()
	
	if Input.is_action_just_pressed("ui_down"):
		level -= 1
		position_ring()
	
	if Input.is_action_just_pressed("ui_accept"):
		if level == 1:
			get_tree().change_scene_to_file("res://scenes/timekeeper.tscn")

		#if level == 2:
			

		#if level == 3:
			

		#if level == 4:
			

		#if level == 5:
			
