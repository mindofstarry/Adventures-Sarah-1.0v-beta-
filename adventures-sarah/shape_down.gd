extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" or body.is_in_group("player"):
		GlobalData.current_health = max(0, GlobalData.current_health - 20)
		GlobalData.health_changed.emit()
