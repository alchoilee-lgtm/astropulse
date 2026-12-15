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
var beat_times = [0.0]
var dead = false
var touching = 0
var turned_on_planet = false
var half_curved_line_time = (0.5 * PI * 150) / 1600.
var released_planet = false


var asteroid = preload("res://scenes/asteroid.tscn")
var rock = preload("res://scenes/rock.tscn")
var fade = preload("res://scenes/fade_death.tscn")
var planet = preload("res://scenes/planet.tscn")
var black_hole = preload("res://scenes/black_hole.tscn")
var white_hole = preload("res://scenes/white_hole.tscn")

var portal_positions = [Vector2(1353.413, -9299.57), Vector2(2266.516, -18116.47)]
var portal_types = [-1, 1]
var positions = [
	Vector2(540, 559), Vector2(267.0, 286.0), Vector2(531.0, 22.0), Vector2(333.0, -176.0),
	Vector2(1125.0, -968.0), Vector2(1021.0, -1072.0), Vector2(1125.0, -1176.0), Vector2(832.0, -1468.0),
	Vector2(1049.0, -1685.0), Vector2(870.0, -1864.0), Vector2(1341.0, -2335.0), Vector2(1219.0, -2458.0),
	Vector2(1323.0, -2562.0), Vector2(1209.0, -2675.0), Vector2(1313.0, -2779.0), Vector2(993.0, -3099.0),
	Vector2(1200.0, -3307.0), Vector2(1002.0, -3504.0), Vector2(1709.0, -4212.0), Vector2(1577.0, -4344.0),
	Vector2(1690.0, -4457.0), Vector2(1370.0, -4777.0), Vector2(1568.0, -4975.0), Vector2(1370.0, -5173.0),
	Vector2(2228.0, -6031.0), Vector2(1813.0, -6446.0), Vector2(2190.0, -6823.0), Vector2(1888.0, -7125.0),
	Vector2(2133.0, -7370.0), Vector2(1917.0, -7587.0), Vector2(2105.0, -7775.0), Vector2(1888.0, -7992.0),
	Vector2(2001.0, -8105.0), Vector2(1775.0, -8332.0), Vector2(1917.0, -8473.0), Vector2(1624.0, -8765.0),
	Vector2(1756.0, -8897.0), Vector2(1040.0, -9614.0), Vector2(1275.0, -9850.0), Vector2(1134.0, -9991.0),
	Vector2(1257.0, -10114.0), Vector2(1162.0, -10208.0), Vector2(1389.0, -10434.0), Vector2(1162.0, -10660.0),
	Vector2(1379.0, -10877.0), Vector2(1162.0, -11094.0), Vector2(1370.0, -11301.0), Vector2(1266.0, -11405.0),
	Vector2(1521.0, -11660.0), Vector2(1379.0, -11801.0), Vector2(1662.0, -12084.0), Vector2(1549.0, -12197.0),
	Vector2(2341.0, -12989.0), Vector2(2058.0, -13272.0), Vector2(2152.0, -13366.0), Vector2(2048.0, -13470.0),
	Vector2(2360.0, -13781.0), Vector2(2152.0, -13988.0), Vector2(2350.0, -14186.0), Vector2(2124.0, -14413.0),
	Vector2(2322.0, -14611.0), Vector2(2228.0, -14705.0), Vector2(2473.0, -14950.0), Vector2(2350.0, -15073.0),
	Vector2(2642.0, -15365.0), Vector2(2520.0, -15487.0), Vector2(3048.0, -16015.0), Vector2(2925.0, -16138.0),
	Vector2(3142.0, -16355.0), Vector2(2888.0, -16609.0), Vector2(3038.0, -16760.0), Vector2(2793.0, -17005.0),
	Vector2(2906.0, -17118.0), Vector2(2718.0, -17307.0), Vector2(2812.0, -17401.0), Vector2(2699.0, -17514.0),
	Vector2(2784.0, -17599.0), Vector2(1851.0, -18533.0), Vector2(2048.0, -18731.0), Vector2(1841.0, -18938.0),
	Vector2(2048.0, -19145.0), Vector2(1851.0, -19343.0), Vector2(2133.0, -19626.0), Vector2(1917.0, -19843.0),
	Vector2(2133.0, -20060.0), Vector2(1426.0, -20767.0), Vector2(1558.0, -20899.0), Vector2(1455.0, -21003.0),
	Vector2(1775.0, -21323.0), Vector2(1558.0, -21540.0), Vector2(1737.0, -21719.0), Vector2(1172.0, -22285.0),
	Vector2(1257.0, -22370.0), Vector2(1162.0, -22464.0), Vector2(1266.0, -22568.0), Vector2(1172.0, -22662.0),
	Vector2(1502.0, -22992.0), Vector2(1313.0, -23180.0), Vector2(1521.0, -23388.0), Vector2(804.0, -24104.0),
	Vector2(908.0, -24208.0), Vector2(813.0, -24302.0), Vector2(1106.0, -24595.0), Vector2(861.0, -24840.0),
	Vector2(1059.0, -25038.0), Vector2(163.0, -25933.0), Vector2(465.0, -26235.0), Vector2(219.0, -26480.0),
	Vector2(427.0, -26688.0), Vector2(31.0, -27083.0), Vector2(229.0, -27281.0), Vector2(12.0, -27498.0),
	Vector2(380.0, -27866.0), Vector2(106.0, -28139.0), Vector2(314.0, -28347.0), Vector2(-195.0, -28856.0),
	Vector2(-73.0, -28978.0), Vector2(-177.0, -29082.0), Vector2(-73.0, -29186.0), Vector2(-167.0, -29280.0),
	Vector2(135.0, -29582.0), Vector2(-92.0, -29808.0), Vector2(116.0, -30016.0), Vector2(-280.0, -30411.0),
	Vector2(-54.0, -30638.0), Vector2(-243.0, -30826.0), Vector2(163.0, -31232.0), Vector2(-54.0, -31449.0),
	Vector2(125.0, -31628.0), Vector2(-846.0, -32599.0), Vector2(-657.0, -32787.0), Vector2(-799.0, -32929.0),
	Vector2(-620.0, -33108.0), Vector2(-808.0, -33296.0), Vector2(-563.0, -33542.0), Vector2(-686.0, -33664.0),
	Vector2(-582.0, -33768.0), Vector2(-667.0, -33853.0), Vector2(-469.0, -34051.0), Vector2(-686.0, -34268.0),
	Vector2(-478.0, -34475.0), Vector2(-573.0, -34569.0), Vector2(-384.0, -34758.0), Vector2(-554.0, -34928.0),
	Vector2(-290.0, -35192.0), Vector2(-431.0, -35333.0), Vector2(144.0, -35908.0), Vector2(-63.0, -36116.0),
	Vector2(40.0, -36220.0), Vector2(-177.0, -36437.0), Vector2(21.0, -36635.0), Vector2(-224.0, -36880.0),
	Vector2(-129.0, -36974.0), Vector2(-224.0, -37068.0), Vector2(-148.0, -37144.0), Vector2(-356.0, -37351.0),
	Vector2(-148.0, -37559.0), Vector2(-384.0, -37794.0), Vector2(-299.0, -37879.0), Vector2(-507.0, -38087.0),
	Vector2(-309.0, -38285.0), Vector2(-591.0, -38568.0), Vector2(-356.0, -38803.0), Vector2(-761.0, -39209.0),
	Vector2(-205.0, -39765.0), Vector2(-450.0, -40010.0), Vector2(-186.0, -40274.0), Vector2(-299.0, -40388.0),
	Vector2(-195.0, -40491.0), Vector2(-384.0, -40680.0), Vector2(-205.0, -40859.0), Vector2(-535.0, -41189.0),
	Vector2(-139.0, -41585.0), Vector2(-441.0, -41887.0), Vector2(-271.0, -42057.0), Vector2(-780.0, -42566.0),
	Vector2(-478.0, -42868.0), Vector2(-865.0, -43254.0), Vector2(-507.0, -43613.0), Vector2(-695.0, -43801.0),
	Vector2(-309.0, -44188.0), Vector2(-507.0, -44386.0), Vector2(-299.0, -44593.0), Vector2(-507.0, -44801.0),
	Vector2(-299.0, -45008.0), Vector2(-403.0, -45112.0), Vector2(-309.0, -45206.0), Vector2(-412.0, -45310.0),
	Vector2(-309.0, -45414.0), Vector2(-403.0, -45508.0), Vector2(-290.0, -45621.0), Vector2(-507.0, -45838.0),
	Vector2(-92.0, -46253.0), Vector2(-271.0, -46432.0), Vector2(-54.0, -46649.0), Vector2(-459.0, -47054.0),
	Vector2(-45.0, -47469.0), Vector2(-478.0, -47903.0), Vector2(-73.0, -48309.0), Vector2(-469.0, -48705.0),
	Vector2(-45.0, -49129.0), Vector2(-1327.0, -50411.0), Vector2(-1110.0, -50628.0), Vector2(-1327.0, -50845.0),
	Vector2(-884.0, -51288.0), Vector2(-1251.0, -51656.0), Vector2(-855.0, -52052.0), Vector2(-1270.0, -52467.0),
	Vector2(-865.0, -52873.0), Vector2(-1072.0, -53080.0), Vector2(-865.0, -53287.0), Vector2(-1223.0, -53646.0),
	Vector2(-846.0, -54023.0), Vector2(-1336.0, -54513.0), Vector2(-940.0, -54909.0), Vector2(-1355.0, -55324.0),
	Vector2(-940.0, -55739.0), Vector2(-2194.0, -56993.0), Vector2(-1977.0, -57210.0), Vector2(-2213.0, -57446.0),
	Vector2(-1355.0, -58304.0), Vector2(-2119.0, -59068.0), Vector2(-1817.0, -59370.0), Vector2(-2015.0, -59568.0),
	Vector2(-1817.0, -59766.0), Vector2(-2571.0, -60520.0), Vector2(-2468.0, -60624.0), Vector2(-2590.0, -60746.0),
	Vector2(-2241.0, -61095.0), Vector2(-2468.0, -61322.0), Vector2(-2288.0, -61501.0), Vector2(-2901.0, -62114.0),
	Vector2(-2788.0, -62227.0), Vector2(-2873.0, -62312.0), Vector2(-2750.0, -62434.0), Vector2(-3052.0, -62736.0),
	Vector2(-2854.0, -62934.0), Vector2(-3043.0, -63123.0), Vector2(-2317.0, -63849.0), Vector2(-2439.0, -63971.0),
	Vector2(-2336.0, -64075.0), Vector2(-2647.0, -64386.0), Vector2(-2430.0, -64603.0), Vector2(-2590.0, -64763.0),
	Vector2(-1657.0, -65697.0), Vector2(-1958.0, -65999.0), Vector2(-1751.0, -66206.0), Vector2(-1949.0, -66404.0),
	Vector2(-1515.0, -66838.0), Vector2(-1723.0, -67045.0), Vector2(-1525.0, -67243.0), Vector2(-1940.0, -67658.0),
	Vector2(-1704.0, -67894.0), Vector2(-1911.0, -68101.0), Vector2(-1393.0, -68620.0), Vector2(-1496.0, -68724.0),
	Vector2(-1393.0, -68828.0), Vector2(-1496.0, -68931.0), Vector2(-1393.0, -69035.0), Vector2(-1713.0, -69356.0),
	Vector2(-1506.0, -69563.0), Vector2(-1685.0, -69742.0), Vector2(-1298.0, -70129.0), Vector2(-1534.0, -70365.0),
	Vector2(-1346.0, -70553.0), Vector2(-1723.0, -70930.0), Vector2(-1478.0, -71176.0), Vector2(-1685.0, -71383.0),
	Vector2(-742.0, -72326.0), Vector2(-978.0, -72562.0), Vector2(-695.0, -72845.0), Vector2(-912.0, -73061.0),
	Vector2(-186.0, -73788.0), Vector2(-327.0, -73929.0), Vector2(-233.0, -74023.0), Vector2(-535.0, -74325.0),
	Vector2(-299.0, -74561.0), Vector2(-469.0, -74731.0), Vector2(50.0, -75249.0), Vector2(-73.0, -75372.0),
	Vector2(40.0, -75485.0), Vector2(-63.0, -75589.0), Vector2(69.0, -75721.0), Vector2(-205.0, -75994.0),
	Vector2(-26.0, -76173.0), Vector2(-214.0, -76362.0), Vector2(465.0, -77041.0), Vector2(304.0, -77201.0),
	Vector2(446.0, -77343.0), Vector2(163.0, -77625.0), Vector2(370.0, -77833.0), Vector2(163.0, -78040.0)
]
var rock_positions = [
	Vector2(610, -453), Vector2(817, -660), Vector2(962, -1338), Vector2(1137, -2131),
	Vector2(1287, -3789), Vector2(1495, -3998), Vector2(1507, -4640),
	Vector2(1874, -5677), Vector2(2016, -6243),
	Vector2(1806, -12454), Vector2(2069, -12717), Vector2(2795, -15762), Vector2(2451, -17932),
	Vector2(2281, -18102), Vector2(2074, -18310), Vector2(1824, -20369), Vector2(1618, -20575),
	Vector2(1429, -22027), Vector2(1184, -23725), Vector2(1014, -23895), Vector2(828, -25269),
	Vector2(732, -25365), Vector2(507, -25590), Vector2(318, -25778), Vector2(-113, -30244),
	Vector2(-13, -31056), Vector2(-472, -32225), Vector2(-575, -32328), Vector2(-119, -35645),
	Vector2(-506, -39464), Vector2(-384, -41340), Vector2(-515, -42301), Vector2(-328, -46017),
	Vector2(-261, -46856), Vector2(-233, -47281), Vector2(-262, -47686), Vector2(-280, -48102),
	Vector2(-261, -48497), Vector2(-281, -48893), Vector2(-234, -49318), Vector2(-432, -49516),
	Vector2(-639, -49723), Vector2(-837, -49921), Vector2(-1035, -50119), Vector2(-1129, -51043),
	Vector2(-1054, -51459), Vector2(-1100, -51807), Vector2(-1007, -52204), Vector2(-1279, -52458),
	Vector2(-1158, -55127), Vector2(-1137, -55542), Vector2(-1176, -55975), Vector2(-1365, -56164),
	Vector2(-1554, -56353), Vector2(-1772, -56571), Vector2(-2045, -56844), Vector2(-1525, -58474),
	Vector2(-1714, -58663), Vector2(-1921, -58870), Vector2(-2118, -60067), Vector2(-2354, -60303),
	Vector2(-2561, -61774), Vector2(-2846, -63320), Vector2(-2724, -63442), Vector2(-2517, -63649),
	Vector2(-2261, -65092), Vector2(-2062, -65292), Vector2(-1873, -65480), Vector2(-1703, -66650),
	Vector2(-1769, -67487), Vector2(-1638, -68374), Vector2(-1601, -69244), Vector2(-1468, -69959),
	Vector2(-1584, -70791), Vector2(-1467, -71601), Vector2(-1353, -71715), Vector2(-1108, -71960),
	Vector2(-967, -72101)
]
var point_types = [
	 0,  0,  0,  0,  2,  2,  2,  0,  0,  0,  0,  0,  0,  0,  0,  1,  0,  0,  0,  0,
	 0,  0,  0,  0, -1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  1,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  1,  0,  0, -1,  0,
	 0,  0,  0,  0, -1,  0,  0,  1,  0,  0,  0,  1,  0,  0, -1,  0,  0,  0,  0,  0,
	-1,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,
	 0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0,  0
]

