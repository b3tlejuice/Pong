extends Node

@onready var menu = $Menu
@onready var map_scene = preload("res://Scenes/map.tscn")
@onready var map: Node2D

func load_map(bot_flag):
	if map != null:
		map.queue_free()
	map = map_scene.instantiate()
	menu.switch_visibility()
	map.bot_game = bot_flag
	add_child(map)
	map.start_game()

func _on_menu_start_pve() -> void:
	load_map(true)

func _on_menu_start_pvp() -> void:
	load_map(false)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and map != null:
		menu.switch_visibility()
		map.switch_state()
		
