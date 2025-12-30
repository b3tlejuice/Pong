extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if not body.has_method("raise_out_of_bound"):
		return
	body.raise_out_of_bound()