func _ready() -> void:
	Global.jump = 0
	Global.button_clicked = 0                         
	Global.play_mode = "jump"        
	Global.started_rotating = 0     
	position = Vector2(540, 559)
	var index = positions.size()
	var rock_index = rock_positions.size()
	
	#Asteroid and Planet Cloning
	
	for i in index:
		if point_types[i] == 0:
			var asteroid_clone = asteroid.instantiate()
			get_parent().add_child.call_deferred(asteroid_clone)
			asteroid_clone.position = positions[i]
			asteroid_clone.size = "normal"
		elif point_types[i] == -1 :
			var planet_clone = planet.instantiate()
			planet_clone.position = positions[i] - Vector2(150, 0)
			planet_clone.planet_side = -1
			get_parent().add_child.call_deferred(planet_clone)
		elif point_types[i] == 1:
			var planet_clone = planet.instantiate()
			planet_clone.position = positions[i] + Vector2(150, 0)
			planet_clone.planet_side = 1
			get_parent().add_child.call_deferred(planet_clone)
		elif point_types[i] == 2:
			var asteroid_clone = asteroid.instantiate()
			get_parent().add_child.call_deferred(asteroid_clone)
			asteroid_clone.position = positions[i]
			asteroid_clone.size = "small"
	
	#Beat Time list timestamp thing:D
	
	var half_trim = 150.0 / sqrt(2.0)
	for i in range(index - 1):
		if (point_types[i] == 0 or point_types[i] == 2) and (point_types[i + 1] == 0 or point_types[i + 1] == 2):
			var distance_between = positions[i].distance_to(positions[i + 1])
			beat_times.append(beat_times[i] + distance_between/800.0)
		else:
			var straight_line_time = (positions[i].distance_to(positions[i + 1]) - half_trim) / 800.0
			beat_times.append(beat_times[i] + straight_line_time + half_curved_line_time)
	
	#Rock Spawner
	
	for i in rock_index:         
		var rock_clone = rock.instantiate()
		get_parent().add_child.call_deferred(rock_clone)
		rock_clone.position = rock_positions[i]
	
	# Portal Spawner
	
	for i in portal_positions.size():
		if portal_types[i] == -1:
			var b_hole_clone = black_hole.instantiate()
			get_parent().add_child.call_deferred(b_hole_clone)
			b_hole_clone.position = portal_positions[i]
		if portal_types[i] == 1:
			var w_hole_clone = white_hole.instantiate()
			get_parent().add_child.call_deferred(w_hole_clone)
			w_hole_clone.position = portal_positions[i]

