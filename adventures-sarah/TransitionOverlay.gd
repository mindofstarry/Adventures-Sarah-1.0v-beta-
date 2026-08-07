extends Control

signal scene_hidden 

@onready var anim_sprite: AnimatedSprite2D = $AnimationScene

func _ready() -> void:

	anim_sprite.frame = 0

func start_transition() -> void:
	
	anim_sprite.play("AnimationScene")
	
	while anim_sprite.frame < 8:
		await anim_sprite.frame_changed
	
	scene_hidden.emit()
	print("[TRANSITION] Reached final frame 8! Signaling door script to change scenes.")
	get_tree().change_scene_to_file(GlobalData.target_scene_to_load)
	
