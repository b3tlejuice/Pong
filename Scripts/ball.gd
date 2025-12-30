extends CharacterBody2D

@export var speed: float = 200
@export var MAX_SWAG = 0.8

signal out_of_bound
signal moved

var direction: Vector2 = Vector2(1, 1)

func raise_out_of_bound():
	emit_signal("out_of_bound", self)
	queue_free()

func play_sound():
	$AudioStreamPlayer.play()

func handle_collision(collision: KinematicCollision2D, last_collider: Node2D):
	play_sound()
	if collision.get_collider() == last_collider:
		return
	last_collider = collision.get_collider()
	speed *= 1.05
	
	#var a = roundf(collision.get_angle()/PI*10)/10
	var normal = collision.get_normal().round()
	if normal.x != 0:
		if not (last_collider.has_method("get_size") and last_collider.has_method("get_color")):
			direction.x *= -1
			return
		#modulate = last_collider.get_color()
		var swag: float = (self.get_position() - last_collider.get_position()).y/last_collider.get_size().y*2
		if abs(swag) > abs(MAX_SWAG):
			swag = MAX_SWAG * sign(swag)
		direction.x = sqrt(2-swag**2)*-sign(direction.x)
		direction.y = swag
	else:
		direction.y *= -1

func _process(delta: float) -> void:
	velocity = speed * direction
	var collision: KinematicCollision2D = move_and_collide(velocity*delta)
	var last_collider: Node2D = self
	emit_signal("moved", self)
	
	if collision:
		handle_collision(collision, last_collider)
	