func _get_song_time():
	songtime = $Timekeeper.get_playback_position() + AudioServer.get_time_since_last_mix() - AudioServer.get_output_latency()
	return songtime


func _turn_90_degrees():
	if direction == -1:
		rotation = Vector2(-1, -1).angle()
		direction = 1
		$sprites.animation = "fire"
		Global.button_clicked = 2
		
	elif direction == 1:
		rotation = Vector2(1, -1).angle()
		direction = -1
		#$sprites.animation = "water"
		Global.button_clicked = 2

func _physics_process(delta: float) -> void:
	jumped_this_frame = false
	if Global.jump == 292:
		queue_free()
	if dead:
		return
	Global.player_pos = position
	
	if Input.is_action_just_pressed("left"):
		portal_positions.append(position)
		print(portal_positions)
	if Global.jump > 291:
		queue_free()                                   
	if Global.button_clicked == 0:
		pass
	
	if start == 0:
		if Input.is_action_just_pressed("press"):
			jumped_this_frame = true
			$Timekeeper.play()
			start = 1
			Global.jump = 0
			_turn_90_degrees()
		return
	
	Global.player_dir = direction
	current_time = _get_song_time()
	current_time = max(last_time, current_time)
	last_time = current_time
	
	if point_types[Global.jump + 1] == 2 and abs(current_time - beat_times[Global.jump + 1]) <= 0.05:
		Global.jump += 1
		jumped_this_frame = true
		_turn_90_degrees()
		position = positions[Global.jump]
		if songtime < beat_times[Global.jump]:
				position -= transform.x * ((beat_times[Global.jump] - songtime) * 800) #offsets palyer backward when pressed early
		if songtime > beat_times[Global.jump]:
				position += transform.x * ((songtime - beat_times[Global.jump]) * 800)#offsets player forward when pressed earl
	
	if Input.is_action_just_pressed("press") and Global.jump < positions.size() and point_types[Global.jump + 1] == 0 : #if space pressed and current jump is less than the size of positions list
		jumped_this_frame = true
		if not touching == 1:
			_turn_90_degrees() #turn direction
		if abs(current_time - beat_times[Global.jump + 1]) <= hit_window:
			Global.jump += 1
			position = positions[Global.jump]
			if songtime < beat_times[Global.jump]:
				position -= transform.x * ((beat_times[Global.jump] - songtime) * 800) #offsets palyer backward when pressed early
			if songtime > beat_times[Global.jump]:
				position += transform.x * ((songtime - beat_times[Global.jump]) * 800)#offsets player forward when pressed early
		elif touching == 0:
			dead = true
			var fade_clone = fade.instantiate()
			get_parent().add_child(fade_clone)
			await get_tree().create_timer(1.5).timeout
			get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")
	
	if Global.button_clicked == 2:
		if point_types[Global.jump + 1] == 0 or point_types[Global.jump + 1] == 2:
			position += transform.x * 800 * delta
			holding_planet = false
			turned_on_planet = false
			released_planet = false
		else:
			entry_time = (beat_times[Global.jump + 1] - half_curved_line_time)
			exit_time = (beat_times[Global.jump + 1] + half_curved_line_time)
			
			
			if Input.is_action_just_pressed("press") and jumped_this_frame == false and not released_planet and touching == 0:
				if abs(current_time - entry_time) > (hit_window + 0.15):
					dead = true
					var fade_clone = fade.instantiate()
					get_parent().add_child(fade_clone)
					await get_tree().create_timer(1.5).timeout
					get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")
				holding_planet = true
			
			if current_time > exit_time + (hit_window + 0.15):
					dead = true
					var fade_clone = fade.instantiate()
					get_parent().add_child(fade_clone)
					await get_tree().create_timer(1.5).timeout
					get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")
			
			if Input.is_action_just_released("press") and holding_planet:
				if abs(current_time - exit_time) > (hit_window + 0.15):
					dead = true
					var fade_clone = fade.instantiate()
					get_parent().add_child(fade_clone)
					await get_tree().create_timer(1.5).timeout
					get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")
				holding_planet = false
				released_planet = true
			
			if current_time > entry_time + hit_window and not holding_planet and not released_planet:
				dead = true
				var fade_clone = fade.instantiate()
				get_parent().add_child(fade_clone)
				await get_tree().create_timer(1.5).timeout
				get_tree().change_scene_to_file("res://scenes/restart_screen.tscn")
			
			
			if Global.started_rotating == 0:
				turned_on_planet = false
				position += transform.x * 800 * delta
			else:
				if turned_on_planet == false:
					_turn_90_degrees()
					turned_on_planet = true
				
				if Input.is_action_pressed("press") and holding_planet:
					position = Global.planet_orbit_pos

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
