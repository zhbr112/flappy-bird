extends Area2D

signal scored

const SPEED = 160.0
const PIPE_LENGTH = 900.0
const SCORE_AREA_OFFSET_X = 50.0

var already_scored = false

func _ready():
	$ScoreArea.area_entered.connect(_on_score_area_entered)

func setup_gap(gap_center, gap_size):
	var half_gap = gap_size / 2.0
	var top_position = Vector2(0, gap_center - half_gap - PIPE_LENGTH / 2.0)
	var bottom_position = Vector2(0, gap_center + half_gap + PIPE_LENGTH / 2.0)
	$TopPipe.position = top_position
	$TopShape.position = top_position
	$BottomPipe.position = bottom_position
	$BottomShape.position = bottom_position
	$ScoreArea.position = Vector2(SCORE_AREA_OFFSET_X, gap_center)

func _process(delta):
	position.x -= SPEED * delta
	if position.x < -140.0:
		queue_free()

func _on_score_area_entered(area):
	if already_scored or not area.is_in_group("player"):
		return
	already_scored = true
	scored.emit()
