extends Area2D

@onready var game_manager = $"../"

func _on_body_entered(_body):
	var score = game_manager.get_score()

	if score > Globals.best_score:
		Globals.best_score = score

	get_tree().reload_current_scene.call_deferred()