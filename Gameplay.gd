extends CharacterBody2D

const SPEED = 400.0
const JUMP_VELOCITY = -500.0
@onready var sprite_2d = $Sprite2D

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta):
	# Apply gravity
	if not is_on_floor():
		velocity.y += gravity * delta
		sprite_2d.animation = "Jump"

	# Handle jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Handle movement
	var direction = Input.get_axis("left", "right")
	if direction != 0:
		velocity.x = direction * SPEED
		sprite_2d.animation = "Run"
	else:
		velocity.x = move_toward(velocity.x, 0, 10)
		sprite_2d.animation = "Idle"

	# Flip sprite based on movement direction
	sprite_2d.flip_h = velocity.x < 0

	# Apply movement
	move_and_slide()