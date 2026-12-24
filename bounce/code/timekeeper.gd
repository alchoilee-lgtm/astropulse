extends Node2D

var asteroid = preload("res://scenes/asteroid.tscn")
var rock = preload("res://scenes/rock.tscn")
var planet = preload("res://scenes/planet.tscn")
var black_hole = preload("res://scenes/black_hole.tscn")
var white_hole = preload("res://scenes/white_hole.tscn")
var half_curved_line_time 
var current_speed = 800.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.point_types = [
		0, 0, 0, 0, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
		0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0
	]
	
	Global.positions = [
		Vector2(0.0, 0.0), Vector2(-375.0, -375.0), Vector2(-170.0, -580.0), Vector2(-368.0, -778.0), Vector2(346.0, -1492.0),
		Vector2(240.0, -1598.0), Vector2(346.0, -1704.0), Vector2(35.0, -2015.0), Vector2(219.0, -2199.0), Vector2(14.0, -2404.0),
		Vector2(509.0, -2899.0), Vector2(382.0, -3026.0), Vector2(509.0, -3154.0), Vector2(403.0, -3260.0), Vector2(516.0, -3373.0),
		Vector2(212.0, -3677.0), Vector2(403.0, -3868.0), Vector2(205.0, -4066.0), Vector2(962.0, -4822.0), Vector2(863.0, -4921.0),
		Vector2(969.0, -5028.0), Vector2(672.0, -5325.0), Vector2(891.0, -5544.0), Vector2(700.0, -5735.0), Vector2(1435.0, -6470.0),
		Vector2(1329.0, -6576.0), Vector2(1450.0, -6696.0), Vector2(1181.0, -6965.0), Vector2(1400.0, -7184.0), Vector2(1280.0, -7305.0),
		Vector2(1372.0, -7396.0), Vector2(1089.0, -7679.0), Vector2(1308.0, -7898.0), Vector2(1096.0, -8111.0), Vector2(1301.0, -8316.0),
		Vector2(1075.0, -8542.0), Vector2(1160.0, -8627.0), Vector2(827.0, -8959.0), Vector2(926.0, -9058.0), Vector2(608.0, -9376.0),
		Vector2(707.0, -9475.0), Vector2(14.0, -10168.0), Vector2(269.0, -10423.0), Vector2(156.0, -10536.0), Vector2(255.0, -10635.0),
		Vector2(163.0, -10727.0), Vector2(438.0, -11003.0), Vector2(233.0, -11208.0), Vector2(460.0, -11434.0), Vector2(262.0, -11632.0),
		Vector2(495.0, -11865.0), Vector2(403.0, -11957.0), Vector2(679.0, -12233.0), Vector2(566.0, -12346.0), Vector2(898.0, -12679.0),
		Vector2(806.0, -12771.0), Vector2(1315.0, -13280.0), Vector2(990.0, -13605.0), Vector2(1174.0, -13789.0), Vector2(1047.0, -13916.0),
		Vector2(1138.0, -14008.0), Vector2(841.0, -14305.0), Vector2(1068.0, -14531.0), Vector2(863.0, -14736.0), Vector2(1089.0, -14963.0),
		Vector2(884.0, -15168.0), Vector2(997.0, -15281.0), Vector2(707.0, -15571.0), Vector2(813.0, -15677.0), Vector2(502.0, -15988.0),
		Vector2(601.0, -16087.0), Vector2(304.0, -16384.0), Vector2(537.0, -16617.0), Vector2(424.0, -16730.0), Vector2(622.0, -16928.0),
		Vector2(318.0, -17232.0), Vector2(417.0, -17331.0), Vector2(219.0, -17529.0), Vector2(332.0, -17643.0), Vector2(141.0, -17833.0),
		Vector2(262.0, -17954.0), Vector2(156.0, -18060.0), Vector2(262.0, -18166.0), Vector2(156.0, -18272.0), Vector2(269.0, -18385.0),
		Vector2(156.0, -18498.0), Vector2(247.0, -18590.0), Vector2(148.0, -18689.0), Vector2(240.0, -18781.0), Vector2(127.0, -18894.0),
		Vector2(233.0, -19000.0), Vector2(134.0, -19099.0), Vector2(233.0, -19198.0), Vector2(134.0, -19297.0), Vector2(240.0, -19403.0),
		Vector2(134.0, -19509.0), Vector2(233.0, -19608.0), Vector2(141.0, -19700.0), Vector2(247.0, -19806.0), Vector2(148.0, -19905.0),
		Vector2(431.0, -20188.0), Vector2(205.0, -20414.0), Vector2(424.0, -20633.0), Vector2(-311.0, -21369.0), Vector2(-198.0, -21482.0),
		Vector2(-297.0, -21581.0), Vector2(14.0, -21892.0), Vector2(-177.0, -22083.0), Vector2(28.0, -22288.0), Vector2(-481.0, -22797.0),
		Vector2(-361.0, -22917.0), Vector2(-460.0, -23016.0), Vector2(-346.0, -23129.0), Vector2(-445.0, -23228.0), Vector2(-99.0, -23575.0),
		Vector2(-269.0, -23744.0), Vector2(-78.0, -23935.0), Vector2(-813.0, -24670.0), Vector2(-700.0, -24784.0), Vector2(-806.0, -24890.0),
		Vector2(-488.0, -25208.0), Vector2(-679.0, -25399.0), Vector2(-460.0, -25618.0), Vector2(-1379.0, -26537.0), Vector2(-1075.0, -26841.0),
		Vector2(-1294.0, -27060.0), Vector2(-1096.0, -27258.0), Vector2(-1506.0, -27668.0), Vector2(-1301.0, -27873.0), Vector2(-1520.0, -28092.0),
		Vector2(-1103.0, -28510.0), Vector2(-1301.0, -28708.0), Vector2(-1054.0, -28955.0), Vector2(-1478.0, -29379.0), Vector2(-1322.0, -29535.0),
		Vector2(-1442.0, -29655.0), Vector2(-1245.0, -29853.0), Vector2(-1577.0, -30185.0), Vector2(-1400.0, -30362.0), Vector2(-1591.0, -30553.0),
		Vector2(-1202.0, -30942.0), Vector2(-1450.0, -31189.0), Vector2(-1245.0, -31394.0), Vector2(-1697.0, -31847.0), Vector2(-1520.0, -32024.0),
		Vector2(-1725.0, -32229.0), Vector2(-806.0, -33148.0), Vector2(-1011.0, -33353.0), Vector2(-898.0, -33466.0), Vector2(-1096.0, -33664.0),
		Vector2(-863.0, -33897.0), Vector2(-1068.0, -34102.0), Vector2(-955.0, -34215.0), Vector2(-1047.0, -34307.0), Vector2(-948.0, -34406.0),
		Vector2(-1131.0, -34590.0), Vector2(-912.0, -34809.0), Vector2(-1110.0, -35007.0), Vector2(-1004.0, -35113.0), Vector2(-1216.0, -35325.0),
		Vector2(-1004.0, -35538.0), Vector2(-1329.0, -35863.0), Vector2(-1237.0, -35955.0), Vector2(-1853.0, -36570.0), Vector2(-1747.0, -36676.0),
		Vector2(-1846.0, -36775.0), Vector2(-1669.0, -36952.0), Vector2(-1895.0, -37178.0), Vector2(-1697.0, -37376.0), Vector2(-1810.0, -37489.0),
		Vector2(-1711.0, -37588.0), Vector2(-1810.0, -37687.0), Vector2(-1612.0, -37885.0), Vector2(-1867.0, -38139.0), Vector2(-1676.0, -38330.0),
		Vector2(-1789.0, -38443.0), Vector2(-1584.0, -38648.0), Vector2(-1782.0, -38846.0), Vector2(-1478.0, -39150.0), Vector2(-1690.0, -39363.0),
		Vector2(-1499.0, -39553.0), Vector2(-1732.0, -39787.0), Vector2(-1195.0, -40324.0), Vector2(-1308.0, -40437.0), Vector2(-1209.0, -40536.0),
		Vector2(-1421.0, -40748.0), Vector2(-1322.0, -40847.0), Vector2(-1407.0, -40932.0), Vector2(-1329.0, -41010.0), Vector2(-1527.0, -41208.0),
		Vector2(-1287.0, -41448.0), Vector2(-1499.0, -41660.0), Vector2(-1407.0, -41752.0), Vector2(-1605.0, -41950.0), Vector2(-1393.0, -42162.0),
		Vector2(-1711.0, -42481.0), Vector2(-1619.0, -42572.0), Vector2(-2135.0, -43089.0), Vector2(-2029.0, -43195.0), Vector2(-2256.0, -43421.0),
		Vector2(-1945.0, -43732.0), Vector2(-2058.0, -43845.0), Vector2(-1888.0, -44015.0), Vector2(-2001.0, -44128.0), Vector2(-1803.0, -44326.0),
		Vector2(-1916.0, -44439.0), Vector2(-1824.0, -44531.0), Vector2(-1930.0, -44637.0), Vector2(-1011.0, -45556.0), Vector2(-1223.0, -45768.0),
		Vector2(-1018.0, -45973.0), Vector2(-1237.0, -46192.0), Vector2(-1018.0, -46412.0), Vector2(-1421.0, -46815.0), Vector2(-1223.0, -47013.0),
		Vector2(-1421.0, -47211.0), Vector2(-1011.0, -47621.0), Vector2(-1428.0, -48038.0), Vector2(-1011.0, -48455.0), Vector2(-1450.0, -48893.0),
		Vector2(-1082.0, -49261.0), Vector2(-1534.0, -49713.0), Vector2(-1315.0, -49933.0), Vector2(-1513.0, -50131.0), Vector2(-1329.0, -50314.0),
		Vector2(-1549.0, -50534.0), Vector2(-1358.0, -50725.0), Vector2(-1563.0, -50930.0), Vector2(-1365.0, -51128.0), Vector2(-1591.0, -51354.0),
		Vector2(-1160.0, -51785.0), Vector2(-1556.0, -52181.0), Vector2(-1181.0, -52556.0), Vector2(-1612.0, -52987.0), Vector2(-1195.0, -53404.0),
		Vector2(-1407.0, -53616.0), Vector2(-1188.0, -53835.0), Vector2(-1584.0, -54231.0), Vector2(-1138.0, -54677.0), Vector2(-1478.0, -55016.0),
		Vector2(-983.0, -55511.0), Vector2(-1372.0, -55900.0), Vector2(-933.0, -56338.0), Vector2(-1923.0, -57328.0), Vector2(-1662.0, -57590.0),
		Vector2(-1874.0, -57802.0), Vector2(-1676.0, -58000.0), Vector2(-1796.0, -58120.0), Vector2(-1690.0, -58226.0), Vector2(-1789.0, -58325.0),
		Vector2(-1690.0, -58424.0), Vector2(-1789.0, -58523.0), Vector2(-1690.0, -58622.0), Vector2(-1803.0, -58735.0), Vector2(-1690.0, -58848.0),
		Vector2(-1754.0, -58912.0), Vector2(-1683.0, -58983.0), Vector2(-1747.0, -59046.0), Vector2(-1676.0, -59117.0), Vector2(-1732.0, -59174.0),
		Vector2(-1683.0, -59223.0), Vector2(-1739.0, -59280.0), Vector2(-1697.0, -59322.0), Vector2(-1754.0, -59379.0), Vector2(-1669.0, -59463.0),
		Vector2(-1853.0, -59647.0), Vector2(-1570.0, -59930.0), Vector2(-1789.0, -60149.0), Vector2(-1570.0, -60368.0), Vector2(-2277.0, -61075.0),
		Vector2(-2157.0, -61196.0), Vector2(-2263.0, -61302.0), Vector2(-1937.0, -61627.0), Vector2(-2150.0, -61839.0), Vector2(-1952.0, -62037.0),
		Vector2(-2440.0, -62525.0), Vector2(-2319.0, -62645.0), Vector2(-2432.0, -62758.0), Vector2(-2333.0, -62857.0), Vector2(-2440.0, -62963.0),
		Vector2(-2128.0, -63274.0), Vector2(-2326.0, -63472.0), Vector2(-2114.0, -63684.0), Vector2(-2835.0, -64406.0), Vector2(-2729.0, -64512.0),
		Vector2(-2835.0, -64618.0), Vector2(-2510.0, -64943.0), Vector2(-2722.0, -65155.0), Vector2(-2574.0, -65304.0), Vector2(-3528.0, -66258.0),
		Vector2(-3203.0, -66583.0), Vector2(-3415.0, -66795.0), Vector2(-3224.0, -66986.0), Vector2(-3649.0, -67410.0), Vector2(-3451.0, -67608.0),
		Vector2(-3670.0, -67828.0), Vector2(-3246.0, -68252.0), Vector2(-3429.0, -68436.0), Vector2(-3224.0, -68641.0), Vector2(-3726.0, -69143.0),
		Vector2(-3599.0, -69270.0), Vector2(-3712.0, -69383.0), Vector2(-3599.0, -69496.0), Vector2(-3677.0, -69574.0), Vector2(-3345.0, -69906.0),
		Vector2(-3536.0, -70097.0), Vector2(-3345.0, -70288.0), Vector2(-3755.0, -70698.0), Vector2(-3521.0, -70932.0), Vector2(-3734.0, -71144.0),
		Vector2(-3316.0, -71561.0), Vector2(-3521.0, -71766.0), Vector2(-3338.0, -71950.0), Vector2(-4271.0, -72883.0), Vector2(-3953.0, -73201.0),
		Vector2(-4158.0, -73406.0), Vector2(-3953.0, -73611.0), Vector2(-4681.0, -74339.0), Vector2(-4561.0, -74460.0), Vector2(-4667.0, -74566.0),
		Vector2(-4370.0, -74863.0), Vector2(-4561.0, -75053.0), Vector2(-4356.0, -75259.0), Vector2(-4872.0, -75775.0), Vector2(-4738.0, -75909.0),
		Vector2(-4837.0, -76008.0), Vector2(-4745.0, -76100.0), Vector2(-4851.0, -76206.0), Vector2(-4518.0, -76538.0), Vector2(-4688.0, -76708.0),
		Vector2(-4483.0, -76913.0), Vector2(-5218.0, -77648.0), Vector2(-5091.0, -77776.0), Vector2(-5190.0, -77875.0), Vector2(-4886.0, -78179.0),
		Vector2(-5091.0, -78384.0), Vector2(-4865.0, -78610.0)
	]
	
	Global.portal_positions = [
		Vector2(1353.413, -9299.57), Vector2(2266.516, -18116.47)
	]
	
	Global.portal_types = [
		-1, 1
	]
	
	
	
	
	Global.jump = 0
	Global.button_clicked = 0                         
	Global.play_mode = "jump"        
	Global.started_rotating = 0
	Global.beat_times = [0.0]
	var index = Global.positions.size()
	var collectable_index = Global.collectable_positions.size()
	
	#Asteroid and Planet Cloning
	
	for i in index:
		if Global.point_types[i] == 0 or Global.point_types[i] == 3 or Global.point_types[i] == -3:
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
		half_curved_line_time = (0.5 * PI * 150) / (current_speed * 2)
		if (Global.point_types[i] == 0 or Global.point_types[i] == 2 or Global.point_types[i] == 3  or Global.point_types[i] == -3) and (Global.point_types[i + 1] == 0 or Global.point_types[i + 1] == 2 or Global.point_types[i + 1] == 3  or Global.point_types[i + 1] == -3):
			var distance_between = Global.positions[i].distance_to(Global.positions[i + 1])
			Global.beat_times.append(Global.beat_times[i] + distance_between/current_speed)
			if Global.point_types[i + 1] == 3:
				current_speed += 200
			if Global.point_types[i + 1] == -3:
				current_speed -= 200
		else:
			var straight_line_time = (Global.positions[i].distance_to(Global.positions[i + 1]) - half_trim) / current_speed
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
