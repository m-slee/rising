extends Area2D

@onready var game_manager = $"../"
@onready var point_sound_player = $"../PointSoundPlayer"
var is_playing = false

func _on_body_entered(body):
	if body is CharacterBody2D:
		print("earned point.")

		if not is_playing:
			point_sound_player.play()
			is_playing = true
		game_manager.increment_score()
		queue_free()
