extends CharacterBody2D

@onready var ball: CharacterBody2D = $"../ball"

const SPEED: float = 200.0
const DEAD_ZONE: float = 20.0



func _physics_process(_delta: float) -> void:
	var distance: float = ball.global_position.y - global_position.y
	
	if abs(distance) > DEAD_ZONE:
		velocity.y = sign(distance) * SPEED
	else:
		velocity.y = 0
		
	velocity.x = 0
	move_and_slide()
	position.x = 1250.0

	
