extends Area2D

@onready var interaction_button: TextureButton = $TextureButton
@onready var log_sprite_1: Sprite2D = $"Stage1"
@onready var log_sprite_2: Sprite2D = $"Stage2"
@onready var log_sprite_3: Sprite2D = $"Stage3"

var current_logs_stored: int = 0
const MAX_LOGS: int = 3
var player_inside_zone: bool = false

func _ready() -> void:
	if interaction_button:
		interaction_button.visible = false
	if "saved_logs_in_pile" in GlobalData:
		current_logs_stored = GlobalData.saved_logs_in_pile
		
	_update_pile_visuals()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(_delta: float) -> void:
	if player_inside_zone and Input.is_action_just_pressed("interact_two"):
		if current_logs_stored > 0 and not GlobalData.has_log:
			GlobalData.has_log = true 
			current_logs_stored -= 1
			
			GlobalData.saved_logs_in_pile = current_logs_stored
			
			_update_pile_visuals()

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_inside_zone = true
		
		if interaction_button:
			interaction_button.visible = true
			
		if GlobalData.has_log and current_logs_stored < MAX_LOGS:
			GlobalData.has_log = false 
			current_logs_stored += 1
			
			GlobalData.saved_logs_in_pile = current_logs_stored
			
			_update_pile_visuals()

func _on_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		player_inside_zone = false
		if interaction_button:
			interaction_button.visible = false

func _update_pile_visuals() -> void:
	if not log_sprite_1 or not log_sprite_2 or not log_sprite_3:
		return
		
	match current_logs_stored:
		0:
			log_sprite_1.visible = false
			log_sprite_2.visible = false
			log_sprite_3.visible = false
		1:
			log_sprite_1.visible = true
			log_sprite_2.visible = false
			log_sprite_3.visible = false
		2:
			log_sprite_1.visible = true
			log_sprite_2.visible = true
			log_sprite_3.visible = false
		3:
			log_sprite_1.visible = true
			log_sprite_2.visible = true
			log_sprite_3.visible = true
