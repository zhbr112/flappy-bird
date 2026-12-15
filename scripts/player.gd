extends Area2D

signal hit

const GRAVITY = 1500.0
const JUMP_FORCE = -460.0
const MAX_FALL_SPEED = 700.0
const CEILING_Y = -24.0

var velocity_y = 0.0
var is_playing = false
var is_waiting = true
var start_position = Vector2.ZERO
var bob_time = 0.0

func _ready():
	start_position = position
	area_entered.connect(_on_area_entered)

func _physics_process(delta):
	if is_waiting:
		bob_time += delta
		position.y = start_position.y + sin(bob_time * 5.0) * 9.0
		rotation = 0.0
		return
	if not is_playing:
		return
	velocity_y = min(velocity_y + GRAVITY * delta, MAX_FALL_SPEED)
	position.y += velocity_y * delta
	rotation = clamp(velocity_y / 420.0, -0.5, 1.25)
	if position.y < CEILING_Y:
		stop()
		hit.emit()

func start(new_position):
	position = new_position
	velocity_y = 0.0
	rotation = 0.0
	is_waiting = false
	is_playing = true

func stop():
	is_playing = false
	velocity_y = 0.0

func return_to_menu():
	position = start_position
	velocity_y = 0.0
	rotation = 0.0
	is_waiting = true
	is_playing = false

func jump():
	if not is_playing:
		return
	velocity_y = JUMP_FORCE
	rotation = -0.5

func _on_area_entered(area):
	if not is_playing:
		return
	if area.is_in_group("pipe") or area.is_in_group("ground"):
		stop()
		hit.emit()
