extends Node2D

var score = 0
@onready var score_label = $CanvasLayer/ScoreLabel
@onready var best_score_label = $CanvasLayer/BestScoreLabel
@onready var tile_spawner = $TileSpawner
@onready var platform_spawner = $PlatformSpawner

@onready var death_sound_player = $"DeathSoundPlayer"

func increment_score():
	score += 1
	score_label.text = str(score)
	tile_spawner.increment_levels()
	platform_spawner.spawn_platform()

func get_score():
	return score

func _ready() -> void:
	death_sound_player.play()
	best_score_label.text = "BEST: " + str(Globals.best_score)
