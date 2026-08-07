extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		GlobalData.current_health -= 35.0
		
		GlobalData.CharacterBody20_health_changed.emit(GlobalData.current_health)
