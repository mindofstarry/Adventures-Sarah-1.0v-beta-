extends Area2D

@onready var interact_prompt = %Interact

var player_in_range: bool = false

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if interact_prompt:
		interact_prompt.visible = false

func _process(_delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		var hour: int = int(GlobalData.current_time_passed / 60.0) % 24

		if hour >= 11 and hour < 23:
			execute_sleep_pipeline()
		else:
			var overlay_node = get_tree().current_scene.find_child("DarkOverlay", true, false)
			if overlay_node and overlay_node.has_method("trigger_wobble_cinematic"):
				overlay_node.trigger_wobble_cinematic()



func execute_sleep_pipeline() -> void:
	player_in_range = false
	if interact_prompt:
		interact_prompt.visible = false
	var player = get_tree().current_scene.find_child("CharacterBody2D", true, false)
	
	if player:
		player.is_collapsing = true
		player.velocity = Vector2.ZERO
		player.set_process_input(false)
		

	TransitionOverlayManager.start_transition()
	
	await get_tree().create_timer(1.0).timeout
	
	GlobalData.current_time_passed = 0.0
	GlobalData.is_past_midnight = true
	GlobalData.is_sleeping = false
	
	if player:

		player.set("warning_shown", false)
		player.set("is_collapsing", false)
		player.set_process_input(true)
		
	if player.has_method("show_game_notification"):
		player.show_game_notification("...", 3.0, "white")
		

	if get_tree() != null:
		var daddy_group_nodes = get_tree().get_nodes_in_group("daddy_enemy")
		if daddy_group_nodes.size() > 0:
			var daddy_node = daddy_group_nodes[0]
			if player:
				player.global_position = daddy_node.global_position

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_in_range = true
		if interact_prompt:
			interact_prompt.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_in_range = false
		if interact_prompt:
			interact_prompt.visible = false
