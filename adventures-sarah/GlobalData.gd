extends Node
var is_indoors: bool = false
var world_door_position: Vector2 = Vector2.ZERO

var current_health: float = 100.0
var max_health: float = 100.0
var has_axe: bool = true
var has_log: bool = false
var is_sleeping: bool = false
var current_time_passed: float = 360.0
var cycle_duration = 1440.0
var is_burning: bool = false
var is_past_midnight: bool = false
var is_daddy_attacking: bool = false
var is_enemy_alive : bool = true
var target_scene_to_load: String = ""
var is_fireplace_permanently_lit: bool = false
var fire_start_time: float = 0.0
var saved_logs_in_pile: int = 0
var saved_inventory_items: Array[String] = []
var can_take_damage: bool = true
var hit_cooldown_timer: float = 0.0
var is_new_game: bool = true
var has_triggered_5am_text : bool = false
var current_player: CharacterBody2D = null
var hour : int = 0
var minute : int = 0
var active_dialogue_list: Array = []
var active_dialogue_index: int = 0
var is_dialogue_playing: bool = false
var intro_dialogue_played : bool = false
var current_story_line: int = 0
var has_played_intro_whisper: bool = false
var skip_button_was_pressed: bool = false







signal health_changed
signal signal_died

var CharacterBody20_max_health : int = 2
var CharacterBody20_current_health : int = 2

func take_damage(amount: float) -> void:
	
	if hit_cooldown_timer > 0.0:
		return
		
	
	current_health = clamp(current_health - amount, 0.0, max_health)
	print("[COMBAT] Sarah took a clean hit! HP left: ", current_health)

	health_changed.emit()
	
	
	hit_cooldown_timer = 1.2

	if current_health <= 0.0:
		signal_died.emit()





func _process(delta: float) -> void:
	if hit_cooldown_timer > 0.0:
		hit_cooldown_timer -= delta
	if not is_sleeping:
		current_time_passed += delta * 2.0
		
	if current_time_passed >= 1440.0:
		current_time_passed = 0.0
		

	var total_minutes : int = int(current_time_passed) % 1440
	var hour : int = total_minutes / 60
	var minute : int = total_minutes % 60

	if hour >= 0 and hour < 6:
		is_past_midnight = true
		is_daddy_attacking = true
	else:
		is_past_midnight = false
		is_daddy_attacking = false
		
		
