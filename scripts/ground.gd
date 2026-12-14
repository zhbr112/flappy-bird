extends Node2D

const SCROLL_SPEED = 160.0
const TILE_WIDTH = 480.0
const WRAP_SHIFT = 960.0

@onready var first_tile = $FirstTile
@onready var second_tile = $SecondTile

var is_moving = false

func _process(delta):
	if not is_moving:
		return
	for tile in [first_tile, second_tile]:
		tile.position.x -= SCROLL_SPEED * delta
		if tile.position.x <= -TILE_WIDTH / 2.0:
			tile.position.x += WRAP_SHIFT
