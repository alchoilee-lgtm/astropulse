extends Node

var dead = false
var button_clicked = 0
var player_pos = Vector2.ZERO
var planet_orbit_pos = Vector2.ZERO
var player_dir
var started_rotating = 0
var jump = 0
var play_mode = "jump"
var time #Current time variable to work out percentage of progress
var beat_times = [0.0]
var collectable_positions = []
var portal_positions
var portal_types
var positions

var point_types
