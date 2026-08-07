extends Node2D

@onready var blizzard: CPUParticles2D = $BlizzardEffect

func _process(_delta: float) -> void:
	var hour: int = int(GlobalData.current_time_passed / 60.0) % 24
	
	var is_night_time: bool = (hour >= 6 or hour < 24)
	
	if blizzard:
		if is_night_time:
			if not blizzard.emitting:
				blizzard.emitting = true
		else:
			if blizzard.emitting:
				blizzard.emitting = false


func _on_button_pressed() -> void:
	pass 
