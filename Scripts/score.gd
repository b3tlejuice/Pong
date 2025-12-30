extends Control

@export var score_left = 0
@export var score_right = 0

@onready var left = $Label_Left
@onready var right = $Label_Right

func update():
	left.text = str(score_left)
	right.text = str(score_right)

func reset():
	score_left = 0
	score_right = 0
	update()

func add(pos) -> void:
	score_left += int(pos==-1)
	score_right += int(pos==1)
	update()
