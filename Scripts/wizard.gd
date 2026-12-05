extends CharacterBody2D


const SPEED = 400.0
const JUMP_VELOCITY = -900.0

var was_on_floor = false
var is_landing = false
var playing_sound = false

@onready var jump_sound_player = $"../JumpSoundPlayer"
@onready var land_sound_player = $"../LandSoundPlayer"

func _ready() -> void:
	$AnimatedSprite2D.play("idle")
	$AnimatedSprite2D.animation_finished.connect(_on_animation_finished)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		if velocity.y < 0:
			$AnimatedSprite2D.play("jump")

			if not playing_sound:
				jump_sound_player.play()
				playing_sound = true

		else:
			$AnimatedSprite2D.play("fall")
			playing_sound = false
	elif not is_landing:
		$AnimatedSprite2D.play("idle")
		playing_sound = false

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$AnimatedSprite2D.play("jump")

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	if ! velocity.x == 0:
		$AnimatedSprite2D.flip_h = velocity.x < 0

	move_and_slide()

	var on_floor = is_on_floor()

	if on_floor and not was_on_floor:
		is_landing = true
		$AnimatedSprite2D.play("land")
		land_sound_player.play()
	
	was_on_floor = on_floor

func _on_animation_finished() -> void:
	if $AnimatedSprite2D.animation == "land":
		is_landing = false
