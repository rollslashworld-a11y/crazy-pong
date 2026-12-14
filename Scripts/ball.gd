extends CharacterBody2D
signal goal_scored(player: int)

const SPEED: float = 300.0
var start_position: Vector2

func _ready() -> void:
	start_position = global_position
	reset_ball()
func _physics_process(delta: float) -> void:
	
	var collision: KinematicCollision2D = move_and_collide(velocity * delta)
	if collision:
		var normal: Vector2 = collision.get_normal()
		velocity = velocity.bounce(normal)
		velocity *= 1.05
func reset_ball() -> void:
	global_position = start_position
	
	var x: Variant = [-1,1].pick_random()
	var y: float
	if randf() < 0.5:
		y = randf_range(-0.5, 0.2)
	else:
		y = randf_range(0.2, 0.5)
	velocity = Vector2(x,y).normalized() * SPEED


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	if velocity.x < 0:
		goal_scored.emit(2)
	else:
		goal_scored.emit(1)
	reset_ball()
