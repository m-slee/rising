extends StaticBody2D

@export var radius = 100
@export var omega = 1

var center = Vector2(0,0)
var rotation_offset = Vector2(0,0)
var elapsed_time = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	center = position
	print(center)

func set_radius(new_radius):
	radius = new_radius

func set_omega(new_omega):
	omega = new_omega

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	elapsed_time += delta
	rotation_offset = radius*Vector2(cos(omega*elapsed_time), sin(omega*elapsed_time))
	position = center + rotation_offset
