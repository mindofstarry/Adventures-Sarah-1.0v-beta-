extends TextureProgressBar

func _ready() -> void:

	max_value = GlobalData.max_health
	value = GlobalData.current_health

	if not GlobalData.health_changed.is_connected(_on_health_changed):
		GlobalData.health_changed.connect(_on_health_changed)

func _on_health_changed() -> void:
	value = GlobalData.current_health
