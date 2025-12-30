extends Node2D

@onready var ball_scene = preload("res://Scenes/ball.tscn")
@onready var spawnpoint = $Spawnpoint.position
@onready var score = $GUI/Score
var bot_game = false
var launch_direction: int = 1

func _on_ball_out_of_bound(ball: Node2D) -> void:
	var d = -sign(ball.direction.x)
	launch_direction = d
	score.add(d)
	start_round()

func start_round() -> void:
	var ball: Node2D = ball_scene.instantiate()
	ball.position = spawnpoint
	ball.direction.x *= launch_direction
	ball.connect("out_of_bound", Callable(self, "_on_ball_out_of_bound"))
	if bot_game:
		ball.connect("moved", Callable($Bat_Right, "_on_ball_moved"))
	call_deferred("add_child", ball)

func switch_state():
	get_tree().paused = not get_tree().paused

func start_game():
	score.reset()
	get_tree().paused = false
	$Bat_Right.set_bot(bot_game)
	start_round()
