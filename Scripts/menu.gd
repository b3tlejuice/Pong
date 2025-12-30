extends Control

signal start_pvp
signal start_pve

func _on_button_pvp_pressed() -> void:
	emit_signal("start_pvp")

func _on_button_pve_pressed() -> void:
	emit_signal("start_pve")

func switch_visibility():
	self.visible = not visible
