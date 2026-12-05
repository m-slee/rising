extends Node

@onready var background_layer: TileMapLayer = $"../BackgroundLayer"

const SOURCE_ID = 0
const DUNGEON_TILE = Vector2i(0,0) 

const X_START = -5
const X_WIDTH = 10 
const Y_END = 10 

# starts at 1 level, then increases every time a point is earned
# this causes the y values to decrease (since moving up)
var levels = 1
const Y_TILES_PER_LEVEL = 10

func _ready() -> void:
	generate_background()

func increment_levels():
	levels += 1
	generate_background()

func generate_background():
	background_layer.clear()

	for x in range(X_START, X_START+X_WIDTH):
		for y in range(-levels*Y_TILES_PER_LEVEL, Y_END):
			var coords = Vector2i(x, y)
			background_layer.set_cell(coords, SOURCE_ID, DUNGEON_TILE)
