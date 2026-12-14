extends CharacterBody2D


const SPEED: float = 300.0
var p1_scores: int = 0
var p2_scores: int = 0

func _on_ball_goal_scored(player: int) -> void:
	if player == 1:
		p1_scores += 1
	else:
		p2_scores += 1
		
func _physics_process(_delta: float) -> void:

	

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction : float = Input.get_axis("up", "down")
	velocity.y = direction * SPEED
	velocity.x = 0
	move_and_slide()
	position.x = 3.0
