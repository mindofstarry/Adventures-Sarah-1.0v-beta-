extends AnimatedSprite2D

func _ready() -> void:
	update_house_appearance()

func update_house_appearance() -> void:
	if GlobalData.is_fireplace_permanently_lit:
		play("withlight")
		return
	else:
		play("withoutlight")
