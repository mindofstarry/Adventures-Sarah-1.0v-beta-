extends Area2D

@onready var interact_prompt = $InteractPrompt

var player_in_range = false

func _ready() -> void:
	if interact_prompt:
		interact_prompt.visible = false
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:

	if player_in_range and Input.is_action_just_pressed("interact"):
		print("Sarah took a log.")
		

		GlobalData.has_log = true
		

		if Engine.has_singleton("InventoryManager") or get_tree().root.has_node("InventoryManager"):
			InventoryManager.add_item("Log")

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







 
