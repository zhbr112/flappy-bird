extends Node2D

enum State { MENU, PLAYING, GAME_OVER }

const PIPE_SCENE = preload("res://scenes/pipe_pair.tscn")
const GAP_SIZE = 170.0
const GAP_MIN_CENTER = 220.0
const GAP_MAX_CENTER = 560.0
const SPAWN_INTERVAL = 1.6
const PIPE_START_X = 540.0
const FIRST_SPAWN_DELAY = 0.6
const PLAYER_START = Vector2(140, 360)

var state = State.MENU
var score = 0
var spawn_timer = 0.0

@onready var player = $Player
@onready var pipes = $Pipes
@onready var ground = $Ground
@onready var score_label = $HUD/ScoreLabel
@onready var menu_panel = $HUD/MenuPanel
@onready var play_button = $HUD/MenuPanel/PlayButton

func _ready():
	play_button.pressed.connect(start_game)
	player.hit.connect(_on_player_hit)
	return_to_menu()

func _process(delta):
	if state != State.PLAYING:
		return
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		spawn_pipe(randf_range(GAP_MIN_CENTER, GAP_MAX_CENTER), PIPE_START_X)
		spawn_timer = SPAWN_INTERVAL

func _unhandled_input(event):
	var wants_jump = event.is_action_pressed("ui_accept")
	var mouse_clicked = event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT
	if not wants_jump and not mouse_clicked:
		return
	if state == State.PLAYING:
		player.jump()
	elif state == State.MENU:
		start_game()

func start_game():
	clear_pipes()
	score = 0
	spawn_timer = FIRST_SPAWN_DELAY
	state = State.PLAYING
	score_label.text = "0"
	score_label.visible = true
	menu_panel.visible = false
	play_button.release_focus()
	player.start(PLAYER_START)
	ground.is_moving = true

func return_to_menu():
	clear_pipes()
	state = State.MENU
	score = 0
	spawn_timer = 0.0
	score_label.visible = false
	menu_panel.visible = true
	ground.is_moving = false
	player.return_to_menu()

func spawn_pipe(gap_center, x_position):
	var pipe = PIPE_SCENE.instantiate()
	pipes.add_child(pipe)
	pipe.position = Vector2(x_position, 0)
	pipe.setup_gap(gap_center, GAP_SIZE)
	pipe.scored.connect(_on_pipe_scored)
	return pipe

func clear_pipes():
	for pipe in pipes.get_children():
		pipes.remove_child(pipe)
		pipe.queue_free()

func _on_pipe_scored():
	if state != State.PLAYING:
		return
	score += 1
	score_label.text = str(score)

func _on_player_hit():
	if state != State.PLAYING:
		return
	finish_game()

func finish_game():
	state = State.GAME_OVER
	ground.is_moving = false
	player.stop()
