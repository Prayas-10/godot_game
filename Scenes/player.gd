extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var walking: AnimatedSprite2D = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	# Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle movement, flipping, and animation.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction > 0:
		walking.flip_h = true
	elif direction < 0:
		walking.flip_h = false

	if direction != 0:
		walking.play("walk")
		velocity.x = direction * SPEED
	else:
		walking.play("idle")
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
