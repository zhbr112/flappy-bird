extends Area2D

const GRAVITY = 1500.0
const JUMP_FORCE = -460.0
const MAX_FALL_SPEED = 700.0

var velocity_y = 0.0

func _physics_process(delta):
	velocity_y = min(velocity_y + GRAVITY * delta, MAX_FALL_SPEED)
	position.y += velocity_y * delta
	rotation = clamp(velocity_y / 420.0, -0.5, 1.25)

func jump():
	velocity_y = JUMP_FORCE
	rotation = -0.5
