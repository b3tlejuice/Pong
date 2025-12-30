extends CharacterBody2D

@export var speed: int = 500
@export var move_up: String = "ui_up"
@export var move_down: String = "ui_down"
@export var bot: bool = false

func set_bot(flag):
	bot = flag

func get_color():
	return self.modulate

func get_size() -> Vector2:
	var r = $CollisionShape2D.shape.size
	return r

func handle_keyboard() -> void:
	if not (Input.is_action_pressed(move_up) or Input.is_action_pressed(move_down)):
		direction = 0
		last_direction = 0
		return
	direction = - int(Input.is_action_pressed(move_up)) + int(Input.is_action_pressed(move_down))
	if direction == 0:
		direction = -last_direction
	else:
		last_direction = direction

func _on_ball_moved(ball: Node2D):
	direction = sign(ball.position.y - position.y) * (1 - 8/sqrt(ball.speed))

var direction: float
var last_direction: float = 0
func _process(delta: float) -> void:
	if not bot:
		handle_keyboard()
	velocity.x = 0
	velocity.y = direction*speed
	move_and_collide(velocity * delta)
