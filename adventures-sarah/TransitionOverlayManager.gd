extends Node

var canvas_layer: CanvasLayer
var overlay_instance: Control
var fade_scene = preload("res://transition_overlay.tscn")

# SPAM-PROOF FLAG: Prevents multiple E presses from stacking!
var is_transitioning: bool = false

func _ready() -> void:
	canvas_layer = CanvasLayer.new()
	canvas_layer.layer = 128
	get_tree().root.add_child.call_deferred(canvas_layer)
	
	if fade_scene:
		overlay_instance = fade_scene.instantiate()
		canvas_layer.add_child.call_deferred(overlay_instance)
		overlay_instance.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		overlay_instance.visible = false 

func start_transition() -> void:
	if is_transitioning:
		return
		
	is_transitioning = true
	
	if overlay_instance:
		overlay_instance.modulate.a = 1.0
		overlay_instance.visible = true
		
		var anim_sprite = overlay_instance.get_node_or_null("AnimationScene")
		if anim_sprite:
			anim_sprite.scale = Vector2(2.0, 2.0)
			anim_sprite.frame = 0
			anim_sprite.play("AnimationofScene")
			anim_sprite.speed_scale = 1.5
			await get_tree().create_timer(1.0).timeout
			get_tree().change_scene_to_file(GlobalData.target_scene_to_load)
		var tween = create_tween()
		tween.tween_property(overlay_instance, "modulate:a", 0.0, 0.4)
		await tween.finished
		
		overlay_instance.visible = false
	is_transitioning = false
func _on_new_game_button_pressed() -> void:
	get_tree().paused = false
	GlobalData.current_health = 100.0
	GlobalData.saved_inventory_items.clear()
	GlobalData.current_time_passed = 0.0
	GlobalData.target_scene_to_load = "res://Adventures Sarah.tscn"
	get_tree().change_scene_to_file(GlobalData.target_scene_to_load)
	TransitionOverlayManager.start_transition()
