extends Area2D

var jumped_this_frame = false
var entry_time # for calculaing if planet can be pressed
var exit_time # for calculaing if planet can be released
var holding_planet = false
var songtime       
var hit_window = 0.15
var current_time
var last_time = 0.0
var direction = -1
var start = 0
var dead = false
var touching = 0
var turned_on_planet = false
var released_planet = false
var half_curved_line_time = (0.5 * PI * 150) / 1600.0
var ideal_position
var offset_correction = Vector2.ZERO
var countdown = preload("res://scenes/countdown.tscn")
var current_speed = 800.0

func _ready() -> void:
	position = Vector2(0, 0)
	Global.player_pos = position
	Global.dead = false

func _get_song_time():
	songtime = $Timekeeper.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
	return songtime

func _die():
	if dead:
		return
	var tween := create_tween().set_parallel(true)
	tween.tween_property($Timekeeper, "pitch_scale", 0.6, 2)
	tween.tween_property($Timekeeper, "volume_db", -20, 2)
	dead = true
	await get_tree().create_timer(2).timeout
	$Timekeeper.volume_db = -80
	Global.dead = true
	get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")

func _turn_90_degrees():
	if direction == -1:
		rotation = Vector2(-1, -1).angle()
		direction = 1
		Global.button_clicked = 2
		
	elif direction == 1:
		rotation = Vector2(1, -1).angle()
		direction = -1
		Global.button_clicked = 2

func _physics_process(delta: float) -> void:
	ideal_position = current_time
	jumped_this_frame = false
	if Global.jump == 292:
		queue_free()
	if dead:
		return
	Global.player_pos = position
	
	
	if Input.is_action_just_pressed("left"):
		Global.collectable_positions.append(position)
		print(Global.collectable_positions)
	if Global.jump > 291:
		queue_free()                                   
	if Global.button_clicked == 0:
		pass
	
	if start == 0:
		if Input.is_action_just_pressed("press"):
			var new_countdown = countdown.instantiate()
			get_parent().add_child(new_countdown)
			await get_tree().create_timer(1.5).timeout
			jumped_this_frame = true
			$Timekeeper.play()
			start = 1
			Global.jump = 0
			_turn_90_degrees()
		return
	
	Global.player_dir = direction
	var raw_time = max(0.0, _get_song_time())
	if raw_time < last_time and (last_time - raw_time) <= 0.05:
		current_time = last_time
	else:
		current_time = raw_time
	last_time = current_time
	Global.time = current_time
	
	if Global.point_types[Global.jump + 1] == 2:
		if abs(current_time - Global.beat_times[Global.jump + 1]) <= 0.01:
			Global.jump += 1
			jumped_this_frame = true
			_turn_90_degrees()
			position = Global.positions[Global.jump]
			if current_time < Global.beat_times[Global.jump]:
					position -= transform.x * ((Global.beat_times[Global.jump] - current_time) * current_speed) #offsets palyer backward when pressed early
			if current_time > Global.beat_times[Global.jump]:
					position += transform.x * ((current_time - Global.beat_times[Global.jump]) * current_speed)#offsets player forward when pressed earl
			offset_correction = Vector2.ZERO
		elif Input.is_action_just_pressed("press"):
			_die()
	
	if Input.is_action_just_pressed("press"):
		var beat = Global.beat_times[Global.jump + 1]
		var target = Global.positions[Global.jump + 1]
	
	if Input.is_action_just_pressed("press") and Global.jump < Global.positions.size() and (Global.point_types[Global.jump + 1] == 0 or Global.point_types[Global.jump + 1] == -3 or Global.point_types[Global.jump + 1] == 3): #if space pressed and current jump is less than the size of positions list
		jumped_this_frame = true
		if not touching == 1:
			_turn_90_degrees() #turn direction
		if abs(current_time - Global.beat_times[Global.jump + 1]) <= hit_window:
			Global.jump += 1
			print(Global.jump)
			var time_diff = current_time - Global.beat_times[Global.jump]
			var target_pos = Global.positions[Global.jump] + transform.x * (time_diff * current_speed)
			offset_correction = position - target_pos
		elif touching == 0:
			_die()
		if Global.point_types[Global.jump] == 3:
			current_speed += 200.0
		if Global.point_types[Global.jump] == -3:
			current_speed -= 200.0
	
	if Global.button_clicked == 2:
		if Global.point_types[Global.jump + 1] == 0 or Global.point_types[Global.jump + 1] == 2 or Global.point_types[Global.jump + 1] == -3 or Global.point_types[Global.jump + 1] == 3:
			position += transform.x * current_speed * delta
			var next_offset = offset_correction.lerp(Vector2.ZERO, min(1.0, delta * 18.0))
			position -= (offset_correction - next_offset)
			offset_correction = next_offset
			holding_planet = false
			turned_on_planet = false
			released_planet = false
		else:
			entry_time = (Global.beat_times[Global.jump + 1] - half_curved_line_time)
			exit_time = (Global.beat_times[Global.jump + 1] + half_curved_line_time)
			
			
			if Input.is_action_just_pressed("press") and jumped_this_frame == false and not released_planet and touching == 0:
				if (current_time - entry_time) < -0.3 or (current_time - entry_time) > 0.1 :
					_die()
				holding_planet = true
			
			if current_time > exit_time + 1.2:
					_die()
			
			if Input.is_action_just_released("press") and holding_planet:
				if abs(current_time - exit_time) > 1.2:
					_die()
				holding_planet = false
				released_planet = true
			
			if current_time > entry_time + 1 and not holding_planet and not released_planet:
				_die()
			
			
			if Global.started_rotating == 0:
				turned_on_planet = false
				position += transform.x * current_speed * delta
				var next_offset = offset_correction.lerp(Vector2.ZERO, min(1.0, delta * 18.0))
				position -= (offset_correction - next_offset)
				offset_correction = next_offset
			else:
				if turned_on_planet == false:
					_turn_90_degrees()
					turned_on_planet = true
				
				if Input.is_action_pressed("press") and holding_planet: 
					position = Global.planet_orbit_pos
					offset_correction = Vector2.ZERO
	
	if current_time - 0.11 > Global.beat_times[Global.jump + 1] and Global.point_types[Global.jump + 1] == 0:
		_die()
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("hole"):
		if Global.play_mode == "jump":
			Global.play_mode = "hole"
		elif Global.play_mode == "hole":
			Global.play_mode = "jump"
	else: 
		touching = 1


func _on_area_exited(area: Area2D) -> void:
	touching = 0
