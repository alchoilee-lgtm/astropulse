extends Node2D

var asteroid = preload("res://scenes/asteroid.tscn")
var rock = preload("res://scenes/rock.tscn")
var planet = preload("res://scenes/planet.tscn")
var black_hole = preload("res://scenes/black_hole.tscn")
var white_hole = preload("res://scenes/white_hole.tscn")
var half_curved_line_time = (0.5 * PI * 150) / 1600.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.jump = 0
	Global.button_clicked = 0                         
	Global.play_mode = "jump"        
	Global.started_rotating = 0
	Global.beat_times = [0.0]
	var index = Global.positions.size()
	var collectable_index = Global.collectable_positions.size()
	
	#Asteroid and Planet Cloning
	
	for i in index:
		if Global.point_types[i] == 0:
			var asteroid_clone = asteroid.instantiate()
			add_child.call_deferred(asteroid_clone)
			asteroid_clone.position = Global.positions[i]
			asteroid_clone.id = i
			asteroid_clone.size = "normal"
		elif Global.point_types[i] == -1 :
			var planet_clone = planet.instantiate()
			planet_clone.position = Global.positions[i] - Vector2(150, 0)
			planet_clone.planet_side = -1
			add_child.call_deferred(planet_clone)
		elif Global.point_types[i] == 1:
			var planet_clone = planet.instantiate()
			planet_clone.position = Global.positions[i] + Vector2(150, 0)
			planet_clone.planet_side = 1
			add_child.call_deferred(planet_clone)
		elif Global.point_types[i] == 2:
			var asteroid_clone = asteroid.instantiate()
			add_child.call_deferred(asteroid_clone)
			asteroid_clone.position = Global.positions[i]
			asteroid_clone.size = "small"
	#Beat Time list timestamp thing:D
	
	var half_trim = 150.0 / sqrt(2.0)
	for i in range(index - 1):
		if (Global.point_types[i] == 0 or Global.point_types[i] == 2) and (Global.point_types[i + 1] == 0 or Global.point_types[i + 1] == 2):
			var distance_between = Global.positions[i].distance_to(Global.positions[i + 1])
			Global.beat_times.append(Global.beat_times[i] + distance_between/800.0)
		else:
			var straight_line_time = (Global.positions[i].distance_to(Global.positions[i + 1]) - half_trim) / 800.0
			Global.beat_times.append(Global.beat_times[i] + straight_line_time + half_curved_line_time)
	
	#Rock Spawner
	
	for i in collectable_index:         
		var rock_clone = rock.instantiate()
		add_child.call_deferred(rock_clone)
		rock_clone.position = Global.collectable_positions[i]
	
	# Portal Spawner
	
	for i in Global.portal_positions.size():
		if Global.portal_types[i] == -1:
			var b_hole_clone = black_hole.instantiate()
			add_child.call_deferred(b_hole_clone)
			b_hole_clone.position = Global.portal_positions[i]
		if Global.portal_types[i] == 1:
			var w_hole_clone = white_hole.instantiate()
			add_child.call_deferred(w_hole_clone)
			w_hole_clone.position = Global.portal_positions[i]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.dead == true:
		queue_free()
