extends CharacterBody2D

@export var movement_speed: float = 400.0 
var character_direction : Vector2

func _physics_process(_delta):
	character_direction.x = Input.get_axis("left", "right")
	character_direction.y = Input.get_axis("up", "down") 

	if character_direction.x > 0: 
		$Sprite2D.flip_h = false
	elif character_direction.x < 0:
			$Sprite2D.flip_h = true

	if character_direction: 
		velocity = character_direction.normalized() * movement_speed
		$Sprite2D.animation = "Walking"
	else:
		velocity = Vector2()
		$Sprite2D.animation = "Idle"

	move_and_slide()