extends Node

const platform = preload("res://Scenes/platform.tscn")
const point_platform = preload("res://Scenes/point_platform.tscn")

var screen_size 

const VERTICAL_SPAWN_RANGE = 30
const RADIUS_MIN = 100
const RADIUS_MAX = 150 
const OMEGA_MAX = 2
var prev_y = 0

func _ready() -> void:
	screen_size = get_viewport().size

func spawn_platform():
	# spawn platform and point_platform within screen bounds 
	# on x and between start_y and start_y + VERTICAL_SPAWN_RANGE
	var random_x = randi_range(0, screen_size.x-100)
	var random_y = randi_range(prev_y - (screen_size.y / 3), prev_y - (screen_size.y / 3) - VERTICAL_SPAWN_RANGE)
	prev_y = random_y

	var new_platform = platform.instantiate()
	new_platform.global_position = Vector2(random_x, random_y)

	var random_radius = randi_range(RADIUS_MIN, RADIUS_MAX)
	var random_omega = (OMEGA_MAX-1)*randf() + 1

	new_platform.set_radius(random_radius)
	new_platform.set_omega(random_omega)

	var new_point_platform = point_platform.instantiate()
	new_point_platform.global_position = Vector2(random_x, random_y)

	$"../".add_child.call_deferred(new_platform)
	$"../".add_child.call_deferred(new_point_platform)

