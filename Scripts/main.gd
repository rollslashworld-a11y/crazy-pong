extends Node2D
@onready var ball: CharacterBody2D = $ball
@onready var paddle: CharacterBody2D = $Paddle
@onready var paddle_2: CharacterBody2D = $Paddle2
@onready var win_label: Label = $WinLabel
@onready var reset_button: Button = $ResetButton
@onready var p1_score: Label = $P1Score
@onready var cpu_score: Label = $CPUScore

const WINNING_SCORE: int = 5
var p1_scores: int = 0
var p2_scores: int = 0
var c : Color = Color.WHITE
var _warp_time: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	win_label.hide()
	reset_button.hide();
	reset_effects()

func _physics_process(_delta: float) -> void:
	var wave :float = (sin((_warp_time * 3.0)+1.0))*.5
	
	if p1_scores > 0:
		_warp_time += _delta
		c.a = lerp(0.25,0.1,wave)
		paddle.modulate = c
	if p1_scores > 1:
		
		
		paddle_2.scale.y = lerp(0.25,1.0,wave)
	if p1_scores > 3:
		ball.scale.y = lerp(0.25,2.0,wave)
		ball.scale.x = lerp(0.25,2.0,wave)
# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_ball_goal_scored(player: int) -> void:
	if player == 1:
		p1_scores +=1
	else:
		p2_scores += 1
		
	p1_score.text = str(p1_scores)
	cpu_score.text = str(p2_scores)
	
	if p1_scores == WINNING_SCORE || p2_scores == WINNING_SCORE:
		game_won(player)
		
func game_won(player: int) -> void:
	ball.hide()
	ball.set_physics_process(false)
	paddle.set_physics_process(false)
	paddle_2.set_physics_process(false)
	win_label.text = "Player " + str(player) + " wins"
	
	win_label.show()
	reset_button.show()


func _on_reset_button_pressed() -> void:
	p1_scores = 0
	p2_scores = 0
	p1_score.text = str(p1_scores)
	cpu_score.text = str(p2_scores)
	win_label.hide()
	reset_button.hide()
	c.a = 1.0
	_warp_time = 0.0
	ball.scale.y = 1
	ball.scale.x = 1
	paddle_2.scale.y = 0.0
	ball.show()
	ball.set_physics_process(true)
	ball.reset_ball()
	paddle.set_physics_process(true)
	paddle_2.set_physics_process(true)
	reset_effects()
func reset_effects() -> void:
	_warp_time = 0.0
	paddle.modulate = Color.WHITE
	paddle.scale.y = 0.5
	paddle.scale.x = 0.5
	paddle_2.scale.y = 0.5
	paddle_2.scale.x = 0.5
	ball.scale = Vector2.ONE
	
	
