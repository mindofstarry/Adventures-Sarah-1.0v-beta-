extends Area2D

@export_file("*.tscn") var target_scene_path: String = "res://Adventures Sarah.tscn"
@onready var prompt = $Interact

var player_near_exit: bool = false


func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	if prompt:
		prompt.visible = false

func _process(_delta: float) -> void:
	if player_near_exit and Input.is_action_just_pressed("interact"):
		if target_scene_path != "":
			execute_exit_transition_pipeline()


var is_currently_exiting: bool = false

func execute_exit_transition_pipeline() -> void:
	if is_currently_exiting:
		return
		
	is_currently_exiting = true
	player_near_exit = false
	var player = get_tree().root.find_child("CharacterBody2D", true, false)
	if player:
		player.set_process_input(false) 
		player.velocity = Vector2.ZERO 
		if player.has_node("Hitbox"):
			player.get_node("Hitbox").set_deferred("monitorable", false)
			player.get_node("Hitbox").set_deferred("monitoring", false)
	
	TransitionOverlayManager.start_transition()
	
	await get_tree().create_timer(0.4).timeout
	
	GlobalData.is_indoors = false
	get_tree().change_scene_to_file(target_scene_path)
	
	is_currently_exiting = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		player_near_exit = true
		if prompt:
			prompt.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body.name == "CharacterBody2D":
		player_near_exit = false
		if prompt:
			prompt.visible = false
