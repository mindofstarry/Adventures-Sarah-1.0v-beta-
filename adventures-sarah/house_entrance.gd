extends Area2D

@export_file("*.tscn") var target_scene_path: String = "res://homeinside.tscn"
@onready var interact_prompt = $InteractPrompt 

var is_player_standing_at_door: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if interact_prompt:
		interact_prompt.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		is_player_standing_at_door = true
		if interact_prompt:
			interact_prompt.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		is_player_standing_at_door = false
		if interact_prompt:
			interact_prompt.visible = false

func _process(_delta: float) -> void:
	if is_player_standing_at_door and Input.is_action_just_pressed("interact"):
		if target_scene_path != "":
			execute_transition_pipeline()
			

var is_currently_entering: bool = false

func execute_transition_pipeline() -> void:
	if is_currently_entering:
		return
		
	is_currently_entering = true
	is_player_standing_at_door = false
	var player = get_tree().root.find_child("CharacterBody2D", true, false)
	if player:
		player.set_process_input(false) 
		player.velocity = Vector2.ZERO 
		if player.has_node("Hitbox"):
			player.get_node("Hitbox").set_deferred("monitorable", false)
			player.get_node("Hitbox").set_deferred("monitoring", false)
	
	TransitionOverlayManager.start_transition()
	

	await get_tree().create_timer(1.0).timeout
	

	GlobalData.is_indoors = true
	if get_tree():
		get_tree().change_scene_to_file(target_scene_path)
	else:
		Engine.get_main_loop().change_scene_to_file(target_scene_path)

	
	is_currently_entering = false
